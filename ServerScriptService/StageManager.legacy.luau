-- ServerScriptService > StageManager (Sript)

local ServerStorage = game:GetService("ServerStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local stageArea = workspace:WaitForChild("StageArea")
local StageDefinitions = require(ServerStorage:WaitForChild("StageDefinitions"))
local finalStageNumber = 0
for stageNumber in pairs(StageDefinitions) do
	finalStageNumber = math.max(finalStageNumber, stageNumber)
end

local currentStageNumber = 1
local currentStage = nil
local stageRevision = 0
local stageChanging = false
local lastResetTime = -math.huge
local HistoryManager = require(script.Parent:WaitForChild("HistoryManager"))

-- LaneController から呼ばれるイベント
local stageClearEvent = Instance.new("BindableEvent")
stageClearEvent.Name = "StageClearEvent"
stageClearEvent.Parent = script

-- ステージクリア関連のイベント
local Debris = game:GetService("Debris")    -- Debrisを取得
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local soundsFolder = ReplicatedStorage:WaitForChild("Sounds")
local remoteEventsFolder = ReplicatedStorage:WaitForChild("RemoteEvents")
local showClearMessageEvent = remoteEventsFolder:WaitForChild("ShowClearMessage")

-- ステージ開始表示用。StudioにまだRemoteEventがなければ実行時に作成する。
local showStageMessageEvent = remoteEventsFolder:FindFirstChild("ShowStageMessage")
if not showStageMessageEvent then
	showStageMessageEvent = Instance.new("RemoteEvent")
	showStageMessageEvent.Name = "ShowStageMessage"
	showStageMessageEvent.Parent = remoteEventsFolder
end

local resetStageEvent = remoteEventsFolder:FindFirstChild("ResetStage")
if not resetStageEvent then
	resetStageEvent = Instance.new("RemoteEvent")
	resetStageEvent.Name = "ResetStage"
	resetStageEvent.Parent = remoteEventsFolder
end

local function playSound(soundName)
	-- サウンドを再生する関数
	local templateSound = soundsFolder:FindFirstChild(soundName)
	if not templateSound then
		warn(soundName .. " was not found in ReplicatedStorage.Sounds.")
		return
	end

	local sound = templateSound:Clone()
	sound.Parent = workspace    -- 画面全体から音を出す
	sound:Play()

	Debris:AddItem(sound, sound.TimeLength + 1)
end

local function getStageName(stageNumber)
	return string.format("Stage%03d", stageNumber)
end

local function clearCurrentStage()
	-- 持っている羊への参照と、以前の配置の履歴を消す。
	for _, player in Players:GetPlayers() do
		local holdingGroup = player:FindFirstChild("HoldingSheepGroup")
		if holdingGroup then
			holdingGroup:ClearAllChildren()
		end
		for _, name in { "HoldingSheep", "LastTakenLane" } do
			local value = player:FindFirstChild(name)
			if value and value:IsA("ObjectValue") then
				value.Value = nil
			end
		end
	end
	HistoryManager.clear()
	for _, child in stageArea:GetChildren() do
		child:Destroy()
	end

	currentStage = nil
end

local function movePlayerToStart(player)
	if not currentStage then
		return
	end

	local startPoint = currentStage:FindFirstChild("StartPoint", true)

	if not startPoint then
		warn("StartPoint was not found in currentStage.")
		return
	end

	local character = player.Character

	if not character then
		return
	end

	local root = character:FindFirstChild("HumanoidRootPart")

	if not root then
		return
	end

	root.CFrame = startPoint.CFrame + Vector3.new(0, 3, 0)
end

local function moveAllPlayersToStart()
	for _, player in Players:GetPlayers() do
		movePlayerToStart(player)
	end
end
local function loadStage(stageNumber)
	-- StageBuilderを呼び出す
	local StageBuilder = require(script.Parent.StageBuilder)
	local definition = StageDefinitions[stageNumber]

	if not definition then
		warn(string.format("Stage%d が見つかりません", stageNumber))
		return false
	end

	-- 定義が存在することを確認してから、現在のステージを片付ける。
	clearCurrentStage()

    
	currentStage = StageBuilder.build(definition)
	if not currentStage then
		warn("StageBuilder.build did not return currentStage.")
		return false
	end
	-- StageBuilder呼び出しここまで

	-- クリア済み判定用
	currentStage:SetAttribute("StageNumber", stageNumber)
	currentStage:SetAttribute("IsCleared", false)
    
    -- ステージを配置
	currentStage.Parent = stageArea

	-- 途中参加や復活後にも、クライアントが現在の番号を取得できるようにする。
	currentStageNumber = stageNumber
	ReplicatedStorage:SetAttribute("CurrentStageNumber", stageNumber)
	stageRevision += 1
	ReplicatedStorage:SetAttribute("StageRevision", stageRevision)

	moveAllPlayersToStart()

	-- 次のステージへ切り替わったことを、現在いる全プレイヤーへ表示する。
	showStageMessageEvent:FireAllClients(definition.DisplayName)

	return true

end

local function goToNextStage(player)

	-- 現在のステージがクリア済みなら何もしない
	if not currentStage or stageChanging then
		return
	end
	if currentStage:GetAttribute("ClearCelebrated") then
		return
	end
	currentStage:SetAttribute("ClearCelebrated", true)
	stageChanging = true

	-- ステージクリア音
	playSound("StageClearSound")

	-- 最終面では存在しない次の面を読み込まず、全員に祝福演出を表示する。
	if currentStageNumber == finalStageNumber then
		showClearMessageEvent:FireAllClients(currentStage.Name, true)
		stageChanging = false
		return
	end

	-- CLEAR表示
    showClearMessageEvent:FireClient(player, currentStage.Name)  -- 対称のプレーヤーにだけRemoteEventを表示
	
	local nextStageNumber = currentStageNumber + 1

	-- CLEAR表示や効果音を見せるため、少し待つ
	task.wait(2)

    local loadStageResult = loadStage(nextStageNumber)
    
    if loadStageResult == true then
        currentStageNumber = nextStageNumber
    else
        warn("there is no stages!!!")
    end
	stageChanging = false

end
resetStageEvent.OnServerEvent:Connect(function(player, requestedRevision)
	-- 確認中にステージが変わった場合や、クリア演出中はリセットしない。
	if not currentStage or stageChanging or requestedRevision ~= stageRevision then
		return
	end
	if os.clock() - lastResetTime < 1 then
		return
	end
	lastResetTime = os.clock()
	stageChanging = true
	loadStage(currentStageNumber)
	stageChanging = false
end)
-- 公開サーバーにはテスト用の受付を作らない。
if RunService:IsStudio() then
	local testStageJump = Instance.new("RemoteFunction")
	testStageJump.Name = "TestStageJump"
	testStageJump.Parent = remoteEventsFolder
	testStageJump.OnServerInvoke = function(player, stageNumber)
		if not RunService:IsStudio() then
			return false, "Studioでのみ使用できます。"
		end
		if typeof(stageNumber) ~= "number" or stageNumber ~= stageNumber
			or stageNumber == math.huge or stageNumber == -math.huge
			or stageNumber % 1 ~= 0 then
			return false, "ステージ番号を整数で入力してください。"
		end
		if not StageDefinitions[stageNumber] then
			return false, "そのステージはありません。"
		end
		if stageChanging then
			return false, "切り替えが終わってから操作してください。"
		end
		stageChanging = true
		local ok, loaded = pcall(loadStage, stageNumber)
		stageChanging = false
		if not ok then
			warn(loaded)
		end
		if not ok or not loaded then
			return false, "読み込みに失敗しました。出力を確認してください。"
		end
		return true, string.format("ステージ %d に移動しました。", stageNumber)
	end
end
Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		task.wait(0.2)
		movePlayerToStart(player)

		-- サーバー起動時の最初のステージは、参加後に個別表示する。
		if currentStage then
			showStageMessageEvent:FireClient(player, currentStage.Name)
		end
	end)
end)
stageClearEvent.Event:Connect(function(player)
	goToNextStage(player)
end)
loadStage(currentStageNumber)

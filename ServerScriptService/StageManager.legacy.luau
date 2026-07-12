-- ServerScriptService > StageManager (Sript)

local ServerStorage = game:GetService("ServerStorage")
local Players = game:GetService("Players")

local stagesFolder = ServerStorage:WaitForChild("Stages")
local stageArea = workspace:WaitForChild("StageArea")

local currentStageNumber = 1
local currentStage = nil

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
	clearCurrentStage()

	-- StageBuilderを呼び出す
	local ServerStorage = game:GetService("ServerStorage")
	local StageBuilder = require(script.Parent.StageBuilder)

    local stageDefinitions = ServerStorage:WaitForChild("StageDefinitions")
    local definitionName = string.format("Stage%d", stageNumber)
    
    local definitionModule = stageDefinitions:FindFirstChild(definitionName)

    if not definitionModule then
        warn(definitionName .. " が見つかりません")
        return false
    end

    local definition = require(definitionModule)
    
    
	currentStage = StageBuilder.build(definition)
	if not currentStage then
		warn("StageBuilder.build did not return currentStage.")
		return false
	end
	-- StageBuilder呼び出しここまで
    -- currentStage.Name = "CurrentStage"
    print("currentStage.DisplayName=",currentStage.Name)

	-- クリア済み判定用
	currentStage:SetAttribute("StageNumber", stageNumber)
	currentStage:SetAttribute("IsCleared", false)
    
    -- ステージを配置
	currentStage.Parent = stageArea

	moveAllPlayersToStart()

	return true

end

local function goToNextStage(player)

	-- 現在のステージがクリア済みなら何もしない
	if not currentStage then
		return
	end

	-- ステージクリア音
	playSound("StageClearSound")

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

end
Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		task.wait(0.2)
		movePlayerToStart(player)
	end)
end)
stageClearEvent.Event:Connect(function(player)
	goToNextStage(player)
end)
loadStage(currentStageNumber)
-- Lane > TakePromptPart > LaneController (Script)

local CollectionService = game:GetService("CollectionService")

local HistoryManager = require(game.ServerScriptService:WaitForChild("HistoryManager")) 

-- このScriptは、各LaneのTakePromptPart直下に配置する。
-- CurrentStage > Lanes > LaneN > TakePromptPart > LaneController
local takePromptPart = script.Parent
local laneModel = takePromptPart.Parent
local lanesFolder = laneModel.Parent
local currentStage = lanesFolder.Parent

assert(takePromptPart:IsA("BasePart"), "LaneControllerの親はTakePromptPartである必要があります。")
assert(laneModel:IsA("Model"), "TakePromptPartの親はLaneのModelである必要があります。")
assert(lanesFolder:IsA("Folder"), "Laneの親はLanesフォルダである必要があります。")
assert(currentStage:IsA("Model"), "Lanesフォルダの親はCurrentStageのModelである必要があります。")

local ReplicatedStorage = game:GetService("ReplicatedStorage")  -- ReplicatedStorageを取得
local Debris = game:GetService("Debris")    -- Debrisを取得
local soundsFolder = ReplicatedStorage:WaitForChild("Sounds")  -- Soundsフォルダを取得
local effectsFolder = ReplicatedStorage:WaitForChild("Effects")  -- Effectフォルダを取得

-- ==================================================
local function playSoundAt(soundName, parentPart)
	-- サウンドを再生する関数
	local templateSound = soundsFolder:FindFirstChild(soundName)
	if not templateSound then
		warn(soundName .. " was not found in ReplicatedStorage.Sounds.")
		return
	end

	local sound = templateSound:Clone()
	sound.Parent = parentPart
	sound:Play()

	Debris:AddItem(sound, sound.TimeLength + 1)
end

-- ==================================================
local function playEffectAt(effectName, parentPart)
	-- エフェクトを再生する関数
	if not parentPart then
		return
	end

	local templateEffect = effectsFolder:FindFirstChild(effectName)
	if not templateEffect then
		warn(effectName .. " was not found in ReplicatedStorage.Effects.")
		return
	end

	local attachment = Instance.new("Attachment")
	attachment.Parent = parentPart

	local effect = templateEffect:Clone()
	effect.Parent = attachment

	effect:Emit(30)

	Debris:AddItem(attachment, 2)
end

-- ==================================================
local function playLaneCompleteEffect(laneModel)
	-- レーン完成演出用の関数

	-- すでに再生した場合は何もしない
	if laneModel:GetAttribute("CompleteEffectPlayed") then
		return
	end

	laneModel:SetAttribute("CompleteEffectPlayed", true)

	local promptPart = laneModel:FindFirstChild("TakePromptPart")
	if not promptPart then
		return
	end

	playSoundAt("LaneCompleteSound", promptPart)
	playEffectAt("LaneCompleteSparkle", promptPart)
end
-- ==================================================
local function getHoldingValue(player)
	-- プレイヤーの「HoldingSheep」ObjectValueを返す
	local holdingValue = player:FindFirstChild("HoldingSheep")

	if not holdingValue then
		holdingValue = Instance.new("ObjectValue")
		holdingValue.Name = "HoldingSheep"
		holdingValue.Parent = player
	end

	return holdingValue
end


-- ==================================================

local function getHoldingSheepGroupFolder(player)
	-- プレイヤーが持っている羊グループを入れるFolderを返す
	local folder = player:FindFirstChild("HoldingSheepGroup")

	if not folder then
		folder = Instance.new("Folder")
		folder.Name = "HoldingSheepGroup"
		folder.Parent = player
	end

	return folder
end
-- ==================================================

local function clearHoldingSheepGroup(player)
	-- HoldingSheepGroup Folderを空にする
	local folder = getHoldingSheepGroupFolder(player)

	for _, child in folder:GetChildren() do
		child:Destroy()
	end
end

-- ==================================================
local function getHoldingSheepGroup(player)
	-- ユーザーが今持っている羊の配列（HoldingSheepGroup Folder）から、持っている羊を順番に取り出す
	local folder = getHoldingSheepGroupFolder(player)
	local sheepGroup = {}

	local values = folder:GetChildren()  -- Folder内の子要素を取得

	-- GetChildren() は、必ず名前順で返ってくるとは限らない
	-- Folder内の子要素をName順に並べる
	table.sort(values, function(a, b)
		return a.Name < b.Name
	end)

	-- Name順に並べたものを、sheepGroupに格納
	for _, value in values do
		if value:IsA("ObjectValue") and value.Value then  -- ObjectValueが存在していれば
			table.insert(sheepGroup, value.Value)
		end
	end

	return sheepGroup
end

-- ==================================================
local function setHoldingSheepGroup(player, sheepGroup)
	-- sheepGroupをHoldingSheepGroup Folderに保存
	clearHoldingSheepGroup(player)

	local folder = getHoldingSheepGroupFolder(player)

	-- for i, sheep in sheepGroup 
	for i, sheepModel in sheepGroup do
		local value = Instance.new("ObjectValue")
		value.Name = string.format("Sheep%02d", i)  -- 名前順に並べられるように調整 例: Sheep01, Sheep02, ...
		value.Value = sheepModel
		value.Parent = folder
	end
end
-- ==================================================

local function getLastTakenLaneValue(player)
	-- 直前に連れ出した羊が入っていたLaneの名前を記録して、戻せるようにする。
	-- プレイヤーの「LastTakenLane」ObjectValueを返す
	-- なければ新規作成して返す
	local lastTakenLaneValue = player:FindFirstChild("LastTakenLane")

	if not lastTakenLaneValue then
		lastTakenLaneValue = Instance.new("ObjectValue")
		lastTakenLaneValue.Name = "LastTakenLane"
		lastTakenLaneValue.Parent = player
	end

	return lastTakenLaneValue
end
-- ==================================================
-- 羊Model用ヘルパー
-- ==================================================

local function getSheepPrimaryPart(sheepModel)
	if not sheepModel or not sheepModel:IsA("Model") then
		return nil
	end

	local primaryPart = sheepModel.PrimaryPart
	if not primaryPart then
		warn(sheepModel:GetFullName() .. " has no PrimaryPart.")
		return nil
	end

	return primaryPart
end

local function findSheepModelFromPart(part)
	-- GetPartsInPart() が返すのはPartなので、親を上へたどって
	-- Sheepタグの付いたModelを探す。
	local current = part

	while current and current ~= workspace do
		if current:IsA("Model") and CollectionService:HasTag(current, "Sheep") then
			return current
		end

		current = current.Parent
	end

	return nil
end

local function getHoldWeld(sheepModel)
	local primaryPart = getSheepPrimaryPart(sheepModel)
	if not primaryPart then
		return nil
	end

	return primaryPart:FindFirstChild("HoldWeld")
end

local function setSheepPhysics(sheepModel, isHeld)
	-- 羊Model内の全Partを非Anchoredにする。
	-- 持っている間は全Partの衝突を切り、重さもプレイヤーへ影響させない。
	-- 置いた後はPrimaryPart（SheepBase）だけを衝突ありにする。
	local primaryPart = getSheepPrimaryPart(sheepModel)
	if not primaryPart then
		return false
	end

	for _, descendant in sheepModel:GetDescendants() do
		if descendant:IsA("BasePart") then
			descendant.Anchored = false
			descendant.Massless = isHeld

			if isHeld then
				descendant.CanCollide = false
			else
				descendant.CanCollide = descendant == primaryPart
			end
		end
	end

	return true
end

local function pivotSheepPrimaryPartTo(sheepModel, targetPrimaryCFrame)
	-- ModelのPivot位置にかかわらず、PrimaryPartが正確に
	-- targetPrimaryCFrameへ来るようにModel全体を移動する。
	local primaryPart = getSheepPrimaryPart(sheepModel)
	if not primaryPart then
		return false
	end

	local modelPivot = sheepModel:GetPivot()
	local primaryOffsetFromPivot = modelPivot:ToObjectSpace(primaryPart.CFrame)
	local targetModelPivot = targetPrimaryCFrame * primaryOffsetFromPivot:Inverse()

	sheepModel:PivotTo(targetModelPivot)
	return true
end

local function placeSheepModelAtTriggerArea(sheepModel, triggerArea)
	local primaryPart = getSheepPrimaryPart(sheepModel)
	if not primaryPart then
		return false
	end

	local holdWeld = getHoldWeld(sheepModel)
	if holdWeld then
		holdWeld:Destroy()
	end

	-- TriggerAreaの向きを基準に、羊の正面方向を補正する
	local targetPrimaryCFrame =
		triggerArea.CFrame
		* CFrame.Angles(0, math.rad(90), 0)

	if not pivotSheepPrimaryPartTo(sheepModel, targetPrimaryCFrame) then
		return false
	end

	setSheepPhysics(sheepModel, false)
	return true
end

-- ==================================================
-- Lane・Box・羊の検索
-- ==================================================
local function getBoxesInLane(laneModel)
	-- Lane内のBox1〜Box5を順番に取得する
	local boxes = {}

	for _, child in laneModel:GetChildren() do
		if child.Name:match("^Box%d+$") then
			table.insert(boxes, child)
		end
	end

	table.sort(boxes, function(a, b)  -- 羊を調べる順番を整える。画面上の見た目とは無関係
		local aNumber = tonumber(a.Name:match("%d+"))
		local bNumber = tonumber(b.Name:match("%d+"))

		return aNumber < bNumber
	end)

	return boxes
end
-- ==================================================
local function findSheepInTriggerArea(triggerArea)
	-- TriggerAreaと重なっているPartから、Sheepタグ付きModelを探す。
	-- 毛や頭が隣のBoxへはみ出しても誤判定しないよう、
	-- PrimaryPart（SheepBase）が重なっている羊だけを採用する。
	local overlappingParts = workspace:GetPartsInPart(triggerArea)

	for _, part in overlappingParts do
		local sheepModel = findSheepModelFromPart(part)

		if sheepModel then
			local primaryPart = getSheepPrimaryPart(sheepModel)

			if primaryPart == part and not getHoldWeld(sheepModel) then
				return sheepModel
			end
		end
	end

	return nil
end

local function findFrontSameColorSheepGroupInLane(laneModel)
	-- レーンの手前から順に見て、
	-- 一番手前に見つかった羊と同じ色で連なっている羊たちを返す

	local boxes = getBoxesInLane(laneModel)
	local sheepGroup = {}
	local groupColor = nil
	local foundFirstSheep = false

	for _, box in boxes do

		local triggerArea = box:WaitForChild("TriggerArea")
		local sheepModel = findSheepInTriggerArea(triggerArea)

		if not sheepModel then
			if foundFirstSheep then
				-- 羊を見つけた後に空Boxが出たら、そこで連なり終了
				break
			else
				-- まだ羊を見つけていないなら、空Boxはスキップ
				continue
			end
		end

		local sheepColor = sheepModel:GetAttribute("SortColor")

		if not foundFirstSheep then
			-- 最初に見つかった羊
			foundFirstSheep = true
			groupColor = sheepColor
			table.insert(sheepGroup, sheepModel)
		elseif sheepColor == groupColor then
			-- 同じ色なら連なりに追加
			table.insert(sheepGroup, sheepModel)
		else
			-- 違う色が出たら、そこで連なり終了
			break
		end
	end

	return sheepGroup
end
local function findFrontSheepInLane(laneModel)
	local boxes = getBoxesInLane(laneModel)

	for _, box in boxes do
		local triggerArea = box:WaitForChild("TriggerArea")
		local sheepModel = findSheepInTriggerArea(triggerArea)

		if sheepModel then
			return sheepModel
		end
	end

	return nil
end

local function findBackEmptyBoxesInLane(laneModel, count)

	-- レーンの奥から順に見て、空いているBoxを必要数ぶん返す
	local boxes = getBoxesInLane(laneModel)
	local emptyBoxes = {}

	for i = #boxes, 1, -1 do
		local box = boxes[i]
		local triggerArea = box:WaitForChild("TriggerArea")
		local sheepModel = findSheepInTriggerArea(triggerArea)

		if not sheepModel then
			table.insert(emptyBoxes, box)

			if #emptyBoxes >= count then
				return emptyBoxes
			end
		end
	end

	return emptyBoxes
end

-- ==================================================
-- 履歴用スナップショット
-- ==================================================

local function createSnapshot()
	-- 現在の全Laneの状態を保存する
	local snapshot = {
		lanes = {},
	}

	for _, laneModel in lanesFolder:GetChildren() do
		if laneModel:IsA("Model") then
			snapshot.lanes[laneModel.Name] = {}

			for _, box in getBoxesInLane(laneModel) do
				local triggerArea = box:WaitForChild("TriggerArea")
				local sheepModel = findSheepInTriggerArea(triggerArea)

				snapshot.lanes[laneModel.Name][box.Name] = sheepModel
			end
		end
	end

	return snapshot
end

-- ==================================================
-- Lane完成判定
-- ==================================================
local function isLaneComplete(laneModel)
	-- Lane内のBoxがすべて羊で埋まっていて、かつ、すべて同じSortColorなら完成

	local boxes = getBoxesInLane(laneModel)
	local completeColor = nil

	for _, box in boxes do
		local triggerArea = box:WaitForChild("TriggerArea")
		local sheepModel = findSheepInTriggerArea(triggerArea)

		if not sheepModel then
			-- 1つでも空きBoxがあれば未完成
			return false
		end

		local sheepColor = sheepModel:GetAttribute("SortColor")

		if not completeColor then
			-- 最初の羊の色を基準色にする
			completeColor = sheepColor
		elseif sheepColor ~= completeColor then
			-- 違う色が混じっていたら未完成
			return false
		end
	end

	return true, completeColor
end
-- ==================================================
local function updateLaneCompletion(laneModel)
	-- laneに完成状態を記録する
	local complete, completeColor = isLaneComplete(laneModel)

	if complete then
		laneModel:SetAttribute("IsComplete", true)
		laneModel:SetAttribute("CompleteColor", completeColor)

		-- 完成時の音とエフェクト
		playLaneCompleteEffect(laneModel)

	else
		laneModel:SetAttribute("IsComplete", false)
		laneModel:SetAttribute("CompleteColor", nil)
	end

	return complete
end
-- ==================================================
local function isLaneEmpty(laneModel) 
	-- laneが空かどうかを確認する

	for _, box in getBoxesInLane(laneModel) do
		local triggerArea = box:WaitForChild("TriggerArea")
		local sheepModel = findSheepInTriggerArea(triggerArea)

		if sheepModel then
			return false
		end
	end

	return true
end

local function areAllLanesComplete() 
	-- 全Laneが完成しているか調べる
	-- 空Laneはクリア判定から除外する

	for _, laneModel in lanesFolder:GetChildren() do
		if laneModel:IsA("Model") then
			if isLaneEmpty(laneModel) then
				-- 空欄はスキップ
				continue
			end

			if laneModel:GetAttribute("IsComplete") ~= true then
				-- 完成していないLaneがあればfalse
				return false
			end
		end
	end

	return true
end
local function onStageClear(player)
	-- 全Laneが完成したときの処理
	if not currentStage then
		return
	end

	-- 二重にクリア処理しないようにする
	if currentStage:GetAttribute("IsCleared") == true then
		return
	end

	-- ステージクリア
	currentStage:SetAttribute("IsCleared", true) 

	local stageManager = game.ServerScriptService:WaitForChild("StageManager")
	local stageClearEvent = stageManager:WaitForChild("StageClearEvent")

	stageClearEvent:Fire(player)
end

-- ==================================================
-- 羊を置けるかどうか
-- ==================================================
local function canPlaceSheepInLane(player, laneModel, sheepModel)

	local lastTakenLaneValue = getLastTakenLaneValue(player)

	-- 直前にこのLaneから取り出した羊なら、元のLaneに戻せる
	if lastTakenLaneValue.Value == laneModel then
		return true
	end

	-- レーンの一番手前の羊を調べる
	local frontSheep = findFrontSheepInLane(laneModel)

	-- レーンが空なら置ける
	if not frontSheep then
		return true
	end

	local placingColor = sheepModel:GetAttribute("SortColor")
	local frontColor = frontSheep:GetAttribute("SortColor")

	-- 一番手前の羊と同じ色なら置ける
	return placingColor == frontColor
end



-- ==================================================
-- 羊を持つ・置く
-- ==================================================
local function holdSheepGroup(player,laneModel, sheepGroup)

	-- プレイヤーが羊グループをまとめて持つ
	local character = player.Character
	if not character then
		return false
	end

	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then
		return false
	end

	for i, sheepModel in sheepGroup do

		local primaryPart = getSheepPrimaryPart(sheepModel)
		if not primaryPart then
			return false
		end

		-- もし前のWeldが残っていたら削除
		-- local oldWeld = sheep:FindFirstChild("HoldWeld")
		local oldWeld = getHoldWeld(sheepModel)
		if oldWeld then
			oldWeld:Destroy()
		end

		-- sheep.Anchored = false
		-- sheep.CanCollide = false
		setSheepPhysics(sheepModel, true)

		-- プレイヤーの後ろに、少しずつ並べてくっつける
		local targetPrimaryCFrame =
			root.CFrame
			* CFrame.new(0, 1, 4 + ((i - 1) * 5))
			* CFrame.Angles(0, math.rad(-90), 0)

		pivotSheepPrimaryPartTo(sheepModel, targetPrimaryCFrame)

		local weld = Instance.new("WeldConstraint")
		weld.Name = "HoldWeld"
		weld.Part0 = root
		-- weld.Part1 = sheep
		-- weld.Parent = sheep
		weld.Part1 = primaryPart
		weld.Parent = primaryPart
	end

	-- グループとして記録する
	setHoldingSheepGroup(player, sheepGroup)

	-- 互換用：先頭の1匹も HoldingSheep に入れておく
	local holdingValue = getHoldingValue(player)
	holdingValue.Value = sheepGroup[1]

	-- 取得した羊が入っていたLaneを記録する
	local lastTakenLaneValue = getLastTakenLaneValue(player)
	lastTakenLaneValue.Value = laneModel

	return true
end
-- ==================================================

local function placeSomeSheepGroupInBoxes(player, sheepGroup, targetBoxes)
	-- 持っている羊のうち、空きBoxに入る分だけ置く
	local placedSheepGroup = {}
	local remainingSheepGroup = {}

	local placeCount = math.min(#sheepGroup, #targetBoxes)

	for i, sheepModel in sheepGroup do
		if i <= #sheepGroup - placeCount then
			table.insert(remainingSheepGroup, sheepModel)
		else
			table.insert(placedSheepGroup, sheepModel)
		end
	end

	for i, sheepModel in placedSheepGroup do
		local targetBox = targetBoxes[i]
		local triggerArea = targetBox:WaitForChild("TriggerArea")
		placeSheepModelAtTriggerArea(sheepModel, triggerArea)

	end

	-- 残った羊だけを、HoldingSheepGroupに入れ直す
	setHoldingSheepGroup(player, remainingSheepGroup)

	local holdingValue = getHoldingValue(player)

	if #remainingSheepGroup > 0 then
		-- まだ持っている羊がある
		holdingValue.Value = remainingSheepGroup[1]

	else
		-- 全部置けた
		holdingValue.Value = nil

		local lastTakenLaneValue = getLastTakenLaneValue(player)

		lastTakenLaneValue.Value = nil
	end
end

-- ==================================================
-- Prompt・Highlight
-- ==================================================
local function canUsePromptForLane(player, laneModel)
	-- プロンプトを出せるかどうかを判定

	local holdingSheepGroup = getHoldingSheepGroup(player)

	-- 羊を持っている場合：このLaneに置けるときだけPromptを出す
	if #holdingSheepGroup > 0 then
		local firstSheep = holdingSheepGroup[1]

		if not canPlaceSheepInLane(player, laneModel, firstSheep) then
			return false
		end

		local emptyBoxes = findBackEmptyBoxesInLane(laneModel, #holdingSheepGroup)

		return #emptyBoxes > 0
	end

	-- 羊を持っていない場合：完成Laneからは取れない
	if isLaneComplete(laneModel) then
		return false
	end

	-- 羊を持っていない場合：取れる羊があるLaneだけPromptを出す
	local sheepGroup = findFrontSameColorSheepGroupInLane(laneModel)

	return #sheepGroup > 0
end

-- ==================================================
local function updatePromptForLane(player, laneModel)
	--local function (player, laneModel)	-- PropmptのAction textを変更する

	local takePromptPart = laneModel:FindFirstChild("TakePromptPart")
	if not takePromptPart then
		return
	end

	local prompt = takePromptPart:FindFirstChild("ProximityPrompt")
	if not prompt then
		return
	end

	local holdingSheepGroup = getHoldingSheepGroup(player)

	if #holdingSheepGroup > 0 then
		prompt.ActionText = "置く"
	else
		prompt.ActionText = "取る"
	end

	prompt.Enabled = canUsePromptForLane(player, laneModel)

end

-- ==================================================
local function updateLaneHighlight(player, laneModel)
	-- レーンを光らせる判定
	local highlight = laneModel:FindFirstChild("PlaceHighlight")

	if not highlight then
		highlight = Instance.new("Highlight")
		highlight.Name = "PlaceHighlight"
		highlight.Parent = laneModel

		-- 見た目の設定
		highlight.FillTransparency = 0.8
		highlight.OutlineTransparency = 0
		highlight.DepthMode = Enum.HighlightDepthMode.Occluded
	end

	local holdingSheepGroup = getHoldingSheepGroup(player)

	-- 羊を持っていないときは光らせない
	if #holdingSheepGroup == 0 then
		highlight.Enabled = false
		return
	end

	-- 羊を持っていて、置けるLaneだけ光らせる
	highlight.Enabled = canUsePromptForLane(player, laneModel)
end
-- ==================================================
local function updateAllPrompts(player)
	-- すべてのPromptの表示・非表示とテキストを更新

	if not lanesFolder then
		return
	end

	for _, laneModel in lanesFolder:GetChildren() do
		if laneModel:IsA("Model") then
			-- updatePromptTextForLane(player, laneModel)
			updatePromptForLane(player, laneModel)
			updateLaneHighlight(player, laneModel)
		end
	end
end

-- ==================================================
-- Prompt実行
-- ==================================================
local function onLanePromptTriggered(player, laneModel)
	local promptPart = laneModel:FindFirstChild("TakePromptPart")  -- TakePromptPart の取得
	if not promptPart then
		return
	end

	local holdingSheepGroup = getHoldingSheepGroup(player) 

	if #holdingSheepGroup > 0 then
		-- プレイヤーが羊グループを持っている場合

		local firstSheep = holdingSheepGroup[1]
		-- このレーンに置けるか確認する
		if not canPlaceSheepInLane(player, laneModel, firstSheep) then
			updateAllPrompts(player)
			return
		end

		-- 置く音
		playSoundAt("PlaceSound", promptPart)

		-- このレーンの一番奥の空きBoxに置く
		local emptyBoxes = findBackEmptyBoxesInLane(laneModel, #holdingSheepGroup)

		if #emptyBoxes == 0 then
			updateAllPrompts(player)
			return
		end

		local lastTakenLaneValue = getLastTakenLaneValue(player)
		local fromLane = lastTakenLaneValue.Value

		-- 持っている羊のうち、空きBoxに入る分だけ置く
		placeSomeSheepGroupInBoxes(player, holdingSheepGroup, emptyBoxes)

		-- 履歴確定判定
		if fromLane == laneModel then
			-- 元のLaneに戻しただけなので、履歴は確定しない
			HistoryManager.cancel()
		else
			-- 別のLaneに置いたので、1手として履歴を確定する
			HistoryManager.commit()
		end



		-- 羊を置いたので、まだ持っているかどうかに応じて「置く / 取る」を更新
		updateAllPrompts(player)

		-- 置いた結果、このLaneが完成したか確認 
		updateLaneCompletion(laneModel)

		-- 全Laneが完成したか確認
		if areAllLanesComplete() then
			onStageClear(player)
		end

		return
	end

	-- プレイヤーが羊を持っていない場合、完成しているLaneからは羊を取れない
	if updateLaneCompletion(laneModel) then
		updateAllPrompts(player)
		return
	end

	-- プレイヤーが羊を持っていない場合、このレーンの一番手前から同色で連なっている羊を取る
	local sheepGroup = findFrontSameColorSheepGroupInLane(laneModel)

	if #sheepGroup > 0 then
		-- 羊を取る前の状態を仮保存する
		HistoryManager.capture(createSnapshot())

		-- 取る音
		playSoundAt("PickUpSound", promptPart)


		if holdSheepGroup(player, laneModel, sheepGroup) then

			-- 羊を持ったので、全LaneのPromptを「置く」に更新
			updateAllPrompts(player)
		else
			HistoryManager.cancel()
		end
	end

end

-- ==================================================
-- Stage接続
-- ==================================================
local function connectLanePrompt(laneModel) 

	-- 引数がModelでない場合は何もしない
	if not laneModel:IsA("Model") then
		return
	end

	local takePromptPart = laneModel:FindFirstChild("TakePromptPart")
	if not takePromptPart then
		warn("TakePromptPart was not found in " .. laneModel.Name)
		return
	end

	local prompt = takePromptPart:FindFirstChild("ProximityPrompt")
	if not prompt then
		warn("ProximityPrompt was not found in " .. laneModel.Name)
		return
	end

	prompt.Triggered:Connect(function(player)
		onLanePromptTriggered(player, laneModel)
	end)
end

-- ==================================================
local function validateSheepModels(stageModel)
	for _, descendant in stageModel:GetDescendants() do
		if descendant:IsA("Model") and CollectionService:HasTag(descendant, "Sheep") then
			if not descendant.PrimaryPart then
				warn(descendant:GetFullName() .. " has Sheep tag but no PrimaryPart.")
			elseif descendant.PrimaryPart.Name ~= "SheepBase" then
				warn(descendant:GetFullName() .. " PrimaryPart is not SheepBase.")
			end
		end
	end
end
local function initializeLaneController()
	-- ステージ全体の初期化は、最初に起動したLaneControllerだけが行う
	if currentStage:GetAttribute("LaneControllersInitialized") ~= true then
		currentStage:SetAttribute("LaneControllersInitialized", true)
		HistoryManager.clear()
		validateSheepModels(currentStage)
	end

	-- このScriptが所属するLaneのPromptだけに接続する
	connectLanePrompt(laneModel)
end

initializeLaneController()

-- ServerScriptService/StageBuilder (ModuleScript)

local StageBuilder = {}

local DEFAULT_START_POSITION = Vector3.new(0, 25, 58)    -- startPointの初期位置
local DEFAULT_LANE_SHIFT = 8; -- レーン間のX軸方向のオフセット

-- clone元の情報
local ServerStorage = game:GetService("ServerStorage")
local CollectionService = game:GetService("CollectionService")
local laneStorage = ServerStorage:WaitForChild("LaneStorage")
local sheepStorage = ServerStorage:WaitForChild("SheepStorage")

-- ==============================================
-- StartPointパーツを生成する
local function createStartPoint(stageModel, definition)
	local layout = definition.Layout or {}
	
	local startPoint = Instance.new("Part")

	startPoint.Name = "StartPoint"
	startPoint.Size = Vector3.new(4, 1, 4)
	startPoint.CFrame = CFrame.new(layout.StartPosition or DEFAULT_START_POSITION)

	startPoint.Anchored = true
	startPoint.CanCollide = false
	startPoint.Transparency = 1

	startPoint.Parent = stageModel
end

-- レーンを生成する
local function createLane(stageModel, definition, laneIndex)
	local layout = definition.Layout or {}
	
	-- Clone元のModelを取得
	-- TODO: laneDefinition.BoxCount と、laneTamplate.attribute("boxCount")が一致するModelを探す 今は1つなのでマッチさせない
	local laneTemplate = laneStorage:FindFirstChild("Lane")
	
	if not laneTemplate then
		warn("Lane template was not found: ")
		return
	end

	local laneModel = laneTemplate:Clone()

	laneModel.Name = string.format("Lane%d", laneIndex)
	laneModel.Parent = stageModel.Lanes
	
	-- 位置をずらしていく TODO: StageDefinitionにfunctionをもたせて、ここでは戻り値を利用したい
	laneModel:PivotTo(
		laneTemplate:GetPivot()* CFrame.new((layout.LaneShift or DEFAULT_LANE_SHIFT) * (laneIndex - 1))
	)
	return laneModel
end
-- 羊を生成する
local function createSheep(stageModel, boxModel, sheepType)
	if not sheepType then
		return
	end

	local sheepTemplate = sheepStorage:FindFirstChild(sheepType)

	if not sheepTemplate then
		warn("Sheep template was not found: " .. sheepType)
		return
	end

	local bottomPart = boxModel:FindFirstChild("BottomPart")

	if not bottomPart then
		warn("BottomPart was not found in " .. boxModel.Name)
		return
	end

	local sheepModel = sheepTemplate:Clone()

	-- Sheepフォルダではなく、CurrentStage直下に置く
	sheepModel.Parent = stageModel

	if not sheepModel.PrimaryPart then
		warn(sheepModel.Name .. " has no PrimaryPart.")
		return
	end
    
    -- 位置の調整
	sheepModel:PivotTo(
		bottomPart.CFrame
			* CFrame.new(0, 2.25, 0)
			* CFrame.Angles(0, math.rad(90), 0)
	)
end
-- ==============================================
-- ステージを組み立てる
function StageBuilder.build(definition)
	local stageModel = Instance.new("Model")
    stageModel.Name = definition.DisplayName    -- "CurrentStage"
    print("definition.DisplayName=",definition.DisplayName)
	-- StartPointパーツを生成する
	createStartPoint(stageModel, definition)
	
	-- stageの中にフォルダを作成
	local lanesFolder = Instance.new("Folder")
	lanesFolder.Name = "Lanes"
	lanesFolder.Parent = stageModel
	
	for laneIndex, laneDefinition in ipairs(definition.Lanes) do
		-- ステージにレーンを生成する
		local laneModel = createLane(stageModel, definition, laneIndex)
		-- レーンのボックス数を取得
		local boxCount = laneDefinition.BoxCount
		
		local sheepIndex = 1
        for boxNumber = boxCount, 1, -1 do  -- Boxを奥から取得
			local boxModel = laneModel:FindFirstChild("Box" .. boxNumber)

			if boxModel and boxModel:IsA("Model") then
				local sheep = laneDefinition.Sheep[sheepIndex]
				-- 羊を生成する
				if sheep then
					createSheep(stageModel, boxModel, sheep)
				end
				sheepIndex += 1
			end
		end
		
	end

	return stageModel
end

return StageBuilder
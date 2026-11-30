-- StarterGui > StageMessageGui > LocalScript

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

-- 一時メッセージとは別のGUIで、現在のステージを常時表示する。
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local stageIndicatorGui = playerGui:FindFirstChild("StageIndicatorGui")
if not stageIndicatorGui then
	stageIndicatorGui = Instance.new("ScreenGui")
	stageIndicatorGui.Name = "StageIndicatorGui"
	stageIndicatorGui.ResetOnSpawn = false
	stageIndicatorGui.IgnoreGuiInset = false
	stageIndicatorGui.Parent = playerGui
end

local stageIndicator = stageIndicatorGui:FindFirstChild("StageIndicator")
if not stageIndicator then
	stageIndicator = Instance.new("TextLabel")
	stageIndicator.Name = "StageIndicator"
	stageIndicator.AnchorPoint = Vector2.new(1, 0)
	stageIndicator.Position = UDim2.new(1, -16, 0, 12)
	stageIndicator.Size = UDim2.fromOffset(136, 32)
	stageIndicator.BackgroundColor3 = Color3.fromRGB(30, 35, 40)
	stageIndicator.BackgroundTransparency = 0.25
	stageIndicator.BorderSizePixel = 0
	stageIndicator.Font = Enum.Font.GothamMedium
	stageIndicator.TextSize = 16
	stageIndicator.TextColor3 = Color3.fromRGB(255, 255, 255)
	stageIndicator.Text = "ステージ …"
	stageIndicator.Parent = stageIndicatorGui

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = stageIndicator
end

local function updateStageIndicator()
	local stageNumber = ReplicatedStorage:GetAttribute("CurrentStageNumber")
	if typeof(stageNumber) == "number" then
		stageIndicator.Text = string.format("ステージ %d", stageNumber)
	end
end

local stageChangedConnection = ReplicatedStorage:GetAttributeChangedSignal("CurrentStageNumber"):Connect(updateStageIndicator)
updateStageIndicator()

-- 復活でこのスクリプトが作り直される場合は、古い監視を解除する。
script.Destroying:Connect(function()
	stageChangedConnection:Disconnect()
end)

local remoteEventsFolder = ReplicatedStorage:WaitForChild("RemoteEvents")
local showClearMessageEvent = remoteEventsFolder:WaitForChild("ShowClearMessage")
local showStageMessageEvent = remoteEventsFolder:WaitForChild("ShowStageMessage")
local resetStageEvent = remoteEventsFolder:WaitForChild("ResetStage")

stageIndicator.Position = UDim2.new(1, -16, 0, 12)
stageIndicator.Size = UDim2.fromOffset(172, 32)
-- 右端のボタン用に余白を取り、文字と矢印を同じ背景に収める。
local indicatorPadding = stageIndicator:FindFirstChild("IndicatorPadding")
if not indicatorPadding then
	indicatorPadding = Instance.new("UIPadding")
	indicatorPadding.Name = "IndicatorPadding"
	indicatorPadding.Parent = stageIndicator
end
indicatorPadding.PaddingRight = UDim.new(0, 36)

-- 復活でスクリプトが再起動した場合は、ボタンと確認画面を作り直す。
local previousControls = stageIndicatorGui:FindFirstChild("ResetControls")
if previousControls then
	previousControls:Destroy()
end
local controls = Instance.new("Frame")
controls.Name = "ResetControls"
controls.Size = UDim2.fromScale(1, 1)
controls.BackgroundTransparency = 1
controls.Parent = stageIndicatorGui

local function makeButton(name, text, parent, size, position)
	local button = Instance.new("TextButton")
	button.Name = name
	button.Text = text
	button.Size = size
	button.Position = position
	button.Font = Enum.Font.GothamMedium
	button.TextSize = 16
	button.TextColor3 = Color3.fromRGB(255, 255, 255)
	button.BackgroundColor3 = Color3.fromRGB(65, 75, 85)
	button.BorderSizePixel = 0
	button.ZIndex = 12
	button.Parent = parent
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = button
	return button
end

local resetButton = makeButton("ResetButton", "", controls,
	UDim2.fromOffset(32, 32), UDim2.new(1, -52, 0, 12))
resetButton.BackgroundTransparency = 1
resetButton.ZIndex = 2

-- 円の輪郭を切り抜いて円弧を作り、細かい直線の継ぎ目をなくす。
local function drawResetArc(position, size)
	local clip = Instance.new("Frame")
	clip.Position = UDim2.fromOffset(position.X, position.Y)
	clip.Size = UDim2.fromOffset(size.X, size.Y)
	clip.BackgroundTransparency = 1
	clip.ClipsDescendants = true
	clip.ZIndex = 3
	clip.Parent = resetButton

	local circle = Instance.new("Frame")
	circle.Position = UDim2.fromOffset(9 - position.X, 9 - position.Y)
	circle.Size = UDim2.fromOffset(14, 14)
	circle.BackgroundTransparency = 1
	circle.BorderSizePixel = 0
	circle.ZIndex = 3
	circle.Parent = clip
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0.5, 0)
	corner.Parent = circle
	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 2
	stroke.Color = Color3.fromRGB(255, 255, 255)
	stroke.Parent = circle
end

drawResetArc(Vector2.new(6, 6), Vector2.new(10, 20))
drawResetArc(Vector2.new(16, 16), Vector2.new(10, 10))

local function drawResetLine(from, to)
	local delta = to - from
	local line = Instance.new("Frame")
	line.AnchorPoint = Vector2.new(0.5, 0.5)
	line.Position = UDim2.fromOffset((from.X + to.X) / 2, (from.Y + to.Y) / 2)
	line.Size = UDim2.fromOffset(delta.Magnitude + 1, 2)
	line.Rotation = math.deg(math.atan2(delta.Y, delta.X))
	line.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	line.BorderSizePixel = 0
	line.Active = false
	line.ZIndex = 3
	line.Parent = resetButton
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0.5, 0)
	corner.Parent = line
end

-- 円弧の上端から右向きに、先端を丸めた矢印を描く。
drawResetLine(Vector2.new(16, 9), Vector2.new(20, 9))
drawResetLine(Vector2.new(17, 6), Vector2.new(20, 9))
drawResetLine(Vector2.new(17, 12), Vector2.new(20, 9))

local overlay = Instance.new("TextButton")
overlay.Name = "ResetConfirmation"
overlay.Size = UDim2.fromScale(1, 1)
overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
overlay.BackgroundTransparency = 0.4
overlay.BorderSizePixel = 0
overlay.Text = ""
overlay.AutoButtonColor = false
overlay.Modal = true
overlay.Visible = false
overlay.ZIndex = 10
overlay.Parent = controls

local dialog = Instance.new("Frame")
dialog.AnchorPoint = Vector2.new(0.5, 0.5)
dialog.Position = UDim2.fromScale(0.5, 0.5)
dialog.Size = UDim2.fromOffset(280, 150)
dialog.BackgroundColor3 = Color3.fromRGB(30, 35, 40)
dialog.BorderSizePixel = 0
dialog.ZIndex = 11
dialog.Parent = overlay
local dialogCorner = Instance.new("UICorner")
dialogCorner.CornerRadius = UDim.new(0, 12)
dialogCorner.Parent = dialog

local question = Instance.new("TextLabel")
question.Size = UDim2.new(1, -24, 0, 60)
question.Position = UDim2.fromOffset(12, 12)
question.BackgroundTransparency = 1
question.Text = "リセットしますか？"
question.Font = Enum.Font.GothamMedium
question.TextSize = 20
question.TextColor3 = Color3.fromRGB(255, 255, 255)
question.ZIndex = 12
question.Parent = dialog

local noButton = makeButton("Cancel", "いいえ", dialog,
	UDim2.fromOffset(108, 40), UDim2.fromOffset(24, 90))
local yesButton = makeButton("Confirm", "はい", dialog,
	UDim2.fromOffset(108, 40), UDim2.fromOffset(148, 90))
yesButton.BackgroundColor3 = Color3.fromRGB(40, 115, 160)

local confirmedRevision = nil
resetButton.Activated:Connect(function()
	confirmedRevision = ReplicatedStorage:GetAttribute("StageRevision")
	if typeof(confirmedRevision) == "number" then
		overlay.Visible = true
	end
end)
noButton.Activated:Connect(function()
	overlay.Visible = false
end)
yesButton.Activated:Connect(function()
	if not overlay.Visible then
		return
	end
	overlay.Visible = false
	resetStageEvent:FireServer(confirmedRevision)
end)

local revisionConnection = ReplicatedStorage:GetAttributeChangedSignal("StageRevision"):Connect(function()
	overlay.Visible = false
end)
script.Destroying:Connect(function()
	revisionConnection:Disconnect()
	controls:Destroy()
end)

local stageMessageGui = script.Parent
local previewClearButton = nil
-- Studioでのテスト中だけ、番号指定と前後移動の操作欄を表示する。
if RunService:IsStudio() then
	local testStageJump = remoteEventsFolder:WaitForChild("TestStageJump")
	local panel = Instance.new("Frame")
	panel.Name = "TestStagePanel"
	panel.AnchorPoint = Vector2.new(1, 0)
	panel.Position = UDim2.new(1, -16, 0, 52)
	panel.Size = UDim2.fromOffset(240, 166)
	panel.BackgroundColor3 = Color3.fromRGB(30, 35, 40)
	panel.BackgroundTransparency = 0.25
	panel.BorderSizePixel = 0
	panel.ZIndex = 2
	panel.Parent = controls
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = panel

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -16, 0, 24)
	title.Position = UDim2.fromOffset(8, 4)
	title.BackgroundTransparency = 1
	title.Text = "テスト用・ステージ移動"
	title.Font = Enum.Font.GothamMedium
	title.TextSize = 14
	title.TextColor3 = Color3.fromRGB(255, 255, 255)
	title.ZIndex = 3
	title.Parent = panel

	local input = Instance.new("TextBox")
	input.Name = "StageNumber"
	input.Position = UDim2.fromOffset(8, 32)
	input.Size = UDim2.fromOffset(144, 28)
	input.BackgroundColor3 = Color3.fromRGB(65, 75, 85)
	input.BorderSizePixel = 0
	input.TextColor3 = Color3.fromRGB(255, 255, 255)
	input.Font = Enum.Font.GothamMedium
	input.TextSize = 16
	input.PlaceholderText = "ステージ番号"
	input.Text = tostring(ReplicatedStorage:GetAttribute("CurrentStageNumber") or 1)
	input.ClearTextOnFocus = false
	input.ZIndex = 3
	input.Parent = panel

	local goButton = makeButton("Go", "移動", panel,
		UDim2.fromOffset(72, 28), UDim2.fromOffset(160, 32))
	local previousButton = makeButton("Previous", "前へ", panel,
		UDim2.fromOffset(108, 28), UDim2.fromOffset(8, 66))
	local nextButton = makeButton("Next", "次へ", panel,
		UDim2.fromOffset(108, 28), UDim2.fromOffset(124, 66))
	for _, button in { goButton, previousButton, nextButton } do
		button.ZIndex = 3
	end
	previewClearButton = makeButton("PreviewClear", "クリア効果確認", panel,
		UDim2.fromOffset(224, 28), UDim2.fromOffset(8, 100))
	previewClearButton.ZIndex = 3

	local status = title:Clone()
	status.Name = "Status"
	status.Position = UDim2.fromOffset(8, 132)
	status.Size = UDim2.new(1, -16, 0, 30)
	status.Text = ""
	status.TextSize = 12
	status.TextWrapped = true
	status.Parent = panel

	local jumping = false
	local function jumpToStage(stageNumber)
		if jumping or overlay.Visible then
			return
		end
		if not stageNumber then
			status.Text = "ステージ番号を入力してください。"
			return
		end
		jumping = true
		status.Text = "移動中…"
		local ok, success, message = pcall(function()
			return testStageJump:InvokeServer(stageNumber)
		end)
		jumping = false
		status.Text = if ok then message else "通信に失敗しました。再度お試しください。"
		if ok and success then
			input.Text = tostring(stageNumber)
		end
	end
	goButton.Activated:Connect(function()
		jumpToStage(tonumber(input.Text))
	end)
	input.FocusLost:Connect(function(enterPressed)
		if enterPressed then
			jumpToStage(tonumber(input.Text))
		end
	end)
	previousButton.Activated:Connect(function()
		jumpToStage((ReplicatedStorage:GetAttribute("CurrentStageNumber") or 1) - 1)
	end)
	nextButton.Activated:Connect(function()
		jumpToStage((ReplicatedStorage:GetAttribute("CurrentStageNumber") or 1) + 1)
	end)
end

local messageLabel = stageMessageGui:WaitForChild("MessageLabel")

messageLabel.Visible = false

-- 前の表示タイマーが、新しいメッセージを途中で消さないための番号。
local messageVersion = 0

local function showMessage(message, duration)
	messageVersion += 1
	local thisVersion = messageVersion

	messageLabel.Text = message
	messageLabel.Visible = true

	task.delay(duration, function()
		if messageVersion == thisVersion then
			messageLabel.Visible = false
		end
	end)
end

-- 花火は各プレイヤーの画面の前方に描き、カメラの向きによらず見せる。
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local Lighting = game:GetService("Lighting")
local fireworksFolder = nil
local fireworksVersion = 0
local savedLighting = nil
local nightTween = nil
local fireworksBloom = nil
local savedAtmosphere = nil

local function stopFireworks()
	fireworksVersion += 1
	if nightTween then
		nightTween:Cancel()
		nightTween = nil
	end
	if savedLighting then
		for property, value in pairs(savedLighting) do
			Lighting[property] = value
		end
		savedLighting = nil
	end
	if savedAtmosphere then
		local atmosphere = savedAtmosphere.Instance
		if atmosphere.Parent then
			atmosphere.Density = savedAtmosphere.Density
			atmosphere.Haze = savedAtmosphere.Haze
		end
		savedAtmosphere = nil
	end
	if fireworksBloom then
		fireworksBloom:Destroy()
		fireworksBloom = nil
	end
	if fireworksFolder then
		fireworksFolder:Destroy()
		fireworksFolder = nil
	end
end

local function showFireworks()
	stopFireworks()
	local version = fireworksVersion
	-- このクライアントだけ夜にし、終了や中断時には元の照明に戻す。
	savedLighting = {
		ClockTime = Lighting.ClockTime,
		Brightness = Lighting.Brightness,
		Ambient = Lighting.Ambient,
		OutdoorAmbient = Lighting.OutdoorAmbient,
		ExposureCompensation = Lighting.ExposureCompensation,
	}
	local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
	if atmosphere then
		savedAtmosphere = { Instance = atmosphere, Density = atmosphere.Density, Haze = atmosphere.Haze }
		atmosphere.Density = (savedAtmosphere.Density + 0.1) / 2
		atmosphere.Haze = savedAtmosphere.Haze / 2
	end
	-- 真夜中ではなく夕暮れにし、照明の暗化も従来の半分に抑える。
	Lighting.ClockTime = 18
	nightTween = TweenService:Create(Lighting, TweenInfo.new(0.7), {
		Brightness = (savedLighting.Brightness + 0.5) / 2,
		Ambient = savedLighting.Ambient:Lerp(Color3.fromRGB(20, 24, 40), 0.5),
		OutdoorAmbient = savedLighting.OutdoorAmbient:Lerp(Color3.fromRGB(30, 34, 55), 0.5),
		ExposureCompensation = (savedLighting.ExposureCompensation - 0.4) / 2,
	})
	nightTween:Play()
	fireworksBloom = Instance.new("BloomEffect")
	fireworksBloom.Name = "ClearFireworksBloom"
	fireworksBloom.Intensity = 1.2
	fireworksBloom.Size = 40
	fireworksBloom.Threshold = 0.8
	fireworksBloom.Parent = Lighting
	local folder = Instance.new("Folder")
	folder.Name = "ClearFireworks"
	folder.Parent = workspace
	fireworksFolder = folder
	Debris:AddItem(folder, 14)
	local random = Random.new()
	local colors = {
		Color3.fromRGB(255, 90, 145), Color3.fromRGB(255, 210, 60),
		Color3.fromRGB(90, 220, 255), Color3.fromRGB(160, 110, 255),
		Color3.fromRGB(100, 255, 150),
	}
	local function makeSpark(position, color, size)
		local spark = Instance.new("Part")
		spark.Shape = Enum.PartType.Ball
		spark.Size = Vector3.new(size, size, size)
		spark.Position = position
		spark.Color = color
		spark.Material = Enum.Material.Neon
		spark.Anchored = true
		spark.CanCollide = false
		spark.CanTouch = false
		spark.CanQuery = false
		spark.CastShadow = false
		spark.Parent = folder
		local first = Instance.new("Attachment")
		first.Position = Vector3.new(-size * 0.25, 0, 0)
		first.Parent = spark
		local second = Instance.new("Attachment")
		second.Position = Vector3.new(size * 0.25, 0, 0)
		second.Parent = spark
		local trail = Instance.new("Trail")
		trail.Attachment0 = first
		trail.Attachment1 = second
		trail.Color = ColorSequence.new(color)
		trail.LightEmission = 1
		trail.Lifetime = 0.3
		trail.FaceCamera = true
		trail.Transparency = NumberSequence.new(0.15, 1)
		trail.Parent = spark
		return spark
	end
	for burst = 1, 27 do
		local launchDelay = if burst <= 24 then 0.7 + (burst - 1) * 0.32 else 8.5
		task.delay(launchDelay, function()
			if version ~= fireworksVersion then return end
			local camera = workspace.CurrentCamera
			if not camera then return end
			local view = camera.CFrame
			local horizontal = if burst <= 24 then random:NextNumber(-24, 24) else (burst - 26) * 26
			local position = view:PointToWorldSpace(Vector3.new(horizontal, random:NextNumber(4, 14), -80))
			local color = colors[(burst - 1) % #colors + 1]
			local rocket = makeSpark(position - view.UpVector * 40, color, 1)
			TweenService:Create(rocket, TweenInfo.new(0.55, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Position = position,
			}):Play()
			task.delay(0.55, function()
				if version ~= fireworksVersion then return end
				rocket:Destroy()
				-- 外側と内側の二重の輪が広がり、光の粒が落ちながら消える。
				for particle = 1, 64 do
					local angle = math.pi * 2 * particle / 32
					local radius = if particle <= 32 then 50 else 28
					if burst > 24 then radius *= 1.2 end
					local direction = view.RightVector * math.cos(angle) + view.UpVector * math.sin(angle)
					local spark = makeSpark(position, if particle <= 32 then color else Color3.fromRGB(255, 240, 180), 1.8)
					local duration = random:NextNumber(1.8, 2.6)
					TweenService:Create(spark, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
						Position = position + direction * radius - Vector3.new(0, 5, 0),
						Transparency = 1,
						Size = Vector3.new(0.1, 0.1, 0.1),
					}):Play()
					Debris:AddItem(spark, duration)
				end
			end)
		end)
	end
	task.delay(12, function()
		if version == fireworksVersion then
			stopFireworks()
		end
	end)
end

local fireworksStageConnection = ReplicatedStorage:GetAttributeChangedSignal("StageRevision"):Connect(stopFireworks)
script.Destroying:Connect(function()
	fireworksStageConnection:Disconnect()
	stopFireworks()
end)

local function showClearCelebration()
	showMessage("全ステージクリア！ おめでとう！", 12)
	showFireworks()
end

if previewClearButton then
	previewClearButton.Activated:Connect(function()
		if RunService:IsStudio() and not overlay.Visible then
			showClearCelebration()
		end
	end)
end

showClearMessageEvent.OnClientEvent:Connect(function(currentStageName, allStagesCleared)
	if allStagesCleared then
		showClearCelebration()
	else
		showMessage(currentStageName .. " クリア!", 2)
	end
end)

showStageMessageEvent.OnClientEvent:Connect(function(stageName)
	showMessage(stageName, 3)
end)

-- StarterGui > StageMessageGui > LocalScript

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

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

local stageMessageGui = script.Parent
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

showClearMessageEvent.OnClientEvent:Connect(function(currentStageName)
	showMessage(currentStageName .. " クリア!", 2)
end)

showStageMessageEvent.OnClientEvent:Connect(function(stageName)
	showMessage(stageName, 3)
end)

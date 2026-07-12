-- StarterGui > StageMessageGui > LocalScript

local ReplicatedStorage = game:GetService("ReplicatedStorage")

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
-- StarterGui > ClearGui > LocalScript

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remoteEventsFolder = ReplicatedStorage:WaitForChild("RemoteEvents")
local showClearMessageEvent = remoteEventsFolder:WaitForChild("ShowClearMessage")

local clearGui = script.Parent
local clearLabel = clearGui:WaitForChild("ClearLabel")

clearLabel.Visible = false

showClearMessageEvent.OnClientEvent:Connect(function(currentStageName)
	-- stageManager::goToNextStageで呼び出される
    
    clearLabel.Text = currentStageName.." クリア!"
	clearLabel.Visible = true
    
    -- 表示
	task.wait(5)

	clearLabel.Visible = false
end)
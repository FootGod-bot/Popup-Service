local Frame = script.Parent.Parent
local Button = script.Parent
local PopupEvent = game.ReplicatedStorage:WaitForChild("PopupEvent")
local PopupEventClosed = game.ReplicatedStorage:WaitForChild("PopupEventClosed")
PopupEvent.OnClientEvent:Connect(function(message, color, txtcolor)
	Button.Activated:Connect(function()
		PopupEventClosed:FireServer(message, color, txtcolor)
		Frame.Visible = false
	end)
end)

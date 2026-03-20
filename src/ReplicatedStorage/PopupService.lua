local PopupModule = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PopupEvent = ReplicatedStorage:WaitForChild("PopupEvent")
local PopupClosed = ReplicatedStorage:WaitForChild("PopupEventClosed")

-- Wait for a specific popup to be closed
function PopupModule.FireWait(player, title, body, color, txtcolor)
	local signal = Instance.new("BindableEvent")

	local connection
	connection = PopupClosed.OnServerEvent:Connect(function(playereout, titleout, bodyout, c, t)
		if playereout == player and titleout == title and bodyout == body and c == color and t == txtcolor then
			connection:Disconnect()
			signal:Fire(playereout, titleout, bodyout, c, t)
		end
	end)

	-- Fire the popup
	PopupEvent:FireClient(player, title, body, color, txtcolor)

	-- Yield until closed
	return signal.Event:Wait() -- returns player, message, color, txtcolor
end

-- Fire a popup without waiting
function PopupModule.Fire(player, title, body, color, txtcolor)
	PopupEvent:FireClient(player, title, body, color, txtcolor)
end
function PopupModule.FireAll(title, body, color, txtcolor)
	PopupEvent:FireAllClients(title, body, color, txtcolor)
end
return PopupModule

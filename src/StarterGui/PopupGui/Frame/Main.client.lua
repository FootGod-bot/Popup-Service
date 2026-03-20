local PopupEvent = game.ReplicatedStorage:WaitForChild("PopupEvent")

local Frame = script.Parent
local Title = Frame.Title
local Body = Frame.Body

local Colors = {
	Red = Color3.fromRGB(255, 0, 0),
	Green = Color3.fromRGB(0, 255, 0),
	Blue = Color3.fromRGB(0, 0, 255),
	Black = Color3.fromRGB(0, 0, 0),
	White = Color3.fromRGB(255, 255, 255),
}

local function ResolveColor(input, default)
	if typeof(input) == "Color3" then
		return input
	elseif typeof(input) == "string" and Colors[input] then
		return Colors[input]
	else
		return default
	end
end

PopupEvent.OnClientEvent:Connect(function(title, body, backcolor, txtcolor)
	local bgColor = ResolveColor(backcolor, Colors.Black)
	local textColor = ResolveColor(txtcolor, Colors.White)

	Body.BackgroundColor3 = bgColor
	Body.TextColor3 = textColor
	Title.TextColor3 = ResolveColor("Black", Colors.Black)
	Body.Text = body
	Title.text = title

	Frame.Visible = true
end)

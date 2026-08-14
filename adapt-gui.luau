local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "scriptgui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

local holderFrame = Instance.new("Frame")
holderFrame.Name = "HolderFrame"
holderFrame.Size = UDim2.new(0, 350, 0, 200)
holderFrame.Position = UDim2.new(0.5, -175, 0.5, -100)
holderFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
holderFrame.BorderSizePixel = 0
holderFrame.Parent = screenGui

Instance.new("UICorner", holderFrame).CornerRadius = UDim.new(0, 12)

local indicator = Instance.new("Frame")
indicator.Name = "indicator"
indicator.Size = UDim2.new(0, 10, 0, 10)
indicator.Position = UDim2.new(1, -25, 1, -25)
indicator.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
indicator.BorderSizePixel = 0
indicator.Parent = holderFrame

Instance.new("UICorner", indicator).CornerRadius = UDim.new(0, 8)

local onBtn = Instance.new("TextButton")
onBtn.Name = "ON"
onBtn.Size = UDim2.new(0, 100, 0, 50)
onBtn.Position = UDim2.new(0, 60, 0, 100)
onBtn.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
onBtn.Text = "ON"
onBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
onBtn.Font = Enum.Font.FredokaOne
onBtn.TextSize = 24
onBtn.BorderSizePixel = 0
onBtn.AutoButtonColor = true
onBtn.Parent = holderFrame

Instance.new("UICorner", onBtn).CornerRadius = UDim.new(0, 8)

local onStroke = Instance.new("UIStroke", onBtn)
onStroke.Color = Color3.fromRGB(255, 255, 255)
onStroke.Transparency = 0.7
onStroke.Thickness = 0.5
onStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local offBtn = Instance.new("TextButton")
offBtn.Name = "OFF"
offBtn.Size = UDim2.new(0, 100, 0, 50)
offBtn.Position = UDim2.new(0, 190, 0, 100)
offBtn.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
offBtn.Text = "OFF"
offBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
offBtn.Font = Enum.Font.FredokaOne
offBtn.TextSize = 24
offBtn.BorderSizePixel = 0
offBtn.AutoButtonColor = true
offBtn.Parent = holderFrame

Instance.new("UICorner", offBtn).CornerRadius = UDim.new(0, 8)

local offStroke = Instance.new("UIStroke", offBtn)
offStroke.Color = Color3.fromRGB(255, 255, 255)
offStroke.Transparency = 0.7
offStroke.Thickness = 0.5
offStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local adaptLabel = Instance.new("TextLabel")
adaptLabel.Name = "ADAPT"
adaptLabel.Size = UDim2.new(1, 0, 0, 50)
adaptLabel.Position = UDim2.new(0, 0, 0, 5)
adaptLabel.BackgroundTransparency = 1
adaptLabel.Text = "ADAPT"
adaptLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
adaptLabel.Font = Enum.Font.DenkOne
adaptLabel.TextSize = 38
adaptLabel.TextXAlignment = Enum.TextXAlignment.Center
adaptLabel.BorderSizePixel = 0
adaptLabel.Parent = holderFrame

local adaptStroke = Instance.new("UIStroke", adaptLabel)
adaptStroke.Color = Color3.fromRGB(71, 71, 71)
adaptStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
adaptStroke.Thickness = 2.5
adaptStroke.Transparency = 0.3

local tradeLabel = Instance.new("TextLabel")
tradeLabel.Name = "TRADESCAM"
tradeLabel.Size = UDim2.new(1, 0, 0, 25)
tradeLabel.Position = UDim2.new(0, 0, 0, 155)
tradeLabel.BackgroundTransparency = 1
tradeLabel.Text = "TRADESCAM"
tradeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
tradeLabel.Font = Enum.Font.DenkOne
tradeLabel.TextSize = 19
tradeLabel.TextXAlignment = Enum.TextXAlignment.Center
tradeLabel.BorderSizePixel = 0
tradeLabel.Parent = holderFrame

local tradeStroke = Instance.new("UIStroke", tradeLabel)
tradeStroke.Color = Color3.fromRGB(71, 71, 71)
tradeStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
tradeStroke.Thickness = 2.5
tradeStroke.Transparency = 0.3

local isOn = false
local debounce = false

onBtn.MouseButton1Click:Connect(function()
	if debounce or isOn then return end
	debounce = true
	task.wait(1)
	indicator.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
	isOn = true
	debounce = false
end)

offBtn.MouseButton1Click:Connect(function()
	if not isOn then return end
	indicator.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
	isOn = false
end)

local dragging, dragStart, startPos

holderFrame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = holderFrame.Position
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		holderFrame.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)
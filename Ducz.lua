--// Banana Hub - Banana Cat Edition
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

-- CONFIG
local BANANA_YELLOW = Color3.fromRGB(255, 210, 60)
local DARK = Color3.fromRGB(25,25,25)
local CAT_IMAGE = "rbxassetid://1234567890" -- <<< ĐỔI ID MÈO CHUỐI Ở ĐÂY

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "BananaCatHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- MAIN
local main = Instance.new("Frame", gui)
main.Size = UDim2.fromOffset(520, 320)
main.Position = UDim2.fromScale(0.5, 0.5)
main.AnchorPoint = Vector2.new(0.5,0.5)
main.BackgroundColor3 = DARK
main.BorderSizePixel = 0
main.Visible = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0,14)

-- TOP BAR
local top = Instance.new("Frame", main)
top.Size = UDim2.new(1,0,0,46)
top.BackgroundColor3 = BANANA_YELLOW
top.BorderSizePixel = 0
Instance.new("UICorner", top).CornerRadius = UDim.new(0,14)

-- FIX corner
local fix = Instance.new("Frame", top)
fix.Size = UDim2.new(1,0,0,14)
fix.Position = UDim2.new(0,0,1,-14)
fix.BackgroundColor3 = BANANA_YELLOW
fix.BorderSizePixel = 0

-- BANANA CAT LOGO (MENU)
local logo = Instance.new("ImageLabel", top)
logo.Image = CAT_IMAGE
logo.Size = UDim2.fromOffset(32,32)
logo.Position = UDim2.fromOffset(10,7)
logo.BackgroundTransparency = 1

-- TITLE
local title = Instance.new("TextLabel", top)
title.Text = "Banana Hub"
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.TextColor3 = Color3.fromRGB(30,30,30)
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(52,0)
title.Size = UDim2.new(1,-100,1,0)
title.TextXAlignment = Left

-- CLOSE BUTTON (BANANA CAT)
local close = Instance.new("ImageButton", top)
close.Image = CAT_IMAGE
close.Size = UDim2.fromOffset(30,30)
close.Position = UDim2.new(1,-40,0,8)
close.BackgroundTransparency = 1

close.MouseButton1Click:Connect(function()
	main.Visible = false
end)

-- DRAG
local dragging, dragStart, startPos
top.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = i.Position
		startPos = main.Position
	end
end)

UIS.InputChanged:Connect(function(i)
	if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = i.Position - dragStart
		main.Position = startPos + UDim2.fromOffset(delta.X, delta.Y)
	end
end)

UIS.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

-- TOGGLE ICON (MÈO CHUỐI NỔI NGOÀI)
local toggle = Instance.new("ImageButton", gui)
toggle.Image = CAT_IMAGE
toggle.Size = UDim2.fromOffset(48,48)
toggle.Position = UDim2.new(0,20,0.5,-24)
toggle.BackgroundColor3 = BANANA_YELLOW
toggle.BorderSizePixel = 0
Instance.new("UICorner", toggle).CornerRadius = UDim.new(1,0)

toggle.MouseButton1Click:Connect(function()
	main.Visible = not main.Visible
end)

-- SAMPLE TOGGLE BUTTON
local btn = Instance.new("TextButton", main)
btn.Size = UDim2.fromOffset(200,42)
btn.Position = UDim2.fromOffset(20,70)
btn.Text = "Auto Farm : OFF"
btn.Font = Enum.Font.GothamBold
btn.TextSize = 14
btn.TextColor3 = Color3.fromRGB(30,30,30)
btn.BackgroundColor3 = BANANA_YELLOW
btn.BorderSizePixel = 0
Instance.new("UICorner", btn).CornerRadius = UDim.new(0,10)

local on = false
btn.MouseButton1Click:Connect(function()
	on = not on
	btn.Text = on and "Auto Farm : ON" or "Auto Farm : OFF"
end)

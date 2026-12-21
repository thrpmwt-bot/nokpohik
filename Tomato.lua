
-- TOMATO HUB V2 🍅
-- สำหรับเกม Roblox ที่คุณเป็นเจ้าของ

local Players = game:GetService("Players")
local Player = Players.LocalPlayer

local SpeedValues = {500, 1000, 2000, 4000}
local Enabled = false
local SpeedLevel = 4

local function ApplySpeed()
    local Character = Player.Character
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid.WalkSpeed = Enabled and SpeedValues[SpeedLevel] or 16
    end
end

Player.CharacterAdded:Connect(function()
    task.wait(1)
    ApplySpeed()
end)

local GUI = Instance.new("ScreenGui")
GUI.Name = "TomatoHub"
GUI.ResetOnSpawn = false

local Frame = Instance.new("Frame")
Frame.Size = UDim2.fromOffset(260, 260)
Frame.Position = UDim2.new(0.5, -130, 0.5, -130)
Frame.BackgroundColor3 = Color3.fromRGB(190, 35, 35)
Frame.Parent = GUI

Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 14)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundTransparency = 1
Title.Text = "🍅 TOMATO HUB"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 22
Title.Parent = Frame

local function Button(Text, Y, Callback)
    local B = Instance.new("TextButton")
    B.Size = UDim2.new(0.85, 0, 0, 36)
    B.Position = UDim2.new(0.075, 0, 0, Y)
    B.BackgroundColor3 = Color3.fromRGB(45, 125, 55)
    B.TextColor3 = Color3.new(1, 1, 1)
    B.TextSize = 15
    B.Text = Text
    B.Parent = Frame
    Instance.new("UICorner", B).CornerRadius = UDim.new(0, 8)
    B.MouseButton1Click:Connect(Callback)
end

Button("Speed ON / OFF", 55, function()
    Enabled = not Enabled
    ApplySpeed()
end)

for I, Value in ipairs(SpeedValues) do
    Button("LEVEL " .. I .. " : " .. Value, 55 + I * 42, function()
        SpeedLevel = I
        ApplySpeed()
    end)
end

GUI.Parent = Player:WaitForChild("PlayerGui")

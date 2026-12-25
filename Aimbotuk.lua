local Players = game:GetService("Players")
local player = Players.LocalPlayer

local noclip = false

local gui = Instance.new("ScreenGui")
gui.Name = "NoclipGui"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 140, 0, 55)
button.Position = UDim2.new(1, -155, 0.55, 0)
button.BackgroundColor3 = Color3.fromRGB(220, 35, 35)
button.TextColor3 = Color3.new(1, 1, 1)
button.Text = "NOCLIP: OFF"
button.TextScaled = true
button.Parent = gui

local function apply()
    local character = player.Character
    if not character then return end

    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = not noclip
        end
    end
end

button.Activated:Connect(function()
    noclip = not noclip
    button.Text = noclip and "NOCLIP: ON" or "NOCLIP: OFF"
    button.BackgroundColor3 = noclip
        and Color3.fromRGB(30, 170, 60)
        or Color3.fromRGB(220, 35, 35)
    apply()
end)

player.CharacterAdded:Connect(function()
    task.wait(1)
    apply()
end)

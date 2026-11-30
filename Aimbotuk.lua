--[[
    BF | DARKANGEL V39 (Chams + Fly + Snappy Aim)
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Config = {
    AimEnabled = false,
    FOV = 300,
    WallCheck = false, -- Отключено для резкого аима
    TargetPart = "HumanoidRootPart", 
    TeamCheck = false, 
    FlyEnabled = false,
    FlySpeed = 2,
    Noclip = false,
    ChamsEnabled = false
}

-- ============================================================
--  ЗАСТАВКА (SPLASH SCREEN)
-- ============================================================
local splash = Instance.new("ScreenGui")
splash.Name = "Splash"
splash.ResetOnSpawn = false
splash.IgnoreGuiInset = true
splash.Parent = game.CoreGui

local bg = Instance.new("Frame")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
bg.BorderSizePixel = 0
bg.Parent = splash

local splashText = Instance.new("TextLabel")
splashText.Size = UDim2.new(1, 0, 1, 0)
splashText.BackgroundTransparency = 1
splashText.Text = "СОБСТВЕННАЯ РАЗРАБОТКА ДАРКАНГЕЛА"
splashText.TextColor3 = Color3.fromRGB(255, 0, 0)
splashText.Font = Enum.Font.GothamBlack
splashText.TextSize = 24
splashText.Parent = splash

task.spawn(function()
    task.wait(2)
    TweenService:Create(bg, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
    TweenService:Create(splashText, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
    task.wait(0.6)
    splash:Destroy()
end)

-- ============================================================
--  ОСНОВНОЕ МЕНЮ
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "DarkAngel_Hub"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 300, 0, 360)
main.Position = UDim2.new(0.5, -150, 0.5, -180)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(255, 0, 0)
stroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -80, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
title.Text = "  DARKANGEL V39"
title.TextColor3 = Color3.fromRGB(255, 0, 0)
title.Font = Enum.Font.GothamBlack
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 25, 0, 25)
minBtn.Position = UDim2.new(1, -60, 0, 5)
minBtn.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
minBtn.Text = "-"
minBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
minBtn.Font = Enum.Font.GothamBold
minBtn.Parent = main
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 4)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 25, 0, 25)
closeBtn.Position = UDim2.new(1, -30, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = main
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 4)
closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

local floatBtn = Instance.new("TextButton")
floatBtn.Size = UDim2.new(0, 50, 0, 50)
floatBtn.Position = UDim2.new(0, 20, 0.5, -25)
floatBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
floatBtn.Text = "DA"
floatBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
floatBtn.Font = Enum.Font.GothamBlack
floatBtn.Visible = false
floatBtn.Parent = gui
Instance.new("UICorner", floatBtn).CornerRadius = UDim.new(1, 0)

minBtn.MouseButton1Click:Connect(function() main.Visible = false; floatBtn.Visible = true end)
floatBtn.MouseButton1Click:Connect(function() main.Visible = true; floatBtn.Visible = false end)

local function createToggle(text, default, yPos, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 35)
    frame.Position = UDim2.new(0, 10, 0, yPos)
    frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    frame.Parent = main
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -60, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = frame

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 50, 0, 22)
    btn.Position = UDim2.new(1, -55, 0.5, -11)
    btn.BackgroundColor3 = default and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(45, 45, 50)
    btn.Text = default and "ON" or "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local state = default
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.BackgroundColor3 = state and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(45, 45, 50)
        btn.Text = state and "ON" or "OFF"
        callback(state)
    end)
end

createToggle("Aimbot (ВКЛ/ВЫКЛ)", Config.AimEnabled, 45, function(v) Config.AimEnabled = v end)
createToggle("Chams (Красные враги)", Config.ChamsEnabled, 85, function(v) Config.ChamsEnabled = v end)
createToggle("Fly (Полет)", Config.FlyEnabled, 125, function(v) Config.FlyEnabled = v end)
createToggle("Noclip (Сквозь стены)", Config.Noclip, 165, function(v) Config.Noclip = v end)
createToggle("TeamCheck", Config.TeamCheck, 205, function(v) Config.TeamCheck = v end)

-- ============================================================
--  ЛОГИКА
-- ============================================================

-- Логика Чамсов (Подсветка)
task.spawn(function()
    while task.wait(0.5) do
        if Config.ChamsEnabled then
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character then
                    if Config.TeamCheck and player.Team == LocalPlayer.Team then continue end
                    
                    for _, part in ipairs(player.Character:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.Material = Enum.Material.Neon
                            part.Color = Color3.fromRGB(255, 0, 0)
                        end
                    end
                end
            end
        end
    end
end)

-- Аимбот
local function getTarget()
    local closest = nil
    local minDist = Config.FOV

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local hum = player.Character:FindFirstChildOfClass("Humanoid")
            local part = player.Character:FindFirstChild(Config.TargetPart) 
            
            if hum and hum.Health > 0 and part then
                if Config.TeamCheck and player.Team == LocalPlayer.Team then continue end
                
                local screenPos, onScreen = Camera:WorldToViewportPoint(part.Position)
                if onScreen then
                    local dist = (Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)).Magnitude
                    if dist < minDist then
                        minDist = dist
                        closest = part
                    end
                end
            end
        end
    end
    return closest
end

-- Основной цикл (Аим, Флай, Ноклип)
RunService.RenderStepped:Connect(function()
    -- Резкий Аимбот
    if Config.AimEnabled then
        local target = getTarget()
        if target then
            -- Мгновенное наведение (без плавности)
            Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, target.Position)
        end
    end

    -- Полет (Fly) и Ноклип
    if LocalPlayer.Character then
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            if Config.FlyEnabled then
                local moveDir = Vector3.new()
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir += Camera.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir -= Camera.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir -= Camera.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir += Camera.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir += Vector3.new(0, 1, 0) end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir -= Vector3.new(0, 1, 0) end

                -- Перемещение через CFrame (без физики)
                hrp.CFrame = hrp.CFrame + (moveDir.Unit * Config.FlySpeed)
            end

            if Config.Noclip then
                for _, v in ipairs(LocalPlayer.Character:GetDescendants()) do
                    if v:IsA("BasePart") and v.CanCollide then
                        v.CanCollide = false
                    end
                end
            end
        end
    end
end)

--[[
    BF | GOJO SATORU ULTIMATE V52 (Target Lock)
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Config = {
    AimEnabled = false,
    TargetPart = "UpperTorso",
    TeamCheck = false, 
    FlyEnabled = false,
    FlySpeed = 2,
    Noclip = false,
    EspEnabled = false,
    WallCheck = true,
    SpeedEnabled = false,
    SpeedValue = 50,
    MaxDistance = 700,
    FpsBoost = false
}

local LockedTarget = nil -- Переменная для хранения текущей цели

-- ============================================================
--  ЗАСТАВКА
-- ============================================================
local splash = Instance.new("ScreenGui")
splash.Name = "GojoSplash"
splash.ResetOnSpawn = false
splash.IgnoreGuiInset = true
splash.Parent = game.CoreGui

local bg = Instance.new("Frame")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.fromRGB(10, 0, 20)
bg.BorderSizePixel = 0
bg.Parent = splash

local circle = Instance.new("Frame")
circle.Size = UDim2.new(0, 0, 0, 0)
circle.Position = UDim2.new(0.5, 0, 0.5, 0)
circle.BackgroundColor3 = Color3.fromRGB(120, 0, 255)
circle.BorderSizePixel = 0
circle.Parent = splash
Instance.new("UICorner", circle).CornerRadius = UDim.new(1, 0)

local splashText = Instance.new("TextLabel")
splashText.Size = UDim2.new(1, 0, 0, 50)
splashText.Position = UDim2.new(0, 0, 0.5, 60)
splashText.BackgroundTransparency = 1
splashText.Text = "БЕСКОНЕЧНОСТЬ"
splashText.TextColor3 = Color3.fromRGB(255, 255, 255)
splashText.Font = Enum.Font.GothamBlack
splashText.TextSize = 36
splashText.TextTransparency = 1
splashText.Parent = splash

task.spawn(function()
    TweenService:Create(circle, TweenInfo.new(1, Enum.EasingStyle.Quint), {Size = UDim2.new(0, 800, 0, 800), Position = UDim2.new(0.5, -400, 0.5, -400)}):Play()
    task.wait(0.5)
    TweenService:Create(splashText, TweenInfo.new(0.5), {TextTransparency = 0}):Play()
    task.wait(2)
    TweenService:Create(bg, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
    TweenService:Create(circle, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
    TweenService:Create(splashText, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
    task.wait(0.6)
    splash:Destroy()
end)

-- ============================================================
--  ОСНОВНОЕ МЕНЮ
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "GojoHub"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 320, 0, 520)
main.Position = UDim2.new(0.5, -160, 0.5, -260)
main.BackgroundColor3 = Color3.fromRGB(15, 10, 25)
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(180, 50, 255)
stroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -80, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(20, 10, 35)
title.Text = "  GOJO V52"
title.TextColor3 = Color3.fromRGB(200, 100, 255)
title.Font = Enum.Font.GothamBlack
title.TextSize = 16
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 25, 0, 25)
minBtn.Position = UDim2.new(1, -60, 0, 10)
minBtn.BackgroundColor3 = Color3.fromRGB(80, 40, 120)
minBtn.Text = "-"
minBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minBtn.Font = Enum.Font.GothamBold
minBtn.Parent = main
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 4)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 25, 0, 25)
closeBtn.Position = UDim2.new(1, -30, 0, 10)
closeBtn.BackgroundColor3 = Color3.fromRGB(150, 20, 60)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = main
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 4)
closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

local floatBtn = Instance.new("TextButton")
floatBtn.Size = UDim2.new(0, 60, 0, 60)
floatBtn.Position = UDim2.new(0, 20, 0.5, -30)
floatBtn.BackgroundColor3 = Color3.fromRGB(120, 0, 255)
floatBtn.Text = "∞"
floatBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
floatBtn.TextSize = 30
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
    frame.BackgroundColor3 = Color3.fromRGB(25, 15, 40)
    frame.Parent = main
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -60, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(220, 200, 255)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = frame

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 50, 0, 22)
    btn.Position = UDim2.new(1, -55, 0.5, -11)
    btn.BackgroundColor3 = default and Color3.fromRGB(120, 0, 255) or Color3.fromRGB(45, 30, 60)
    btn.Text = default and "ON" or "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local state = default
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.BackgroundColor3 = state and Color3.fromRGB(120, 0, 255) or Color3.fromRGB(45, 30, 60)
        btn.Text = state and "ON" or "OFF"
        callback(state)
    end)
end

local function createSelector(text, yPos)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 35)
    frame.Position = UDim2.new(0, 10, 0, yPos)
    frame.BackgroundColor3 = Color3.fromRGB(25, 15, 40)
    frame.Parent = main
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0, 100, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(220, 200, 255)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = frame

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 120, 0, 22)
    btn.Position = UDim2.new(1, -130, 0.5, -11)
    btn.BackgroundColor3 = Color3.fromRGB(45, 30, 60)
    btn.Text = "Body (Тело)"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local modes = {"Head (Голова)", "Body (Тело)", "Legs (Ноги)"}
    local currentMode = 2

    btn.MouseButton1Click:Connect(function()
        currentMode = currentMode % 3 + 1
        btn.Text = modes[currentMode]
        if currentMode == 1 then Config.TargetPart = "Head"
        elseif currentMode == 2 then Config.TargetPart = "UpperTorso"
        else Config.TargetPart = "LowerTorso" end
    end)
end

createToggle("Aimbot (Target Lock)", Config.AimEnabled, 55, function(v) 
    Config.AimEnabled = v 
    if not v then LockedTarget = nil end -- Сбрасываем цель при выключении
end)
createSelector("Target Part", 95)
createToggle("WallCheck (Стены)", Config.WallCheck, 135, function(v) Config.WallCheck = v end)
createToggle("ESP (Боксы)", Config.EspEnabled, 175, function(v) Config.EspEnabled = v end)
createToggle("FPS Boost", Config.FpsBoost, 215, function(v) 
    Config.FpsBoost = v
    if v then
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
        Lighting.Brightness = 0
    else
        Lighting.GlobalShadows = true
        Lighting.Brightness = 1
    end
end)
createToggle("Fly", Config.FlyEnabled, 255, function(v) Config.FlyEnabled = v end)
createToggle("Noclip", Config.Noclip, 295, function(v) Config.Noclip = v end)
createToggle("Speed Hack", Config.SpeedEnabled, 335, function(v) Config.SpeedEnabled = v end)
createToggle("TeamCheck", Config.TeamCheck, 375, function(v) Config.TeamCheck = v end)

-- ============================================================
--  ЛОГИКА
-- ============================================================

local espFolder = Instance.new("Folder")
espFolder.Name = "ESP_Folder"
espFolder.Parent = game.CoreGui

local function createESP(player)
    local char = player.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") or espFolder:FindFirstChild(player.Name) then return end
    
    local box = Instance.new("BoxHandleAdornment")
    box.Name = player.Name .. "_Box"
    box.Adornee = char.HumanoidRootPart
    box.Size = Vector3.new(4, 6, 4)
    box.AlwaysOnTop = true
    box.ZIndex = 5
    box.Transparency = 0.5
    box.Color3 = Color3.fromRGB(255, 0, 0)
    box.Parent = espFolder
end

local function clearESP()
    espFolder:ClearAllChildren()
end

local function getTarget()
    local closest = nil
    local minDist = Config.MaxDistance

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local hum = player.Character:FindFirstChildOfClass("Humanoid")
            local part = player.Character:FindFirstChild(Config.TargetPart) 
            
            if not part then
                part = player.Character:FindFirstChild("HumanoidRootPart")
            end
            
            if hum and hum.Health > 0 and part then
                if Config.TeamCheck and player.Team == LocalPlayer.Team then continue end
                
                local dist = (Camera.CFrame.Position - part.Position).Magnitude
                
                if dist <= minDist then
                    local isVisible = true
                    if Config.WallCheck then
                        local rayOrigin = Camera.CFrame.Position
                        local rayDirection = (part.Position - rayOrigin)
                        local rayParams = RaycastParams.new()
                        rayParams.FilterDescendantsInstances = {LocalPlayer.Character, Camera}
                        rayParams.FilterType = Enum.RaycastFilterType.Exclude
                        
                        local rayResult = workspace:Raycast(rayOrigin, rayDirection, rayParams)
                        if rayResult and not rayResult.Instance:IsDescendantOf(player.Character) then
                            isVisible = false
                        end
                    end

                    if isVisible then
                        minDist = dist
                        closest = part
                    end
                end
            end
        end
    end
    return closest
end

RunService.RenderStepped:Connect(function()
    -- ESP
    if Config.EspEnabled then
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                if not espFolder:FindFirstChild(player.Name) then
                    createESP(player)
                end
            end
        end
    else
        if #espFolder:GetChildren() > 0 then clearESP() end
    end

    -- Аимбот с фиксацией цели
    if Config.AimEnabled then
        -- Проверяем, жива ли текущая цель. Если нет - ищем новую.
        if not LockedTarget or not LockedTarget.Parent or not LockedTarget.Parent:FindFirstChildOfClass("Humanoid") or LockedTarget.Parent:FindFirstChildOfClass("Humanoid").Health <= 0 then
            LockedTarget = getTarget()
        end
        
        -- Наводимся на зафиксированную цель
        if LockedTarget then
            Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, LockedTarget.Position)
        end
    else
        LockedTarget = nil
    end

    -- Fly, Speed, Noclip
    if LocalPlayer.Character then
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        
        if hrp and hum then
            if Config.FlyEnabled then
                local moveDir = Vector3.new()
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir += Camera.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir -= Camera.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir -= Camera.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir += Camera.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir += Vector3.new(0, 1, 0) end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir -= Vector3.new(0, 1, 0) end

                if moveDir.Magnitude > 0 then
                    hrp.Velocity = moveDir.Unit * (Config.FlySpeed * 20)
                else
                    hrp.Velocity = Vector3.new(0, 0, 0)
                end
            end

            if Config.SpeedEnabled then
                hum.WalkSpeed = Config.SpeedValue
            else
                hum.WalkSpeed = 16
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

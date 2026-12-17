--[[
    BLOX FRUITS | AIMBOT V61 (Crosshair Priority)
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Config = {
    AimEnabled = false,
    WallCheck = true,
    TargetPart = "Head",
    FOV = 250,        -- Радиус поиска от центра экрана (в пикселях)
    MaxDistance = 1000 -- Максимальная дистанция в 3D
}

local LockedTarget = nil

-- ============================================================
--  МЕНЮ
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "BF_Aimbot_V61"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 300, 0, 260)
main.Position = UDim2.new(0.5, -150, 0.5, -130)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(255, 0, 0)
stroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
title.Text = "  BF AIMBOT V61"
title.TextColor3 = Color3.fromRGB(255, 50, 50)
title.Font = Enum.Font.GothamBlack
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 25, 0, 25)
closeBtn.Position = UDim2.new(1, -30, 0, 7.5)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = main
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 4)
closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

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
    btn.BackgroundColor3 = default and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(45, 45, 50)
    btn.Text = default and "ON" or "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local state = default
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.BackgroundColor3 = state and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(45, 45, 50)
        btn.Text = state and "ON" or "OFF"
        callback(state)
    end)
end

local function createSelector(text, yPos)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 35)
    frame.Position = UDim2.new(0, 10, 0, yPos)
    frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    frame.Parent = main
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0, 100, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = frame

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 100, 0, 22)
    btn.Position = UDim2.new(1, -110, 0.5, -11)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
    btn.Text = "Head"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local modes = {"Head", "UpperTorso", "LowerTorso"}
    local currentMode = 1
    btn.MouseButton1Click:Connect(function()
        currentMode = currentMode % 3 + 1
        btn.Text = modes[currentMode]
        Config.TargetPart = modes[currentMode]
    end)
end

createToggle("Aimbot (ВКЛ/ВЫКЛ)", Config.AimEnabled, 45, function(v)
    Config.AimEnabled = v
    if not v then LockedTarget = nil end
end)
createSelector("Target Part", 85)
createToggle("WallCheck (Стены)", Config.WallCheck, 125, function(v) Config.WallCheck = v end)

-- ============================================================
--  ЛОГИКА (ПРИОРИТЕТ ПО ЦЕНТРУ ЭКРАНА)
-- ============================================================

local function isVisible(targetPart)
    local rayOrigin = Camera.CFrame.Position
    local rayDirection = (targetPart.Position - rayOrigin)
    local rayParams = RaycastParams.new()
    rayParams.FilterDescendantsInstances = {LocalPlayer.Character, Camera}
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    local rayResult = workspace:Raycast(rayOrigin, rayDirection, rayParams)
    if rayResult then
        if rayResult.Instance:IsDescendantOf(targetPart.Parent) then
            return true
        else
            return false
        end
    end
    return true
end

-- Возвращает цель и её расстояние до центра экрана
local function getTarget()
    local closest = nil
    local bestScore = Config.FOV -- Чем меньше расстояние до центра, тем лучше

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local hum = player.Character:FindFirstChildOfClass("Humanoid")
            local part = player.Character:FindFirstChild(Config.TargetPart)
            if not part then part = player.Character:FindFirstChild("HumanoidRootPart") end

            if hum and hum.Health > 0 and part then
                local dist3D = (Camera.CFrame.Position - part.Position).Magnitude
                if dist3D <= Config.MaxDistance then
                    if not Config.WallCheck or isVisible(part) then
                        -- Проекция на экран
                        local screenPos, onScreen = Camera:WorldToViewportPoint(part.Position)
                        if onScreen then
                            local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
                            local screenDist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude

                            if screenDist < bestScore then
                                bestScore = screenDist
                                closest = part
                            end
                        end
                    end
                end
            end
        end
    end
    return closest
end

RunService.RenderStepped:Connect(function()
    if not Config.AimEnabled then return end

    -- Проверяем текущую цель
    if LockedTarget then
        local hum = LockedTarget.Parent and LockedTarget.Parent:FindFirstChildOfClass("Humanoid")
        local stillValid = hum and hum.Health > 0

        if stillValid and Config.WallCheck then
            if not isVisible(LockedTarget) then stillValid = false end
        end

        -- Если цель всё ещё жива, но появилась другая ближе к прицелу — переключаемся
        if stillValid then
            local screenPos, onScreen = Camera:WorldToViewportPoint(LockedTarget.Position)
            if not onScreen then
                stillValid = false -- Цель за спиной
            else
                local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
                local currentScreenDist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude

                -- Ищем новую цель и сравниваем
                local newTarget = getTarget()
                if newTarget and newTarget ~= LockedTarget then
                    local newScreenPos = Camera:WorldToViewportPoint(newTarget.Position)
                    local newScreenDist = (Vector2.new(newScreenPos.X, newScreenPos.Y) - screenCenter).Magnitude
                    if newScreenDist < currentScreenDist - 30 then -- Переключаем, если новая ближе на 30+ пикселей
                        LockedTarget = newTarget
                    end
                end
            end
        end

        if not stillValid then LockedTarget = nil end
    end

    -- Если цели нет — ищем
    if not LockedTarget then
        LockedTarget = getTarget()
    end

    -- Наводимся
    if LockedTarget then
        Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, LockedTarget.Position)
    end
end)

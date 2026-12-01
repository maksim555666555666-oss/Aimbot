--[[
    Blox Fruits | AUTO COMBO V59 (All in One)
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Config = {
    AutoCombo = false,
    IsKiting = false,
    LastComboTime = 0,
    CooldownTime = 6, 
    ChaseDistance = 150 
}

-- ============================================================
--  МЕНЮ (1 Кнопка)
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "AutoComboV59"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 320, 0, 180)
main.Position = UDim2.new(0.5, -160, 0.5, -90)
main.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(180, 50, 255)
stroke.Thickness = 2

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -80, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(20, 10, 35)
title.Text = "  AUTO COMBO V59"
title.TextColor3 = Color3.fromRGB(200, 100, 255)
title.Font = Enum.Font.GothamBlack
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 25, 0, 25)
closeBtn.Position = UDim2.new(1, -30, 0, 10)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = main
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 4)
closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

-- Статус
local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1, -20, 0, 30)
statusLbl.Position = UDim2.new(0, 10, 0, 50)
statusLbl.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
statusLbl.Text = "Статус: Ожидание"
statusLbl.TextColor3 = Color3.fromRGB(200, 200, 200)
statusLbl.Font = Enum.Font.GothamBold
statusLbl.Parent = main
Instance.new("UICorner", statusLbl).CornerRadius = UDim.new(0, 6)

-- Функция тумблера
local function createToggle(text, default, yPos, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 45)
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
    btn.Size = UDim2.new(0, 70, 0, 25)
    btn.Position = UDim2.new(1, -75, 0.5, -12.5)
    btn.BackgroundColor3 = default and Color3.fromRGB(180, 50, 255) or Color3.fromRGB(45, 45, 50)
    btn.Text = default and "ON" or "OFF"
    btn.TextColor3 = default and Color3.fromRGB(0,0,0) or Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local state = default
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.BackgroundColor3 = state and Color3.fromRGB(180, 50, 255) or Color3.fromRGB(45, 45, 50)
        btn.Text = state and "ON" or "OFF"
        btn.TextColor3 = state and Color3.fromRGB(0,0,0) or Color3.fromRGB(255, 255, 255)
        callback(state)
    end)
end

createToggle("Auto Combo (Всё в 1)", Config.AutoCombo, 90, function(v) Config.AutoCombo = v end)

-- ============================================================
--  ЛОГИКА
-- ============================================================

local function pressKey(key)
    VirtualUser:CaptureController()
    VirtualUser:ClickButton1(Vector2.new())
    keypress(key)
    task.wait(0.15)
    keyrelease(key)
end

local function equipSlot(slot)
    pressKey(slot)
    task.wait(0.3)
end

local function getTarget()
    local closest = nil
    local minDist = Config.ChaseDistance

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local hum = player.Character:FindFirstChildOfClass("Humanoid")
            local hrp = player.Character:FindFirstChild("HumanoidRootPart")
            
            if hum and hum.Health > 0 and hrp then
                local dist = (LocalPlayer.Character.HumanoidRootPart.Position - hrp.Position).Magnitude
                if dist < minDist then
                    minDist = dist
                    closest = player
                end
            end
        end
    end
    return closest
end

RunService.RenderStepped:Connect(function()
    if not Config.AutoCombo then 
        statusLbl.Text = "Статус: Ожидание"
        statusLbl.TextColor3 = Color3.fromRGB(200, 200, 200)
        return 
    end
    if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
    
    local myHrp = LocalPlayer.Character.HumanoidRootPart
    local target = getTarget()
    
    -- Логика КД
    if tick() - Config.LastComboTime > Config.CooldownTime then
        Config.IsKiting = false
        statusLbl.Text = "Статус: Атака (Поиск цели)"
        statusLbl.TextColor3 = Color3.fromRGB(0, 255, 0)
    else
        Config.IsKiting = true
        statusLbl.Text = "Статус: Убегание (КД)"
        statusLbl.TextColor3 = Color3.fromRGB(255, 150, 0)
    end
    
    if target and target.Character then
        local targetHrp = target.Character:FindFirstChild("HumanoidRootPart")
        local targetHum = target.Character:FindFirstChildOfClass("Humanoid")
        
        if targetHrp and targetHum then
            local dist = (myHrp.Position - targetHrp.Position).Magnitude
            
            -- РЕЖИМ УБЕГАНИЯ (Летим вверх и от цели)
            if Config.IsKiting then
                local direction = (myHrp.Position - targetHrp.Position).Unit
                myHrp.CFrame = myHrp.CFrame + (direction * 8) + Vector3.new(0, 3, 0)
            else
                -- РЕЖИМ АТАКИ (Летим к цели)
                Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, targetHrp.Position)
                
                if dist > 15 then
                    myHrp.CFrame = myHrp.CFrame:Lerp(CFrame.new(targetHrp.Position + Vector3.new(0, 3, 0)), 0.2)
                end
                
                -- КОМБО (Если близко)
                if dist < 20 then
                    Config.LastComboTime = tick()
                    statusLbl.Text = "Статус: КОМБО!"
                    statusLbl.TextColor3 = Color3.fromRGB(255, 0, 0)
                    
                    -- 1. Портал (Слот 1)
                    equipSlot(Enum.KeyCode.One)
                    pressKey(Enum.KeyCode.Z)
                    task.wait(0.3)
                    
                    -- 2. CDK (Слот 2)
                    equipSlot(Enum.KeyCode.Two)
                    pressKey(Enum.KeyCode.Z)
                    task.wait(0.3)
                    pressKey(Enum.KeyCode.X)
                    task.wait(0.4)
                    
                    -- 3. Godhuman (Слот 3)
                    equipSlot(Enum.KeyCode.Three)
                    pressKey(Enum.KeyCode.Z)
                    task.wait(0.3)
                    pressKey(Enum.KeyCode.C)
                    task.wait(0.4)
                    pressKey(Enum.KeyCode.X)
                    task.wait(0.5)
                end
            end
        end
    end
end)

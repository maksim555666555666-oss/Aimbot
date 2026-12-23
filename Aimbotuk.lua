--[[
    INVITE FIX V3 (Bypass TopBar Bug)
]]

local Players = game:GetService("Players")
local SocialService = game:GetService("SocialService")
local LocalPlayer = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "InviteFixV3"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 290, 0, 190)
main.Position = UDim2.new(0.5, -145, 0.5, -95)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(0, 200, 255)
stroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
title.Text = "  INVITE FIX V3"
title.TextColor3 = Color3.fromRGB(0, 200, 255)
title.Font = Enum.Font.GothamBlack
title.TextSize = 14
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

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

local inviteBtn = Instance.new("TextButton")
inviteBtn.Size = UDim2.new(1, -20, 0, 40)
inviteBtn.Position = UDim2.new(0, 10, 0, 45)
inviteBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
inviteBtn.Text = "ПРИГЛАСИТЬ (ОБХОД КНОПКИ)"
inviteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
inviteBtn.Font = Enum.Font.GothamBold
inviteBtn.Parent = main
Instance.new("UICorner", inviteBtn).CornerRadius = UDim.new(0, 6)

local checkBtn = Instance.new("TextButton")
checkBtn.Size = UDim2.new(1, -20, 0, 32)
checkBtn.Position = UDim2.new(0, 10, 0, 90)
checkBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
checkBtn.Text = "ПРОВЕРИТЬ: РАЗРЕШЕНЫ ЛИ ПРИГЛАШЕНИЯ"
checkBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
checkBtn.Font = Enum.Font.GothamBold
checkBtn.TextSize = 11
checkBtn.Parent = main
Instance.new("UICorner", checkBtn).CornerRadius = UDim.new(0, 6)

local linkBtn = Instance.new("TextButton")
linkBtn.Size = UDim2.new(1, -20, 0, 32)
linkBtn.Position = UDim2.new(0, 10, 0, 126)
linkBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 80)
linkBtn.Text = "СКОПИРОВАТЬ ССЫЛКУ НА СЕРВЕР"
linkBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
linkBtn.Font = Enum.Font.GothamBold
linkBtn.TextSize = 11
linkBtn.Parent = main
Instance.new("UICorner", linkBtn).CornerRadius = UDim.new(0, 6)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 22)
status.Position = UDim2.new(0, 10, 0, 163)
status.BackgroundTransparency = 1
status.Text = "Жми кнопку"
status.TextColor3 = Color3.fromRGB(200, 200, 200)
status.Font = Enum.Font.Gotham
status.TextSize = 11
status.Parent = main

-- Проверка разрешения
checkBtn.MouseButton1Click:Connect(function()
    status.Text = "Проверяю..."
    local ok, can = pcall(function()
        return SocialService:CanSendGameInviteAsync(LocalPlayer)
    end)

    if not ok then
        status.Text = "Ошибка проверки: " .. tostring(can)
        status.TextColor3 = Color3.fromRGB(255, 80, 80)
        return
    end

    if can then
        status.Text = "Приглашения РАЗРЕШЕНЫ. Кнопка должна работать."
        status.TextColor3 = Color3.fromRGB(0, 255, 100)
    else
        status.Text = "ЗАПРЕЩЕНЫ самой игрой (сервер). Клиент не обойдет."
        status.TextColor3 = Color3.fromRGB(255, 80, 80)
    end
end)

-- Обход сломанной кнопки
inviteBtn.MouseButton1Click:Connect(function()
    status.Text = "Открываю меню приглашений..."
    status.TextColor3 = Color3.fromRGB(200, 200, 200)

    local ok, err = pcall(function()
        SocialService:PromptGameInvite(LocalPlayer)
    end)

    if ok then
        status.Text = "Меню открыто (прямой вызов SocialService)"
        status.TextColor3 = Color3.fromRGB(0, 255, 100)
    else
        status.Text = "Не вышло: " .. tostring(err)
        status.TextColor3 = Color3.fromRGB(255, 80, 80)
    end
end)

-- Ссылка на текущий сервер (работает всегда, даже если приглашения запрещены)
linkBtn.MouseButton1Click:Connect(function()
    local link = "https://www.roblox.com/games/" .. game.PlaceId .. "?gameInstanceId=" .. game.JobId
    if setclipboard then
        pcall(function() setclipboard(link) end)
        status.Text = "Ссылка скопирована — кидай другу"
        status.TextColor3 = Color3.fromRGB(0, 255, 100)
    else
        status.Text = "Нет буфера. Ссылка: " .. link
    end
end)

--[[
    BF | LYSYY SPLASH (1 Hour)
]]

local TweenService = game:GetService("TweenService")

local splash = Instance.new("ScreenGui")
splash.Name = "Lysyy_Splash"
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
splashText.Text = "ЧО ТЫ ЛЫСЫЙ"
splashText.TextColor3 = Color3.fromRGB(255, 255, 255)
splashText.Font = Enum.Font.GothamBlack
splashText.TextSize = 50
splashText.Parent = splash

-- Текст висит ровно 1 час (3600 секунд)
task.wait(3600)

-- После этого заставка плавно исчезает
TweenService:Create(bg, TweenInfo.new(1), {BackgroundTransparency = 1}):Play()
TweenService:Create(splashText, TweenInfo.new(1), {TextTransparency = 1}):Play()
task.wait(1.1)
splash:Destroy()

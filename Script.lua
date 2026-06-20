-- ИНИЦИАЛИЗАЦИЯ
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
ScreenGui.Name = "FragmentMenu"
ScreenGui.ResetOnSpawn = false

-- ГЛАВНАЯ ПАНЕЛЬ
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.Position = UDim2.new(0.5, -150, 0.4, -295)
MainFrame.Size = UDim2.new(0, 300, 0, 590)
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)
local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Thickness = 2

-- ШАПКА
local TopBar = Instance.new("Frame", MainFrame)
TopBar.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
TopBar.Size = UDim2.new(1, 0, 0, 40)
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 12)
local Title = Instance.new("TextLabel", TopBar)
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 15, 0, 0)
Title.Size = UDim2.new(0, 180, 1, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "Fragment RGB Menu"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

local ToggleButton = Instance.new("TextButton", TopBar)
ToggleButton.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
ToggleButton.Position = UDim2.new(1, -45, 0, 7)
ToggleButton.Size = UDim2.new(0, 38, 0, 26)
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.Text = "−"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", ToggleButton).CornerRadius = UDim.new(0, 6)

local ContentFrame = Instance.new("Frame", MainFrame)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Position = UDim2.new(0, 0, 0, 40)
ContentFrame.Size = UDim2.new(1, 0, 1, -40)

-- ФУНКЦИИ КНОПОК
local espEnabled, aimEnabled, noclipEnabled, infJumpEnabled = false, false, false, false
local regResActive, stretchActive = true, false

local function styleButton(yPos, text)
    local btn = Instance.new("TextButton", ContentFrame)
    btn.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    btn.Position = UDim2.new(0, 20, 0, yPos)
    btn.Size = UDim2.new(1, -40, 0, 45)
    btn.Font = Enum.Font.GothamMedium
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    local stroke = Instance.new("UIStroke", btn)
    stroke.Color = Color3.fromRGB(60, 60, 65)
    return btn, stroke
end

local ESPButton, ESPStroke = styleButton(20, "Wallhack (ESP): OFF")
local AimButton, AimStroke = styleButton(80, "Auto Aimbot: OFF")
local RegResBtn, RegResStroke = styleButton(140, "Resolution: 16:9 (Active)")
local StretchBtn, StretchStroke = styleButton(200, "Resolution: 4:3 Stretched")
local SkyButton, SkyStroke = styleButton(260, "Skybox: Default")
local NoClipButton, NoClipStroke = styleButton(320, "NoClip: OFF")
local InfJumpButton, InfJumpStroke = styleButton(380, "Infinite Jump: OFF")

-- РАДУГА
RunService.RenderStepped:Connect(function()
    local rainbowColor = Color3.fromHSV((tick() % 5) / 5, 1, 1)
    MainStroke.Color = rainbowColor
    Title.TextColor3 = rainbowColor
    if espEnabled then ESPButton.TextColor3 = rainbowColor; ESPStroke.Color = rainbowColor end
    if aimEnabled then AimButton.TextColor3 = rainbowColor; AimStroke.Color = rainbowColor end
    if regResActive then RegResBtn.TextColor3 = rainbowColor; RegResStroke.Color = rainbowColor end
    if stretchActive then StretchBtn.TextColor3 = rainbowColor; StretchStroke.Color = rainbowColor end
    if noclipEnabled then NoClipButton.TextColor3 = rainbowColor; NoClipStroke.Color = rainbowColor end
    if infJumpEnabled then InfJumpButton.TextColor3 = rainbowColor; InfJumpStroke.Color = rainbowColor end
end)

-- РЕЗОЛЮШН
StretchBtn.MouseButton1Click:Connect(function()
    regResActive, stretchActive = false, true
    RegResBtn.Text = "Resolution: 16:9"
    StretchBtn.Text = "Resolution: 4:3 (STRETCHED)"
    RegResBtn.TextColor3 = Color3.fromRGB(200, 200, 200); RegResStroke.Color = Color3.fromRGB(60, 60, 65)
    TweenService:Create(Camera, TweenInfo.new(0.3), {FieldOfView = 53}):Play()
end)

RegResBtn.MouseButton1Click:Connect(function()
    regResActive, stretchActive = true, false
    RegResBtn.Text = "Resolution: 16:9 (Active)"
    StretchBtn.Text = "Resolution: 4:3 Stretched"
    StretchBtn.TextColor3 = Color3.fromRGB(200, 200, 200); StretchStroke.Color = Color3.fromRGB(60, 60, 65)
    TweenService:Create(Camera, TweenInfo.new(0.3), {FieldOfView = 70}):Play()
end)

-- ИСПРАВЛЕННЫЙ СКАЙБОКС
local skyModes = {"Default", "Black", "Blue Neon", "Purple Nebula"}
local currentSkyIndex = 1
local skies = {
    ["Black"] = "rbxassetid://10023602568",
    ["Blue Neon"] = "rbxassetid://13511743543",
    ["Purple Nebula"] = "rbxassetid://134237194"
}

SkyButton.MouseButton1Click:Connect(function()
    currentSkyIndex = (currentSkyIndex % #skyModes) + 1
    local mode = skyModes[currentSkyIndex]
    SkyButton.Text = "Skybox: " .. mode
    
    for _, child in pairs(Lighting:GetChildren()) do if child:IsA("Sky") then child:Destroy() end end
    if mode ~= "Default" then
        local newSky = Instance.new("Sky", Lighting)
        local id = skies[mode]
        newSky.SkyboxBk = id; newSky.SkyboxDn = id; newSky.SkyboxFt = id
        newSky.SkyboxLf = id; newSky.SkyboxRt = id; newSky.SkyboxUp = id
        newSky.CelestialBodiesShown = (mode ~= "Black")
    end
end)

-- ОСТАЛЬНОЙ ФУНКЦИОНАЛ (Кратко)
ToggleButton.MouseButton1Click:Connect(function()
    ContentFrame.Visible = not ContentFrame.Visible
    MainFrame:TweenSize(ContentFrame.Visible and UDim2.new(0, 300, 0, 590) or UDim2.new(0, 300, 0, 40))
    ToggleButton.Text = ContentFrame.Visible and "−" or "+"
end)

ESPButton.MouseButton1Click:Connect(function() espEnabled = not espEnabled; ESPButton.Text = espEnabled and "Wallhack (ESP): ON" or "Wallhack (ESP): OFF" end)
AimButton.MouseButton1Click:Connect(function() aimEnabled = not aimEnabled; AimButton.Text = aimEnabled and "Auto Aimbot: ON" or "Auto Aimbot: OFF" end)
NoClipButton.MouseButton1Click:Connect(function() noclipEnabled = not noclipEnabled; NoClipButton.Text = noclipEnabled and "NoClip: ON" or "NoClip: OFF" end)
InfJumpButton.MouseButton1Click:Connect(function() infJumpEnabled = not infJumpEnabled; InfJumpButton.Text = infJumpEnabled and "Infinite Jump: ON" or "Infinite Jump: OFF" end)

RunService.Stepped:Connect(function()
    if noclipEnabled and LocalPlayer.Character then
        for _, p in pairs(LocalPlayer.Character:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end
    end
end)

UserInputService.JumpRequest:Connect(function()
    if infJumpEnabled then LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping) end
end)

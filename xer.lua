-- СКРИПТ ДЛЯ ИНЖЕКТОРА
-- Visual Hub - Звездочки у ног игрока

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")

-- ============ СОЗДАНИЕ ХАБА ============
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "VisualHub"
screenGui.Parent = player.PlayerGui

local hub = Instance.new("Frame")
hub.Size = UDim2.new(0, 250, 0, 120)
hub.Position = UDim2.new(0.5, -125, 0.5, -60)
hub.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
hub.BackgroundTransparency = 0.1
hub.BorderSizePixel = 0
hub.Parent = screenGui

-- Обводка
local border = Instance.new("Frame")
border.Size = UDim2.new(1, 6, 1, 6)
border.Position = UDim2.new(0, -3, 0, -3)
border.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
border.BackgroundTransparency = 0.8
border.BorderSizePixel = 0
border.Parent = hub

-- Свечение
local glow = Instance.new("Frame")
glow.Size = UDim2.new(1, 12, 1, 12)
glow.Position = UDim2.new(0, -6, 0, -6)
glow.BackgroundColor3 = Color3.fromRGB(150, 200, 255)
glow.BackgroundTransparency = 0.9
glow.BorderSizePixel = 0
glow.Parent = hub

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.Position = UDim2.new(0, 0, 0, 5)
title.BackgroundTransparency = 1
title.Text = "★ VISUAL HUB ★"
title.TextColor3 = Color3.fromRGB(200, 200, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = hub

-- Ползунок
local toggleFrame = Instance.new("Frame")
toggleFrame.Size = UDim2.new(0, 80, 0, 35)
toggleFrame.Position = UDim2.new(0.5, -40, 0.5, -5)
toggleFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 80)
toggleFrame.BorderSizePixel = 2
toggleFrame.BorderColor3 = Color3.fromRGB(100, 100, 200)
toggleFrame.Parent = hub

local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0.45, 0, 1, -4)
toggleButton.Position = UDim2.new(0.03, 0, 0.05, 0)
toggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
toggleButton.BorderSizePixel = 0
toggleButton.Text = "OFF"
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.TextScaled = true
toggleButton.Font = Enum.Font.GothamBold
toggleButton.Parent = toggleFrame

local statusText = Instance.new("TextLabel")
statusText.Size = UDim2.new(0, 60, 0, 20)
statusText.Position = UDim2.new(0.5, -30, 0, 40)
statusText.BackgroundTransparency = 1
statusText.Text = "ВЫКЛ"
statusText.TextColor3 = Color3.fromRGB(255, 100, 100)
statusText.TextScaled = true
statusText.Font = Enum.Font.GothamBold
statusText.Parent = hub

local isActive = false

local function updateUI(active)
    isActive = active
    if active then
        toggleButton.BackgroundColor3 = Color3.fromRGB(30, 80, 255)
        toggleButton.Text = "ON"
        statusText.Text = "ВКЛ"
        statusText.TextColor3 = Color3.fromRGB(100, 200, 255)
        toggleFrame.BorderColor3 = Color3.fromRGB(50, 150, 255)
    else
        toggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        toggleButton.Text = "OFF"
        statusText.Text = "ВЫКЛ"
        statusText.TextColor3 = Color3.fromRGB(255, 100, 100)
        toggleFrame.BorderColor3 = Color3.fromRGB(200, 100, 100)
    end
end

-- ============ СИСТЕМА ЗВЕЗДОЧЕК ============
local particleHolder = nil
local emitter = nil
local heartBeat = nil
local lastPos = root.Position

local function createStars()
    if particleHolder then particleHolder:Destroy() end
    if heartBeat then heartBeat:Disconnect() end
    
    particleHolder = Instance.new("Part")
    particleHolder.Size = Vector3.new(0.5, 0.5, 0.5)
    particleHolder.CanCollide = false
    particleHolder.Anchored = false
    particleHolder.Transparency = 1
    particleHolder.Parent = character
    
    local weld = Instance.new("Weld")
    weld.Part0 = particleHolder
    weld.Part1 = root
    weld.C0 = CFrame.new(0, -2.5, 0)
    weld.Parent = particleHolder
    
    emitter = Instance.new("ParticleEmitter")
    emitter.Texture = "rbxasset://textures/particles/sparkle_main.dds"
    emitter.Rate = 0
    emitter.Lifetime = NumberRange.new(1.5, 2.5)
    emitter.SpreadAngle = Vector2.new(360, 360)
    emitter.VelocityInheritance = 0.5
    emitter.Speed = NumberRange.new(0.5, 2)
    emitter.Drag = 0.5
    
    emitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(0.5, 0.6),
        NumberSequenceKeypoint.new(1, 0.05)
    })
    
    emitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(0.3, 0.1),
        NumberSequenceKeypoint.new(1, 1)
    })
    
    emitter.LightInfluence = 0
    emitter.LightEmission = 0
    
    emitter.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(200, 220, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 180, 255))
    })
    
    emitter.Offset = Vector3.new(0, 0, 0)
    emitter.Rotation = NumberRange.new(-180, 180)
    emitter.RotSpeed = NumberRange.new(-50, 50)
    emitter.Acceleration = Vector3.new(0, -3, 0)
    emitter.Parent = particleHolder
    
    lastPos = root.Position
    
    heartBeat = game:GetService("RunService").Heartbeat:Connect(function()
        if not character or not root then return end
        
        local currentPos = root.Position
        local distance = (currentPos - lastPos).Magnitude
        lastPos = currentPos
        
        if distance > 0.3 then
            emitter.Enabled = true
            if distance > 2 then
                emitter.Rate = 300
                emitter.Speed = NumberRange.new(1, 3)
            else
                emitter.Rate = 150
                emitter.Speed = NumberRange.new(0.5, 2)
            end
        else
            emitter.Enabled = false
            emitter.Rate = 0
        end
    end)
end

-- ============ КНОПКА ============
toggleButton.MouseButton1Click:Connect(function()
    updateUI(not isActive)
    if isActive then
        createStars()
    else
        if particleHolder then particleHolder:Destroy() end
        if heartBeat then heartBeat:Disconnect() end
    end
end)

-- ============ ПЕРЕТАСКИВАНИЕ ============
local dragging = false
local dragStart, startPos
local mouse = player:GetMouse()

hub.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = hub.Position
    end
end)

hub.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

game:GetService("RunService").RenderStepped:Connect(function()
    if dragging and mouse then
        local newX = startPos.X.Offset + (mouse.X - dragStart.X)
        local newY = startPos.Y.Offset + (mouse.Y - dragStart.Y)
        hub.Position = UDim2.new(0.5, newX - 125, 0.5, newY - 60)
    end
end)

hub.BackgroundTransparency = 1
game:GetService("TweenService"):Create(hub, TweenInfo.new(0.5), {
    BackgroundTransparency = 0.1
}):Play()

print("★ VISUAL HUB загружен! ★")

-- Infinity Jump + Fly | TG - @perehod1169
-- Вставь и нажми Execute.

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")
local userInput = game:GetService("UserInputService")
local runService = game:GetService("RunService")
local camera = game:GetService("Workspace").CurrentCamera

local CONFIG = {
    InfinityJump = false,
    Fly = false,
    JumpPower = 55,
    FlySpeed = 50,
}

local keys = {
    W = false,
    S = false,
    A = false,
    D = false,
    Space = false,
    Shift = false,
}

-- GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player.PlayerGui
screenGui.ResetOnSpawn = false

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 230, 0, 190)
mainFrame.Position = UDim2.new(0.5, -115, 0.5, -95)
mainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
mainFrame.BackgroundTransparency = 0.1
mainFrame.BorderSizePixel = 1
mainFrame.BorderColor3 = Color3.fromRGB(50, 50, 80)
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0.17, 0)
title.Position = UDim2.new(0, 0, 0.02, 0)
title.Text = "∞ JUMP + FLY | @perehod1169"
title.TextColor3 = Color3.fromRGB(200, 180, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.BackgroundTransparency = 1
title.Parent = mainFrame

local jumpBtn = Instance.new("TextButton")
jumpBtn.Size = UDim2.new(0.85, 0, 0.2, 0)
jumpBtn.Position = UDim2.new(0.075, 0, 0.22, 0)
jumpBtn.Text = "JUMP: ВЫКЛ"
jumpBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
jumpBtn.TextScaled = true
jumpBtn.Font = Enum.Font.GothamBold
jumpBtn.BackgroundColor3 = Color3.fromRGB(30, 15, 20)
jumpBtn.BorderSizePixel = 1
jumpBtn.BorderColor3 = Color3.fromRGB(255, 100, 100)
jumpBtn.AutoButtonColor = false
jumpBtn.Parent = mainFrame

local jumpCorner = Instance.new("UICorner")
jumpCorner.CornerRadius = UDim.new(0, 4)
jumpCorner.Parent = jumpBtn

local flyBtn = Instance.new("TextButton")
flyBtn.Size = UDim2.new(0.85, 0, 0.2, 0)
flyBtn.Position = UDim2.new(0.075, 0, 0.45, 0)
flyBtn.Text = "FLY: ВЫКЛ"
flyBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
flyBtn.TextScaled = true
flyBtn.Font = Enum.Font.GothamBold
flyBtn.BackgroundColor3 = Color3.fromRGB(30, 15, 20)
flyBtn.BorderSizePixel = 1
flyBtn.BorderColor3 = Color3.fromRGB(255, 100, 100)
flyBtn.AutoButtonColor = false
flyBtn.Parent = mainFrame

local flyCorner = Instance.new("UICorner")
flyCorner.CornerRadius = UDim.new(0, 4)
flyCorner.Parent = flyBtn

-- Ползунок скорости
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.5, 0, 0.15, 0)
speedLabel.Position = UDim2.new(0.05, 0, 0.68, 0)
speedLabel.Text = "Скорость: 50"
speedLabel.TextColor3 = Color3.fromRGB(180, 180, 220)
speedLabel.TextScaled = true
speedLabel.Font = Enum.Font.GothamMedium
speedLabel.TextXAlignment = Enum.TextXAlignment.Left
speedLabel.BackgroundTransparency = 1
speedLabel.Parent = mainFrame

local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(0.3, 0, 0.15, 0)
speedBox.Position = UDim2.new(0.6, 0, 0.68, 0)
speedBox.Text = "50"
speedBox.TextColor3 = Color3.fromRGB(255, 255, 255)
speedBox.TextScaled = true
speedBox.Font = Enum.Font.GothamBold
speedBox.BackgroundColor3 = Color3.fromRGB(20, 20, 40)
speedBox.BorderSizePixel = 1
speedBox.BorderColor3 = Color3.fromRGB(60, 60, 100)
speedBox.PlaceholderText = "Скорость"
speedBox.Parent = mainFrame

local speedCorner = Instance.new("UICorner")
speedCorner.CornerRadius = UDim.new(0, 4)
speedCorner.Parent = speedBox

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, 0, 0.13, 0)
statusLabel.Position = UDim2.new(0, 0, 0.86, 0)
statusLabel.Text = "● ОЖИДАНИЕ"
statusLabel.TextColor3 = Color3.fromRGB(150, 150, 180)
statusLabel.TextScaled = true
statusLabel.Font = Enum.Font.GothamMedium
statusLabel.BackgroundTransparency = 1
statusLabel.Parent = mainFrame

local function updateStatus()
    local status = ""
    local color = Color3.fromRGB(150, 150, 180)
    
    if CONFIG.InfinityJump and CONFIG.Fly then
        status = "● JUMP + FLY"
        color = Color3.fromRGB(100, 255, 150)
    elseif CONFIG.InfinityJump then
        status = "● ТОЛЬКО JUMP"
        color = Color3.fromRGB(100, 255, 150)
    elseif CONFIG.Fly then
        status = "● ТОЛЬКО FLY"
        color = Color3.fromRGB(100, 200, 255)
    else
        status = "● ОЖИДАНИЕ"
        color = Color3.fromRGB(150, 150, 180)
    end
    
    statusLabel.Text = status
    statusLabel.TextColor3 = color
end

-- Изменение скорости через текстовое поле
speedBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        local value = tonumber(speedBox.Text)
        if value and value > 0 and value <= 500 then
            CONFIG.FlySpeed = value
            speedLabel.Text = "Скорость: " .. value
        else
            speedBox.Text = tostring(CONFIG.FlySpeed)
        end
    end
end)

jumpBtn.MouseButton1Click:Connect(function()
    CONFIG.InfinityJump = not CONFIG.InfinityJump
    
    if CONFIG.InfinityJump then
        jumpBtn.Text = "JUMP: ВКЛ"
        jumpBtn.TextColor3 = Color3.fromRGB(100, 255, 150)
        jumpBtn.BorderColor3 = Color3.fromRGB(100, 255, 150)
        jumpBtn.BackgroundColor3 = Color3.fromRGB(15, 40, 30)
        humanoid.JumpPower = CONFIG.JumpPower
    else
        jumpBtn.Text = "JUMP: ВЫКЛ"
        jumpBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
        jumpBtn.BorderColor3 = Color3.fromRGB(255, 100, 100)
        jumpBtn.BackgroundColor3 = Color3.fromRGB(30, 15, 20)
        humanoid.JumpPower = 50
    end
    updateStatus()
end)

flyBtn.MouseButton1Click:Connect(function()
    CONFIG.Fly = not CONFIG.Fly
    
    if CONFIG.Fly then
        flyBtn.Text = "FLY: ВКЛ"
        flyBtn.TextColor3 = Color3.fromRGB(100, 200, 255)
        flyBtn.BorderColor3 = Color3.fromRGB(100, 200, 255)
        flyBtn.BackgroundColor3 = Color3.fromRGB(15, 35, 50)
        
        if char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.Anchored = false
        end
        humanoid.PlatformStand = true
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, false)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
    else
        flyBtn.Text = "FLY: ВЫКЛ"
        flyBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
        flyBtn.BorderColor3 = Color3.fromRGB(255, 100, 100)
        flyBtn.BackgroundColor3 = Color3.fromRGB(30, 15, 20)
        
        humanoid.PlatformStand = false
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
        if char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
        end
        keys.W = false
        keys.S = false
        keys.A = false
        keys.D = false
        keys.Space = false
        keys.Shift = false
    end
    updateStatus()
end)

local function infinityJump()
    if not CONFIG.InfinityJump then return end
    if not char or not humanoid then return end
    if humanoid:GetState() == Enum.HumanoidStateType.Jumping then
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end

userInput.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.Space and CONFIG.InfinityJump then
        if humanoid and humanoid:GetState() ~= Enum.HumanoidStateType.Jumping then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
    
    if CONFIG.Fly then
        if input.KeyCode == Enum.KeyCode.W then keys.W = true
        elseif input.KeyCode == Enum.KeyCode.S then keys.S = true
        elseif input.KeyCode == Enum.KeyCode.A then keys.A = true
        elseif input.KeyCode == Enum.KeyCode.D then keys.D = true
        elseif input.KeyCode == Enum.KeyCode.Space then keys.Space = true
        elseif input.KeyCode == Enum.KeyCode.LeftShift then keys.Shift = true
        end
    end
end)

userInput.InputEnded:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if CONFIG.Fly then
        if input.KeyCode == Enum.KeyCode.W then keys.W = false
        elseif input.KeyCode == Enum.KeyCode.S then keys.S = false
        elseif input.KeyCode == Enum.KeyCode.A then keys.A = false
        elseif input.KeyCode == Enum.KeyCode.D then keys.D = false
        elseif input.KeyCode == Enum.KeyCode.Space then keys.Space = false
        elseif input.KeyCode == Enum.KeyCode.LeftShift then keys.Shift = false
        end
    end
end)

runService.Heartbeat:Connect(function()
    infinityJump()
    
    if CONFIG.Fly and char and char:FindFirstChild("HumanoidRootPart") then
        local root = char.HumanoidRootPart
        local forward = camera.CFrame.LookVector
        local right = camera.CFrame.RightVector
        local up = Vector3.new(0, 1, 0)
        
        local moveDirection = Vector3.new(0, 0, 0)
        
        if keys.W then moveDirection = moveDirection + forward end
        if keys.S then moveDirection = moveDirection - forward end
        if keys.A then moveDirection = moveDirection - right end
        if keys.D then moveDirection = moveDirection + right end
        if keys.Space then moveDirection = moveDirection + up end
        if keys.Shift then moveDirection = moveDirection - up end
        
        if moveDirection.Magnitude > 0 then
            root.Velocity = moveDirection.Unit * CONFIG.FlySpeed
        else
            root.Velocity = Vector3.new(0, 0, 0)
        end
    end
end)

player.CharacterAdded:Connect(function(newChar)
    char = newChar
    humanoid = char:WaitForChild("Humanoid")
    humanoid.JumpPower = CONFIG.InfinityJump and CONFIG.JumpPower or 50
    
    if CONFIG.Fly then
        wait(0.2)
        humanoid.PlatformStand = true
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, false)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
    end
    
    keys.W = false
    keys.S = false
    keys.A = false
    keys.D = false
    keys.Space = false
    keys.Shift = false
    updateStatus()
end)

humanoid.JumpPower = 50
updateStatus()
print("[Infinity Jump + Fly] TG - @perehod1169")
print("JUMP: ВЫКЛ | FLY: ВЫКЛ")
print("Fly управление: WASD - движение, Space - вверх, Shift - вниз")
print("Скорость полёта меняется в поле ввода (1-500)")

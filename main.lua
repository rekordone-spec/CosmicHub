-- LocalScript (StarterGui)
-- Космический GUI: Fly + Noclip + ESP + Invisibility + Teleport (исправленный интерфейс)

local player = game.Players.LocalPlayer
local userInputService = game:GetService("UserInputService")
local runService = game:GetService("RunService")
local tweenService = game:GetService("TweenService")

print("🚀 Запуск космического хаба...")

-- -------------------- GUI --------------------
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player.PlayerGui
screenGui.ResetOnSpawn = false

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 850, 0, 520)
mainFrame.Position = UDim2.new(0.5, -425, 0.5, -260)
mainFrame.BackgroundColor3 = Color3.fromRGB(8, 12, 30)
mainFrame.BackgroundTransparency = 1
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Visible = false
mainFrame.Parent = screenGui

-- Градиент
local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 15, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 30, 80))
})
gradient.Parent = mainFrame

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 20)
mainCorner.Parent = mainFrame

-- Неоновая рамка
local glowFrame = Instance.new("Frame")
glowFrame.Size = UDim2.new(1, 4, 1, 4)
glowFrame.Position = UDim2.new(0, -2, 0, -2)
glowFrame.BackgroundColor3 = Color3.fromRGB(30, 80, 255)
glowFrame.BackgroundTransparency = 0.7
glowFrame.BorderSizePixel = 0
glowFrame.Parent = mainFrame
local glowCorner = Instance.new("UICorner")
glowCorner.CornerRadius = UDim.new(0, 22)
glowCorner.Parent = glowFrame

-- Звёздный фон
local starContainer = Instance.new("Frame")
starContainer.Size = UDim2.new(1, 0, 1, 0)
starContainer.BackgroundTransparency = 1
starContainer.Parent = mainFrame
for i = 1, 60 do
    local star = Instance.new("TextLabel")
    star.Size = UDim2.new(0, 2, 0, 2)
    star.Position = UDim2.new(math.random() * 0.95, 0, math.random() * 0.95, 0)
    star.BackgroundTransparency = 1
    star.Text = "•"
    star.TextColor3 = Color3.fromRGB(255,255,255)
    star.TextSize = 14
    star.TextTransparency = math.random(30, 80) / 100
    star.Parent = starContainer
end

-- Заголовок (перетаскивание)
local dragFrame = Instance.new("Frame")
dragFrame.Size = UDim2.new(1, 0, 0, 45)
dragFrame.Position = UDim2.new(0, 0, 0, 0)
dragFrame.BackgroundColor3 = Color3.fromRGB(15, 25, 60)
dragFrame.BorderSizePixel = 0
dragFrame.Parent = mainFrame
local dragCorner = Instance.new("UICorner")
dragCorner.CornerRadius = UDim.new(0, 20)
dragCorner.Parent = dragFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -60, 1, 0)
titleLabel.Position = UDim2.new(0, 15, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "🚀 КОСМИЧЕСКИЙ ХАБ"
titleLabel.TextColor3 = Color3.fromRGB(180, 210, 255)
titleLabel.TextSize = 22
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = dragFrame

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 40, 0, 40)
closeButton.Position = UDim2.new(1, -48, 0, 3)
closeButton.Text = "✕"
closeButton.TextSize = 24
closeButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.BorderSizePixel = 0
closeButton.Parent = dragFrame
local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 12)
closeCorner.Parent = closeButton

-- Левая панель вкладок
local tabPanel = Instance.new("Frame")
tabPanel.Size = UDim2.new(0, 170, 1, -45)
tabPanel.Position = UDim2.new(0, 0, 0, 45)
tabPanel.BackgroundColor3 = Color3.fromRGB(10, 15, 35)
tabPanel.BorderSizePixel = 0
tabPanel.Parent = mainFrame

local contentPanel = Instance.new("Frame")
contentPanel.Size = UDim2.new(1, -170, 1, -45)
contentPanel.Position = UDim2.new(0, 170, 0, 45)
contentPanel.BackgroundTransparency = 1
contentPanel.BorderSizePixel = 0
contentPanel.Parent = mainFrame

-- Функция создания кнопок вкладок (с красивым стилем)
local function createTabButton(text, icon, yPos)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 170, 0, 65)
    btn.Position = UDim2.new(0, 0, 0, yPos)
    btn.Text = icon .. " " .. text
    btn.BackgroundColor3 = Color3.fromRGB(20, 30, 60)
    btn.TextColor3 = Color3.fromRGB(200, 220, 255)
    btn.TextSize = 18
    btn.Font = Enum.Font.GothamSemibold
    btn.BorderSizePixel = 0
    btn.Parent = tabPanel
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = btn
    -- Эффект наведения
    btn.MouseEnter:Connect(function()
        if btn.BackgroundColor3 ~= Color3.fromRGB(40, 80, 200) then
            btn.BackgroundColor3 = Color3.fromRGB(30, 50, 90)
        end
    end)
    btn.MouseLeave:Connect(function()
        if btn.BackgroundColor3 ~= Color3.fromRGB(40, 80, 200) then
            btn.BackgroundColor3 = Color3.fromRGB(20, 30, 60)
        end
    end)
    return btn
end

local flyTab = createTabButton("Fly", "✈️", 10)
local playerTab = createTabButton("Player", "👤", 85)
local teleportTab = createTabButton("Teleport", "🌍", 160)

-- Контейнеры для контента
local flyContent = Instance.new("Frame")
flyContent.Size = UDim2.new(1, -20, 1, -20)
flyContent.Position = UDim2.new(0, 10, 0, 10)
flyContent.BackgroundTransparency = 1
flyContent.Visible = false
flyContent.Parent = contentPanel

local playerContent = Instance.new("Frame")
playerContent.Size = UDim2.new(1, -20, 1, -20)
playerContent.Position = UDim2.new(0, 10, 0, 10)
playerContent.BackgroundTransparency = 1
playerContent.Visible = false
playerContent.Parent = contentPanel

local teleportContent = Instance.new("Frame")
teleportContent.Size = UDim2.new(1, -20, 1, -20)
teleportContent.Position = UDim2.new(0, 10, 0, 10)
teleportContent.BackgroundTransparency = 1
teleportContent.Visible = false
teleportContent.Parent = contentPanel

-- ==================== ВКЛАДКА FLY ====================
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0, 130, 0, 35)
speedLabel.Position = UDim2.new(0, 0, 0, 10)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "🚀 Скорость:"
speedLabel.TextColor3 = Color3.fromRGB(200, 220, 255)
speedLabel.TextSize = 18
speedLabel.Font = Enum.Font.GothamMedium
speedLabel.TextXAlignment = Enum.TextXAlignment.Left
speedLabel.Parent = flyContent

local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.new(0, 90, 0, 35)
speedBox.Position = UDim2.new(0, 140, 0, 10)
speedBox.BackgroundColor3 = Color3.fromRGB(255,255,255)
speedBox.Text = "50"
speedBox.TextColor3 = Color3.fromRGB(0,0,0)
speedBox.TextSize = 18
speedBox.Font = Enum.Font.GothamMedium
speedBox.ClearTextOnFocus = false
speedBox.Parent = flyContent
local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 8)
boxCorner.Parent = speedBox

local applySpeedBtn = Instance.new("TextButton")
applySpeedBtn.Size = UDim2.new(0, 120, 0, 35)
applySpeedBtn.Position = UDim2.new(0, 250, 0, 10)
applySpeedBtn.Text = "✅ Применить"
applySpeedBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 80)
applySpeedBtn.TextColor3 = Color3.fromRGB(255,255,255)
applySpeedBtn.TextSize = 16
applySpeedBtn.Font = Enum.Font.GothamSemibold
applySpeedBtn.BorderSizePixel = 0
applySpeedBtn.Parent = flyContent
local applyCorner = Instance.new("UICorner")
applyCorner.CornerRadius = UDim.new(0, 8)
applyCorner.Parent = applySpeedBtn

local flyToggleBtn = Instance.new("TextButton")
flyToggleBtn.Size = UDim2.new(0, 200, 0, 50)
flyToggleBtn.Position = UDim2.new(0, 0, 0, 65)
flyToggleBtn.Text = "✈️ Включить полёт"
flyToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
flyToggleBtn.TextColor3 = Color3.fromRGB(255,255,255)
flyToggleBtn.TextSize = 18
flyToggleBtn.Font = Enum.Font.GothamSemibold
flyToggleBtn.BorderSizePixel = 0
flyToggleBtn.Parent = flyContent
local flyCorner = Instance.new("UICorner")
flyCorner.CornerRadius = UDim.new(0, 10)
flyCorner.Parent = flyToggleBtn

local noclipToggleBtn = Instance.new("TextButton")
noclipToggleBtn.Size = UDim2.new(0, 200, 0, 50)
noclipToggleBtn.Position = UDim2.new(0, 220, 0, 65)
noclipToggleBtn.Text = "🛡️ Включить Noclip"
noclipToggleBtn.BackgroundColor3 = Color3.fromRGB(200, 100, 0)
noclipToggleBtn.TextColor3 = Color3.fromRGB(255,255,255)
noclipToggleBtn.TextSize = 18
noclipToggleBtn.Font = Enum.Font.GothamSemibold
noclipToggleBtn.BorderSizePixel = 0
noclipToggleBtn.Parent = flyContent
local noclipCorner = Instance.new("UICorner")
noclipCorner.CornerRadius = UDim.new(0, 10)
noclipCorner.Parent = noclipToggleBtn

local flyInfo = Instance.new("TextLabel")
flyInfo.Size = UDim2.new(0, 450, 0, 30)
flyInfo.Position = UDim2.new(0, 0, 0, 130)
flyInfo.BackgroundTransparency = 1
flyInfo.Text = "WASD – движение | Пробел – вверх | Shift – вниз"
flyInfo.TextColor3 = Color3.fromRGB(180, 200, 255)
flyInfo.TextSize = 16
flyInfo.Font = Enum.Font.GothamMedium
flyInfo.TextXAlignment = Enum.TextXAlignment.Left
flyInfo.Parent = flyContent

-- ==================== ВКЛАДКА PLAYER ====================
local espToggleBtn = Instance.new("TextButton")
espToggleBtn.Size = UDim2.new(0, 220, 0, 50)
espToggleBtn.Position = UDim2.new(0, 0, 0, 10)
espToggleBtn.Text = "👁️ Включить ESP"
espToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 200)
espToggleBtn.TextColor3 = Color3.fromRGB(255,255,255)
espToggleBtn.TextSize = 18
espToggleBtn.Font = Enum.Font.GothamSemibold
espToggleBtn.BorderSizePixel = 0
espToggleBtn.Parent = playerContent
local espCorner = Instance.new("UICorner")
espCorner.CornerRadius = UDim.new(0, 10)
espCorner.Parent = espToggleBtn

local invisToggleBtn = Instance.new("TextButton")
invisToggleBtn.Size = UDim2.new(0, 220, 0, 50)
invisToggleBtn.Position = UDim2.new(0, 240, 0, 10)
invisToggleBtn.Text = "👻 Включить невидимость"
invisToggleBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 200)
invisToggleBtn.TextColor3 = Color3.fromRGB(255,255,255)
invisToggleBtn.TextSize = 18
invisToggleBtn.Font = Enum.Font.GothamSemibold
invisToggleBtn.BorderSizePixel = 0
invisToggleBtn.Parent = playerContent
local invisCorner = Instance.new("UICorner")
invisCorner.CornerRadius = UDim.new(0, 10)
invisCorner.Parent = invisToggleBtn

local playerInfo = Instance.new("TextLabel")
playerInfo.Size = UDim2.new(0, 500, 0, 30)
playerInfo.Position = UDim2.new(0, 0, 0, 80)
playerInfo.BackgroundTransparency = 1
playerInfo.Text = "ESP показывает игроков с именами и здоровьем | Невидимость делает вас полностью прозрачным"
playerInfo.TextColor3 = Color3.fromRGB(180, 200, 255)
playerInfo.TextSize = 16
playerInfo.Font = Enum.Font.GothamMedium
playerInfo.TextXAlignment = Enum.TextXAlignment.Left
playerInfo.Parent = playerContent

-- ==================== ВКЛАДКА TELEPORT ====================
local setPointBtn = Instance.new("TextButton")
setPointBtn.Size = UDim2.new(0, 200, 0, 45)
setPointBtn.Position = UDim2.new(0, 0, 0, 10)
setPointBtn.Text = "📍 Установить точку"
setPointBtn.BackgroundColor3 = Color3.fromRGB(0, 160, 200)
setPointBtn.TextColor3 = Color3.fromRGB(255,255,255)
setPointBtn.TextSize = 18
setPointBtn.Font = Enum.Font.GothamSemibold
setPointBtn.BorderSizePixel = 0
setPointBtn.Parent = teleportContent
local setCorner = Instance.new("UICorner")
setCorner.CornerRadius = UDim.new(0, 10)
setCorner.Parent = setPointBtn

local tpToPointBtn = Instance.new("TextButton")
tpToPointBtn.Size = UDim2.new(0, 200, 0, 45)
tpToPointBtn.Position = UDim2.new(0, 220, 0, 10)
tpToPointBtn.Text = "🔁 Телепорт к точке"
tpToPointBtn.BackgroundColor3 = Color3.fromRGB(255, 180, 0)
tpToPointBtn.TextColor3 = Color3.fromRGB(0,0,0)
tpToPointBtn.TextSize = 18
tpToPointBtn.Font = Enum.Font.GothamSemibold
tpToPointBtn.BorderSizePixel = 0
tpToPointBtn.Parent = teleportContent
local tpCorner = Instance.new("UICorner")
tpCorner.CornerRadius = UDim.new(0, 10)
tpCorner.Parent = tpToPointBtn

local pointCoordLabel = Instance.new("TextLabel")
pointCoordLabel.Size = UDim2.new(0, 250, 0, 35)
pointCoordLabel.Position = UDim2.new(0, 440, 0, 15)
pointCoordLabel.BackgroundTransparency = 1
pointCoordLabel.Text = "нет точки"
pointCoordLabel.TextColor3 = Color3.fromRGB(200, 220, 255)
pointCoordLabel.TextSize = 16
pointCoordLabel.Font = Enum.Font.GothamMedium
pointCoordLabel.TextXAlignment = Enum.TextXAlignment.Left
pointCoordLabel.Parent = teleportContent

local targetLabel = Instance.new("TextLabel")
targetLabel.Size = UDim2.new(0, 120, 0, 35)
targetLabel.Position = UDim2.new(0, 0, 0, 70)
targetLabel.BackgroundTransparency = 1
targetLabel.Text = "Ник игрока:"
targetLabel.TextColor3 = Color3.fromRGB(200, 220, 255)
targetLabel.TextSize = 18
targetLabel.Font = Enum.Font.GothamMedium
targetLabel.TextXAlignment = Enum.TextXAlignment.Left
targetLabel.Parent = teleportContent

local playerNameBox = Instance.new("TextBox")
playerNameBox.Size = UDim2.new(0, 220, 0, 35)
playerNameBox.Position = UDim2.new(0, 130, 0, 70)
playerNameBox.BackgroundColor3 = Color3.fromRGB(255,255,255)
playerNameBox.Text = ""
playerNameBox.TextColor3 = Color3.fromRGB(0,0,0)
playerNameBox.TextSize = 18
playerNameBox.Font = Enum.Font.GothamMedium
playerNameBox.ClearTextOnFocus = true
playerNameBox.PlaceholderText = "введите ник..."
playerNameBox.Parent = teleportContent
local nameBoxCorner = Instance.new("UICorner")
nameBoxCorner.CornerRadius = UDim.new(0, 8)
nameBoxCorner.Parent = playerNameBox

local tpToPlayerBtn = Instance.new("TextButton")
tpToPlayerBtn.Size = UDim2.new(0, 150, 0, 35)
tpToPlayerBtn.Position = UDim2.new(0, 370, 0, 70)
tpToPlayerBtn.Text = "🚀 Телепорт"
tpToPlayerBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
tpToPlayerBtn.TextColor3 = Color3.fromRGB(255,255,255)
tpToPlayerBtn.TextSize = 18
tpToPlayerBtn.Font = Enum.Font.GothamSemibold
tpToPlayerBtn.BorderSizePixel = 0
tpToPlayerBtn.Parent = teleportContent
local tpPlayerCorner = Instance.new("UICorner")
tpPlayerCorner.CornerRadius = UDim.new(0, 8)
tpPlayerCorner.Parent = tpToPlayerBtn

local teleportInfo = Instance.new("TextLabel")
teleportInfo.Size = UDim2.new(0, 550, 0, 30)
teleportInfo.Position = UDim2.new(0, 0, 0, 120)
teleportInfo.BackgroundTransparency = 1
teleportInfo.Text = "Введите ник игрока (без @) и нажмите Телепорт"
teleportInfo.TextColor3 = Color3.fromRGB(180, 200, 255)
teleportInfo.TextSize = 16
teleportInfo.Font = Enum.Font.GothamMedium
teleportInfo.TextXAlignment = Enum.TextXAlignment.Left
teleportInfo.Parent = teleportContent

-- ==================== ПЕРЕКЛЮЧЕНИЕ ВКЛАДОК ====================
local function switchTab(tabName)
    flyContent.Visible = false
    playerContent.Visible = false
    teleportContent.Visible = false
    for _, btn in ipairs({flyTab, playerTab, teleportTab}) do
        btn.BackgroundColor3 = Color3.fromRGB(20, 30, 60)
        btn.TextColor3 = Color3.fromRGB(200, 220, 255)
    end
    if tabName == "fly" then
        flyContent.Visible = true
        flyTab.BackgroundColor3 = Color3.fromRGB(40, 80, 200)
        flyTab.TextColor3 = Color3.fromRGB(255,255,255)
    elseif tabName == "player" then
        playerContent.Visible = true
        playerTab.BackgroundColor3 = Color3.fromRGB(40, 80, 200)
        playerTab.TextColor3 = Color3.fromRGB(255,255,255)
    elseif tabName == "teleport" then
        teleportContent.Visible = true
        teleportTab.BackgroundColor3 = Color3.fromRGB(40, 80, 200)
        teleportTab.TextColor3 = Color3.fromRGB(255,255,255)
    end
end

flyTab.MouseButton1Click:Connect(function() switchTab("fly") end)
playerTab.MouseButton1Click:Connect(function() switchTab("player") end)
teleportTab.MouseButton1Click:Connect(function() switchTab("teleport") end)

switchTab("fly")

-- ==================== ЛОГИКА FLY и NOCLIP ====================
-- (вставляем ту же логику, что и раньше, без изменений)
local isFlying = false
local flySpeed = 50
local flyBodyVelocity, flyBodyGyro, heartbeatConnection
local keys = {W=false, A=false, S=false, D=false, Space=false, Shift=false}
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

local function updateFly()
    if not isFlying then return end
    if not character or not rootPart or not humanoid then return end
    local camera = workspace.CurrentCamera
    local forward = camera.CFrame.LookVector
    local right = camera.CFrame.RightVector
    local up = Vector3.new(0,1,0)
    local moveDirection = Vector3.new(0,0,0)
    if keys.W then moveDirection = moveDirection + forward end
    if keys.S then moveDirection = moveDirection - forward end
    if keys.A then moveDirection = moveDirection - right end
    if keys.D then moveDirection = moveDirection + right end
    if keys.Space then moveDirection = moveDirection + up end
    if keys.Shift then moveDirection = moveDirection - up end
    if moveDirection.Magnitude > 0 then moveDirection = moveDirection.Unit end
    local velocity = moveDirection * flySpeed
    if flyBodyVelocity then flyBodyVelocity.Velocity = velocity end
    if flyBodyGyro then flyBodyGyro.CFrame = camera.CFrame end
end

local function enableFly()
    if isFlying then return end
    isFlying = true
    flyToggleBtn.Text = "✈️ Выключить полёт"
    flyToggleBtn.BackgroundColor3 = Color3.fromRGB(255,50,50)
    humanoid.PlatformStand = true
    flyBodyVelocity = Instance.new("BodyVelocity")
    flyBodyVelocity.MaxForce = Vector3.new(1e9,1e9,1e9)
    flyBodyVelocity.Velocity = Vector3.new(0,0,0)
    flyBodyVelocity.Parent = rootPart
    flyBodyGyro = Instance.new("BodyGyro")
    flyBodyGyro.MaxTorque = Vector3.new(1e9,1e9,1e9)
    flyBodyGyro.CFrame = workspace.CurrentCamera.CFrame
    flyBodyGyro.Parent = rootPart
    heartbeatConnection = runService.Heartbeat:Connect(updateFly)
end

local function disableFly()
    if not isFlying then return end
    isFlying = false
    flyToggleBtn.Text = "✈️ Включить полёт"
    flyToggleBtn.BackgroundColor3 = Color3.fromRGB(0,120,255)
    if flyBodyVelocity then flyBodyVelocity:Destroy(); flyBodyVelocity=nil end
    if flyBodyGyro then flyBodyGyro:Destroy(); flyBodyGyro=nil end
    if heartbeatConnection then heartbeatConnection:Disconnect(); heartbeatConnection=nil end
    humanoid.PlatformStand = false
end

flyToggleBtn.MouseButton1Click:Connect(function()
    if isFlying then disableFly() else enableFly() end
end)

local isNoclip = false
local noclipParts = {}
local noclipConnection = nil
local noclipWasEnabled = false

local function applyNoclip()
    if not character then return end
    noclipParts = {}
    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") and part.CanCollide then
            part.CanCollide = false
            table.insert(noclipParts, part)
        end
    end
end

local function removeNoclip()
    for _, part in ipairs(noclipParts) do
        if part and part.Parent then part.CanCollide = true end
    end
    noclipParts = {}
end

local function onCharacterDescendantAdded(part)
    if isNoclip and part:IsA("BasePart") and part.CanCollide then
        part.CanCollide = false
        table.insert(noclipParts, part)
    end
end

function enableNoclip()
    if isNoclip then return end
    isNoclip = true
    noclipToggleBtn.Text = "🛡️ Выключить Noclip"
    noclipToggleBtn.BackgroundColor3 = Color3.fromRGB(255,50,50)
    applyNoclip()
    if noclipConnection then noclipConnection:Disconnect() end
    noclipConnection = character.DescendantAdded:Connect(onCharacterDescendantAdded)
end

function disableNoclip()
    if not isNoclip then return end
    isNoclip = false
    noclipToggleBtn.Text = "🛡️ Включить Noclip"
    noclipToggleBtn.BackgroundColor3 = Color3.fromRGB(200,100,0)
    removeNoclip()
    if noclipConnection then noclipConnection:Disconnect(); noclipConnection=nil end
end

noclipToggleBtn.MouseButton1Click:Connect(function()
    if isNoclip then disableNoclip() else enableNoclip() end
end)

applySpeedBtn.MouseButton1Click:Connect(function()
    local newSpeed = tonumber(speedBox.Text)
    if newSpeed and newSpeed > 0 then flySpeed = newSpeed; speedBox.Text=tostring(flySpeed)
    else speedBox.Text=tostring(flySpeed) end
end)
speedBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        local newSpeed = tonumber(speedBox.Text)
        if newSpeed and newSpeed > 0 then flySpeed = newSpeed; speedBox.Text=tostring(flySpeed)
        else speedBox.Text=tostring(flySpeed) end
    end
end)

-- ==================== ESP ====================
local espEnabled = false
local espHighlights = {}
local espBillboards = {}

local function createESPForPlayer(plr)
    if plr == player then return end
    local char = plr.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local highlight = Instance.new("Highlight")
    highlight.Parent = char
    highlight.FillColor = Color3.fromRGB(255, 0, 0)
    highlight.FillTransparency = 0.3
    highlight.OutlineColor = Color3.fromRGB(255, 100, 100)
    highlight.OutlineTransparency = 0.1
    highlight.Adornee = char
    table.insert(espHighlights, highlight)

    local billboard = Instance.new("BillboardGui")
    billboard.Size = UDim2.new(0, 200, 0, 50)
    billboard.Adornee = hrp
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = char

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 0.5, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = plr.Name
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.TextSize = 18
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextStrokeColor3 = Color3.fromRGB(0,0,0)
    nameLabel.TextStrokeTransparency = 0.2
    nameLabel.Parent = billboard

    local healthLabel = Instance.new("TextLabel")
    healthLabel.Size = UDim2.new(1, 0, 0.5, 0)
    healthLabel.Position = UDim2.new(0, 0, 0.5, 0)
    healthLabel.BackgroundTransparency = 1
    healthLabel.Text = "❤️ " .. (plr.Character and plr.Character:FindFirstChild("Humanoid") and math.round(plr.Character.Humanoid.Health) or "?")
    healthLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
    healthLabel.TextSize = 14
    healthLabel.Font = Enum.Font.GothamMedium
    healthLabel.TextStrokeColor3 = Color3.fromRGB(0,0,0)
    healthLabel.TextStrokeTransparency = 0.2
    healthLabel.Parent = billboard

    table.insert(espBillboards, billboard)
end

local function clearESP()
    for _, h in ipairs(espHighlights) do
        if h and h.Parent then h:Destroy() end
    end
    espHighlights = {}
    for _, b in ipairs(espBillboards) do
        if b and b.Parent then b:Destroy() end
    end
    espBillboards = {}
end

local function updateESP()
    clearESP()
    if not espEnabled then return end
    for _, plr in ipairs(game.Players:GetPlayers()) do
        createESPForPlayer(plr)
    end
end

local function espLoop()
    while espEnabled do
        updateESP()
        task.wait(1.5)
    end
end

espToggleBtn.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled
    if espEnabled then
        espToggleBtn.Text = "👁️ Выключить ESP"
        espToggleBtn.BackgroundColor3 = Color3.fromRGB(200,50,50)
        updateESP()
        task.spawn(espLoop)
    else
        espToggleBtn.Text = "👁️ Включить ESP"
        espToggleBtn.BackgroundColor3 = Color3.fromRGB(0,150,200)
        clearESP()
    end
end)

game.Players.PlayerAdded:Connect(function(plr)
    if espEnabled then
        task.wait(1)
        createESPForPlayer(plr)
    end
end)

-- ==================== НЕВИДИМОСТЬ ====================
local invisEnabled = false
local invisConnections = {}

local function setPartsTransparency(character, trans)
    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            part.Transparency = trans
        end
        if part:IsA("Accessory") then
            local handle = part:FindFirstChild("Handle")
            if handle and handle:IsA("BasePart") then
                handle.Transparency = trans
            end
        end
    end
end

local function applyInvisibility()
    if not character then return end
    setPartsTransparency(character, 1)
    local conn = character.DescendantAdded:Connect(function(part)
        if invisEnabled and part:IsA("BasePart") then
            part.Transparency = 1
        end
    end)
    table.insert(invisConnections, conn)
end

local function removeInvisibility()
    if not character then return end
    setPartsTransparency(character, 0)
    for _, conn in ipairs(invisConnections) do
        conn:Disconnect()
    end
    invisConnections = {}
end

invisToggleBtn.MouseButton1Click:Connect(function()
    invisEnabled = not invisEnabled
    if invisEnabled then
        invisToggleBtn.Text = "👻 Выключить невидимость"
        invisToggleBtn.BackgroundColor3 = Color3.fromRGB(200,50,50)
        applyInvisibility()
    else
        invisToggleBtn.Text = "👻 Включить невидимость"
        invisToggleBtn.BackgroundColor3 = Color3.fromRGB(150,50,200)
        removeInvisibility()
    end
end)

-- ==================== ТЕЛЕПОРТ ====================
local spawnPoint = nil

local function teleportTo(point)
    if not point then return end
    local char = player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if hrp then
        hrp.CFrame = CFrame.new(point)
    end
end

setPointBtn.MouseButton1Click:Connect(function()
    local char = player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if hrp then
        spawnPoint = hrp.Position
        pointCoordLabel.Text = string.format("%.1f, %.1f, %.1f", spawnPoint.X, spawnPoint.Y, spawnPoint.Z)
    end
end)

tpToPointBtn.MouseButton1Click:Connect(function()
    if spawnPoint then
        teleportTo(spawnPoint)
    else
        pointCoordLabel.Text = "⚠️ нет точки!"
        task.wait(1.5)
        pointCoordLabel.Text = spawnPoint and string.format("%.1f, %.1f, %.1f", spawnPoint.X, spawnPoint.Y, spawnPoint.Z) or "нет точки"
    end
end)

tpToPlayerBtn.MouseButton1Click:Connect(function()
    local targetName = playerNameBox.Text
    if targetName == "" then
        playerNameBox.Text = "введите ник!"
        task.wait(1)
        playerNameBox.Text = ""
        return
    end
    local target = nil
    for _, plr in ipairs(game.Players:GetPlayers()) do
        if plr.Name:lower() == targetName:lower() then
            target = plr
            break
        end
    end
    if target and target.Character then
        local hrp = target.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            teleportTo(hrp.Position)
            playerNameBox.Text = "телепорт успешен!"
            task.wait(1)
            playerNameBox.Text = ""
        else
            playerNameBox.Text = "игрок без HRP!"
            task.wait(1)
            playerNameBox.Text = ""
        end
    else
        playerNameBox.Text = "игрок не найден!"
        task.wait(1)
        playerNameBox.Text = ""
    end
end)

-- ==================== ОБРАБОТЧИК ПЕРЕРОЖДЕНИЯ ====================
player.CharacterAdded:Connect(function(newChar)
    character = newChar
    humanoid = character:WaitForChild("Humanoid")
    rootPart = character:WaitForChild("HumanoidRootPart")
    if isFlying then
        disableFly()
        enableFly()
    end
    if isNoclip then
        disableNoclip()
        enableNoclip()
    end
    if invisEnabled then
        removeInvisibility()
        applyInvisibility()
    end
    if espEnabled then
        updateESP()
    end
end)

-- ==================== АНИМАЦИИ ====================
local function setAllTransparency(obj, value)
    for _, child in ipairs(obj:GetDescendants()) do
        if child:IsA("Frame") or child:IsA("ImageLabel") then
            child.BackgroundTransparency = value
        elseif child:IsA("TextLabel") or child:IsA("TextButton") then
            child.TextTransparency = value
            child.BackgroundTransparency = value
        end
    end
    if obj:IsA("Frame") or obj:IsA("ImageLabel") then
        obj.BackgroundTransparency = value
    elseif obj:IsA("TextLabel") or obj:IsA("TextButton") then
        obj.TextTransparency = value
        obj.BackgroundTransparency = value
    end
end

local function fadeInGUI(duration)
    mainFrame.Visible = true
    setAllTransparency(mainFrame, 1)
    for _, child in ipairs(mainFrame:GetDescendants()) do
        if child:IsA("Frame") or child:IsA("ImageLabel") then
            local tween = tweenService:Create(child, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0})
            tween:Play()
        elseif child:IsA("TextLabel") or child:IsA("TextButton") then
            local t1 = tweenService:Create(child, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0})
            local t2 = tweenService:Create(child, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0})
            t1:Play()
            t2:Play()
        end
    end
    local tMain = tweenService:Create(mainFrame, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0})
    tMain:Play()
end

local function fadeOutGUI(duration)
    for _, child in ipairs(mainFrame:GetDescendants()) do
        if child:IsA("Frame") or child:IsA("ImageLabel") then
            local tween = tweenService:Create(child, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1})
            tween:Play()
        elseif child:IsA("TextLabel") or child:IsA("TextButton") then
            local t1 = tweenService:Create(child, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 1})
            local t2 = tweenService:Create(child, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1})
            t1:Play()
            t2:Play()
        end
    end
    local tMain = tweenService:Create(mainFrame, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1})
    tMain:Play()
    tMain.Completed:Wait()
    mainFrame.Visible = false
end

closeButton.MouseButton1Click:Connect(function()
    fadeOutGUI(0.4)
end)

userInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.G then
        if not mainFrame.Visible then
            fadeInGUI(0.4)
        end
    end
end)

-- ==================== ПЕРЕТАСКИВАНИЕ ====================
local dragging = false
local dragStart, startPos

dragFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

dragFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement and dragging then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
                                       startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- ==================== КЛАВИШИ ДЛЯ ПОЛЁТА ====================
userInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    local key = input.KeyCode
    if key == Enum.KeyCode.W then keys.W = true end
    if key == Enum.KeyCode.A then keys.A = true end
    if key == Enum.KeyCode.S then keys.S = true end
    if key == Enum.KeyCode.D then keys.D = true end
    if key == Enum.KeyCode.Space then keys.Space = true end
    if key == Enum.KeyCode.LeftShift or key == Enum.KeyCode.RightShift then keys.Shift = true end
end)

userInputService.InputEnded:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    local key = input.KeyCode
    if key == Enum.KeyCode.W then keys.W = false end
    if key == Enum.KeyCode.A then keys.A = false end
    if key == Enum.KeyCode.S then keys.S = false end
    if key == Enum.KeyCode.D then keys.D = false end
    if key == Enum.KeyCode.Space then keys.Space = false end
    if key == Enum.KeyCode.LeftShift or key == Enum.KeyCode.RightShift then keys.Shift = false end
end)

-- ==================== СТАРТ ====================
disableNoclip()
if isFlying then disableFly() end

print("🚀 Космический хаб готов! Нажми G, чтобы показать/скрыть.")

-- ╔══════════════════════════════════════════════════════════╗
-- ║  FLY CONTROL PRO - MOBILE EDITION                        ║
-- ║  Professional ESP & Flight System                        ║
-- ╚══════════════════════════════════════════════════════════╝

local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")

local speaker = Players.LocalPlayer

-- ═══════════════════════════════════════════════════════════
-- FUNCIÓN PARA GENERAR COLOR ÚNICO POR JUGADOR
-- ═══════════════════════════════════════════════════════════

local function getPlayerColor(player)
    local userId = player.UserId
    local hue = (userId * 137.508) % 360
    
    local function hsvToRgb(h, s, v)
        local c = v * s
        local x = c * (1 - math.abs((h / 60) % 2 - 1))
        local m = v - c
        
        local r, g, b
        if h < 60 then
            r, g, b = c, x, 0
        elseif h < 120 then
            r, g, b = x, c, 0
        elseif h < 180 then
            r, g, b = 0, c, x
        elseif h < 240 then
            r, g, b = 0, x, c
        elseif h < 300 then
            r, g, b = x, 0, c
        else
            r, g, b = c, 0, x
        end
        
        return Color3.new(r + m, g + m, b + m)
    end
    
    return hsvToRgb(hue, 0.8, 1)
end

local function getTeamColor(player)
    if player.Team then
        return player.Team.TeamColor.Color
    else
        return Color3.fromRGB(150, 150, 150)
    end
end

local function blendColorWithHealth(baseColor, healthPercent)
    local healthColor
    if healthPercent > 0.6 then
        healthColor = Color3.fromRGB(100, 255, 100)
    elseif healthPercent > 0.3 then
        healthColor = Color3.fromRGB(255, 255, 100)
    else
        healthColor = Color3.fromRGB(255, 100, 100)
    end
    
    return Color3.new(
        baseColor.R * 0.6 + healthColor.R * 0.4,
        baseColor.G * 0.6 + healthColor.G * 0.4,
        baseColor.B * 0.6 + healthColor.B * 0.4
    )
end

-- ═══════════════════════════════════════════════════════════
-- CREAR GUI PRINCIPAL
-- ═══════════════════════════════════════════════════════════

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FlyControlPro"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = speaker:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 280, 0, 445)
MainFrame.Position = UDim2.new(0.5, -140, 0.5, -222)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

local BorderFrame = Instance.new("Frame")
BorderFrame.Name = "Border"
BorderFrame.Size = UDim2.new(1, 4, 1, 4)
BorderFrame.Position = UDim2.new(0, -2, 0, -2)
BorderFrame.BackgroundColor3 = Color3.fromRGB(0, 255, 255)
BorderFrame.BackgroundTransparency = 0.5
BorderFrame.BorderSizePixel = 0
BorderFrame.ZIndex = 0
BorderFrame.Parent = MainFrame

local BorderCorner = Instance.new("UICorner")
BorderCorner.CornerRadius = UDim.new(0, 14)
BorderCorner.Parent = BorderFrame

local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 12)
HeaderCorner.Parent = Header

local HeaderLine = Instance.new("Frame")
HeaderLine.Name = "HeaderLine"
HeaderLine.Size = UDim2.new(1, 0, 0, 2)
HeaderLine.Position = UDim2.new(0, 0, 1, -2)
HeaderLine.BackgroundColor3 = Color3.fromRGB(0, 255, 255)
HeaderLine.BorderSizePixel = 0
HeaderLine.Parent = Header

local Logo = Instance.new("TextLabel")
Logo.Name = "Logo"
Logo.Size = UDim2.new(0, 35, 0, 35)
Logo.Position = UDim2.new(0, 8, 0, 8)
Logo.BackgroundTransparency = 1
Logo.Text = "⚡"
Logo.TextColor3 = Color3.fromRGB(0, 255, 255)
Logo.TextSize = 28
Logo.Font = Enum.Font.GothamBold
Logo.Parent = Header

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(0, 120, 0, 18)
Title.Position = UDim2.new(0, 48, 0, 8)
Title.BackgroundTransparency = 1
Title.Text = "FLY CONTROL"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 14
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Subtitle = Instance.new("TextLabel")
Subtitle.Name = "Subtitle"
Subtitle.Size = UDim2.new(0, 120, 0, 14)
Subtitle.Position = UDim2.new(0, 48, 0, 28)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "MOBILE EDITION"
Subtitle.TextColor3 = Color3.fromRGB(0, 255, 255)
Subtitle.TextSize = 10
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.Parent = Header

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 32, 0, 32)
CloseButton.Position = UDim2.new(1, -40, 0, 9)
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 60, 80)
CloseButton.Text = "✕"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 16
CloseButton.Font = Enum.Font.GothamBold
CloseButton.BorderSizePixel = 0
CloseButton.Parent = Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 8)
CloseCorner.Parent = CloseButton

local FloatingButton = Instance.new("TextButton")
FloatingButton.Name = "FloatingButton"
FloatingButton.Size = UDim2.new(0, 60, 0, 60)
FloatingButton.Position = UDim2.new(0, 20, 0, 100)
FloatingButton.BackgroundColor3 = Color3.fromRGB(0, 255, 255)
FloatingButton.Text = "⚡"
FloatingButton.TextColor3 = Color3.fromRGB(15, 15, 25)
FloatingButton.TextSize = 28
FloatingButton.Font = Enum.Font.GothamBold
FloatingButton.BorderSizePixel = 0
FloatingButton.Visible = false
FloatingButton.Active = true
FloatingButton.Parent = ScreenGui

local FloatingCorner = Instance.new("UICorner")
FloatingCorner.CornerRadius = UDim.new(1, 0)
FloatingCorner.Parent = FloatingButton

local FloatingBorder = Instance.new("UIStroke")
FloatingBorder.Color = Color3.fromRGB(255, 255, 255)
FloatingBorder.Thickness = 3
FloatingBorder.Parent = FloatingButton

local dragging = false
local dragInput, dragStart, startPos

FloatingButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = FloatingButton.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

FloatingButton.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        FloatingButton.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Size = UDim2.new(1, -16, 1, -60)
ContentFrame.Position = UDim2.new(0, 8, 0, 55)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame

-- ═══════════════════════════════════════════════════════════
-- SECCIÓN FLY
-- ═══════════════════════════════════════════════════════════

local FlyLabel = Instance.new("TextLabel")
FlyLabel.Name = "FlyLabel"
FlyLabel.Size = UDim2.new(1, 0, 0, 22)
FlyLabel.Position = UDim2.new(0, 0, 0, 0)
FlyLabel.BackgroundTransparency = 1
FlyLabel.Text = "⚡ FLIGHT SYSTEM"
FlyLabel.TextColor3 = Color3.fromRGB(0, 255, 255)
FlyLabel.TextSize = 12
FlyLabel.Font = Enum.Font.GothamBold
FlyLabel.TextXAlignment = Enum.TextXAlignment.Left
FlyLabel.Parent = ContentFrame

local FlyDivider = Instance.new("Frame")
FlyDivider.Size = UDim2.new(1, 0, 0, 1)
FlyDivider.Position = UDim2.new(0, 0, 0, 24)
FlyDivider.BackgroundColor3 = Color3.fromRGB(0, 255, 255)
FlyDivider.BackgroundTransparency = 0.5
FlyDivider.BorderSizePixel = 0
FlyDivider.Parent = ContentFrame

local FlyButton = Instance.new("TextButton")
FlyButton.Name = "FlyButton"
FlyButton.Size = UDim2.new(1, 0, 0, 38)
FlyButton.Position = UDim2.new(0, 0, 0, 30)
FlyButton.BackgroundColor3 = Color3.fromRGB(80, 120, 255)
FlyButton.Text = "  FLY"
FlyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
FlyButton.TextSize = 14
FlyButton.Font = Enum.Font.GothamBold
FlyButton.TextXAlignment = Enum.TextXAlignment.Left
FlyButton.BorderSizePixel = 0
FlyButton.Parent = ContentFrame

local FlyCorner = Instance.new("UICorner")
FlyCorner.CornerRadius = UDim.new(0, 8)
FlyCorner.Parent = FlyButton

local FlyIcon = Instance.new("TextLabel")
FlyIcon.Size = UDim2.new(0, 25, 0, 25)
FlyIcon.Position = UDim2.new(1, -30, 0.5, -12)
FlyIcon.BackgroundTransparency = 1
FlyIcon.Text = "✈"
FlyIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
FlyIcon.TextSize = 18
FlyIcon.Font = Enum.Font.GothamBold
FlyIcon.Parent = FlyButton

local UpButton = Instance.new("TextButton")
UpButton.Name = "UpButton"
UpButton.Size = UDim2.new(0.48, 0, 0, 34)
UpButton.Position = UDim2.new(0, 0, 0, 75)
UpButton.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
UpButton.Text = "↑ UP"
UpButton.TextColor3 = Color3.fromRGB(200, 200, 200)
UpButton.TextSize = 13
UpButton.Font = Enum.Font.GothamBold
UpButton.BorderSizePixel = 0
UpButton.Parent = ContentFrame

local UpCorner = Instance.new("UICorner")
UpCorner.CornerRadius = UDim.new(0, 7)
UpCorner.Parent = UpButton

local DownButton = Instance.new("TextButton")
DownButton.Name = "DownButton"
DownButton.Size = UDim2.new(0.48, 0, 0, 34)
DownButton.Position = UDim2.new(0.52, 0, 0, 75)
DownButton.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
DownButton.Text = "↓ DOWN"
DownButton.TextColor3 = Color3.fromRGB(200, 200, 200)
DownButton.TextSize = 13
DownButton.Font = Enum.Font.GothamBold
DownButton.BorderSizePixel = 0
DownButton.Parent = ContentFrame

local DownCorner = Instance.new("UICorner")
DownCorner.CornerRadius = UDim.new(0, 7)
DownCorner.Parent = DownButton

local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(0, 60, 0, 28)
SpeedLabel.Position = UDim2.new(0, 0, 0, 116)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Text = "SPEED:"
SpeedLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
SpeedLabel.TextSize = 11
SpeedLabel.Font = Enum.Font.GothamBold
SpeedLabel.TextXAlignment = Enum.TextXAlignment.Left
SpeedLabel.Parent = ContentFrame

-- Convertir SpeedValue de TextLabel a TextBox para permitir entrada manual
local SpeedValue = Instance.new("TextBox")
SpeedValue.Name = "SpeedValue"
SpeedValue.Size = UDim2.new(0, 50, 0, 28)
SpeedValue.Position = UDim2.new(0.5, -25, 0, 116)
SpeedValue.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
SpeedValue.Text = "1"
SpeedValue.TextColor3 = Color3.fromRGB(0, 255, 255)
SpeedValue.TextSize = 14
SpeedValue.Font = Enum.Font.GothamBold
SpeedValue.BorderSizePixel = 2
SpeedValue.BorderColor3 = Color3.fromRGB(0, 255, 255)
SpeedValue.TextEditable = true
SpeedValue.ClearTextOnFocus = false
SpeedValue.PlaceholderText = "0.1"
SpeedValue.Parent = ContentFrame

local SpeedCorner = Instance.new("UICorner")
SpeedCorner.CornerRadius = UDim.new(0, 7)
SpeedCorner.Parent = SpeedValue

local MinusButton = Instance.new("TextButton")
MinusButton.Name = "MinusButton"
MinusButton.Size = UDim2.new(0, 34, 0, 28)
MinusButton.Position = UDim2.new(0.5, -63, 0, 116)
MinusButton.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
MinusButton.Text = "−"
MinusButton.TextColor3 = Color3.fromRGB(255, 100, 100)
MinusButton.TextSize = 16
MinusButton.Font = Enum.Font.GothamBold
MinusButton.BorderSizePixel = 0
MinusButton.Parent = ContentFrame

local MinusCorner = Instance.new("UICorner")
MinusCorner.CornerRadius = UDim.new(0, 7)
MinusCorner.Parent = MinusButton

local PlusButton = Instance.new("TextButton")
PlusButton.Name = "PlusButton"
PlusButton.Size = UDim2.new(0, 34, 0, 28)
PlusButton.Position = UDim2.new(0.5, 29, 0, 116)
PlusButton.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
PlusButton.Text = "+"
PlusButton.TextColor3 = Color3.fromRGB(100, 255, 100)
PlusButton.TextSize = 16
PlusButton.Font = Enum.Font.GothamBold
PlusButton.BorderSizePixel = 0
PlusButton.Parent = ContentFrame

local PlusCorner = Instance.new("UICorner")
PlusCorner.CornerRadius = UDim.new(0, 7)
PlusCorner.Parent = PlusButton

-- Adding Walk Speed System section
-- ═══════════════════════════════════════════════════════════
-- SECCIÓN WALK SPEED
-- ═══════════════════════════════════════════════════════════

local WalkSpeedLabel = Instance.new("TextLabel")
WalkSpeedLabel.Size = UDim2.new(0, 80, 0, 28)
WalkSpeedLabel.Position = UDim2.new(0, 0, 0, 150)
WalkSpeedLabel.BackgroundTransparency = 1
WalkSpeedLabel.Text = "WALK SPEED:"
WalkSpeedLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
WalkSpeedLabel.TextSize = 11
WalkSpeedLabel.Font = Enum.Font.GothamBold
WalkSpeedLabel.TextXAlignment = Enum.TextXAlignment.Left
WalkSpeedLabel.Parent = ContentFrame

local WalkSpeedValue = Instance.new("TextBox")
WalkSpeedValue.Name = "WalkSpeedValue"
WalkSpeedValue.Size = UDim2.new(0, 50, 0, 28)
WalkSpeedValue.Position = UDim2.new(0.5, -25, 0, 150)
WalkSpeedValue.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
WalkSpeedValue.Text = "16"
WalkSpeedValue.TextColor3 = Color3.fromRGB(0, 255, 255)
WalkSpeedValue.TextSize = 14
WalkSpeedValue.Font = Enum.Font.GothamBold
WalkSpeedValue.BorderSizePixel = 2
WalkSpeedValue.BorderColor3 = Color3.fromRGB(0, 255, 255)
WalkSpeedValue.TextEditable = true
WalkSpeedValue.ClearTextOnFocus = false
WalkSpeedValue.PlaceholderText = "16"
WalkSpeedValue.Parent = ContentFrame

local WalkSpeedCorner = Instance.new("UICorner")
WalkSpeedCorner.CornerRadius = UDim.new(0, 7)
WalkSpeedCorner.Parent = WalkSpeedValue

local WalkMinusButton = Instance.new("TextButton")
WalkMinusButton.Name = "WalkMinusButton"
WalkMinusButton.Size = UDim2.new(0, 34, 0, 28)
WalkMinusButton.Position = UDim2.new(0.5, -63, 0, 150)
WalkMinusButton.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
WalkMinusButton.Text = "−"
WalkMinusButton.TextColor3 = Color3.fromRGB(255, 100, 100)
WalkMinusButton.TextSize = 16
WalkMinusButton.Font = Enum.Font.GothamBold
WalkMinusButton.BorderSizePixel = 0
WalkMinusButton.Parent = ContentFrame

local WalkMinusCorner = Instance.new("UICorner")
WalkMinusCorner.CornerRadius = UDim.new(0, 7)
WalkMinusCorner.Parent = WalkMinusButton

local WalkPlusButton = Instance.new("TextButton")
WalkPlusButton.Name = "WalkPlusButton"
WalkPlusButton.Size = UDim2.new(0, 34, 0, 28)
WalkPlusButton.Position = UDim2.new(0.5, 29, 0, 150)
WalkPlusButton.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
WalkPlusButton.Text = "+"
WalkPlusButton.TextColor3 = Color3.fromRGB(100, 255, 100)
WalkPlusButton.TextSize = 16
WalkPlusButton.Font = Enum.Font.GothamBold
WalkPlusButton.BorderSizePixel = 0
WalkPlusButton.Parent = ContentFrame

local WalkPlusCorner = Instance.new("UICorner")
WalkPlusCorner.CornerRadius = UDim.new(0, 7)
WalkPlusCorner.Parent = WalkPlusButton

-- ═══════════════════════════════════════════════════════════
-- SECCIÓN ESP
-- ═══════════════════════════════════════════════════════════

local EspLabel = Instance.new("TextLabel")
EspLabel.Name = "EspLabel"
EspLabel.Size = UDim2.new(1, 0, 0, 22)
EspLabel.Position = UDim2.new(0, 0, 0, 189) -- Adjusted position to make room for walk speed
EspLabel.BackgroundTransparency = 1
EspLabel.Text = "👁 ESP SYSTEM"
EspLabel.TextColor3 = Color3.fromRGB(255, 0, 255)
EspLabel.TextSize = 12
EspLabel.Font = Enum.Font.GothamBold
EspLabel.TextXAlignment = Enum.TextXAlignment.Left
EspLabel.Parent = ContentFrame

local EspDivider = Instance.new("Frame")
EspDivider.Size = UDim2.new(1, 0, 0, 1)
EspDivider.Position = UDim2.new(0, 0, 0, 211) -- Adjusted position
EspDivider.BackgroundColor3 = Color3.fromRGB(255, 0, 255)
EspDivider.BackgroundTransparency = 0.5
EspDivider.BorderSizePixel = 0
EspDivider.Parent = ContentFrame

local EspPlayersButton = Instance.new("TextButton")
EspPlayersButton.Name = "EspPlayersButton"
EspPlayersButton.Size = UDim2.new(1, 0, 0, 38)
EspPlayersButton.Position = UDim2.new(0, 0, 0, 217) -- Adjusted position
EspPlayersButton.BackgroundColor3 = Color3.fromRGB(255, 80, 150)
EspPlayersButton.Text = "  PLAYERS ESP"
EspPlayersButton.TextColor3 = Color3.fromRGB(255, 255, 255)
EspPlayersButton.TextSize = 13
EspPlayersButton.Font = Enum.Font.GothamBold
EspPlayersButton.TextXAlignment = Enum.TextXAlignment.Left
EspPlayersButton.BorderSizePixel = 0
EspPlayersButton.Parent = ContentFrame

local EspPlayersCorner = Instance.new("UICorner")
EspPlayersCorner.CornerRadius = UDim.new(0, 8)
EspPlayersCorner.Parent = EspPlayersButton

local EspPlayersIcon = Instance.new("TextLabel")
EspPlayersIcon.Size = UDim2.new(0, 25, 0, 25)
EspPlayersIcon.Position = UDim2.new(1, -30, 0.5, -12)
EspPlayersIcon.BackgroundTransparency = 1
EspPlayersIcon.Text = "👤"
EspPlayersIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
EspPlayersIcon.TextSize = 16
EspPlayersIcon.Font = Enum.Font.GothamBold
EspPlayersIcon.Parent = EspPlayersButton

local EspTeamButton = Instance.new("TextButton")
EspTeamButton.Name = "EspTeamButton"
EspTeamButton.Size = UDim2.new(1, 0, 0, 38)
EspTeamButton.Position = UDim2.new(0, 0, 0, 262) -- Adjusted position
EspTeamButton.BackgroundColor3 = Color3.fromRGB(150, 100, 255)
EspTeamButton.Text = "  TEAM ESP"
EspTeamButton.TextColor3 = Color3.fromRGB(255, 255, 255)
EspTeamButton.TextSize = 13
EspTeamButton.Font = Enum.Font.GothamBold
EspTeamButton.TextXAlignment = Enum.TextXAlignment.Left
EspTeamButton.BorderSizePixel = 0
EspTeamButton.Parent = ContentFrame

local EspTeamCorner = Instance.new("UICorner")
EspTeamCorner.CornerRadius = UDim.new(0, 8)
EspTeamCorner.Parent = EspTeamButton

local EspTeamIcon = Instance.new("TextLabel")
EspTeamIcon.Size = UDim2.new(0, 25, 0, 25)
EspTeamIcon.Position = UDim2.new(1, -30, 0.5, -12)
EspTeamIcon.BackgroundTransparency = 1
EspTeamIcon.Text = "👥"
EspTeamIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
EspTeamIcon.TextSize = 16
EspTeamIcon.Font = Enum.Font.GothamBold
EspTeamIcon.Parent = EspTeamButton

local ViewHealthButton = Instance.new("TextButton")
ViewHealthButton.Name = "ViewHealthButton"
ViewHealthButton.Size = UDim2.new(1, 0, 0, 38)
ViewHealthButton.Position = UDim2.new(0, 0, 0, 307) -- Adjusted position
ViewHealthButton.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
ViewHealthButton.Text = "  VER VIDA"
ViewHealthButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ViewHealthButton.TextSize = 13
ViewHealthButton.Font = Enum.Font.GothamBold
ViewHealthButton.TextXAlignment = Enum.TextXAlignment.Left
ViewHealthButton.BorderSizePixel = 0
ViewHealthButton.Parent = ContentFrame

local ViewHealthCorner = Instance.new("UICorner")
ViewHealthCorner.CornerRadius = UDim.new(0, 8)
ViewHealthCorner.Parent = ViewHealthButton

local ViewHealthIcon = Instance.new("TextLabel")
ViewHealthIcon.Size = UDim2.new(0, 25, 0, 25)
ViewHealthIcon.Position = UDim2.new(1, -30, 0.5, -12)
ViewHealthIcon.BackgroundTransparency = 1
ViewHealthIcon.Text = "❤"
ViewHealthIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
ViewHealthIcon.TextSize = 16
ViewHealthIcon.Font = Enum.Font.GothamBold
ViewHealthIcon.Parent = ViewHealthButton

local EspObjectsButton = Instance.new("TextButton")
EspObjectsButton.Name = "EspObjectsButton"
EspObjectsButton.Size = UDim2.new(1, 0, 0, 38)
EspObjectsButton.Position = UDim2.new(0, 0, 0, 352) -- Adjusted position
EspObjectsButton.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
EspObjectsButton.Text = "  OBJECTS ESP"
EspObjectsButton.TextColor3 = Color3.fromRGB(255, 255, 255)
EspObjectsButton.TextSize = 13
EspObjectsButton.Font = Enum.Font.GothamBold
EspObjectsButton.TextXAlignment = Enum.TextXAlignment.Left
EspObjectsButton.BorderSizePixel = 0
EspObjectsButton.Parent = ContentFrame

local EspObjectsCorner = Instance.new("UICorner")
EspObjectsCorner.CornerRadius = UDim.new(0, 8)
EspObjectsCorner.Parent = EspObjectsButton

local EspObjectsIcon = Instance.new("TextLabel")
EspObjectsIcon.Size = UDim2.new(0, 25, 0, 25)
EspObjectsIcon.Position = UDim2.new(1, -30, 0.5, -12)
EspObjectsIcon.BackgroundTransparency = 1
EspObjectsIcon.Text = "📦"
EspObjectsIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
EspObjectsIcon.TextSize = 16
EspObjectsIcon.Font = Enum.Font.GothamBold
EspObjectsIcon.Parent = EspObjectsButton

-- ═══════════════════════════════════════════════════════════
-- VARIABLES DE CONTROL CON SISTEMA DE VUELO ORIGINAL
-- ═══════════════════════════════════════════════════════════

local nowe = false
local speeds = 1
local walkSpeed = 16 -- Added walk speed variable (default Roblox walk speed)
local tpwalking = false
local espPlayersEnabled = false
local espTeamEnabled = false
local viewHealthEnabled = false
local espObjectsEnabled = false
local espPlayerItems = {}
local espTeamItems = {}
local espObjectItems = {}
local flyConnections = {}
local characterConnections = {}

-- Variables para auto-incremento/decremento
local plusHolding = false
local minusHolding = false
local walkPlusHolding = false -- Added for walk speed
local walkMinusHolding = false -- Added for walk speed
local holdConnection

-- ═══════════════════════════════════════════════════════════
-- SISTEMA DE VUELO ORIGINAL (R6 Y R15)
-- ═══════════════════════════════════════════════════════════

local function disableFly()
    if nowe == true then
        nowe = false
        tpwalking = false
        
        if speaker.Character and speaker.Character:FindFirstChildWhichIsA("Humanoid") then
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,true)
            speaker.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
            
            speaker.Character.Humanoid.PlatformStand = false
            speaker.Character.Animate.Disabled = false
            
            if speaker.Character:FindFirstChild("Torso") then
                local torso = speaker.Character.Torso
                if torso:FindFirstChild("BodyGyro") then torso.BodyGyro:Destroy() end
                if torso:FindFirstChild("BodyVelocity") then torso.BodyVelocity:Destroy() end
            elseif speaker.Character:FindFirstChild("UpperTorso") then
                local upperTorso = speaker.Character.UpperTorso
                if upperTorso:FindFirstChild("BodyGyro") then upperTorso.BodyGyro:Destroy() end
                if upperTorso:FindFirstChild("BodyVelocity") then upperTorso.BodyVelocity:Destroy() end
            end
        end
    end
end

FlyButton.MouseButton1Down:Connect(function()
    if nowe == true then
        nowe = false
        
        TweenService:Create(FlyButton, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(80, 120, 255)}):Play()
        FlyButton.Text = "  FLY"
        
        if speaker.Character and speaker.Character:FindFirstChildWhichIsA("Humanoid") then
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,true)
            speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,true)
            speaker.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
        end
    else 
        nowe = true
        
        TweenService:Create(FlyButton, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(255, 80, 80)}):Play()
        FlyButton.Text = "  STOP"
        
        for i = 1, speeds do
            spawn(function()
                local hb = RunService.Heartbeat
                tpwalking = true
                local chr = speaker.Character
                local hum = chr and chr:FindFirstChildWhichIsA("Humanoid")
                while tpwalking and hb:Wait() and chr and hum and hum.Parent do
                    if hum.MoveDirection.Magnitude > 0 then
                        chr:TranslateBy(hum.MoveDirection)
                    end
                end
            end)
        end
        
        speaker.Character.Animate.Disabled = true
        local Char = speaker.Character
        local Hum = Char:FindFirstChildOfClass("Humanoid") or Char:FindFirstChildOfClass("AnimationController")
        
        for i,v in next, Hum:GetPlayingAnimationTracks() do
            v:AdjustSpeed(0)
        end
        
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics,false)
        speaker.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming,false)
        speaker.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
    end
    
    if speaker.Character:FindFirstChildOfClass("Humanoid").RigType == Enum.HumanoidRigType.R6 then
        local plr = speaker
        local torso = plr.Character.Torso
        local flying = true
        local deb = true
        local ctrl = {f = 0, b = 0, l = 0, r = 0}
        local lastctrl = {f = 0, b = 0, l = 0, r = 0}
        local maxspeed = 50
        local speed = 0
        local bg = Instance.new("BodyGyro", torso)
        bg.P = 9e4
        bg.maxTorque = Vector3.new(9e9, 9e9, 9e9)
        bg.cframe = torso.CFrame
        local bv = Instance.new("BodyVelocity", torso)
        bv.velocity = Vector3.new(0,0.1,0)
        bv.maxForce = Vector3.new(9e9, 9e9, 9e9)
        if nowe == true then
            plr.Character.Humanoid.PlatformStand = true
        end
        while nowe == true or speaker.Character.Humanoid.Health == 0 do
            RunService.RenderStepped:Wait()
            
            if ctrl.l + ctrl.r ~= 0 or ctrl.f + ctrl.b ~= 0 then
                speed = speed+.5+(speed/maxspeed)
                if speed > maxspeed then
                    speed = maxspeed
                end
            elseif not (ctrl.l + ctrl.r ~= 0 or ctrl.f + ctrl.b ~= 0) and speed ~= 0 then
                speed = speed-1
                if speed < 0 then
                    speed = 0
                end
            end
            if (ctrl.l + ctrl.r) ~= 0 or (ctrl.f + ctrl.b) ~= 0 then
                bv.velocity = ((Workspace.CurrentCamera.CoordinateFrame.lookVector * (ctrl.f+ctrl.b)) + ((Workspace.CurrentCamera.CoordinateFrame * CFrame.new(ctrl.l+ctrl.r,(ctrl.f+ctrl.b)*.2,0).p) - Workspace.CurrentCamera.CoordinateFrame.p))*speed
                lastctrl = {f = ctrl.f, b = ctrl.b, l = ctrl.l, r = ctrl.r}
            elseif (ctrl.l + ctrl.r) == 0 and (ctrl.f + ctrl.b) == 0 and speed ~= 0 then
                bv.velocity = ((Workspace.CurrentCamera.CoordinateFrame.lookVector * (lastctrl.f+lastctrl.b)) + ((Workspace.CurrentCamera.CoordinateFrame * CFrame.new(lastctrl.l+lastctrl.r,(lastctrl.f+lastctrl.b)*.2,0).p) - Workspace.CurrentCamera.CoordinateFrame.p))*speed
            else
                bv.velocity = Vector3.new(0,0,0)
            end
            bg.cframe = Workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(-math.rad((ctrl.f+ctrl.b)*50*speed/maxspeed),0,0)
        end
        ctrl = {f = 0, b = 0, l = 0, r = 0}
        lastctrl = {f = 0, b = 0, l = 0, r = 0}
        speed = 0
        bg:Destroy()
        bv:Destroy()
        plr.Character.Humanoid.PlatformStand = false
        speaker.Character.Animate.Disabled = false
        tpwalking = false
    else
        local plr = speaker
        local UpperTorso = plr.Character.UpperTorso
        local flying = true
        local deb = true
        local ctrl = {f = 0, b = 0, l = 0, r = 0}
        local lastctrl = {f = 0, b = 0, l = 0, r = 0}
        local maxspeed = 50
        local speed = 0
        local bg = Instance.new("BodyGyro", UpperTorso)
        bg.P = 9e4
        bg.maxTorque = Vector3.new(9e9, 9e9, 9e9)
        bg.cframe = UpperTorso.CFrame
        local bv = Instance.new("BodyVelocity", UpperTorso)
        bv.velocity = Vector3.new(0,0.1,0)
        bv.maxForce = Vector3.new(9e9, 9e9, 9e9)
        if nowe == true then
            plr.Character.Humanoid.PlatformStand = true
        end
        while nowe == true or speaker.Character.Humanoid.Health == 0 do
            wait()
            if ctrl.l + ctrl.r ~= 0 or ctrl.f + ctrl.b ~= 0 then
                speed = speed+.5+(speed/maxspeed)
                if speed > maxspeed then
                    speed = maxspeed
                end
            elseif not (ctrl.l + ctrl.r ~= 0 or ctrl.f + ctrl.b ~= 0) and speed ~= 0 then
                speed = speed-1
                if speed < 0 then
                    speed = 0
                end
            end
            if (ctrl.l + ctrl.r) ~= 0 or (ctrl.f + ctrl.b) ~= 0 then
                bv.velocity = ((Workspace.CurrentCamera.CoordinateFrame.lookVector * (ctrl.f+ctrl.b)) + ((Workspace.CurrentCamera.CoordinateFrame * CFrame.new(ctrl.l+ctrl.r,(ctrl.f+ctrl.b)*.2,0).p) - Workspace.CurrentCamera.CoordinateFrame.p))*speed
                lastctrl = {f = ctrl.f, b = ctrl.b, l = ctrl.l, r = ctrl.r}
            elseif (ctrl.l + ctrl.r) == 0 and (ctrl.f + ctrl.b) == 0 and speed ~= 0 then
                bv.velocity = ((Workspace.CurrentCamera.CoordinateFrame.lookVector * (lastctrl.f+lastctrl.b)) + ((Workspace.CurrentCamera.CoordinateFrame * CFrame.new(lastctrl.l+lastctrl.r,(lastctrl.f+lastctrl.b)*.2,0).p) - Workspace.CurrentCamera.CoordinateFrame.p))*speed
            else
                bv.velocity = Vector3.new(0,0,0)
            end
            bg.cframe = Workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(-math.rad((ctrl.f+ctrl.b)*50*speed/maxspeed),0,0)
        end
        ctrl = {f = 0, b = 0, l = 0, r = 0}
        lastctrl = {f = 0, b = 0, l = 0, r = 0}
        speed = 0
        bg:Destroy()
        bv:Destroy()
        plr.Character.Humanoid.PlatformStand = false
        speaker.Character.Animate.Disabled = false
        tpwalking = false
    end
end)

-- Botones UP y DOWN con el sistema original
local tis
UpButton.MouseButton1Down:Connect(function()
    tis = UpButton.MouseEnter:Connect(function()
        while tis do
            wait()
            if speaker.Character and speaker.Character:FindFirstChild("HumanoidRootPart") then
                speaker.Character.HumanoidRootPart.CFrame = speaker.Character.HumanoidRootPart.CFrame * CFrame.new(0,1,0)
            end
        end
    end)
end)

UpButton.MouseLeave:Connect(function()
    if tis then
        tis:Disconnect()
        tis = nil
    end
end)

local dis
DownButton.MouseButton1Down:Connect(function()
    dis = DownButton.MouseEnter:Connect(function()
        while dis do
            wait()
            if speaker.Character and speaker.Character:FindFirstChild("HumanoidRootPart") then
                speaker.Character.HumanoidRootPart.CFrame = speaker.Character.HumanoidRootPart.CFrame * CFrame.new(0,-1,0)
            end
        end
    end)
end)

DownButton.MouseLeave:Connect(function()
    if dis then
        dis:Disconnect()
        dis = nil
    end
end)

-- Función para actualizar la velocidad de vuelo
local function updateFlySpeed()
    if nowe == true then
        tpwalking = false
        -- Si speeds < 1, ejecutar solo una vez con el valor decimal
        local iterations = speeds >= 1 and math.floor(speeds) or 1
        for i = 1, iterations do
            spawn(function()
                local hb = RunService.Heartbeat
                tpwalking = true
                local chr = speaker.Character
                local hum = chr and chr:FindFirstChildWhichIsA("Humanoid")
                while tpwalking and hb:Wait() and chr and hum and hum.Parent do
                    if hum.MoveDirection.Magnitude > 0 then
                        -- Si speeds < 1, multiplicar por el valor decimal
                        if speeds < 1 then
                            chr:TranslateBy(hum.MoveDirection * speeds)
                        else
                            chr:TranslateBy(hum.MoveDirection)
                        end
                    end
                end
            end)
        end
    end
end

-- Validar y aplicar entrada manual de velocidad
SpeedValue.FocusLost:Connect(function(enterPressed)
    local inputValue = tonumber(SpeedValue.Text)
    
    if inputValue and inputValue >= 0.1 then
        speeds = math.floor(inputValue * 10) / 10 -- Redondear a 1 decimal
        SpeedValue.Text = tostring(speeds)
        updateFlySpeed()
    else
        SpeedValue.Text = tostring(speeds)
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Velocidad Inválida";
            Text = "Mínimo: 0.1";
            Duration = 2;
        })
    end
end)

-- Botón + con incremento de 1 en 1, excepto cuando está en decimales
PlusButton.MouseButton1Down:Connect(function()
    plusHolding = true
    
    -- Primer incremento inmediato
    -- Si está en decimales (< 1), subir a 1. Si está en 1 o más, sumar 1
    if speeds < 1 then
        speeds = 1
    else
        speeds = speeds + 1
    end
    SpeedValue.Text = tostring(speeds)
    TweenService:Create(SpeedValue, TweenInfo.new(0.1), {TextSize = 16}):Play()
    wait(0.05)
    TweenService:Create(SpeedValue, TweenInfo.new(0.1), {TextSize = 14}):Play()
    updateFlySpeed()
    
    -- Esperar un poco antes de empezar el auto-incremento
    wait(0.3)
    
    -- Auto-incremento mientras se mantiene presionado
    spawn(function()
        while plusHolding do
            -- Solo incrementar de 1 en 1 cuando ya está en 1 o más
            if speeds >= 1 then
                speeds = speeds + 1
                SpeedValue.Text = tostring(speeds)
                updateFlySpeed()
                wait(0.08)
            else
                break
            end
        end
    end)
end)

PlusButton.MouseButton1Up:Connect(function()
    plusHolding = false
end)

PlusButton.MouseLeave:Connect(function()
    plusHolding = false
end)

-- Botón - con decremento de 1 en 1, excepto cuando llega a 1 (baja a 0.9, 0.8, etc.)
MinusButton.MouseButton1Down:Connect(function()
    minusHolding = true
    
    -- Primer decremento inmediato
    if speeds > 1 then
        -- Si está en 2 o más, restar 1
        speeds = speeds - 1
    elseif speeds == 1 then
        -- Si está en 1, bajar a 0.9
        speeds = 0.9
    elseif speeds > 0.1 then
        -- Si está entre 0.1 y 0.9, restar 0.1
        speeds = math.floor((speeds - 0.1) * 10) / 10
    else
        -- Ya está en el mínimo
        SpeedValue.Text = 'min 0.1'
        wait(0.5)
        SpeedValue.Text = tostring(speeds)
        minusHolding = false
        return
    end
    
    SpeedValue.Text = tostring(speeds)
    TweenService:Create(SpeedValue, TweenInfo.new(0.1), {TextSize = 16}):Play()
    wait(0.05)
    TweenService:Create(SpeedValue, TweenInfo.new(0.1), {TextSize = 14}):Play()
    updateFlySpeed()
    
    -- Esperar un poco antes de empezar el auto-decremento
    wait(0.3)
    
    -- Auto-decremento mientras se mantiene presionado
    spawn(function()
        while minusHolding do
            if speeds > 1 then
                -- Decrementar de 1 en 1
                speeds = speeds - 1
                SpeedValue.Text = tostring(speeds)
                updateFlySpeed()
                wait(0.08)
            elseif speeds == 1 then
                -- Bajar a 0.9
                speeds = 0.9
                SpeedValue.Text = tostring(speeds)
                updateFlySpeed()
                wait(0.08)
            elseif speeds > 0.1 then
                -- Decrementar de 0.1 en 0.1
                speeds = math.floor((speeds - 0.1) * 10) / 10
                SpeedValue.Text = tostring(speeds)
                updateFlySpeed()
                wait(0.08)
            else
                SpeedValue.Text = 'min 0.1'
                wait(0.5)
                SpeedValue.Text = tostring(speeds)
                minusHolding = false
                break
            end
        end
    end)
end)

MinusButton.MouseButton1Up:Connect(function()
    minusHolding = false
end)

MinusButton.MouseLeave:Connect(function()
    minusHolding = false
end)

-- Adding Walk Speed Control Logic
-- ═══════════════════════════════════════════════════════════
-- LÓGICA DE CONTROL DE WALK SPEED
-- ═══════════════════════════════════════════════════════════

-- Función para aplicar la velocidad de caminar
local function applyWalkSpeed()
    if speaker.Character and speaker.Character:FindFirstChildWhichIsA("Humanoid") then
        speaker.Character.Humanoid.WalkSpeed = walkSpeed
    end
end

-- Validar y aplicar entrada manual de velocidad de caminar
WalkSpeedValue.FocusLost:Connect(function(enterPressed)
    local inputValue = tonumber(WalkSpeedValue.Text)
    
    if inputValue and inputValue >= 0 and inputValue <= 500 then
        walkSpeed = math.floor(inputValue * 10) / 10
        WalkSpeedValue.Text = tostring(walkSpeed)
        applyWalkSpeed()
    else
        WalkSpeedValue.Text = tostring(walkSpeed)
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Velocidad Inválida";
            Text = "Rango: 0 - 500";
            Duration = 2;
        })
    end
end)

-- Botón + para walk speed
WalkPlusButton.MouseButton1Down:Connect(function()
    walkPlusHolding = true
    
    -- Primer incremento inmediato
    if walkSpeed < 1 then
        walkSpeed = 1
    else
        walkSpeed = walkSpeed + 1
    end
    
    if walkSpeed > 500 then walkSpeed = 500 end
    
    WalkSpeedValue.Text = tostring(walkSpeed)
    TweenService:Create(WalkSpeedValue, TweenInfo.new(0.1), {TextSize = 16}):Play()
    wait(0.05)
    TweenService:Create(WalkSpeedValue, TweenInfo.new(0.1), {TextSize = 14}):Play()
    applyWalkSpeed()
    
    wait(0.3)
    
    spawn(function()
        while walkPlusHolding do
            if walkSpeed >= 1 and walkSpeed < 500 then
                walkSpeed = walkSpeed + 1
                if walkSpeed > 500 then walkSpeed = 500 end
                WalkSpeedValue.Text = tostring(walkSpeed)
                applyWalkSpeed()
                wait(0.08)
            else
                break
            end
        end
    end)
end)

WalkPlusButton.MouseButton1Up:Connect(function()
    walkPlusHolding = false
end)

WalkPlusButton.MouseLeave:Connect(function()
    walkPlusHolding = false
end)

-- Botón - para walk speed
WalkMinusButton.MouseButton1Down:Connect(function()
    walkMinusHolding = true
    
    -- Primer decremento inmediato
    if walkSpeed > 1 then
        walkSpeed = walkSpeed - 1
    elseif walkSpeed == 1 then
        walkSpeed = 0.9
    elseif walkSpeed > 0 then
        walkSpeed = math.floor((walkSpeed - 0.1) * 10) / 10
    else
        WalkSpeedValue.Text = 'min 0'
        wait(0.5)
        WalkSpeedValue.Text = tostring(walkSpeed)
        walkMinusHolding = false
        return
    end
    
    if walkSpeed < 0 then walkSpeed = 0 end
    
    WalkSpeedValue.Text = tostring(walkSpeed)
    TweenService:Create(WalkSpeedValue, TweenInfo.new(0.1), {TextSize = 16}):Play()
    wait(0.05)
    TweenService:Create(WalkSpeedValue, TweenInfo.new(0.1), {TextSize = 14}):Play()
    applyWalkSpeed()
    
    wait(0.3)
    
    spawn(function()
        while walkMinusHolding do
            if walkSpeed > 1 then
                walkSpeed = walkSpeed - 1
                WalkSpeedValue.Text = tostring(walkSpeed)
                applyWalkSpeed()
                wait(0.08)
            elseif walkSpeed == 1 then
                walkSpeed = 0.9
                WalkSpeedValue.Text = tostring(walkSpeed)
                applyWalkSpeed()
                wait(0.00.08)
            elseif walkSpeed > 0 then
                walkSpeed = math.floor((walkSpeed - 0.1) * 10) / 10
                if walkSpeed < 0 then walkSpeed = 0 end
                WalkSpeedValue.Text = tostring(walkSpeed)
                applyWalkSpeed()
                wait(0.08)
            else
                WalkSpeedValue.Text = 'min 0'
                wait(0.5)
                WalkSpeedValue.Text = tostring(walkSpeed)
                walkMinusHolding = false
                break
            end
        end
    end)
end)

WalkMinusButton.MouseButton1Up:Connect(function()
    walkMinusHolding = false
end)

WalkMinusButton.MouseLeave:Connect(function()
    walkMinusHolding = false
end)

-- ═══════════════════════════════════════════════════════════
-- FUNCIONES ESP JUGADORES (COLORES ÚNICOS)
-- ═══════════════════════════════════════════════════════════

local function addPlayerESP(player)
    if player == speaker then return end
    if not player.Character then return end
    
    local root = player.Character:FindFirstChild("HumanoidRootPart")
    local humanoid = player.Character:FindFirstChildWhichIsA("Humanoid")
    if not root or not humanoid then return end
    
    if espPlayerItems[player] then return end
    
    local playerColor = getPlayerColor(player)
    
    local highlight = Instance.new("Highlight")
    highlight.Name = "PlayerESP"
    highlight.FillColor = playerColor
    highlight.OutlineColor = playerColor
    highlight.FillTransparency = 0.6
    highlight.OutlineTransparency = 0
    highlight.Parent = player.Character
    
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "ESPInfo"
    billboard.Size = UDim2.new(0, 200, 0, 80)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Adornee = root
    billboard.Parent = player.Character
    
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 0, 20)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = player.Name
    nameLabel.TextColor3 = playerColor
    nameLabel.TextStrokeTransparency = 0
    nameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextSize = 14
    nameLabel.Parent = billboard
    
    local healthBarBG, healthBar, healthText
    
    if viewHealthEnabled then
        healthBarBG = Instance.new("Frame")
        healthBarBG.Size = UDim2.new(0.6, 0, 0, 10)
        healthBarBG.Position = UDim2.new(0.2, 0, 0, 22)
        healthBarBG.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        healthBarBG.BorderSizePixel = 0
        healthBarBG.Parent = billboard
        
        local healthBarBGCorner = Instance.new("UICorner")
        healthBarBGCorner.CornerRadius = UDim.new(0, 5)
        healthBarBGCorner.Parent = healthBarBG
        
        local healthPercent = humanoid.Health / humanoid.MaxHealth
        local healthColor = blendColorWithHealth(playerColor, healthPercent)
        
        healthBar = Instance.new("Frame")
        healthBar.Name = "HealthBar"
        healthBar.Size = UDim2.new(healthPercent, 0, 1, 0)
        healthBar.BackgroundColor3 = healthColor
        healthBar.BorderSizePixel = 0
        healthBar.Parent = healthBarBG
        
        local healthBarCorner = Instance.new("UICorner")
        healthBarCorner.CornerRadius = UDim.new(0, 5)
        healthBarCorner.Parent = healthBar
        
        local healthBarStroke = Instance.new("UIStroke")
        healthBarStroke.Color = playerColor
        healthBarStroke.Thickness = 1
        healthBarStroke.Parent = healthBar
        
        healthText = Instance.new("TextLabel")
        healthText.Name = "HealthText"
        healthText.Size = UDim2.new(1, 0, 0, 16)
        healthText.Position = UDim2.new(0, 0, 0, 34)
        healthText.BackgroundTransparency = 1
        healthText.Text = string.format("%d/%d HP", math.floor(humanoid.Health), math.floor(humanoid.MaxHealth))
        healthText.TextColor3 = playerColor
        healthText.TextStrokeTransparency = 0
        healthText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        healthText.Font = Enum.Font.GothamBold
        healthText.TextSize = 12
        healthText.Parent = billboard
    end
    
    local distanceLabel = Instance.new("TextLabel")
    distanceLabel.Name = "DistanceLabel"
    distanceLabel.Size = UDim2.new(1, 0, 0, 16)
    distanceLabel.Position = UDim2.new(0, 0, 0, viewHealthEnabled and 52 or 22)
    distanceLabel.BackgroundTransparency = 1
    distanceLabel.Text = "0 studs"
    distanceLabel.TextColor3 = playerColor
    distanceLabel.TextStrokeTransparency = 0
    distanceLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    distanceLabel.Font = Enum.Font.Gotham
    distanceLabel.TextSize = 11
    distanceLabel.Parent = billboard
    
    espPlayerItems[player] = {
        highlight = highlight,
        billboard = billboard,
        healthBar = healthBar,
        healthBarBG = healthBarBG,
        healthText = healthText,
        distanceLabel = distanceLabel,
        humanoid = humanoid,
        playerColor = playerColor
    }
end

local function removePlayerESP(player)
    if espPlayerItems[player] then
        if espPlayerItems[player].highlight then espPlayerItems[player].highlight:Destroy() end
        if espPlayerItems[player].billboard then espPlayerItems[player].billboard:Destroy() end
        espPlayerItems[player] = nil
    end
end

local function updatePlayersESP()
    if not espPlayersEnabled then return end
    if not speaker.Character or not speaker.Character:FindFirstChild("HumanoidRootPart") then return end
    
    local myRoot = speaker.Character.HumanoidRootPart
    
    for player, items in pairs(espPlayerItems) do
        if player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local targetRoot = player.Character.HumanoidRootPart
            local distance = (myRoot.Position - targetRoot.Position).Magnitude
            
            if items.distanceLabel and items.distanceLabel.Parent then
                items.distanceLabel.Text = string.format("%d studs", math.floor(distance))
            end
            
            if viewHealthEnabled and items.healthBar and items.healthBar.Parent and items.humanoid and items.humanoid.Parent then
                local healthPercent = items.humanoid.Health / items.humanoid.MaxHealth
                items.healthBar.Size = UDim2.new(healthPercent, 0, 1, 0)
                
                local healthColor = blendColorWithHealth(items.playerColor, healthPercent)
                items.healthBar.BackgroundColor3 = healthColor
                
                if items.healthText and items.healthText.Parent then
                    items.healthText.Text = string.format("%d/%d HP", math.floor(items.humanoid.Health), math.floor(items.humanoid.MaxHealth))
                end
            end
        else
            removePlayerESP(player)
        end
    end
end

local function togglePlayersESP()
    espPlayersEnabled = not espPlayersEnabled
    
    if espPlayersEnabled then
        EspPlayersButton.Text = "  PLAYERS ESP ON"
        EspPlayersButton.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
        
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= speaker and player.Character then
                addPlayerESP(player)
            end
        end
        
        flyConnections.espUpdate = RunService.RenderStepped:Connect(updatePlayersESP)
    else
        EspPlayersButton.Text = "  PLAYERS ESP"
        EspPlayersButton.BackgroundColor3 = Color3.fromRGB(255, 80, 150)
        
        for player, _ in pairs(espPlayerItems) do
            removePlayerESP(player)
        end
        
        if flyConnections.espUpdate then
            flyConnections.espUpdate:Disconnect()
            flyConnections.espUpdate = nil
        end
    end
end


local function addTeamESP(player)
    if player == speaker then return end
    if not player.Character then return end
    
    local root = player.Character:FindFirstChild("HumanoidRootPart")
    local humanoid = player.Character:FindFirstChildWhichIsA("Humanoid")
    if not root or not humanoid then return end
    
    if espTeamItems[player] then return end
    
    local teamColor = getTeamColor(player)
    
    local highlight = Instance.new("Highlight")
    highlight.Name = "TeamESP"
    highlight.FillColor = teamColor
    highlight.OutlineColor = teamColor
    highlight.FillTransparency = 0.6
    highlight.OutlineTransparency = 0
    highlight.Parent = player.Character
    
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "TeamESPInfo"
    billboard.Size = UDim2.new(0, 200, 0, 80)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Adornee = root
    billboard.Parent = player.Character
    
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 0, 20)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = player.Name .. (player.Team and " [" .. player.Team.Name .. "]" or "")
    nameLabel.TextColor3 = teamColor
    nameLabel.TextStrokeTransparency = 0
    nameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextSize = 14
    nameLabel.Parent = billboard
    
    local healthBarBG, healthBar, healthText
    
    if viewHealthEnabled then
        healthBarBG = Instance.new("Frame")
        healthBarBG.Size = UDim2.new(0.6, 0, 0, 10)
        healthBarBG.Position = UDim2.new(0.2, 0, 0, 22)
        healthBarBG.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        healthBarBG.BorderSizePixel = 0
        healthBarBG.Parent = billboard
        
        local healthBarBGCorner = Instance.new("UICorner")
        healthBarBGCorner.CornerRadius = UDim.new(0, 5)
        healthBarBGCorner.Parent = healthBarBG
        
        local healthPercent = humanoid.Health / humanoid.MaxHealth
        local healthColor = blendColorWithHealth(teamColor, healthPercent)
        
        healthBar = Instance.new("Frame")
        healthBar.Name = "HealthBar"
        healthBar.Size = UDim2.new(healthPercent, 0, 1, 0)
        healthBar.BackgroundColor3 = healthColor
        healthBar.BorderSizePixel = 0
        healthBar.Parent = healthBarBG
        
        local healthBarCorner = Instance.new("UICorner")
        healthBarCorner.CornerRadius = UDim.new(0, 5)
        healthBarCorner.Parent = healthBar
        
        local healthBarStroke = Instance.new("UIStroke")
        healthBarStroke.Color = teamColor
        healthBarStroke.Thickness = 1
        healthBarStroke.Parent = healthBar
        
        healthText = Instance.new("TextLabel")
        healthText.Name = "HealthText"
        healthText.Size = UDim2.new(1, 0, 0, 16)
        healthText.Position = UDim2.new(0, 0, 0, 34)
        healthText.BackgroundTransparency = 1
        healthText.Text = string.format("%d/%d HP", math.floor(humanoid.Health), math.floor(humanoid.MaxHealth))
        healthText.TextColor3 = teamColor
        healthText.TextStrokeTransparency = 0
        healthText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        healthText.Font = Enum.Font.GothamBold
        healthText.TextSize = 12
        healthText.Parent = billboard
    end
    
    local distanceLabel = Instance.new("TextLabel")
    distanceLabel.Name = "DistanceLabel"
    distanceLabel.Size = UDim2.new(1, 0, 0, 16)
    distanceLabel.Position = UDim2.new(0, 0, 0, viewHealthEnabled and 52 or 22)
    distanceLabel.BackgroundTransparency = 1
    distanceLabel.Text = "0 studs"
    distanceLabel.TextColor3 = teamColor
    distanceLabel.TextStrokeTransparency = 0
    distanceLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    distanceLabel.Font = Enum.Font.Gotham
    distanceLabel.TextSize = 11
    distanceLabel.Parent = billboard
    
    espTeamItems[player] = {
        highlight = highlight,
        billboard = billboard,
        healthBar = healthBar,
        healthBarBG = healthBarBG,
        healthText = healthText,
        distanceLabel = distanceLabel,
        humanoid = humanoid,
        teamColor = teamColor,
        nameLabel = nameLabel
    }
end

local function removeTeamESP(player)
    if espTeamItems[player] then
        if espTeamItems[player].highlight then espTeamItems[player].highlight:Destroy() end
        if espTeamItems[player].billboard then espTeamItems[player].billboard:Destroy() end
        espTeamItems[player] = nil
    end
end

local function updateTeamESP()
    if not espTeamEnabled then return end
    if not speaker.Character or not speaker.Character:FindFirstChild("HumanoidRootPart") then return end
    
    local myRoot = speaker.Character.HumanoidRootPart
    
    for player, items in pairs(espTeamItems) do
        if player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local targetRoot = player.Character.HumanoidRootPart
            local distance = (myRoot.Position - targetRoot.Position).Magnitude
            
            local newTeamColor = getTeamColor(player)
            if items.teamColor ~= newTeamColor then
                items.teamColor = newTeamColor
                items.highlight.FillColor = newTeamColor
                items.highlight.OutlineColor = newTeamColor
                items.nameLabel.TextColor3 = newTeamColor
                items.distanceLabel.TextColor3 = newTeamColor
                if items.healthText then
                    items.healthText.TextColor3 = newTeamColor
                end
            end
            
            items.nameLabel.Text = player.Name .. (player.Team and " [" .. player.Team.Name .. "]" or "")
            
            if items.distanceLabel and items.distanceLabel.Parent then
                items.distanceLabel.Text = string.format("%d studs", math.floor(distance))
            end
            
            if viewHealthEnabled and items.healthBar and items.healthBar.Parent and items.humanoid and items.humanoid.Parent then
                local healthPercent = items.humanoid.Health / items.humanoid.MaxHealth
                items.healthBar.Size = UDim2.new(healthPercent, 0, 1, 0)
                
                local healthColor = blendColorWithHealth(items.teamColor, healthPercent)
                items.healthBar.BackgroundColor3 = healthColor
                
                if items.healthText and items.healthText.Parent then
                    items.healthText.Text = string.format("%d/%d HP", math.floor(items.humanoid.Health), math.floor(items.humanoid.MaxHealth))
                end
            end
        else
            removeTeamESP(player)
        end
    end
end

local function toggleTeamESP()
    espTeamEnabled = not espTeamEnabled
    
    if espTeamEnabled then
        EspTeamButton.Text = "  TEAM ESP ON"
        EspTeamButton.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
        
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= speaker and player.Character then
                addTeamESP(player)
            end
        end
        
        flyConnections.espTeamUpdate = RunService.RenderStepped:Connect(updateTeamESP)
    else
        EspTeamButton.Text = "  TEAM ESP"
        EspTeamButton.BackgroundColor3 = Color3.fromRGB(150, 100, 255)
        
        for player, _ in pairs(espTeamItems) do
            removeTeamESP(player)
        end
        
        if flyConnections.espTeamUpdate then
            flyConnections.espTeamUpdate:Disconnect()
            flyConnections.espTeamUpdate = nil
        end
    end
end

local function toggleViewHealth()
    viewHealthEnabled = not viewHealthEnabled
    
    if viewHealthEnabled then
        ViewHealthButton.Text = "  VER VIDA ON"
        ViewHealthButton.BackgroundColor3 = Color3.fromRGB(100, 255, 150)
        
        if espPlayersEnabled then
            for player, _ in pairs(espPlayerItems) do
                removePlayerESP(player)
            end
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= speaker and player.Character then
                    addPlayerESP(player)
                end
            end
        end
        
        if espTeamEnabled then
            for player, _ in pairs(espTeamItems) do
                removeTeamESP(player)
            end
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= speaker and player.Character then
                    addTeamESP(player)
                end
            end
        end
    else
        ViewHealthButton.Text = "  VER VIDA"
        ViewHealthButton.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
        
        if espPlayersEnabled then
            for player, _ in pairs(espPlayerItems) do
                removePlayerESP(player)
            end
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= speaker and player.Character then
                    addPlayerESP(player)
                end
            end
        end
        
        if espTeamEnabled then
            for player, _ in pairs(espTeamItems) do
                removeTeamESP(player)
            end
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= speaker and player.Character then
                    addTeamESP(player)
                end
            end
        end
    end
end


local function isMovingObject(obj)
    if not obj:IsA("BasePart") then return false end
    if not obj:IsDescendantOf(Workspace) then return false end
    
    local player = Players:GetPlayerFromCharacter(obj.Parent)
    if player then return false end
    
    if obj.AssemblyLinearVelocity.Magnitude > 0.5 then
        return true
    end
    
    return false
end

local function addObjectESP(obj)
    if espObjectItems[obj] then return end
    
    local highlight = Instance.new("Highlight")
    highlight.Name = "ObjectESP"
    highlight.FillColor = Color3.fromRGB(100, 255, 100)
    highlight.OutlineColor = Color3.fromRGB(255, 255, 0)
    highlight.FillTransparency = 0.7
    highlight.OutlineTransparency = 0
    highlight.Adornee = obj
    highlight.Parent = obj
    
    espObjectItems[obj] = highlight
end

local function removeObjectESP(obj)
    if espObjectItems[obj] then
        espObjectItems[obj]:Destroy()
        espObjectItems[obj] = nil
    end
end

local function scanObjects()
    if not espObjectsEnabled then return end
    
    for _, obj in pairs(Workspace:GetDescendants()) do
        if isMovingObject(obj) then
            if not espObjectItems[obj] then
                addObjectESP(obj)
            end
        elseif espObjectItems[obj] then
            removeObjectESP(obj)
        end
    end
end

local function toggleObjectsESP()
    espObjectsEnabled = not espObjectsEnabled
    
    if espObjectsEnabled then
        EspObjectsButton.Text = "  OBJECTS ESP ON"
        EspObjectsButton.BackgroundColor3 = Color3.fromRGB(255, 255, 100)
        
        flyConnections.objectScan = RunService.Heartbeat:Connect(scanObjects)
    else
        EspObjectsButton.Text = "  OBJECTS ESP"
        EspObjectsButton.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
        
        for obj, _ in pairs(espObjectItems) do
            removeObjectESP(obj)
        end
        
        if flyConnections.objectScan then
            flyConnections.objectScan:Disconnect()
            flyConnections.objectScan = nil
        end
    end
end


EspPlayersButton.MouseButton1Click:Connect(togglePlayersESP)
EspTeamButton.MouseButton1Click:Connect(toggleTeamESP)
ViewHealthButton.MouseButton1Click:Connect(toggleViewHealth)
EspObjectsButton.MouseButton1Click:Connect(toggleObjectsESP)

CloseButton.MouseButton1Click:Connect(function()
    disableFly()
    if espPlayersEnabled then togglePlayersESP() end
    if espTeamEnabled then toggleTeamESP() end
    if espObjectsEnabled then toggleObjectsESP() end
    ScreenGui:Destroy()
end)

local minimized = false
local clickStartTime = 0
local clickThreshold = 0.2

FloatingButton.MouseButton1Down:Connect(function()
    clickStartTime = tick()
end)

FloatingButton.MouseButton1Up:Connect(function()
    local clickDuration = tick() - clickStartTime
    if clickDuration < clickThreshold then
        minimized = false
        MainFrame.Visible = true
        FloatingButton.Visible = false
    end
end)

local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Name = "MinimizeButton"
MinimizeButton.Size = UDim2.new(0, 32, 00, 32)
MinimizeButton.Position = UDim2.new(1, -77, 0, 9)
MinimizeButton.BackgroundColor3 = Color3.fromRGB(255, 180, 0)
MinimizeButton.Text = "−"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.TextSize = 18
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.BorderSizePixel = 0
MinimizeButton.Parent = Header

local MinimizeCorner = Instance.new("UICorner")
MinimizeCorner.CornerRadius = UDim.new(0, 8)
MinimizeCorner.Parent = MinimizeButton

MinimizeButton.MouseButton1Click:Connect(function()
    minimized = true
    MainFrame.Visible = false
    FloatingButton.Visible = true
end)


local function setupPlayerCharacter(player)
    if player == speaker then return end
    
    if characterConnections[player] then
        for _, conn in pairs(characterConnections[player]) do
            if conn and conn.Disconnect then conn:Disconnect() end
        end
    end
    characterConnections[player] = {}
    
    player.CharacterAdded:Connect(function(character)
        wait(0.5)
        
        if espPlayersEnabled then
            removePlayerESP(player)
            addPlayerESP(player)
        end
        
        if espTeamEnabled then
            removeTeamESP(player)
            addTeamESP(player)
        end
    end)
end

Players.PlayerAdded:Connect(function(player)
    setupPlayerCharacter(player)
end)

Players.PlayerRemoving:Connect(function(player)
    removePlayerESP(player)
    removeTeamESP(player)
    
    if characterConnections[player] then
        for _, conn in pairs(characterConnections[player]) do
            if conn and conn.Disconnect then conn:Disconnect() end
        end
        characterConnections[player] = nil
    end
end)

for _, player in pairs(Players:GetPlayers()) do
    if player ~= speaker then
        setupPlayerCharacter(player)
    end
end

-- Evento para resetear el vuelo cuando el jugador muere
speaker.CharacterAdded:Connect(function(char)
    wait(0.7)
    applyWalkSpeed() -- Apply walk speed on respawn
    if speaker.Character and speaker.Character:FindFirstChildWhichIsA("Humanoid") then
        speaker.Character.Humanoid.PlatformStand = false
        speaker.Character.Animate.Disabled = false
    end
end)

-- Apply initial walk speed
applyWalkSpeed()

game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "FLY CONTROL PRO";
    Text = "Mobile Edition cargada";
    Duration = 3;
})

print("[FLY CONTROL PRO] Mobile Edition cargada exitosamente")

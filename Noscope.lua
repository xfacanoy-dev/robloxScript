local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local MarketplaceService = game:GetService("MarketplaceService")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Locked = true
local LockPassword = "delta123"
local LockInput = nil

local ESPEnabled = false
local AutoAimEnabled = false
local SpeedEnabled = false
local JumpEnabled = false
local HealthEnabled = false
local FlyEnabled = false
local NoclipEnabled = false
local TeleportEnabled = false
local GodModeEnabled = false
local AntiBanEnabled = false

local ESPObjects = {}
local AimTarget = nil
local FOVValue = 70
local OriginalSpeed = 16
local OriginalJump = 50
local OriginalHealth = 100
local FlyConnection = nil
local NoclipConnection = nil
local SpeedConnection = nil
local JumpConnection = nil
local HealthConnection = nil

Camera.FieldOfView = FOVValue

local Minimized = false

local ScreenGui = Instance.new("ScreenGui")
local LoadingFrame = Instance.new("Frame")
local LoadingBar = Instance.new("Frame")
local LoadingText = Instance.new("TextLabel")
local MainFrame = Instance.new("Frame")
local UICornerMain = Instance.new("UICorner")
local UIGradientMain = Instance.new("UIGradient")
local TitleBar = Instance.new("Frame")
local UICornerTitle = Instance.new("UICorner")
local UIGradientTitle = Instance.new("UIGradient")
local TitleLabel = Instance.new("TextLabel")
local MinimizeButton = Instance.new("TextButton")
local UICornerMin = Instance.new("UICorner")
local CloseButton = Instance.new("TextButton")
local UICornerClose = Instance.new("UICorner")
local LockButton = Instance.new("TextButton")
local UICornerLock = Instance.new("UICorner")
local ContentFrame = Instance.new("Frame")
local UICornerContent = Instance.new("UICorner")

local ESPToggle = Instance.new("TextButton")
local UICornerESP = Instance.new("UICorner")
local AimToggle = Instance.new("TextButton")
local UICornerAim = Instance.new("UICorner")
local SpeedToggle = Instance.new("TextButton")
local UICornerSpeed = Instance.new("UICorner")
local JumpToggle = Instance.new("TextButton")
local UICornerJump = Instance.new("UICorner")
local HealthToggle = Instance.new("TextButton")
local UICornerHealth = Instance.new("UICorner")
local FlyToggle = Instance.new("TextButton")
local UICornerFly = Instance.new("UICorner")
local NoclipToggle = Instance.new("TextButton")
local UICornerNoclip = Instance.new("UICorner")
local TeleportToggle = Instance.new("TextButton")
local UICornerTeleport = Instance.new("UICorner")
local GodModeToggle = Instance.new("TextButton")
local UICornerGodMode = Instance.new("UICorner")
local AntiBanToggle = Instance.new("TextButton")
local UICornerAntiBan = Instance.new("UICorner")

local FOVLabel = Instance.new("TextLabel")
local FOVSlider = Instance.new("Frame")
local UICornerSlider = Instance.new("UICorner")
local FOVSliderButton = Instance.new("TextButton")
local UICornerSliderBtn = Instance.new("UICorner")

local UnlockGPButton = Instance.new("TextButton")
local UICornerGP = Instance.new("UICorner")
local UIGradientGP = Instance.new("UIGradient")
local MoneyBypassButton = Instance.new("TextButton")
local UICornerMoney = Instance.new("UICorner")
local UIGradientMoney = Instance.new("UIGradient")
local LoadConfigButton = Instance.new("TextButton")
local UICornerLoad = Instance.new("UICorner")
local UIGradientLoad = Instance.new("UIGradient")

ScreenGui.Name = "DeltaCheatGUI"
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

LoadingFrame.Name = "LoadingFrame"
LoadingFrame.Parent = ScreenGui
LoadingFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
LoadingFrame.BackgroundTransparency = 0.3
LoadingFrame.Size = UDim2.new(1, 0, 1, 0)
LoadingFrame.Position = UDim2.new(0, 0, 0, 0)

LoadingBar.Name = "LoadingBar"
LoadingBar.Parent = LoadingFrame
LoadingBar.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
LoadingBar.BorderSizePixel = 0
LoadingBar.Position = UDim2.new(0.4, 0, 0.45, 0)
LoadingBar.Size = UDim2.new(0, 0, 0.05, 0)

LoadingText.Name = "LoadingText"
LoadingText.Parent = LoadingFrame
LoadingText.BackgroundTransparency = 1
LoadingText.Position = UDim2.new(0.4, 0, 0.4, 0)
LoadingText.Size = UDim2.new(0.2, 0, 0.05, 0)
LoadingText.Font = Enum.Font.GothamBold
LoadingText.Text = "Loading Delta Cheat..."
LoadingText.TextColor3 = Color3.fromRGB(255, 255, 255)
LoadingText.TextSize = 20
LoadingText.TextXAlignment = Enum.TextXAlignment.Center

MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -200)
MainFrame.Size = UDim2.new(0, 320, 0, 400)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false

UICornerMain.CornerRadius = UDim.new(0, 8)
UICornerMain.Parent = MainFrame

UIGradientMain.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(45, 45, 55)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 25, 35))
}
UIGradientMain.Rotation = 45
UIGradientMain.Parent = MainFrame

TitleBar.Name = "TitleBar"
TitleBar.Parent = MainFrame
TitleBar.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
TitleBar.BorderSizePixel = 0
TitleBar.Size = UDim2.new(1, 0, 0, 35)

UICornerTitle.CornerRadius = UDim.new(0, 8)
UICornerTitle.Parent = TitleBar

UIGradientTitle.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 35, 45)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 25))
}
UIGradientTitle.Rotation = 90
UIGradientTitle.Parent = TitleBar

TitleLabel.Name = "TitleLabel"
TitleLabel.Parent = TitleBar
TitleLabel.BackgroundTransparency = 1
TitleLabel.Position = UDim2.new(0, 15, 0, 0)
TitleLabel.Size = UDim2.new(1, -120, 1, 0)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Text = "Delta Cheat Menu v2.1"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 16
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

MinimizeButton.Name = "MinimizeButton"
MinimizeButton.Parent = TitleBar
MinimizeButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
MinimizeButton.BorderSizePixel = 0
MinimizeButton.Position = UDim2.new(1, -100, 0, 7)
MinimizeButton.Size = UDim2.new(0, 25, 0, 21)
MinimizeButton.Font = Enum.Font.Gotham
MinimizeButton.Text = "-"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.TextSize = 16

UICornerMin.CornerRadius = UDim.new(0, 4)
UICornerMin.Parent = MinimizeButton

LockButton.Name = "LockButton"
LockButton.Parent = TitleBar
LockButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
LockButton.BorderSizePixel = 0
LockButton.Position = UDim2.new(1, -70, 0, 7)
LockButton.Size = UDim2.new(0, 25, 0, 21)
LockButton.Font = Enum.Font.Gotham
LockButton.Text = "🔒"
LockButton.TextColor3 = Color3.fromRGB(255, 255, 255)
LockButton.TextSize = 14

UICornerLock.CornerRadius = UDim.new(0, 4)
UICornerLock.Parent = LockButton

CloseButton.Name = "CloseButton"
CloseButton.Parent = TitleBar
CloseButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseButton.BorderSizePixel = 0
CloseButton.Position = UDim2.new(1, -40, 0, 7)
CloseButton.Size = UDim2.new(0, 25, 0, 21)
CloseButton.Font = Enum.Font.Gotham
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 16

UICornerClose.CornerRadius = UDim.new(0, 4)
UICornerClose.Parent = CloseButton

ContentFrame.Name = "ContentFrame"
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundTransparency = 1
ContentFrame.Position = UDim2.new(0, 0, 0, 35)
ContentFrame.Size = UDim2.new(1, 0, 1, -35)

UICornerContent.CornerRadius = UDim.new(0, 8)
UICornerContent.Parent = ContentFrame

local TogglePositions = {
    {UDim2.new(0.05, 0, 0.02, 0), UDim2.new(0.55, 0, 0.02, 0)},
    {UDim2.new(0.05, 0, 0.12, 0), UDim2.new(0.55, 0, 0.12, 0)},
    {UDim2.new(0.05, 0, 0.22, 0), UDim2.new(0.55, 0, 0.22, 0)},
    {UDim2.new(0.05, 0, 0.32, 0), UDim2.new(0.55, 0, 0.32, 0)},
    {UDim2.new(0.05, 0, 0.42, 0), UDim2.new(0.55, 0, 0.42, 0)}
}

local function CreateToggle(name, pos1, pos2, initialText, callback)
    local toggle = Instance.new("TextButton")
    toggle.Name = name
    toggle.Parent = ContentFrame
    toggle.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    toggle.BorderSizePixel = 0
    toggle.Position = pos1
    toggle.Size = UDim2.new(0.45, 0, 0.08, 0)
    toggle.Font = Enum.Font.Gotham
    toggle.Text = initialText .. ": OFF"
    toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggle.TextSize = 12
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = toggle
    
    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 60, 70)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 40, 50))
    }
    gradient.Rotation = 45
    gradient.Parent = toggle
    
    toggle.MouseButton1Click:Connect(callback)
    
    return toggle
end

ESPToggle = CreateToggle("ESPToggle", TogglePositions[1][1], TogglePositions[1][2], "ESP", function()
    if IsLocked() then return end
    ToggleESP()
end)

AimToggle = CreateToggle("AimToggle", TogglePositions[1][2], TogglePositions[1][2], "Auto Aim", function()
    if IsLocked() then return end
    ToggleAim()
end)

SpeedToggle = CreateToggle("SpeedToggle", TogglePositions[2][1], TogglePositions[2][2], "Speed Hack", function()
    if IsLocked() then return end
    SpeedEnabled = not SpeedEnabled
    UpdateToggle(SpeedToggle, "Speed Hack", SpeedEnabled)
    if SpeedEnabled then
        OriginalSpeed = LocalPlayer.Character.Humanoid.WalkSpeed
        LocalPlayer.Character.Humanoid.WalkSpeed = 100
        SpeedConnection = RunService.Heartbeat:Connect(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid.WalkSpeed = 100
            end
        end)
    else
        if SpeedConnection then SpeedConnection:Disconnect() end
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = OriginalSpeed
        end
    end
end)

JumpToggle = CreateToggle("JumpToggle", TogglePositions[2][2], TogglePositions[2][2], "Jump Power", function()
    if IsLocked() then return end
    JumpEnabled = not JumpEnabled
    UpdateToggle(JumpToggle, "Jump Power", JumpEnabled)
    if JumpEnabled then
        OriginalJump = LocalPlayer.Character.Humanoid.JumpPower
        LocalPlayer.Character.Humanoid.JumpPower = 100
        JumpConnection = RunService.Heartbeat:Connect(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid.JumpPower = 100
            end
        end)
    else
        if JumpConnection then JumpConnection:Disconnect() end
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.JumpPower = OriginalJump
        end
    end
end)

HealthToggle = CreateToggle("HealthToggle", TogglePositions[3][1], TogglePositions[3][2], "Infinite Health", function()
    if IsLocked() then return end
    HealthEnabled = not HealthEnabled
    UpdateToggle(HealthToggle, "Infinite Health", HealthEnabled)
    if HealthEnabled then
        OriginalHealth = LocalPlayer.Character.Humanoid.Health
        LocalPlayer.Character.Humanoid.Health = 100
        HealthConnection = RunService.Heartbeat:Connect(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid.Health = 100
            end
        end)
    else
        if HealthConnection then HealthConnection:Disconnect() end
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.Health = OriginalHealth
        end
    end
end)

FlyToggle = CreateToggle("FlyToggle", TogglePositions[3][2], TogglePositions[3][2], "Fly", function()
    if IsLocked() then return end
    FlyEnabled = not FlyEnabled
    UpdateToggle(FlyToggle, "Fly", FlyEnabled)
    if FlyEnabled then
        local bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000)
        bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        bodyVelocity.Parent = LocalPlayer.Character.HumanoidRootPart
        
        FlyConnection = RunService.Heartbeat:Connect(function()
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                bodyVelocity.Velocity = workspace.CurrentCamera.CFrame.LookVector * 50
            elseif UserInputService:IsKeyDown(Enum.KeyCode.S) then
                bodyVelocity.Velocity = -workspace.CurrentCamera.CFrame.LookVector * 50
            elseif UserInputService:IsKeyDown(Enum.KeyCode.A) then
                bodyVelocity.Velocity = -workspace.CurrentCamera.CFrame.RightVector * 50
            elseif UserInputService:IsKeyDown(Enum.KeyCode.D) then
                bodyVelocity.Velocity = workspace.CurrentCamera.CFrame.RightVector * 50
            elseif UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                bodyVelocity.Velocity = Vector3.new(0, 50, 0)
            elseif UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                bodyVelocity.Velocity = Vector3.new(0, -50, 0)
            else
                bodyVelocity.Velocity = Vector3.new(0, 0, 0)
            end
        end)
    else
        if FlyConnection then FlyConnection:Disconnect() end
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart:FindFirstChild("BodyVelocity"):Destroy()
        end
    end
end)

NoclipToggle = CreateToggle("NoclipToggle", TogglePositions[4][1], TogglePositions[4][2], "Noclip", function()
    if IsLocked() then return end
    NoclipEnabled = not NoclipEnabled
    UpdateToggle(NoclipToggle, "Noclip", NoclipEnabled)
    if NoclipEnabled then
        NoclipConnection = RunService.Stepped:Connect(function()
            if LocalPlayer.Character then
                for _, part in pairs(LocalPlayer.Character:GetChildren()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        if NoclipConnection then NoclipConnection:Disconnect() end
        if LocalPlayer.Character then
            for _, part in pairs(LocalPlayer.Character:GetChildren()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end)

TeleportToggle = CreateToggle("TeleportToggle", TogglePositions[4][2], TogglePositions[4][2], "Teleport", function()
    if IsLocked() then return end
    TeleportEnabled = not TeleportEnabled
    UpdateToggle(TeleportToggle, "Teleport", TeleportEnabled)
    if TeleportEnabled then
        local target = GetClosestPlayer()
        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame
        end
    end
end)

GodModeToggle = CreateToggle("GodModeToggle", TogglePositions[5][1], TogglePositions[5][2], "God Mode", function()
    if IsLocked() then return end
    GodModeEnabled = not GodModeEnabled
    UpdateToggle(GodModeToggle, "God Mode", GodModeEnabled)
    if GodModeEnabled then
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.MaxHealth = math.huge
            LocalPlayer.Character.Humanoid.Health = math.huge
        end
    else
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.MaxHealth = 100
            LocalPlayer.Character.Humanoid.Health = 100
        end
    end
end)

AntiBanToggle = CreateToggle("AntiBanToggle", TogglePositions[5][2], TogglePositions[5][2], "Anti-Ban", function()
    if IsLocked() then return end
    AntiBanEnabled = not AntiBanEnabled
    UpdateToggle(AntiBanToggle, "Anti-Ban", AntiBanEnabled)
    if AntiBanEnabled then
        local mt = getrawmetatable(game)
        setreadonly(mt, false)
        local oldNameCall = mt.__namecall
        mt.__namecall = function(self, ...)
            local args = {...}
            local method = getnamecallmethod()
            if method == "Kick" or method == "Ban" then
                return nil
            end
            return oldNameCall(self, ...)
        end
        setreadonly(mt, true)
    end
end)

FOVLabel.Name = "FOVLabel"
FOVLabel.Parent = ContentFrame
FOVLabel.BackgroundTransparency = 1
FOVLabel.Position = UDim2.new(0.05, 0, 0.52, 0)
FOVLabel.Size = UDim2.new(0.9, 0, 0.05, 0)
FOVLabel.Font = Enum.Font.Gotham
FOVLabel.Text = "FOV: " .. FOVValue
FOVLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
FOVLabel.TextSize = 14
FOVLabel.TextXAlignment = Enum.TextXAlignment.Left


FOVSlider.Name = "FOVSlider"
FOVSlider.Parent = ContentFrame
FOVSlider.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
FOVSlider.BorderSizePixel = 0
FOVSlider.Position = UDim2.new(0.05, 0, 0.58, 0)
FOVSlider.Size = UDim2.new(0.9, 0, 0, 20)

UICornerSlider.CornerRadius = UDim.new(0, 10)
UICornerSlider.Parent = FOVSlider

FOVSliderButton.Name = "FOVSliderButton"
FOVSliderButton.Parent = FOVSlider
FOVSliderButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
FOVSliderButton.BorderSizePixel = 0
FOVSliderButton.Position = UDim2.new((FOVValue - 10) / 120, -10, 0, -10)
FOVSliderButton.Size = UDim2.new(0, 20, 1, 20)

UICornerSliderBtn.CornerRadius = UDim.new(0, 10)
UICornerSliderBtn.Parent = FOVSliderButton

local function CreateUtilityButton(name, pos, text, callback)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Parent = ContentFrame
    btn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
    btn.BorderSizePixel = 0
    btn.Position = pos
    btn.Size = UDim2.new(0.45, 0, 0.08, 0)
    btn.Font = Enum.Font.Gotham
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 12
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = btn
    
    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 160, 60)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 130, 40))
    }
    gradient.Rotation = 45
    gradient.Parent = btn
    
    btn.MouseButton1Click:Connect(callback)
    
    return btn
end

UnlockGPButton = CreateUtilityButton("UnlockGPButton", UDim2.new(0.05, 0, 0.68, 0), "Unlock Gamepass", function()
    if IsLocked() then return end
    local gpId = 123456
    local leaderstats = LocalPlayer:FindFirstChild("leaderstats")
    if leaderstats then
        local gamepass = leaderstats:FindFirstChild("Gamepass" .. gpId)
        if gamepass then gamepass.Value = true end
    end
end)

MoneyBypassButton = CreateUtilityButton("MoneyBypassButton", UDim2.new(0.55, 0, 0.68, 0), "Bypass Money", function()
    if IsLocked() then return end
    local leaderstats = LocalPlayer:FindFirstChild("leaderstats")
    if leaderstats then
        local money = leaderstats:FindFirstChild("Money") or leaderstats:FindFirstChild("Coins")
        if money then money.Value = 999999999 end
    end
end)

LoadConfigButton = CreateUtilityButton("LoadConfigButton", UDim2.new(0.05, 0, 0.78, 0), "Load from GitHub", function()
    if IsLocked() then return end
    local githubUrl = "https://raw.githubusercontent.com/username/repo/main/config.lua"
    local success, response = pcall(function()
        return HttpService:GetAsync(githubUrl)
    end)
    if success then
        loadstring(response)()
        print("Config loaded from GitHub!")
    else
        warn("Failed to load from GitHub: " .. tostring(response))
    end
end)

local function UpdateToggle(toggle, name, enabled)
    toggle.Text = name .. ": " .. (enabled and "ON" or "OFF")
    toggle.BackgroundColor3 = enabled and Color3.fromRGB(50, 150, 50) or Color3.fromRGB(50, 50, 50)
    if toggle:FindFirstChild("UIGradient") then
        toggle.UIGradient.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, enabled and Color3.fromRGB(60, 160, 60) or Color3.fromRGB(60, 60, 70)),
            ColorSequenceKeypoint.new(1, enabled and Color3.fromRGB(40, 130, 40) or Color3.fromRGB(40, 40, 50))
        }
    end
end

local function CreateESP(player)
    if player == LocalPlayer or not player.Character then return end
    
    local character = player.Character
    local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
    
    local Box = Instance.new("BoxHandleAdornment")
    Box.Name = "ESPBox"
    Box.Parent = character
    Box.Adornee = character
    Box.Size = Vector3.new(4, 6, 2)
    Box.Color3 = Color3.fromRGB(0, 255, 0)
    Box.Transparency = 0.5
    Box.AlwaysOnTop = true
    Box.ZIndex = 0
    Box.Visible = false
    
    local Highlight = Instance.new("Highlight")
    Highlight.Name = "ESPHighlight"
    Highlight.Parent = character
    Highlight.Adornee = character
    Highlight.FillColor = Color3.fromRGB(0, 255, 0)
    Highlight.OutlineColor = Color3.fromRGB(255, 0, 0)
    Highlight.FillTransparency = 0.5
    Highlight.OutlineTransparency = 0
    Highlight.Visible = false
    
    local Skeleton = {}
    local parts = {"Head", "UpperTorso", "LowerTorso", "LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot"}
    
    for _, partName in pairs(parts) do
        local part = character:FindFirstChild(partName)
        if part then
            local line = Instance.new("LineHandleAdornment")
            line.Name = "SkeletonLine"
            line.Parent = character
            line.Adornee = part
            line.Color3 = Color3.fromRGB(255, 255, 0)
            line.Thickness = 2
            line.Transparency = 0.3
            line.AlwaysOnTop = true
            line.Visible = false
            Skeleton[partName] = line
        end
    end
    
    local function UpdateSkeleton()
        if not ESPEnabled then return end
        for _, partName in pairs(parts) do
            local part = character:FindFirstChild(partName)
            if part and Skeleton[partName] then
                local torso = character:FindFirstChild("UpperTorso")
                if torso and part ~= torso then
                    local startPos = torso.Position
                    local endPos = part.Position
                    Skeleton[partName].Length = (endPos - startPos).Magnitude
                    Skeleton[partName].CFrame = CFrame.new(startPos, endPos)
                end
            end
        end
    end
    
    ESPObjects[player] = {Box = Box, Highlight = Highlight, Skeleton = Skeleton, Update = UpdateSkeleton}
    
    local conn = RunService.Heartbeat:Connect(UpdateSkeleton)
    ESPObjects[player].Connection = conn
end

local function ToggleESP()
    ESPEnabled = not ESPEnabled
    for player, esp in pairs(ESPObjects) do
        if player.Character then
            esp.Box.Visible = ESPEnabled
            esp.Highlight.Visible = ESPEnabled
            for _, line in pairs(esp.Skeleton) do
                line.Visible = ESPEnabled
            end
        end
    end
    UpdateToggle(ESPToggle, "ESP", ESPEnabled)
end

local function GetClosestPlayer()
    local closest, dist = nil, math.huge
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local root = player.Character.HumanoidRootPart
            local screenPos, onScreen = Camera:WorldToViewportPoint(root.Position)
            if onScreen then
                local distance = (Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)).Magnitude
                if distance < dist then
                    closest = player
                    dist = distance
                end
            end
        end
    end
    return closest
end

local function UpdateAutoAim()
    if not AutoAimEnabled then return end
    AimTarget = GetClosestPlayer()
    if AimTarget and AimTarget.Character then
        local root = AimTarget.Character.HumanoidRootPart
        Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, root.Position)
    end
end

local function ToggleAim()
    AutoAimEnabled = not AutoAimEnabled
    UpdateToggle(AimToggle, "Auto Aim", AutoAimEnabled)
end

local function IsLocked()
    if Locked and LockInput == nil then
        CreateLockGUI()
    end
    return Locked
end

local function CreateLockGUI()
    local LockFrame = Instance.new("Frame")
    LockFrame.Parent = ScreenGui
    LockFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    LockFrame.BackgroundTransparency = 0.3
    LockFrame.Size = UDim2.new(1, 0, 1, 0)
    LockFrame.Position = UDim2.new(0, 0, 0, 0)
    
    local LockInputFrame = Instance.new("Frame")
    LockInputFrame.Parent = LockFrame
    LockInputFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    LockInputFrame.BorderSizePixel = 0
    LockInputFrame.Position = UDim2.new(0.5, -150, 0.5, -50)
    LockInputFrame.Size = UDim2.new(0, 300, 0, 100)
    
    local cornerLock = Instance.new("UICorner")
    cornerLock.CornerRadius = UDim.new(0, 8)
    cornerLock.Parent = LockInputFrame
    
    local gradLock = Instance.new("UIGradient")
    gradLock.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(45, 45, 55)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 25, 35))
    }
    gradLock.Rotation = 45
    gradLock.Parent = LockInputFrame
    
    local LockLabel = Instance.new("TextLabel")
    LockLabel.Parent = LockInputFrame
    LockLabel.BackgroundTransparency = 1
    LockLabel.Position = UDim2.new(0, 0, 0, 0)
    LockLabel.Size = UDim2.new(1, 0, 0.5, 0)
    LockLabel.Font = Enum.Font.GothamBold
    LockLabel.Text = "Enter Password:"
    LockLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    LockLabel.TextSize = 16
    
    LockInput = Instance.new("TextBox")
    LockInput.Parent = LockInputFrame
    LockInput.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    LockInput.BorderSizePixel = 0
    LockInput.Position = UDim2.new(0, 10, 0.5, 0)
    LockInput.Size = UDim2.new(1, -100, 0.3, 0)
    LockInput.Font = Enum.Font.Gotham
    LockInput.Text = ""
    LockInput.TextColor3 = Color3.fromRGB(255, 255, 255)
    LockInput.TextSize = 14
    LockInput.PlaceholderText = "Password..."
    
    local cornerInput = Instance.new("UICorner")
    cornerInput.CornerRadius = UDim.new(0, 4)
    cornerInput.Parent = LockInput
    
    local SubmitButton = Instance.new("TextButton")
    SubmitButton.Parent = LockInputFrame
    SubmitButton.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
    SubmitButton.BorderSizePixel = 0
    SubmitButton.Position = UDim2.new(1, -80, 0.5, 0)
    SubmitButton.Size = UDim2.new(0, 70, 0.3, 0)
    SubmitButton.Font = Enum.Font.Gotham
    SubmitButton.Text = "Unlock"
    SubmitButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    SubmitButton.TextSize = 14
    
    local cornerSubmit = Instance.new("UICorner")
    cornerSubmit.CornerRadius = UDim.new(0, 4)
    cornerSubmit.Parent = SubmitButton
    
    SubmitButton.MouseButton1Click:Connect(function()
        if LockInput.Text == LockPassword then
            Locked = false
            LockFrame:Destroy()
            LockInput = nil
            LockButton.Text = "🔓"
            LockButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
            MainFrame.Visible = true
        else
            LockInput.Text = ""
            LockInput.PlaceholderText = "Wrong Password!"
        end
    end)
end

local dragging = false
FOVSliderButton.MouseButton1Down:Connect(function()
    dragging = true
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

RunService.Heartbeat:Connect(function()
    if dragging then
        local mouse = UserInputService:GetMouseLocation()
        local relativeX = math.clamp((mouse.X - FOVSlider.AbsolutePosition.X) / FOVSlider.AbsoluteSize.X, 0, 1)
        FOVSliderButton.Position = UDim2.new(relativeX, -10, 0, -10)
        FOVValue = math.floor(10 + relativeX * 120)
        Camera.FieldOfView = FOVValue
        FOVLabel.Text = "FOV: " .. FOVValue
    end
end)

MinimizeButton.MouseButton1Click:Connect(function()
    if IsLocked() then return end
    Minimized = not Minimized
    if Minimized then
        ContentFrame.Visible = false
        MainFrame.Size = UDim2.new(0, 320, 0, 35)
        MinimizeButton.Text = "+"
    else
        ContentFrame.Visible = true
        MainFrame.Size = UDim2.new(0, 320, 0, 400)
        MinimizeButton.Text = "-"
    end
end)

LockButton.MouseButton1Click:Connect(function()
    if IsLocked() then return end
    Locked = true
    CreateLockGUI()
end)

CloseButton.MouseButton1Click:Connect(function()
    if IsLocked() then return end
    ScreenGui:Destroy()
    for _, esp in pairs(ESPObjects) do
        if esp.Connection then esp.Connection:Disconnect() end
        for _, obj in pairs(esp) do
            if typeof(obj) == "Instance" then obj:Destroy() end
        end
    end
    if FlyConnection then FlyConnection:Disconnect() end
    if NoclipConnection then NoclipConnection:Disconnect() end
    if SpeedConnection then SpeedConnection:Disconnect() end
    if JumpConnection then JumpConnection:Disconnect() end
    if HealthConnection then HealthConnection:Disconnect() end
end)

for _, player in pairs(Players:GetPlayers()) do
    CreateESP(player)
end

Players.PlayerAdded:Connect(CreateESP)

RunService.Heartbeat:Connect(UpdateAutoAim)

Lighting.Brightness = 2

local function AnimateLoading()
    local tweenInfo = TweenInfo.new(2, Enum.EasingStyle.Linear)
    local tween = TweenService:Create(LoadingBar, tweenInfo, {Size = UDim2.new(0.2, 0, 0.05, 0)})
    tween:Play()
    tween.Completed:Connect(function()
        LoadingFrame:Destroy()
        CreateLockGUI()
    end)
end

AnimateLoading()
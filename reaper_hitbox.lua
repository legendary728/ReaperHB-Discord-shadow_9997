-- Reaper Hitbox by shadow
-- Volcano Executor Script: Simple UI to toggle white, semi-transparent hitbox expansion with face removal
-- Run in Volcano Executor on PC (attach to Roblox first)
-- Note: Exploiting can lead to bans; use at your own risk

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")

-- Create UI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.Name = "ReaperHitboxUI"
ScreenGui.ResetOnSpawn = false

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 200, 0, 140)
Frame.Position = UDim2.new(0.5, -100, 0.5, -70)
Frame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Frame.BorderSizePixel = 2
Frame.Parent = ScreenGui

-- Title: Reaper Hitbox
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 180, 0, 30)
Title.Position = UDim2.new(0.5, -90, 0, 10)
Title.BackgroundTransparency = 1
Title.Text = "Reaper Hitbox"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.Font = Enum.Font.SourceSans
Title.Parent = Frame

-- Subtitle: by shadow
local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(0, 180, 0, 20)
Subtitle.Position = UDim2.new(0.5, -90, 0, 40)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "by shadow"
Subtitle.TextColor3 = Color3.fromRGB(150, 150, 150)
Subtitle.TextScaled = true
Subtitle.TextSize = 14
Subtitle.Font = Enum.Font.SourceSans
Subtitle.Parent = Frame

-- Toggle Hitbox Button
local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0, 160, 0, 30)
ToggleButton.Position = UDim2.new(0.5, -80, 0, 70)
ToggleButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
ToggleButton.Text = "Toggle Hitbox: OFF"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.Font = Enum.Font.SourceSans
ToggleButton.TextScaled = true
ToggleButton.Parent = Frame

-- Visibility Button
local VisibilityButton = Instance.new("TextButton")
VisibilityButton.Size = UDim2.new(0, 160, 0, 30)
VisibilityButton.Position = UDim2.new(0.5, -80, 0, 110)
VisibilityButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
VisibilityButton.Text = "Hitbox Visibility: Invisible"
VisibilityButton.TextColor3 = Color3.fromRGB(255, 255, 255)
VisibilityButton.Font = Enum.Font.SourceSans
VisibilityButton.TextScaled = true
VisibilityButton.Parent = Frame

-- Draggable Frame
local dragging = false
local dragStart = nil
local startPos = nil

Frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Frame.Position
    end
end)

Frame.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

Frame.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- Hitbox expansion logic
local isEnabled = false
local isVisible = false -- false = invisible, true = visible
local loopRunning = false

local function increaseHitboxes()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local head = player.Character:FindFirstChild("Head")
            if head and head:IsA("BasePart") then
                head.Size = Vector3.new(10, 10, 10) -- Large hitbox size
                head.Transparency = isVisible and 0.5 or 1 -- Visible (0.5, semi-transparent) or invisible (1)
                head.BrickColor = BrickColor.new("Institutional white") -- White color when visible
                head.CanCollide = false -- Prevent collision issues
                -- Remove face (decals)
                for _, child in ipairs(head:GetChildren()) do
                    if child:IsA("Decal") then
                        child:Destroy() -- Remove face decal
                    end
                end
            end
        end
    end
end

-- Toggle hitbox expansion
ToggleButton.MouseButton1Click:Connect(function()
    isEnabled = not isEnabled
    ToggleButton.Text = "Toggle Hitbox: " .. (isEnabled and "ON" or "OFF")
    ToggleButton.BackgroundColor3 = isEnabled and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(100, 100, 100)

    if isEnabled and not loopRunning then
        loopRunning = true
        spawn(function()
            while isEnabled do
                increaseHitboxes()
                wait(5)
            end
            loopRunning = false
        end)
    end
end)

-- Toggle visibility
VisibilityButton.MouseButton1Click:Connect(function()
    isVisible = not isVisible
    VisibilityButton.Text = "Hitbox Visibility: " .. (isVisible and "Visible" or "Invisible")
    VisibilityButton.BackgroundColor3 = isVisible and Color3.fromRGB(255, 165, 0) or Color3.fromRGB(100, 100, 100)
    if isEnabled then
        increaseHitboxes() -- Immediately update visibility and color
    end
end)

print("Reaper Hitbox by shadow loaded! Use the UI to toggle white, semi-transparent hitboxes and visibility.")

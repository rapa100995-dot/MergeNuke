-- MERGE NUKE by HAZ
local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "MergeNuke"
gui.Parent = player.PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 200)
frame.Position = UDim2.new(0.5, -150, 0.5, -100)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
frame.BackgroundTransparency = 0.15
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.Text = "💣 MERGE NUKE"
title.TextColor3 = Color3.fromRGB(255, 100, 0)
title.BackgroundTransparency = 1
title.Font = Enum.Font.Bold
title.TextSize = 26
title.Parent = frame

local levelLabel = Instance.new("TextLabel")
levelLabel.Size = UDim2.new(1, 0, 0, 25)
levelLabel.Position = UDim2.new(0, 0, 0, 35)
levelLabel.Text = "Level: 1"
levelLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
levelLabel.BackgroundTransparency = 1
levelLabel.Font = Enum.Font.SourceSans
levelLabel.TextSize = 18
levelLabel.Parent = frame

local powerLabel = Instance.new("TextLabel")
powerLabel.Size = UDim2.new(1, 0, 0, 25)
powerLabel.Position = UDim2.new(0, 0, 0, 60)
powerLabel.Text = "Power: 10"
powerLabel.TextColor3 = Color3.fromRGB(255, 200, 0)
powerLabel.BackgroundTransparency = 1
powerLabel.Font = Enum.Font.SourceSans
powerLabel.TextSize = 18
powerLabel.Parent = frame

local mergeBtn = Instance.new("TextButton")
mergeBtn.Size = UDim2.new(0.6, 0, 0, 45)
mergeBtn.Position = UDim2.new(0.2, 0, 0, 100)
mergeBtn.Text = "💥 MERGE"
mergeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 0)
mergeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
mergeBtn.Font = Enum.Font.Bold
mergeBtn.TextSize = 20
mergeBtn.Parent = frame

local nukeBtn = Instance.new("TextButton")
nukeBtn.Size = UDim2.new(0.6, 0, 0, 45)
nukeBtn.Position = UDim2.new(0.2, 0, 0, 150)
nukeBtn.Text = "💢 NUKE"
nukeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
nukeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
nukeBtn.Font = Enum.Font.Bold
nukeBtn.TextSize = 20
nukeBtn.Parent = frame

local level = 1
local power = 10
local nukeReady = true

mergeBtn.MouseButton1Click:Connect(function()
    level = level + 1
    power = power + 5
    levelLabel.Text = "Level: " .. level
    powerLabel.Text = "Power: " .. power
    mergeBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
    wait(0.2)
    mergeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 0)
end)

nukeBtn.MouseButton1Click:Connect(function()
    if not nukeReady then return end
    nukeReady = false
    nukeBtn.Text = "⏳ COOLDOWN"
    nukeBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    
    local explosion = Instance.new("Explosion")
    explosion.Position = player.Character.HumanoidRootPart.Position + Vector3.new(0, 5, 0)
    explosion.BlastRadius = 20 + power
    explosion.BlastPressure = 500000 + (power * 10000)
    explosion.Parent = workspace
    
    wait(5)
    nukeReady = true
    nukeBtn.Text = "💢 NUKE"
    nukeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
end)

print("💣 Merge Nuke siap!")

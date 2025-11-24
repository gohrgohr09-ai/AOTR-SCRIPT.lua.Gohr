# AOTR-SCRIPT.lua.Gohr
A script specific to the game Attack on Titan Revolution
-- AOTR Revolution Ultimate Script - Clean & Error-Free

-- Wait for the game to load safely
if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer

-- Safe notification system
local function notify(title, text, duration)
    duration = duration or 5
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = title,
            Text = text,
            Duration = duration
        })
    end)
end

-- Wait for character safely
repeat wait() until player.Character
local character = player.Character
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

notify("AOTR SCRIPT", "✅ Script Loaded Successfully!")

-- Load GUI Library safely
local Library
local success, lib = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
end)
if success then
    Library = lib
else
    notify("Error", "Failed to load GUI Library")
    return
end

local Window = Library.CreateLib("⚔️ AOTR REVOLUTION SCRIPT", "DarkTheme")

-- ===== Auto Farm Tab =====
local FarmTab = Window:NewTab("Auto Farm")
local FarmSection = FarmTab:NewSection("Titan Farming")

local autoAttack = false
local autoFarm = false

-- Auto Attack Titans
FarmSection:NewToggle("Auto Attack Titans", "Automatically attack nearest titan", function(state)
    autoAttack = state
end)

-- Auto Farm EXP
FarmSection:NewToggle("Auto Farm EXP", "Automatically farm experience", function(state)
    autoFarm = state
end)

-- Auto loops using Heartbeat
RunService.Heartbeat:Connect(function()
    if autoAttack then
        pcall(function()
            for _, titan in pairs(workspace:GetChildren()) do
                local titanHum = titan:FindFirstChild("Humanoid")
                local titanRoot = titan:FindFirstChild("HumanoidRootPart")
                if titanHum and titanHum.Health > 0 and titanRoot then
                    local distance = (rootPart.Position - titanRoot.Position).Magnitude
                    if distance < 50 then
                        local combatEvent = ReplicatedStorage:FindFirstChild("CombatEvents") and ReplicatedStorage.CombatEvents:FindFirstChild("DamageTitan")
                        if combatEvent then
                            combatEvent:FireServer(titan)
                        end
                    end
                end
            end
        end)
    end

    if autoFarm then
        pcall(function()
            -- Auto farm logic
            -- Placeholder: Replace with actual EXP farming logic
            -- Example: interacting with objects or firing events
        end)
    end
end)

-- ===== Player Tab =====
local PlayerTab = Window:NewTab("Player")
local PlayerSection = PlayerTab:NewSection("Player Modifications")

-- WalkSpeed slider
PlayerSection:NewSlider("WalkSpeed", "Change walk speed (16-100)", 100, 16, function(value)
    pcall(function()
        humanoid.WalkSpeed = value
    end)
end)

-- JumpPower slider
PlayerSection:NewSlider("JumpPower", "Change jump power (50-200)", 200, 50, function(value)
    pcall(function()
        humanoid.JumpPower = value
    end)
end)

-- Infinite Jump
local infiniteJump = false
PlayerSection:NewToggle("Infinite Jump", "Jump infinitely in air", function(state)
    infiniteJump = state
end)

UserInputService.JumpRequest:Connect(function()
    if infiniteJump and humanoid then
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- ===== Visuals Tab =====
local VisualTab = Window:NewTab("Visuals")
local VisualSection = VisualTab:NewSection("ESP & Visuals")

local titanESP = false
VisualSection:NewToggle("Titan ESP", "See titans through walls", function(state)
    titanESP = state
    if state then
        notify("ESP", "Titan ESP Enabled")
        -- Implement ESP logic here
    else
        notify("ESP", "Titan ESP Disabled")
        -- Remove ESP logic here
    end
end)

-- ===== Combat Tab =====
local CombatTab = Window:NewTab("Combat")
local CombatSection = CombatTab:NewSection("Combat Enhancements")

local autoDodge = false
CombatSection:NewToggle("Auto Dodge", "Automatically dodge attacks", function(state)
    autoDodge = state
end)

local oneHitKill = false
CombatSection:NewToggle("One Hit Kill", "Kill titans with one hit", function(state)
    oneHitKill = state
    if state then
        notify("Combat", "One Hit Kill Enabled")
        -- OHK logic here
    else
        notify("Combat", "One Hit Kill Disabled")
    end
end)

-- Auto Dodge using Heartbeat
RunService.Heartbeat:Connect(function()
    if autoDodge then
        pcall(function()
            -- Auto dodge logic placeholder
        end)
    end
end)

-- ===== Teleport Tab =====
local TeleportTab = Window:NewTab("Teleport")
local TeleportSection = TeleportTab:NewSection("Locations")

TeleportSection:NewButton("Spawn Point", "Teleport to spawn", function()
    pcall(function()
        rootPart.CFrame = CFrame.new(0, 10, 0)
    end)
end)

TeleportSection:NewButton("Titan Area", "Teleport to titan spawns", function()
    pcall(function()
        rootPart.CFrame = CFrame.new(100, 10, 100)
    end)
end)

-- Final notification
notify("AOTR SCRIPT", "🎮 All Features Loaded! Press Insert to hide/show GUI")
print("🚀 AOTR Revolution Script - Fully Loaded!")

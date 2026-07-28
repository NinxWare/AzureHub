--[[
    ╔═══════════════════════════════════════════════════════════════╗
    ║     AzUrEHuB V2 - MURDER MYSTERY 2 COMPLETE HUB            ║
    ║          ESP, Knife Aura, Auto Farm & PvP Tools            ║
    ╚═══════════════════════════════════════════════════════════════╝
]]

if not game.IsLoaded then game.Loaded:Wait() end
task.wait(0.5)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")

local LP = Players.LocalPlayer
local Mouse = LP:GetMouse()

local Settings = {
    -- PvP
    AutoKillMurderer = false,
    AutoKillSheriff = false,
    AutoEvadeKiller = false,
    AutoParry = false,

    -- KNIFE
    KnifeAura = false,
    KnifeRange = 20,

    -- FARM
    AutoFarmCoins = false,
    FarmSpeed = 150,

    -- TELEPORT
    TeleportToKiller = false,
    TeleportToVictims = false,

    -- ESP
    ESPMurderer = false,
    ESPSheriff = false,
    ESPPlayers = false,
    ESPDistance = 2000,

    -- MISC
    SpeedBoost = false,
    SpeedValue = 50,
}

-- ════════════════════════════════════════════════════════════════
--                    HELPER FUNCTIONS
-- ════════════════════════════════════════════════════════════════

local function GetCharacter()
    return LP.Character
end

local function GetHRP()
    local char = GetCharacter()
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function GetHumanoid()
    local char = GetCharacter()
    return char and char:FindFirstChildOfClass("Humanoid")
end

local function FindMurderer()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LP and player.Character then
            local knife = player.Character:FindFirstChild("Knife") or 
                         player.Character:FindFirstChildOfClass("Tool")
            if knife then
                return player
            end
        end
    end
    return nil
end

local function FindNearest(maxDist)
    maxDist = maxDist or 1000
    local nearest, nearestDist = nil, maxDist
    
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LP and player.Character then
            local hrp = player.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local dist = LP:DistanceFromCharacter(hrp.Position)
                if dist < nearestDist then
                    nearest = player
                    nearestDist = dist
                end
            end
        end
    end
    
    return nearest, nearestDist
end

local function SafeTP(cf, speed)
    speed = speed or Settings.FarmSpeed
    local hrp = GetHRP()
    if not hrp or hrp.Anchored then return end
    
    local dist = (hrp.Position - cf.Position).Magnitude
    if dist < 100 then
        hrp.CFrame = cf
    else
        TweenService:Create(hrp, TweenInfo.new(dist / speed), {CFrame = cf}):Play()
    end
end

local function AutoParry()
    if not Settings.AutoParry then return end
    
    while Settings.AutoParry do
        pcall(function()
            local murderer = FindMurderer()
            if murderer and murderer.Character then
                local murdererHRP = murderer.Character:FindFirstChild("HumanoidRootPart")
                if murdererHRP then
                    local dist = LP:DistanceFromCharacter(murdererHRP.Position)
                    if dist < 30 then
                        mouse1press()
                        task.wait(0.05)
                        mouse1release()
                    end
                end
            end
        end)
        task.wait(0.1)
    end
end

local function KnifeAuraFunction()
    if not Settings.KnifeAura then return end
    
    while Settings.KnifeAura do
        pcall(function()
            local knife = GetCharacter():FindFirstChild("Knife") or 
                         GetCharacter():FindFirstChildOfClass("Tool")
            if knife then
                mouse1press()
                task.wait(0.05)
                mouse1release()
            end
        end)
        task.wait(0.2)
    end
end

-- ════════════════════════════════════════════════════════════════
--                    ESP SYSTEM
-- ════════════════════════════════════════════════════════════════

local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "AzureESP"
ESPFolder.Parent = CoreGui

local function CreateESP(part, name, color)
    if not part or not part.Parent then return end
    
    local box = Instance.new("BoxHandleAdornment")
    box.Size = Vector3.new(2, 3, 2)
    box.AlwaysOnTop = true
    box.Transparency = 0.5
    box.Color3 = color
    box.Adornee = part
    box.Parent = ESPFolder
    
    local bg = Instance.new("BillboardGui")
    bg.Adornee = part
    bg.Size = UDim2.new(0, 100, 0, 40)
    bg.StudsOffset = Vector3.new(0, 3, 0)
    
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(1, 0, 1, 0)
    label.TextSize = 10
    label.TextColor3 = color
    label.Text = name
    label.Parent = bg
    bg.Parent = ESPFolder
end

-- ════════════════════════════════════════════════════════════════
--                    WINDUI SETUP
-- ════════════════════════════════════════════════════════════════

local UILib
pcall(function()
    UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
end)

if not UILib then
    warn("[AzureHub] WindUI não carregado.")
    getgenv().AzureSettings = Settings
    return
end

local Win = UILib:CreateWindow({
    Title = "AzUrEHuB - Murder Mystery 2",
    Icon = "rbxassetid://10618644218",
    Author = "Styz_P",
    Titlebar = true,
    Theme = "Dark",
    Size = UDim2.fromOffset(600, 500),
    Resizable = true,
    KeyBind = Enum.KeyCode.RightControl,
})

local CombatTab = Win:Tab({Title = "⚔️ Combat", Icon = "rbxassetid://10618644218"})

CombatTab:Toggle("Auto Parry", false, function(value)
    Settings.AutoParry = value
    if value then task.spawn(AutoParry) end
end)

CombatTab:Toggle("Knife Aura", false, function(value)
    Settings.KnifeAura = value
    if value then task.spawn(KnifeAuraFunction) end
end)

CombatTab:Slider("Knife Range", 5, 50, 20, function(value)
    Settings.KnifeRange = value
end)

CombatTab:Toggle("Auto Kill Murderer", false, function(value)
    Settings.AutoKillMurderer = value
end)

CombatTab:Toggle("Auto Kill Sheriff", false, function(value)
    Settings.AutoKillSheriff = value
end)

local ESPTab = Win:Tab({Title = "👁️ ESP", Icon = "rbxassetid://10618644218"})

ESPTab:Toggle("ESP Murderer", false, function(value)
    Settings.ESPMurderer = value
    if value then
        local murderer = FindMurderer()
        if murderer and murderer.Character then
            CreateESP(murderer.Character:FindFirstChild("HumanoidRootPart"), "MURDERER", Color3.fromRGB(255, 0, 0))
        end
    end
end)

ESPTab:Toggle("ESP Sheriff", false, function(value)
    Settings.ESPSheriff = value
end)

ESPTab:Toggle("ESP Players", false, function(value)
    Settings.ESPPlayers = value
end)

local TeleportTab = Win:Tab({Title = "🌍 Teleport", Icon = "rbxassetid://10618644218"})

TeleportTab:Button("Teleport to Killer", function()
    local murderer = FindMurderer()
    if murderer and murderer.Character then
        SafeTP(murderer.Character:FindFirstChild("HumanoidRootPart").CFrame)
    end
end)

TeleportTab:Button("Teleport to Nearest", function()
    local player, dist = FindNearest()
    if player and player.Character then
        SafeTP(player.Character:FindFirstChild("HumanoidRootPart").CFrame)
    end
end)

local MiscTab = Win:Tab({Title = "⚙️ Misc", Icon = "rbxassetid://10618644218"})

MiscTab:Toggle("Speed Boost", false, function(value)
    Settings.SpeedBoost = value
end)

MiscTab:Slider("Speed Value", 10, 100, 50, function(value)
    Settings.SpeedValue = value
end)

getgenv().AzureSettings = Settings
print("[AzureHub] ✅ Murder Mystery 2 hub carregado!")

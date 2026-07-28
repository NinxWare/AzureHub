--[[
    ╔═══════════════════════════════════════════════════════════════╗
    ║      AzUrEHuB V2 - UNIVERSAL HUB (Fallback para qualquer)   ║
    ║         Ferramentas genéricas para todos os jogos            ║
    ╚═══════════════════════════════════════════════════════════════╝
    
    Este script serve como fallback para jogos não suportados
    com features genéricas úteis em qualquer game.
]]

if not game.IsLoaded then game.Loaded:Wait() end
task.wait(0.5)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

local LP = Players.LocalPlayer
local Mouse = LP:GetMouse()

local Settings = {
    -- MOVEMENT
    SpeedBoost = false,
    SpeedValue = 50,
    JumpBoost = false,
    JumpPower = 50,
    NoClip = false,

    -- UTILITY
    InfiniteHealth = false,
    InfiniteStamina = false,
    FreeFly = false,

    -- TELEPORT
    TeleportToMouse = false,
    TeleportToPlayer = "",

    -- ESP
    ESPPlayers = false,
    ESPDistance = 2000,

    -- MISC
    HideHat = false,
    UnlimitedRagdoll = false,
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

local function IsAlive()
    local hum = GetHumanoid()
    return hum and hum.Health > 0
end

local function SafeTP(cf, speed)
    speed = speed or 200
    local hrp = GetHRP()
    if not hrp or hrp.Anchored then return end
    
    local dist = (hrp.Position - cf.Position).Magnitude
    if dist < 100 then
        hrp.CFrame = cf
    else
        TweenService:Create(hrp, TweenInfo.new(dist / speed), {CFrame = cf}):Play()
    end
end

local function FindNearestPlayer(maxDist)
    maxDist = maxDist or 1500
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

-- ════════════════════════════════════════════════════════════════
--                    FEATURES
-- ════════════════════════════════════════════════════════════════

-- Speed Boost
task.spawn(function()
    while true do
        if Settings.SpeedBoost and IsAlive() then
            pcall(function()
                local hrp = GetHRP()
                if hrp then
                    hrp.Velocity = hrp.Velocity + Vector3.new(0, 0, Settings.SpeedValue * 0.15)
                end
            end)
        end
        task.wait(0.05)
    end
end)

-- Jump Boost
task.spawn(function()
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.KeyCode == Enum.KeyCode.Space and Settings.JumpBoost then
            local hrp = GetHRP()
            if hrp then
                hrp.AssemblyLinearVelocity = Vector3.new(0, Settings.JumpPower, 0)
            end
        end
    end)
end)

-- Infinite Health
task.spawn(function()
    while true do
        if Settings.InfiniteHealth and IsAlive() then
            pcall(function()
                local hum = GetHumanoid()
                if hum then
                    hum.Health = hum.MaxHealth
                end
            end)
        end
        task.wait(0.1)
    end
end)

-- Infinite Stamina
task.spawn(function()
    while true do
        if Settings.InfiniteStamina then
            pcall(function()
                local hum = GetHumanoid()
                if hum then
                    hum:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
                    hum:SetStateEnabled(Enum.HumanoidStateType.Running, true)
                end
            end)
        end
        task.wait(0.1)
    end
end)

-- No Clip
task.spawn(function()
    while true do
        if Settings.NoClip and IsAlive() then
            pcall(function()
                local char = GetCharacter()
                if char then
                    for _, part in ipairs(char:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.CanCollide = false
                        end
                    end
                end
            end)
        end
        task.wait(0.1)
    end
end)

-- Teleport to Mouse
task.spawn(function()
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.KeyCode == Enum.KeyCode.T and Settings.TeleportToMouse then
            if Mouse.Target then
                SafeTP(CFrame.new(Mouse.Hit.Position + Vector3.new(0, 3, 0)))
            end
        end
    end)
end)

-- ════════════════════════════════════════════════════════════════
--                    ESP SYSTEM
-- ════════════════════════════════════════════════════════════════

local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "AzureESP_Universal"
ESPFolder.Parent = CoreGui
local ESPObjects = {}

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
    bg.Size = UDim2.new(0, 120, 0, 40)
    bg.StudsOffset = Vector3.new(0, 4, 0)
    bg.AlwaysOnTop = true
    bg.MaxDistance = Settings.ESPDistance
    
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(1, 0, 1, 0)
    label.TextSize = 11
    label.TextColor3 = color
    label.TextStrokeTransparency = 0
    label.Text = name
    label.Parent = bg
    bg.Parent = ESPFolder
    
    table.insert(ESPObjects, {box = box, bg = bg})
end

local function ClearESP()
    for _, obj in ipairs(ESPObjects) do
        pcall(function() obj.box:Destroy() end)
        pcall(function() obj.bg:Destroy() end)
    end
    ESPObjects = {}
end

-- ════════════════════════════════════════════════════════════════
--                    WINDUI SETUP
-- ════════════════════════════════════════════════════════════════

local UILib
pcall(function()
    UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
end)

if not UILib then
    -- Fallback notification
    local sg = Instance.new("ScreenGui")
    sg.Name = "AzureUniversal"
    sg.ResetOnSpawn = false
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    sg.Parent = CoreGui
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 350, 0, 80)
    frame.Position = UDim2.new(0.5, -175, 0, 10)
    frame.BackgroundColor3 = Color3.fromRGB(10, 10, 30)
    frame.BorderSizePixel = 0
    frame.Parent = sg
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame
    
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0.5, 0)
    title.BackgroundTransparency = 1
    title.Text = "⚡ AzUrEHuB | Universal Mode"
    title.TextColor3 = Color3.fromRGB(0, 170, 255)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 14
    title.Parent = frame
    
    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(1, 0, 0.5, 0)
    sub.Position = UDim2.new(0, 0, 0.5, 0)
    sub.BackgroundTransparency = 1
    sub.Text = "Use getgenv().AzureSettings para configurar"
    sub.TextColor3 = Color3.fromRGB(150, 150, 200)
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 10
    sub.Parent = frame
    
    getgenv().AzureSettings = Settings
    print("[AzureHub] ✅ Modo Universal ativado (sem WindUI)")
    return
end

-- ════════════════════════════════════════════════════════════════
--                    BUILD WINDUI
-- ════════════════════════════════════════════════════════════════

local Win = UILib:CreateWindow({
    Title = "AzUrEHuB - Universal",
    Icon = "rbxassetid://10618644218",
    Author = "Styz_P",
    Titlebar = true,
    Theme = "Dark",
    Size = UDim2.fromOffset(600, 500),
    Resizable = true,
    KeyBind = Enum.KeyCode.RightControl,
})

-- ════════════════════════════════════════════════════════════════
--                    TAB 1: MOVEMENT
-- ════════════════════════════════════════════════════════════════

local MovementTab = Win:Tab({Title = "🚀 Movement", Icon = "rbxassetid://10618644218"})

MovementTab:Toggle("Speed Boost", false, function(value)
    Settings.SpeedBoost = value
end)

MovementTab:Slider("Speed Value", 10, 200, 50, function(value)
    Settings.SpeedValue = value
end)

MovementTab:Toggle("Jump Boost", false, function(value)
    Settings.JumpBoost = value
end)

MovementTab:Slider("Jump Power", 20, 150, 50, function(value)
    Settings.JumpPower = value
end)

MovementTab:Toggle("No Clip", false, function(value)
    Settings.NoClip = value
end)

MovementTab:Toggle("Free Fly", false, function(value)
    Settings.FreeFly = value
end)

-- ════════════════════════════════════════════════════════════════
--                    TAB 2: UTILITY
-- ════════════════════════════════════════════════════════════════

local UtilityTab = Win:Tab({Title = "⚙️ Utility", Icon = "rbxassetid://10618644218"})

UtilityTab:Toggle("Infinite Health", false, function(value)
    Settings.InfiniteHealth = value
end)

UtilityTab:Toggle("Infinite Stamina", false, function(value)
    Settings.InfiniteStamina = value
end)

UtilityTab:Toggle("Hide Hat", false, function(value)
    Settings.HideHat = value
    if value then
        local char = GetCharacter()
        if char then
            for _, acc in ipairs(char:GetChildren()) do
                if acc:IsA("Accessory") then
                    acc.Handle.Transparency = 1
                end
            end
        end
    end
end)

-- ════════════════════════════════════════════════════════════════
--                    TAB 3: TELEPORT
-- ════════════════════════════════════════════════════════════════

local TeleportTab = Win:Tab({Title = "🌍 Teleport", Icon = "rbxassetid://10618644218"})

TeleportTab:Toggle("Teleport to Mouse (T)", false, function(value)
    Settings.TeleportToMouse = value
end)

TeleportTab:Button("Teleport to Nearest", function()
    local player = FindNearestPlayer()
    if player and player.Character then
        SafeTP(player.Character:FindFirstChild("HumanoidRootPart").CFrame)
    end
end)

-- ════════════════════════════════════════════════════════════════
--                    TAB 4: ESP
-- ════════════════════════════════════════════════════════════════

local ESPTab = Win:Tab({Title = "👁️ ESP", Icon = "rbxassetid://10618644218"})

ESPTab:Toggle("ESP Players", false, function(value)
    Settings.ESPPlayers = value
    if not value then
        ClearESP()
    else
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LP and player.Character then
                local hrp = player.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    CreateESP(hrp, player.Name, Color3.fromRGB(255, 80, 80))
                end
            end
        end
    end
end)

ESPTab:Slider("ESP Distance", 100, 5000, 2000, function(value)
    Settings.ESPDistance = value
end)

-- ════════════════════════════════════════════════════════════════
--                    TAB 5: MISC
-- ════════════════════════════════════════════════════════════════

local MiscTab = Win:Tab({Title = "📋 Misc", Icon = "rbxassetid://10618644218"})

MiscTab:Button("Save Config", function()
    writefile("AzureHub_Universal.json", HttpService:JSONEncode(Settings))
end)

MiscTab:Button("Load Config", function()
    if isfile("AzureHub_Universal.json") then
        Settings = HttpService:JSONDecode(readfile("AzureHub_Universal.json"))
    end
end)

MiscTab:Button("Rejoin Server", function()
    game:GetService("TeleportService"):Teleport(game.PlaceId, LP)
end)

MiscTab:Button("Random Server", function()
    local servers = {}
    pcall(function()
        local res = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
        for _, s in ipairs(res.data) do
            if s.id ~= game.JobId and s.playing < s.maxPlayers then
                table.insert(servers, s.id)
            end
        end
    end)
    
    if #servers > 0 then
        game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, servers[math.random(1, #servers)], LP)
    end
end)

-- ════════════════════════════════════════════════════════════════
--                    EXPORT
-- ════════════════════════════════════════════════════════════════

getgenv().AzureSettings = Settings
getgenv().AzureUniversal = {
    Settings = Settings,
    FindNearestPlayer = FindNearestPlayer,
    SafeTP = SafeTP,
    GetCharacter = GetCharacter,
    GetHRP = GetHRP,
    GetHumanoid = GetHumanoid,
}

print("[AzureHub] ✅ Universal hub carregado com sucesso!")
print("[AzureHub] Jogo PlaceId: " .. game.PlaceId)
print("[AzureHub] Use getgenv().AzureSettings para acessar configurações")

--[[
    ╔═══════════════════════════════════════════════════════════════╗
    ║      AzUrEHuB V2 - MULTI GAMES HUB BUNDLE                   ║
    ║    Adopt Me | Arsenal | Evade | Tower of Hell | e mais      ║
    ╚═══════════════════════════════════════════════════════════════╝
    
    Este arquivo contém templates e estruturas para múltiplos jogos.
    Cada jogo tem sua própria seção.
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
local PlaceId = game.PlaceId

-- ════════════════════════════════════════════════════════════════
--              ADOPT ME! (920587237)
-- ════════════════════════════════════════════════════════════════

if PlaceId == 920587237 then
    local AdoptMeSettings = {
        AutoFarmGold = false,
        AutoHatchEggs = false,
        AutoLevelUp = false,
        AutoMakeMoney = false,
        FarmSpeed = 150,
    }
    
    local function GetCharacter() return LP.Character end
    local function GetHRP() local char = GetCharacter() return char and char:FindFirstChild("HumanoidRootPart") end
    
    local function SafeTP(cf, speed)
        speed = speed or AdoptMeSettings.FarmSpeed
        local hrp = GetHRP()
        if not hrp or hrp.Anchored then return end
        local dist = (hrp.Position - cf.Position).Magnitude
        if dist < 100 then hrp.CFrame = cf
        else TweenService:Create(hrp, TweenInfo.new(dist / speed), {CFrame = cf}):Play() end
    end
    
    local UILib
    pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
    end)
    
    if UILib then
        local Win = UILib:CreateWindow({
            Title = "AzUrEHuB - Adopt Me!",
            Icon = "rbxassetid://10618644218",
            Author = "Styz_P",
            Titlebar = true,
            Theme = "Dark",
            Size = UDim2.fromOffset(600, 500),
            Resizable = true,
            KeyBind = Enum.KeyCode.RightControl,
        })
        
        local FarmTab = Win:Tab({Title = "💰 Farming", Icon = "rbxassetid://10618644218"})
        FarmTab:Toggle("Auto Farm Gold", false, function(v) AdoptMeSettings.AutoFarmGold = v end)
        FarmTab:Toggle("Auto Hatch Eggs", false, function(v) AdoptMeSettings.AutoHatchEggs = v end)
        FarmTab:Toggle("Auto Level Up", false, function(v) AdoptMeSettings.AutoLevelUp = v end)
        FarmTab:Slider("Farm Speed", 50, 400, 150, function(v) AdoptMeSettings.FarmSpeed = v end)
        
        local MiscTab = Win:Tab({Title = "⚙️ Misc", Icon = "rbxassetid://10618644218"})
        MiscTab:Button("Save Config", function()
            writefile("AzureHub_AdoptMe.json", HttpService:JSONEncode(AdoptMeSettings))
        end)
    end
    
    getgenv().AzureSettings = AdoptMeSettings
end

-- ════════════════════════════════════════════════════════════════
--              ARSENAL (286090429)
-- ════════════════════════════════════════════════════════════════

if PlaceId == 286090429 then
    local ArsenalSettings = {
        AutoFarm = false,
        AutoHeadshot = false,
        AutoSpray = false,
        NoRecoil = false,
        Aimbot = false,
        FarmSpeed = 100,
        AimbotFOV = 50,
    }
    
    local function GetCharacter() return LP.Character end
    local function GetHRP() local char = GetCharacter() return char and char:FindFirstChild("HumanoidRootPart") end
    
    local UILib
    pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
    end)
    
    if UILib then
        local Win = UILib:CreateWindow({
            Title = "AzUrEHuB - Arsenal",
            Icon = "rbxassetid://10618644218",
            Author = "Styz_P",
            Titlebar = true,
            Theme = "Dark",
            Size = UDim2.fromOffset(600, 500),
            Resizable = true,
            KeyBind = Enum.KeyCode.RightControl,
        })
        
        local CombatTab = Win:Tab({Title = "⚔️ Combat", Icon = "rbxassetid://10618644218"})
        CombatTab:Toggle("Auto Farm", false, function(v) ArsenalSettings.AutoFarm = v end)
        CombatTab:Toggle("Auto Headshot", false, function(v) ArsenalSettings.AutoHeadshot = v end)
        CombatTab:Toggle("No Recoil", false, function(v) ArsenalSettings.NoRecoil = v end)
        CombatTab:Toggle("Aimbot", false, function(v) ArsenalSettings.Aimbot = v end)
        CombatTab:Slider("Aimbot FOV", 10, 200, 50, function(v) ArsenalSettings.AimbotFOV = v end)
        
        local MiscTab = Win:Tab({Title = "⚙️ Misc", Icon = "rbxassetid://10618644218"})
        MiscTab:Button("Save Config", function()
            writefile("AzureHub_Arsenal.json", HttpService:JSONEncode(ArsenalSettings))
        end)
    end
    
    getgenv().AzureSettings = ArsenalSettings
end

-- ════════════════════════════════════════════════════════════════
--              EVADE (9847920144)
-- ════════════════════════════════════════════════════════════════

if PlaceId == 9847920144 then
    local EvadeSettings = {
        AutoEvade = false,
        AutoKill = false,
        AutoFarm = false,
        SpeedBoost = false,
        JumpBoost = false,
    }
    
    local function GetCharacter() return LP.Character end
    local function GetHRP() local char = GetCharacter() return char and char:FindFirstChild("HumanoidRootPart") end
    
    local UILib
    pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
    end)
    
    if UILib then
        local Win = UILib:CreateWindow({
            Title = "AzUrEHuB - Evade",
            Icon = "rbxassetid://10618644218",
            Author = "Styz_P",
            Titlebar = true,
            Theme = "Dark",
            Size = UDim2.fromOffset(600, 500),
            Resizable = true,
            KeyBind = Enum.KeyCode.RightControl,
        })
        
        local CombatTab = Win:Tab({Title = "⚔️ Combat", Icon = "rbxassetid://10618644218"})
        CombatTab:Toggle("Auto Evade", false, function(v) EvadeSettings.AutoEvade = v end)
        CombatTab:Toggle("Auto Kill", false, function(v) EvadeSettings.AutoKill = v end)
        
        local MiscTab = Win:Tab({Title = "⚙️ Misc", Icon = "rbxassetid://10618644218"})
        MiscTab:Toggle("Speed Boost", false, function(v) EvadeSettings.SpeedBoost = v end)
        MiscTab:Toggle("Jump Boost", false, function(v) EvadeSettings.JumpBoost = v end)
    end
    
    getgenv().AzureSettings = EvadeSettings
end

-- ════════════════════════════════════════════════════════════════
--              TOWER OF HELL (1220701603)
-- ════════════════════════════════════════════════════════════════

if PlaceId == 1220701603 then
    local TowerSettings = {
        SpeedRun = false,
        NoClip = false,
        JumpPower = 50,
        WalkSpeed = 50,
    }
    
    local function GetCharacter() return LP.Character end
    local function GetHRP() local char = GetCharacter() return char and char:FindFirstChild("HumanoidRootPart") end
    local function GetHumanoid() local char = GetCharacter() return char and char:FindFirstChildOfClass("Humanoid") end
    
    local UILib
    pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
    end)
    
    if UILib then
        local Win = UILib:CreateWindow({
            Title = "AzUrEHuB - Tower of Hell",
            Icon = "rbxassetid://10618644218",
            Author = "Styz_P",
            Titlebar = true,
            Theme = "Dark",
            Size = UDim2.fromOffset(600, 500),
            Resizable = true,
            KeyBind = Enum.KeyCode.RightControl,
        })
        
        local MovementTab = Win:Tab({Title = "🚀 Movement", Icon = "rbxassetid://10618644218"})
        MovementTab:Toggle("Speed Run", false, function(v) TowerSettings.SpeedRun = v end)
        MovementTab:Toggle("No Clip", false, function(v) TowerSettings.NoClip = v end)
        MovementTab:Slider("Jump Power", 20, 150, 50, function(v) TowerSettings.JumpPower = v end)
        MovementTab:Slider("Walk Speed", 16, 100, 50, function(v) TowerSettings.WalkSpeed = v end)
    end
    
    getgenv().AzureSettings = TowerSettings
end

-- ════════════════════════════════════════════════════════════════
--              DRESS TO IMPRESS (3551247592)
-- ════════════════════════════════════════════════════════════════

if PlaceId == 3551247592 then
    local DressSettings = {
        AutoDress = false,
        AutoWin = false,
    }
    
    local UILib
    pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
    end)
    
    if UILib then
        local Win = UILib:CreateWindow({
            Title = "AzUrEHuB - Dress to Impress",
            Icon = "rbxassetid://10618644218",
            Author = "Styz_P",
            Titlebar = true,
            Theme = "Dark",
            Size = UDim2.fromOffset(600, 500),
            Resizable = true,
            KeyBind = Enum.KeyCode.RightControl,
        })
        
        local GameTab = Win:Tab({Title = "🎮 Game", Icon = "rbxassetid://10618644218"})
        GameTab:Toggle("Auto Dress", false, function(v) DressSettings.AutoDress = v end)
        GameTab:Toggle("Auto Win", false, function(v) DressSettings.AutoWin = v end)
    end
    
    getgenv().AzureSettings = DressSettings
end

-- ════════════════════════════════════════════════════════════════
--              FISCH (16732694052)
-- ════════════════════════════════════════════════════════════════

if PlaceId == 16732694052 then
    local FischSettings = {
        AutoFish = false,
        AutoSell = false,
        AutoUpgrade = false,
        CastSpeed = 1,
    }
    
    local UILib
    pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
    end)
    
    if UILib then
        local Win = UILib:CreateWindow({
            Title = "AzUrEHuB - Fisch",
            Icon = "rbxassetid://10618644218",
            Author = "Styz_P",
            Titlebar = true,
            Theme = "Dark",
            Size = UDim2.fromOffset(600, 500),
            Resizable = true,
            KeyBind = Enum.KeyCode.RightControl,
        })
        
        local FarmTab = Win:Tab({Title = "🎣 Fishing", Icon = "rbxassetid://10618644218"})
        FarmTab:Toggle("Auto Fish", false, function(v) FischSettings.AutoFish = v end)
        FarmTab:Toggle("Auto Sell", false, function(v) FischSettings.AutoSell = v end)
        FarmTab:Toggle("Auto Upgrade", false, function(v) FischSettings.AutoUpgrade = v end)
        FarmTab:Slider("Cast Speed", 0.1, 3, 1, function(v) FischSettings.CastSpeed = v end)
    end
    
    getgenv().AzureSettings = FischSettings
end

-- ════════════════════════════════════════════════════════════════
--              PET SIMULATOR X (6284583030)
-- ════════════════════════════════════════════════════════════════

if PlaceId == 6284583030 then
    local PetSimSettings = {
        AutoFarm = false,
        AutoHatch = false,
        AutoRebirth = false,
        AutoFusion = false,
    }
    
    local UILib
    pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
    end)
    
    if UILib then
        local Win = UILib:CreateWindow({
            Title = "AzUrEHuB - Pet Simulator X",
            Icon = "rbxassetid://10618644218",
            Author = "Styz_P",
            Titlebar = true,
            Theme = "Dark",
            Size = UDim2.fromOffset(600, 500),
            Resizable = true,
            KeyBind = Enum.KeyCode.RightControl,
        })
        
        local FarmTab = Win:Tab({Title = "🐾 Farming", Icon = "rbxassetid://10618644218"})
        FarmTab:Toggle("Auto Farm", false, function(v) PetSimSettings.AutoFarm = v end)
        FarmTab:Toggle("Auto Hatch", false, function(v) PetSimSettings.AutoHatch = v end)
        FarmTab:Toggle("Auto Rebirth", false, function(v) PetSimSettings.AutoRebirth = v end)
        FarmTab:Toggle("Auto Fusion", false, function(v) PetSimSettings.AutoFusion = v end)
    end
    
    getgenv().AzureSettings = PetSimSettings
end

-- ════════════════════════════════════════════════════════════════
--              RIVALS (5801602951)
-- ════════════════════════════════════════════════════════════════

if PlaceId == 5801602951 then
    local RivalsSettings = {
        AutoFarm = false,
        Aimbot = false,
        NoRecoil = false,
        AutoWin = false,
    }
    
    local UILib
    pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
    end)
    
    if UILib then
        local Win = UILib:CreateWindow({
            Title = "AzUrEHuB - RIVALS",
            Icon = "rbxassetid://10618644218",
            Author = "Styz_P",
            Titlebar = true,
            Theme = "Dark",
            Size = UDim2.fromOffset(600, 500),
            Resizable = true,
            KeyBind = Enum.KeyCode.RightControl,
        })
        
        local CombatTab = Win:Tab({Title = "⚔️ Combat", Icon = "rbxassetid://10618644218"})
        CombatTab:Toggle("Auto Farm", false, function(v) RivalsSettings.AutoFarm = v end)
        CombatTab:Toggle("Aimbot", false, function(v) RivalsSettings.Aimbot = v end)
        CombatTab:Toggle("No Recoil", false, function(v) RivalsSettings.NoRecoil = v end)
    end
    
    getgenv().AzureSettings = RivalsSettings
end

-- ════════════════════════════════════════════════════════════════
--              THEME PARK TYCOON 2 (1969820410)
-- ════════════════════════════════════════════════════════════════

if PlaceId == 1969820410 then
    local TycoonSettings = {
        AutoClicker = false,
        AutoUpgrade = false,
        AutoMakeMoney = false,
    }
    
    local UILib
    pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
    end)
    
    if UILib then
        local Win = UILib:CreateWindow({
            Title = "AzUrEHuB - Theme Park Tycoon 2",
            Icon = "rbxassetid://10618644218",
            Author = "Styz_P",
            Titlebar = true,
            Theme = "Dark",
            Size = UDim2.fromOffset(600, 500),
            Resizable = true,
            KeyBind = Enum.KeyCode.RightControl,
        })
        
        local TycoonTab = Win:Tab({Title = "🎡 Tycoon", Icon = "rbxassetid://10618644218"})
        TycoonTab:Toggle("Auto Clicker", false, function(v) TycoonSettings.AutoClicker = v end)
        TycoonTab:Toggle("Auto Upgrade", false, function(v) TycoonSettings.AutoUpgrade = v end)
        TycoonTab:Toggle("Auto Make Money", false, function(v) TycoonSettings.AutoMakeMoney = v end)
    end
    
    getgenv().AzureSettings = TycoonSettings
end

print("[AzureHub] ✅ Multi-Games hub carregado!")
print("[AzureHub] Jogo detectado: " .. PlaceId)

--[[
    ╔═══════════════════════════════════════════════════════════════╗
    ║         AzUrEHuB V2 - BROOKHAVEN RP COMPLETE HUB            ║
    ║     Money Farm, Vehicle, Home & Roleplay Features           ║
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
    -- FARMING
    AutoFarmMoney = false,
    AutoFarmFood = false,
    FarmSpeed = 150,

    -- JOBS
    AutoDoJob = false,
    SelectedJob = "Delivery",

    -- VEHICLES
    AutoGetVehicle = false,
    VehicleSelected = "Car",

    -- HOMES
    AutoBuyHome = false,
    HomeSelected = 1,

    -- MONEY
    MoneyMultiplier = 1,

    -- TELEPORT
    LocationSelected = "Home",

    -- ESP
    ESPPlayers = false,
    ESPMoney = false,
    ESPVehicles = false,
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

local function GetNearestJob()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and string.find(obj.Name:lower(), "job") then
            return obj
        end
    end
    return nil
end

local function AutoMoneyFarm()
    if not Settings.AutoFarmMoney then return end
    
    while Settings.AutoFarmMoney do
        pcall(function()
            -- Procurar por objetos de dinheiro no mapa
            for _, obj in ipairs(Workspace:GetDescendants()) do
                if obj:IsA("BasePart") and (string.find(obj.Name:lower(), "money") or 
                   string.find(obj.Name:lower(), "cash")) then
                    local hrp = GetHRP()
                    if hrp then
                        SafeTP(obj.CFrame)
                        task.wait(0.5)
                    end
                end
            end
        end)
        task.wait(1)
    end
end

local function AutoDoJob()
    if not Settings.AutoDoJob then return end
    
    while Settings.AutoDoJob do
        local job = GetNearestJob()
        if job then
            SafeTP(job.CFrame)
            task.wait(0.5)
            mouse1press()
            task.wait(0.1)
            mouse1release()
        end
        task.wait(2)
    end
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
    Title = "AzUrEHuB - Brookhaven RP",
    Icon = "rbxassetid://10618644218",
    Author = "Styz_P",
    Titlebar = true,
    Theme = "Dark",
    Size = UDim2.fromOffset(600, 500),
    Resizable = true,
    KeyBind = Enum.KeyCode.RightControl,
})

-- ════════════════════════════════════════════════════════════════
--                    TABS
-- ════════════════════════════════════════════════════════════════

local FarmTab = Win:Tab({Title = "💰 Farming", Icon = "rbxassetid://10618644218"})

FarmTab:Toggle("Auto Farm Money", false, function(value)
    Settings.AutoFarmMoney = value
    if value then task.spawn(AutoMoneyFarm) end
end)

FarmTab:Toggle("Auto Farm Food", false, function(value)
    Settings.AutoFarmFood = value
end)

FarmTab:Slider("Farm Speed", 50, 400, 150, function(value)
    Settings.FarmSpeed = value
end)

local JobTab = Win:Tab({Title = "🏢 Jobs", Icon = "rbxassetid://10618644218"})

JobTab:Toggle("Auto Do Job", false, function(value)
    Settings.AutoDoJob = value
    if value then task.spawn(AutoDoJob) end
end)

JobTab:Dropdown("Select Job", {"Delivery", "Cleaning", "Cooking", "Police"}, function(value)
    Settings.SelectedJob = value
end)

local VehicleTab = Win:Tab({Title = "🚗 Vehicles", Icon = "rbxassetid://10618644218"})

VehicleTab:Toggle("Auto Get Vehicle", false, function(value)
    Settings.AutoGetVehicle = value
end)

VehicleTab:Dropdown("Vehicle Type", {"Car", "Bike", "Bus"}, function(value)
    Settings.VehicleSelected = value
end)

local HomeTab = Win:Tab({Title = "🏠 Home", Icon = "rbxassetid://10618644218"})

HomeTab:Toggle("Auto Buy Home", false, function(value)
    Settings.AutoBuyHome = value
end)

HomeTab:Slider("Home Selection", 1, 10, 1, function(value)
    Settings.HomeSelected = value
end)

local MiscTab = Win:Tab({Title = "⚙️ Misc", Icon = "rbxassetid://10618644218"})

MiscTab:Button("Save Config", function()
    writefile("AzureHub_Brookhaven.json", HttpService:JSONEncode(Settings))
end)

getgenv().AzureSettings = Settings
print("[AzureHub] ✅ Brookhaven RP hub carregado!")

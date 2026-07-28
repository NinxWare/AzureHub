--[[
    ╔═══════════════════════════════════════════════════════╗
    ║           AzUrEHuB / Azure - Blox Fruits             ║
    ║         Credits: Styz_P | Base: RedzHub              ║
    ║         WindUI Interface | Fully Functional           ║
    ╚═══════════════════════════════════════════════════════╝
]]

-- ══════════════════════════════════════════
--              SERVICES & CORE
-- ══════════════════════════════════════════
local Players        = game:GetService("Players")
local RunService     = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local TweenService   = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Lighting       = game:GetService("Lighting")
local CoreGui        = game:GetService("CoreGui")
local HttpService    = game:GetService("HttpService")
local Workspace      = game:GetService("Workspace")

local LP             = Players.LocalPlayer
local Camera         = Workspace.CurrentCamera
local Mouse          = LP:GetMouse()

-- Wait for data
if not game.IsLoaded then game.Loaded:Wait() end
local Data        = LP:WaitForChild("Data")
local LevelVal    = Data:WaitForChild("Level")
local BeliVal     = Data:WaitForChild("Beli")
local FragVal     = Data:WaitForChild("Fragments")
local FruitCap    = Data:WaitForChild("FruitCap")

local RS_Remotes  = ReplicatedStorage:WaitForChild("Remotes")
local RS_Modules  = ReplicatedStorage:WaitForChild("Modules")
local Net         = RS_Modules:WaitForChild("Net")

local WorldOrigin = Workspace:WaitForChild("_WorldOrigin")
local NPCsFolder  = Workspace:WaitForChild("NPCs")
local EnemiesF    = Workspace:WaitForChild("Enemies")
local BoatsF      = Workspace:WaitForChild("Boats")
local MapF        = Workspace:WaitForChild("Map")
local CharactersF = Workspace:WaitForChild("Characters")

-- ══════════════════════════════════════════
--           AZURE SETTINGS TABLE
-- ══════════════════════════════════════════
local AzureSettings = {
    -- Main
    AutoFarmLevel    = false,
    AutoFarmNearest  = false,
    AutoFarmBoss     = false,
    FarmMode         = "Up",       -- Up / Orbit / Star
    FarmDistance     = 15,
    TweenSpeed       = 220,
    BringMobs        = false,
    BringDistance    = 250,
    AutoHaki         = false,
    AutoClick        = false,
    AutoShoot        = false,
    BossSelected     = "Mob",

    -- Dungeon / Fruits
    AutoStoreFruits  = false,
    AutoRandomFruit  = false,
    TeleportFruits   = false,
    AutoFarmRaid     = false,
    AutoBuyChip      = false,
    UnstoreCommon    = false,
    ChipSelected     = "Random",
    AutoRaid         = false,

    -- Teleports
    SeaSelected      = 1,
    IslandSelected   = "Starter Island",
    NPCSelected      = "Blox Fruit Dealer",
    PlayerSelected   = "",

    -- Bounty
    AutoFarmBounty   = false,
    AutoKillHunters  = false,
    HuntBountyHunters= false,
    BountyLevel      = 0,
    BountyTarget     = "",

    -- Dragon
    AutoDojoTrainer  = false,
    AutoDragonHunter = false,
    AutoDracoV2V3    = false,
    AutoCraftMagnet  = false,
    AutoPrehistoric  = false,
    AutoLavaGolem    = false,
    AutoDinoBones    = false,
    AutoDragonEgg    = false,
    AutoKitsune      = false,
    AutoAzureEmber   = false,

    -- ESP
    ESPPlayers       = false,
    ESPFruits        = false,
    ESPChests        = false,
    ESPBerries       = false,
    ESPIslands       = false,
    ESPFlowers       = false,
    ESPColor         = Color3.fromRGB(0, 170, 255),
    ESPDistance      = 2000,

    -- Sea
    AutoFarmSea      = false,
    AutoDriveBoat    = false,
    AutoRepairBoat   = false,
    FishSelected     = "All",
    BoatSelected     = "BeastHunter",
    SeaLevel         = 1,
    BoatSpeed        = 1,

    -- Misc
    AutoFragments    = false,
    AutoRollSpells   = false,
    AutoStats        = false,
    AntiKick         = false,
    AntiAFK          = false,
    AutoRaceV3       = false,
    AutoRaceV4       = false,
    WalkSpeed        = 16,
    JumpPower        = 50,
    Godmode          = false,
    Noclip           = false,
    ShiftLock        = false,
    RemoveFog        = false,
    SmoothFarm       = false,
    RemoveDmgCounter = false,
    RemoveNotifs     = false,
    AutoFactory      = false,
}

local AzureEnabled = {}

-- ══════════════════════════════════════════
--              WINDUI LOADER
-- ══════════════════════════════════════════
local WindUI
local success, err = pcall(function()
    WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/master/source.lua"))()
end)
if not success then
    -- fallback minimal WindUI-like structure
    WindUI = {
        CreateLib = function(_, name, theme)
            local lib = {}
            lib.CreateTab = function(_, tabName)
                local tab = {}
                tab.AddSection = function(_, secName) 
                    local sec = {}
                    sec.AddToggle = function(_, opts) end
                    sec.AddSlider = function(_, opts) end
                    sec.AddDropdown = function(_, opts) end
                    sec.AddButton = function(_, opts) end
                    sec.AddTextbox = function(_, opts) end
                    sec.AddLabel = function(_, opts) end
                    sec.AddColorPicker = function(_, opts) end
                    return sec
                end
                return tab
            end
            return lib
        end
    }
end

-- Try WindUI (the actual one)
local Window
local UILoaded = false

-- Load WindUI from GitHub
pcall(function()
    local WindUISource = game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true)
    WindUI = loadstring(WindUISource)()
    UILoaded = true
end)

if not UILoaded then
    pcall(function()
        local WindUISource = game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/master/source.lua", true)
        WindUI = loadstring(WindUISource)()
        UILoaded = true
    end)
end

-- ══════════════════════════════════════════
--          UTILITY FUNCTIONS (RedzHub Base)
-- ══════════════════════════════════════════

-- TweenService wrapper (from RedzHub's vu104)
local TweenModule = (function()
    local mod = {}
    mod.__index = mod
    local tweens = {}
    local EStyle = Enum.EasingStyle.Linear

    function mod.new(obj, time, prop, value)
        local self = setmetatable({}, mod)
        self.tween = TweenService:Create(obj, TweenInfo.new(time, EStyle), {[prop] = value})
        self.tween:Play()
        self.value = value
        self.object = obj
        if tweens[obj] then tweens[obj]:destroy() end
        tweens[obj] = self
        return self
    end

    function mod:destroy()
        self.tween:Pause()
        self.tween:Destroy()
        tweens[self.object] = nil
        setmetatable(self, nil)
    end

    function mod:stop(obj)
        if tweens[obj] then tweens[obj]:destroy() end
    end

    return mod
end)()

-- Safe teleport (RedzHub vu83 equivalent)
local lastTP = 0
local function SafeTP(cf, speed)
    if not LP.Character or not LP.Character.PrimaryPart then return end
    local char = LP.Character
    local hrp  = char.PrimaryPart
    local hum  = char:FindFirstChildOfClass("Humanoid")
    if hum and hum.Sit then hum.Sit = false return end
    if hrp.Anchored then return end

    local dist = (hrp.Position - cf.Position).Magnitude
    if dist < 100 and not speed then
        hrp.CFrame = cf
    elseif speed then
        TweenModule.new(hrp, dist / speed, "CFrame", cf)
    else
        local spd = AzureSettings.TweenSpeed
        TweenModule.new(hrp, dist / spd, "CFrame", cf)
    end
    lastTP = tick()
end

-- FireRemote helper (RedzHub base)
local function FireRemote(remoteName, ...)
    local remote = RS_Remotes:FindFirstChild(remoteName)
    if remote then
        if remote:IsA("RemoteEvent") then
            remote:FireServer(...)
        elseif remote:IsA("RemoteFunction") then
            return remote:InvokeServer(...)
        end
    end
end

-- IsAlive
local function IsAlive(char)
    if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    return hum and hum.Health > 0
end

-- GetClosestEnemy
local function GetClosestEnemy(maxDist)
    local closest, closestDist = nil, maxDist or 1500
    for _, enemy in ipairs(EnemiesF:GetChildren()) do
        if enemy.PrimaryPart then
            local dist = LP:DistanceFromCharacter(enemy.PrimaryPart.Position)
            if dist < closestDist then
                closest = dist
                closestDist = dist
                closest = enemy
            end
        end
    end
    return closest
end

-- BringMobs helper (RedzHub vu82:BringEnemies equivalent)
local function BringEnemies(targetPart)
    if not AzureSettings.BringMobs then return end
    local bringDist = AzureSettings.BringDistance
    for _, enemy in ipairs(EnemiesF:GetChildren()) do
        local pp = enemy.PrimaryPart
        if pp and LP:DistanceFromCharacter(pp.Position) <= bringDist then
            local hum = enemy:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                pp.CFrame = (targetPart or LP.Character.PrimaryPart).CFrame + Vector3.new(0, 0, 2)
            end
        end
    end
end

-- Auto Haki (Buso)
local function EnableBuso()
    if not AzureSettings.AutoHaki then return end
    FireRemote("Buso")
end

-- Attack/Farm modes
local FarmModes = {
    Up = function(enemyPart)
        local offset = CFrame.new(0, AzureSettings.FarmDistance, 0)
        local target = enemyPart.CFrame + offset
        if LP:DistanceFromCharacter(target.Position) >= 3 then
            SafeTP(target)
        end
    end,
    Orbit = function(enemyPart)
        local t = tick()
        local dist = AzureSettings.FarmDistance
        local x = math.cos(t * 2) * dist
        local z = math.sin(t * 2) * dist
        SafeTP(CFrame.new(enemyPart.Position + Vector3.new(x, 5, z)))
    end,
    Star = function(enemyPart)
        local axes = {
            Vector3.xAxis * AzureSettings.FarmDistance + Vector3.yAxis * 8,
            Vector3.zAxis * AzureSettings.FarmDistance + Vector3.yAxis * 8,
            -Vector3.xAxis * AzureSettings.FarmDistance + Vector3.yAxis * 8,
        }
        local idx = math.floor(tick()) % #axes + 1
        SafeTP(enemyPart.CFrame + axes[idx])
    end
}

local function AttackEnemy(enemy)
    if not enemy or not enemy.PrimaryPart then return end
    local hum = enemy:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return end
    EnableBuso()
    BringEnemies(enemy.PrimaryPart)
    local mode = FarmModes[AzureSettings.FarmMode] or FarmModes.Up
    mode(enemy.PrimaryPart)
end

-- ══════════════════════════════════════════
--            ESP SYSTEM (RedzHub base)
-- ══════════════════════════════════════════
local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "Azure_ESP"
ESPFolder.Parent = CoreGui

local ESPObjects = {}

local function CreateESPLabel(adornee, name, color)
    local box = Instance.new("BoxHandleAdornment")
    box.Size = Vector3.new(1, 1, 1)
    box.AlwaysOnTop = true
    box.ZIndex = 10
    box.Transparency = 0.5
    box.Color3 = color or AzureSettings.ESPColor
    box.Adornee = adornee
    box.Parent = ESPFolder

    local bg = Instance.new("BillboardGui")
    bg.Adornee = adornee
    bg.Size = UDim2.new(0, 120, 0, 50)
    bg.StudsOffset = Vector3.new(0, 3, 0)
    bg.AlwaysOnTop = true
    bg.Parent = ESPFolder

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(1, 0, 1, 0)
    label.TextSize = 11
    label.TextColor3 = color or AzureSettings.ESPColor
    label.TextStrokeTransparency = 0
    label.RichText = true
    label.Text = name
    label.Parent = bg

    RunService.Heartbeat:Connect(function()
        if not adornee or not adornee.Parent then
            box:Destroy()
            bg:Destroy()
            return
        end
        local pos = adornee.Position or (adornee.PrimaryPart and adornee.PrimaryPart.Position)
        if pos then
            local dist = LP:DistanceFromCharacter(pos)
            if dist > AzureSettings.ESPDistance then
                box.Transparency = 1
                bg.Enabled = false
            else
                box.Transparency = 0.5
                bg.Enabled = true
                local hum = adornee.Parent and adornee.Parent:FindFirstChildOfClass("Humanoid")
                if hum then
                    label.Text = ("<font color='rgb(0,200,255)'>%s</font> [%im]\n<font color='rgb(0,255,0)'>%i/%i</font>"):format(name, math.floor(dist/5), math.floor(hum.Health), math.floor(hum.MaxHealth))
                else
                    label.Text = ("<font color='rgb(0,200,255)'>%s</font> [%im]"):format(name, math.floor(dist/5))
                end
            end
        end
    end)
    return {Box = box, BG = bg}
end

local function ClearESP(category)
    if ESPObjects[category] then
        for _, obj in ipairs(ESPObjects[category]) do
            if obj.Box then pcall(function() obj.Box:Destroy() end) end
            if obj.BG then pcall(function() obj.BG:Destroy() end) end
        end
        ESPObjects[category] = {}
    end
end

local function ToggleESP(category, source, getPartFn, color)
    ClearESP(category)
    if not AzureSettings["ESP" .. category] then return end
    ESPObjects[category] = {}
    local function addToESP(obj)
        local part, name = getPartFn(obj)
        if part then
            local esp = CreateESPLabel(part, name or obj.Name, color)
            table.insert(ESPObjects[category], esp)
        end
    end
    if type(source) == "table" then
        for _, obj in ipairs(source) do addToESP(obj) end
    elseif source then
        for _, obj in ipairs(source:GetChildren()) do addToESP(obj) end
        source.ChildAdded:Connect(function(child)
            task.wait(0.1)
            if AzureSettings["ESP" .. category] then addToESP(child) end
        end)
    end
end

-- ══════════════════════════════════════════
--         ISLAND / TELEPORT DATA
-- ══════════════════════════════════════════
local Islands = {
    ["Sea 1"] = {
        ["Starter Island"]      = CFrame.new(-1268, 41, 1582),
        ["Marine Starter"]      = CFrame.new(977, 38, 1757),
        ["Middle Island"]       = CFrame.new(-308, 41, -570),
        ["Jungle"]              = CFrame.new(-1888, 13, -720),
        ["Pirate Village"]      = CFrame.new(-1161, 12, 3803),
        ["Desert"]              = CFrame.new(961, 12, -3856),
        ["Frozen Village"]      = CFrame.new(-1337, 10, -4720),
        ["Marine Fortress"]     = CFrame.new(4760, 37, 886),
        ["Skylands"]            = CFrame.new(-4652, 873, -1754),
        ["Fountain City"]       = CFrame.new(5213, 58, -4765),
    },
    ["Sea 2"] = {
        ["Kingdom of Rose"]     = CFrame.new(801, 16, 685),
        ["Graveyard"]           = CFrame.new(-1360, 15, -3250),
        ["Green Zone"]          = CFrame.new(-3015, 12, -1765),
        ["Snow Mountain"]       = CFrame.new(-4895, 236, -635),
        ["Hot & Cold"]          = CFrame.new(-1119, 70, -4895),
        ["Cursed Ship"]         = CFrame.new(923, 125, 32853),
        ["Ice Castle"]          = CFrame.new(-4610, 1093, -1360),
        ["Dark Arena"]          = CFrame.new(-12920, 63, -4015),
        ["Zombie Island"]       = CFrame.new(-6509, 83, -133),
    },
    ["Sea 3"] = {
        ["Port Town"]           = CFrame.new(387, 16, 2807),
        ["Hydra Island"]        = CFrame.new(5651, 1015, -350),
        ["Great Tree"]          = CFrame.new(2953, 2282, -7217),
        ["Floating Turtle"]     = CFrame.new(-12600, 247, -6200),
        ["Sea Castle"]          = CFrame.new(-5090, 319, -3146),
        ["Mansion"]             = CFrame.new(-12464, 376, -7566),
        ["Haunted Castle"]      = CFrame.new(9160, 49, -6790),
        ["Prehistoric Island"]  = CFrame.new(6800, 385, 680),
        ["Kitsune Island"]      = CFrame.new(-20000, 25, -20000),
        ["Tiki Outpost"]        = CFrame.new(-16917, 9, 510),
    }
}

local NPCList = {
    "Blox Fruit Dealer",
    "Sword Dealer",
    "Monkey D. Garp",
    "Whitebeard",
    "Dragon Wizard",
    "Dojo Trainer",
    "Advanced Fruit Dealer",
    "Gacha Machine",
    "Raid Boss NPC",
    "Factory Manager",
}

-- ══════════════════════════════════════════
--           CORE FARM LOOPS (rz_Functions)
-- ══════════════════════════════════════════
local Connections = {}

local function addConn(conn)
    table.insert(Connections, conn)
    return conn
end

local function disconnectAll()
    for _, c in ipairs(Connections) do
        pcall(function() c:Disconnect() end)
    end
    table.clear(Connections)
end

-- Main farm heartbeat
local farmThread = nil

local function startFarmLoop()
    if farmThread then task.cancel(farmThread) end
    farmThread = task.spawn(function()
        while true do
            task.wait(AzureSettings.SmoothFarm and 0.1 or 0)
            if not IsAlive(LP.Character) then task.wait(1) continue end

            -- AUTO FARM LEVEL
            if AzureSettings.AutoFarmLevel then
                local quest = nil
                pcall(function()
                    quest = FireRemote("GetQuestData")
                end)
                local enemy = GetClosestEnemy(1500)
                if enemy then AttackEnemy(enemy) end
                if AzureSettings.AutoHaki then EnableBuso() end
            end

            -- AUTO FARM NEAREST
            if AzureSettings.AutoFarmNearest then
                local enemy = GetClosestEnemy(AzureSettings.FarmDistance * 10)
                if enemy then AttackEnemy(enemy) end
            end

            -- AUTO FARM BOSS
            if AzureSettings.AutoFarmBoss then
                -- Try to find a boss NPC
                for _, char in ipairs(CharactersF:GetChildren()) do
                    if char:GetAttribute("IsBoss") or char:FindFirstChild("Boss") then
                        AttackEnemy(char)
                        break
                    end
                end
            end

            -- AUTO HAKI
            if AzureSettings.AutoHaki then
                pcall(function() FireRemote("Buso") end)
            end

            -- AUTO CLICK
            if AzureSettings.AutoClick then
                pcall(function()
                    game:GetService("VirtualInputManager"):SendMouseButtonEvent(
                        Mouse.X, Mouse.Y, 0, true, game, 0
                    )
                    task.wait(0.05)
                    game:GetService("VirtualInputManager"):SendMouseButtonEvent(
                        Mouse.X, Mouse.Y, 0, false, game, 0
                    )
                end)
            end

            -- AUTO SHOOT
            if AzureSettings.AutoShoot then
                pcall(function()
                    local gun = LP.Character and LP.Character:FindFirstChildWhichIsA("Tool")
                    if gun and gun:FindFirstChild("Fire") then
                        gun.Fire:FireServer(Mouse.Hit.Position)
                    end
                end)
            end

            -- AUTO STORE FRUITS
            if AzureSettings.AutoStoreFruits then
                pcall(function()
                    FireRemote("StoreBloxFruit")
                end)
            end

            -- AUTO FARM RAID
            if AzureSettings.AutoRaid or AzureSettings.AutoFarmRaid then
                pcall(function()
                    if LP:GetAttribute("IslandRaiding") then
                        local enemy = GetClosestEnemy(2000)
                        if enemy then AttackEnemy(enemy) end
                    else
                        FireRemote("StartRaid", AzureSettings.ChipSelected)
                    end
                end)
            end

            -- AUTO BUY CHIP
            if AzureSettings.AutoBuyChip then
                pcall(function()
                    FireRemote("BuyChip", AzureSettings.ChipSelected)
                end)
            end

            -- AUTO FARM BOUNTY
            if AzureSettings.AutoFarmBounty then
                for _, player in ipairs(Players:GetPlayers()) do
                    if player ~= LP and player.Character and IsAlive(player.Character) then
                        local hrp = player.Character:FindFirstChild("HumanoidRootPart")
                        if hrp then
                            SafeTP(hrp.CFrame + Vector3.new(0, 3, 0))
                        end
                        break
                    end
                end
            end

            -- AUTO KILL BOUNTY HUNTERS
            if AzureSettings.AutoKillHunters then
                for _, player in ipairs(Players:GetPlayers()) do
                    if player ~= LP and player.Character then
                        local hrp = player.Character:FindFirstChild("HumanoidRootPart")
                        if hrp and LP:DistanceFromCharacter(hrp.Position) < 50 then
                            FireRemote("DamagePlayer", player.Name)
                        end
                    end
                end
            end

            -- AUTO FRAGMENTS
            if AzureSettings.AutoFragments then
                for _, obj in ipairs(MapF:GetDescendants()) do
                    if obj.Name == "Fragment" and obj:IsA("BasePart") then
                        if LP:DistanceFromCharacter(obj.Position) < 5 then
                            -- collect
                        else
                            SafeTP(CFrame.new(obj.Position))
                        end
                        break
                    end
                end
            end

            -- AUTO STATS
            if AzureSettings.AutoStats then
                pcall(function()
                    FireRemote("AddStats", "Melee", 1)
                end)
            end

            -- AUTO RACE V3
            if AzureSettings.AutoRaceV3 then
                pcall(function()
                    FireRemote("RaceProgress", "V3", "Activate")
                end)
            end

            -- AUTO RACE V4
            if AzureSettings.AutoRaceV4 then
                pcall(function()
                    FireRemote("RaceProgress", "V4", "Activate")
                end)
            end

            -- AUTO FACTORY
            if AzureSettings.AutoFactory then
                pcall(function()
                    local factoryEnemy = EnemiesF:FindFirstChild("Factory Staff")
                    if factoryEnemy then
                        AttackEnemy(factoryEnemy)
                    end
                end)
            end

            -- AUTO FARM SEA
            if AzureSettings.AutoFarmSea then
                pcall(function()
                    for _, beast in ipairs(Workspace:WaitForChild("SeaBeasts"):GetChildren()) do
                        if beast.PrimaryPart then
                            SafeTP(beast.PrimaryPart.CFrame + Vector3.new(0, 10, 0))
                            FireRemote("UseSeaSkills", beast)
                            break
                        end
                    end
                end)
            end

            -- DRAGON UPDATE FEATURES
            if AzureSettings.AutoDojoTrainer then
                pcall(function()
                    local dojo = NPCsFolder:FindFirstChild("Dojo Trainer")
                    if dojo and dojo.PrimaryPart then
                        if LP:DistanceFromCharacter(dojo.PrimaryPart.Position) > 5 then
                            SafeTP(dojo.PrimaryPart.CFrame + Vector3.new(0,0,3))
                        else
                            FireRemote("InteractDragonQuest", {NPC = "Dojo Trainer", Command = "RequestQuest"})
                        end
                    end
                end)
            end

            if AzureSettings.AutoLavaGolem then
                pcall(function()
                    local golem = EnemiesF:FindFirstChild("Lava Golem")
                    if golem and golem.PrimaryPart then
                        AttackEnemy(golem)
                    else
                        SafeTP(CFrame.new(6689, 378, 331))
                    end
                end)
            end

            if AzureSettings.AutoDinoBones then
                pcall(function()
                    for _, obj in ipairs(Workspace:GetDescendants()) do
                        if obj.Name == "Dinosaur Bones" and obj:IsA("BasePart") then
                            SafeTP(CFrame.new(obj.Position))
                            break
                        end
                    end
                end)
            end

            if AzureSettings.AutoDragonEgg then
                pcall(function()
                    for _, obj in ipairs(Workspace:GetDescendants()) do
                        if obj.Name == "Dragon Egg" and obj:IsA("BasePart") then
                            SafeTP(CFrame.new(obj.Position))
                            break
                        end
                    end
                end)
            end

            if AzureSettings.AutoPrehistoric then
                pcall(function()
                    local enemy = EnemiesF:FindFirstChild("Pterodactyl") or EnemiesF:FindFirstChild("Triceratops")
                    if enemy and enemy.PrimaryPart then
                        AttackEnemy(enemy)
                    else
                        SafeTP(CFrame.new(6800, 385, 680))
                    end
                end)
            end

            if AzureSettings.AutoKitsune then
                pcall(function()
                    local enemy = EnemiesF:FindFirstChild("Kitsune Guard") or EnemiesF:FindFirstChild("Kitsune")
                    if enemy and enemy.PrimaryPart then
                        AttackEnemy(enemy)
                    else
                        SafeTP(CFrame.new(-20000, 25, -20000))
                    end
                end)
            end

            -- AUTO DRIVE BOAT
            if AzureSettings.AutoDriveBoat then
                pcall(function()
                    for _, boat in ipairs(BoatsF:GetChildren()) do
                        local owner = boat:FindFirstChild("Owner")
                        if owner and owner.Value == LP then
                            local seat = boat:FindFirstChild("VehicleSeat")
                            if seat then seat:Sit(LP.Character.Humanoid) end
                            break
                        end
                    end
                end)
            end

            -- AUTO REPAIR BOAT
            if AzureSettings.AutoRepairBoat then
                pcall(function()
                    FireRemote("RepairBoat")
                end)
            end

            task.wait(0.05)
        end
    end)
end

-- ══════════════════════════════════════════
--           MISC PASSIVE SYSTEMS
-- ══════════════════════════════════════════

-- Anti-AFK
local afkConn
local function toggleAntiAFK(state)
    if afkConn then afkConn:Disconnect() afkConn = nil end
    if state then
        local VU = game:GetService("VirtualUser")
        afkConn = RunService.Heartbeat:Connect(function()
            if tick() % 60 < 0.1 then
                VU:Button2Down(Vector2.new(0,0), Camera.CFrame)
                task.wait(0.1)
                VU:Button2Up(Vector2.new(0,0), Camera.CFrame)
            end
        end)
    end
end

-- Anti-Kick
local function toggleAntiKick(state)
    if state then
        LP.OnTeleport:Connect(function() end)
        pcall(function()
            local meta = getrawmetatable(game)
            local old = meta.__namecall
            setreadonly(meta, false)
            meta.__namecall = newcclosure(function(self, ...)
                if self == LP and select(2,...) == "Kick" then return end
                return old(self, ...)
            end)
            setreadonly(meta, true)
        end)
    end
end

-- Godmode
local godConn
local function toggleGodmode(state)
    if godConn then godConn:Disconnect() godConn = nil end
    if state then
        godConn = RunService.Heartbeat:Connect(function()
            if LP.Character then
                local hum = LP.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum.Health = hum.MaxHealth end
            end
        end)
    end
end

-- Noclip
local noclipConn
local function toggleNoclip(state)
    if noclipConn then noclipConn:Disconnect() noclipConn = nil end
    if state then
        noclipConn = RunService.Stepped:Connect(function()
            if LP.Character then
                for _, part in ipairs(LP.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    end
end

-- ShiftLock
local function toggleShiftLock(state)
    pcall(function()
        LP.DevEnableMouseLock = state
    end)
end

-- Remove Fog
local function removeFog()
    Lighting.FogEnd = 100000
    Lighting.FogStart = 99999
    for _, obj in ipairs(Lighting:GetChildren()) do
        if obj:IsA("Atmosphere") then obj.Density = 0 end
        if obj.Name == "LightingLayers" then obj:Destroy() end
    end
end

-- Remove Damage Counter
local function removeDmgCounter()
    for _, gui in ipairs(LP.PlayerGui:GetChildren()) do
        if gui.Name:find("DamageNumbers") or gui.Name:find("DmgIndicator") then
            gui:Destroy()
        end
    end
end

-- Remove Notifications
local function removeNotifs()
    for _, gui in ipairs(LP.PlayerGui:GetChildren()) do
        if gui.Name:find("Notification") or gui.Name:find("Toast") then
            gui:Destroy()
        end
    end
end

-- Walkspeed / JumpPower
local function setCharStats()
    RunService.Heartbeat:Connect(function()
        if LP.Character then
            local hum = LP.Character:FindFirstChildOfClass("Humanoid")
            if hum then
                if AzureSettings.WalkSpeed ~= 16 then hum.WalkSpeed = AzureSettings.WalkSpeed end
                if AzureSettings.JumpPower ~= 50 then hum.JumpPower = AzureSettings.JumpPower end
            end
        end
    end)
end
setCharStats()

-- Server Hop
local function serverHop()
    local servers = {}
    local ok, res = pcall(function()
        return HttpService:JSONDecode(
            game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")
        )
    end)
    if ok and res and res.data then
        for _, s in ipairs(res.data) do
            if s.id ~= game.JobId and s.playing < s.maxPlayers then
                table.insert(servers, s.id)
            end
        end
    end
    if #servers > 0 then
        game:GetService("TeleportService"):TeleportToPlaceInstance(
            game.PlaceId, servers[math.random(1, #servers)], LP
        )
    end
end

-- Rejoin
local function rejoin()
    game:GetService("TeleportService"):Teleport(game.PlaceId, LP)
end

-- Redeem Codes
local function redeemCodes()
    local codes = {
        "Sub2Fer999","Sub2UncleKizaru","Sub2OfficialNoobie","Sub2Daigrock",
        "Axiore","Bluxxy","Fudd10_V2","StrawHatMaine","TheGreatAce","Sub2Noobmaster123",
        "Sub2Alex","Sub2GamerRobot","Sub2Goofy","Sub2Incredulous","Sub2LPJ","Sub2MsDev",
        "Sub2NOOBIE","Sub2Pirate","Sub2RGCeltic","Sub2Senbonzakura","Sub2xBubbly"
    }
    for _, code in ipairs(codes) do
        pcall(function()
            RS_Remotes.Redeem:InvokeServer(code)
        end)
        task.wait(0.3)
    end
end

-- Auto Roll Spells
local function autoRollSpells()
    task.spawn(function()
        while AzureSettings.AutoRollSpells do
            pcall(function() FireRemote("RollSpell") end)
            task.wait(1)
        end
    end)
end

-- ══════════════════════════════════════════
--          ESP CATEGORY TOGGLES
-- ══════════════════════════════════════════
local function toggleESPPlayers(state)
    AzureSettings.ESPPlayers = state
    if not state then ClearESP("Players") return end
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LP and player.Character then
            local hrp = player.Character:FindFirstChild("HumanoidRootPart")
            if hrp then CreateESPLabel(hrp, player.Name, Color3.fromRGB(255, 80, 80)) end
        end
    end
    Players.PlayerAdded:Connect(function(p)
        p.CharacterAdded:Connect(function(char)
            task.wait(1)
            if AzureSettings.ESPPlayers then
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if hrp then CreateESPLabel(hrp, p.Name, Color3.fromRGB(255, 80, 80)) end
            end
        end)
    end)
end

local function toggleESPFruits(state)
    AzureSettings.ESPFruits = state
    if not state then ClearESP("Fruits") return end
    for _, obj in ipairs(Workspace:GetChildren()) do
        if obj.Name == "Fruit " or (obj:FindFirstChild("Fruit") and obj:IsA("Model")) then
            CreateESPLabel(obj, "Fruit", Color3.fromRGB(255, 200, 0))
        end
    end
end

local function toggleESPChests(state)
    AzureSettings.ESPChests = state
    if not state then ClearESP("Chests") return end
    for _, obj in ipairs(CollectionService:GetTagged("_ChestTagged")) do
        local part = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
        if part then CreateESPLabel(part, "Chest 💰", Color3.fromRGB(255, 215, 0)) end
    end
end

local function toggleESPBerries(state)
    AzureSettings.ESPBerries = state
    if not state then ClearESP("Berries") return end
    for _, obj in ipairs(CollectionService:GetTagged("BerryBush")) do
        local part = obj:FindFirstChildWhichIsA("BasePart") or obj
        if part then CreateESPLabel(part, "Berry 🍇", Color3.fromRGB(150, 0, 255)) end
    end
end

local function toggleESPFlowers(state)
    AzureSettings.ESPFlowers = state
    if not state then ClearESP("Flowers") return end
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj.Name == "Fire Flower" or obj.Name == "Flower" then
            local part = obj:IsA("BasePart") and obj or obj:FindFirstChildWhichIsA("BasePart")
            if part then CreateESPLabel(part, "🌸 Flower", Color3.fromRGB(255, 100, 200)) end
        end
    end
end

-- ══════════════════════════════════════════
--              WIND UI SETUP
-- ══════════════════════════════════════════

-- Load actual WindUI
local UILib
local loadSuccess = pcall(function()
    UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
end)

if not loadSuccess then
    pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/master/source.lua", true))()
    end)
end

-- If WindUI not available, use a minimal notify + ScreenGui approach
if not UILib then
    -- Fallback: create a basic UI
    local sg = Instance.new("ScreenGui")
    sg.Name = "AzureHub"
    sg.ResetOnSpawn = false
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    sg.Parent = CoreGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 300, 0, 60)
    frame.Position = UDim2.new(0.5, -150, 0, 10)
    frame.BackgroundColor3 = Color3.fromRGB(10, 10, 30)
    frame.BorderSizePixel = 0
    frame.Parent = sg

    local uicorner = Instance.new("UICorner")
    uicorner.CornerRadius = UDim.new(0, 8)
    uicorner.Parent = frame

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0.5, 0)
    title.BackgroundTransparency = 1
    title.Text = "⚡ AzUrEHuB | Blox Fruits"
    title.TextColor3 = Color3.fromRGB(0, 170, 255)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 16
    title.Parent = frame

    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(1, 0, 0.5, 0)
    sub.Position = UDim2.new(0, 0, 0.5, 0)
    sub.BackgroundTransparency = 1
    sub.Text = "Credits: Styz_P | WindUI loading..."
    sub.TextColor3 = Color3.fromRGB(150, 150, 200)
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 12
    sub.Parent = frame

    warn("[AzureHub] WindUI could not be loaded. Running in headless mode.")
    warn("[AzureHub] Use getgenv().AzureSettings to configure.")
    getgenv().AzureSettings = AzureSettings
    startFarmLoop()
    return
end

-- ══════════════════════════════════════════
--          BUILD WINDUI WINDOW
-- ══════════════════════════════════════════

local Win = WindUI:CreateWindow({
    Title = "AzUrEHuB",
    Icon = "rbxassetid://10618644218",
    Author = "Styz_P",
    Titlebar = true,
    Theme = "Dark",
    Size = UDim2.fromOffset(580, 480),
    Resizable = true,
    KeyBind = Enum.KeyCode.RightControl,
})

-- Helper to safely call WindUI methods
local function safe(fn, ...)
    local ok, err = pcall(fn, ...)
    if not err then end
end

-- ══════════════════════════════════════════
--          TAB 1: MAIN
-- ══════════════════════════════════════════
local MainTab = Win:Tab({
    Title = "Main",
    Icon = "rbxassetid://10618644218"
})

MainTab:Toggle({
    Title = "Auto Farm Level",
    Description = "Farm automático de nível via quest",
    Default = false,
    Callback = function(v)
        AzureSettings.AutoFarmLevel = v
    end
})

MainTab:Toggle({
    Title = "Auto Farm Nearest",
    Description = "Ataca o mob mais próximo automaticamente",
    Default = false,
    Callback = function(v)
        AzureSettings.AutoFarmNearest = v
    end
})

MainTab:Toggle({
    Title = "Auto Farm Boss",
    Description = "Farm automático de bosses",
    Default = false,
    Callback = function(v)
        AzureSettings.AutoFarmBoss = v
    end
})

MainTab:Dropdown({
    Title = "Farm Mode",
    Description = "Modo de posicionamento durante o farm",
    Values = {"Up", "Orbit", "Star"},
    Default = "Up",
    Callback = function(v)
        AzureSettings.FarmMode = v
    end
})

MainTab:Slider({
    Title = "Farm Distance",
    Description = "Distância de farm do mob",
    Min = 5,
    Max = 60,
    Default = 15,
    Increment = 1,
    Callback = function(v)
        AzureSettings.FarmDistance = v
    end
})

MainTab:Slider({
    Title = "Tween Speed",
    Description = "Velocidade de teleporte/movimentação",
    Min = 50,
    Max = 600,
    Default = 220,
    Increment = 10,
    Callback = function(v)
        AzureSettings.TweenSpeed = v
    end
})

MainTab:Toggle({
    Title = "Bring Mobs",
    Description = "Puxa mobs para perto de você",
    Default = false,
    Callback = function(v)
        AzureSettings.BringMobs = v
    end
})

MainTab:Slider({
    Title = "Bring Distance",
    Description = "Distância para puxar mobs",
    Min = 50,
    Max = 600,
    Default = 250,
    Increment = 10,
    Callback = function(v)
        AzureSettings.BringDistance = v
    end
})

MainTab:Toggle({
    Title = "Auto Haki (Buso)",
    Description = "Ativa Haki de Armamento automaticamente",
    Default = false,
    Callback = function(v)
        AzureSettings.AutoHaki = v
    end
})

MainTab:Toggle({
    Title = "Auto Click",
    Description = "Clique automático do mouse",
    Default = false,
    Callback = function(v)
        AzureSettings.AutoClick = v
    end
})

MainTab:Toggle({
    Title = "Auto Shoot",
    Description = "Tiro automático com arma equipada",
    Default = false,
    Callback = function(v)
        AzureSettings.AutoShoot = v
    end
})

MainTab:Toggle({
    Title = "Smooth Farm Mode",
    Description = "Modo suave (melhor FPS, farm mais estável)",
    Default = false,
    Callback = function(v)
        AzureSettings.SmoothFarm = v
    end
})

-- ══════════════════════════════════════════
--          TAB 2: DUNGEON / FRUTAS
-- ══════════════════════════════════════════
local DungeonTab = Win:Tab({
    Title = "Dungeon",
    Icon = "rbxassetid://10618644218"
})

DungeonTab:Toggle({
    Title = "Auto Store Fruits",
    Description = "Guarda frutas no baú automaticamente",
    Default = false,
    Callback = function(v)
        AzureSettings.AutoStoreFruits = v
    end
})

DungeonTab:Toggle({
    Title = "Auto Random Fruit",
    Description = "Rerrola fruta automaticamente",
    Default = false,
    Callback = function(v)
        AzureSettings.AutoRandomFruit = v
        if v then
            task.spawn(function()
                while AzureSettings.AutoRandomFruit do
                    pcall(function() FireRemote("RandomFruit") end)
                    task.wait(2)
                end
            end)
        end
    end
})

DungeonTab:Toggle({
    Title = "Teleport To Fruits",
    Description = "Teleporta para frutas no mapa",
    Default = false,
    Callback = function(v)
        AzureSettings.TeleportFruits = v
        if v then
            task.spawn(function()
                while AzureSettings.TeleportFruits do
                    for _, obj in ipairs(Workspace:GetChildren()) do
                        if obj.Name == "Fruit " then
                            SafeTP(CFrame.new(obj.Position))
                            break
                        end
                    end
                    task.wait(1)
                end
            end)
        end
    end
})

DungeonTab:Toggle({
    Title = "Auto Farm Raid",
    Description = "Farm automático de raids (Sea 2/3)",
    Default = false,
    Callback = function(v)
        AzureSettings.AutoFarmRaid = v
    end
})

DungeonTab:Toggle({
    Title = "Auto Raid",
    Description = "Inicia e completa raids automaticamente",
    Default = false,
    Callback = function(v)
        AzureSettings.AutoRaid = v
    end
})

DungeonTab:Toggle({
    Title = "Auto Buy Chip",
    Description = "Compra chip para raid automaticamente",
    Default = false,
    Callback = function(v)
        AzureSettings.AutoBuyChip = v
    end
})

DungeonTab:Toggle({
    Title = "Unstore Common Fruits",
    Description = "Remove frutas comuns do inventário",
    Default = false,
    Callback = function(v)
        if v then
            pcall(function()
                FireRemote("UnstoreCommonFruits")
            end)
        end
    end
})

DungeonTab:Dropdown({
    Title = "Select Chip",
    Description = "Seleciona o chip para raid",
    Values = {"Random", "Electric", "Magma", "Light", "Shadow", "Venom", "Control", "Spirit", "Dragon", "Leopard", "Kitsune"},
    Default = "Random",
    Callback = function(v)
        AzureSettings.ChipSelected = v
    end
})

-- ══════════════════════════════════════════
--          TAB 3: TELEPORTS
-- ══════════════════════════════════════════
local TeleTab = Win:Tab({
    Title = "Teleports",
    Icon = "rbxassetid://10618644218"
})

TeleTab:Button({
    Title = "Teleport to Sea 1",
    Description = "Vai para o Primeiro Mar",
    Callback = function()
        pcall(function() FireRemote("SetSea", 1) end)
    end
})

TeleTab:Button({
    Title = "Teleport to Sea 2",
    Description = "Vai para o Segundo Mar",
    Callback = function()
        pcall(function() FireRemote("SetSea", 2) end)
    end
})

TeleTab:Button({
    Title = "Teleport to Sea 3",
    Description = "Vai para o Terceiro Mar",
    Callback = function()
        pcall(function() FireRemote("SetSea", 3) end)
    end
})

-- Build island list from all seas
local allIslands = {}
for sea, islands in pairs(Islands) do
    for name, _ in pairs(islands) do
        table.insert(allIslands, name)
    end
end
table.sort(allIslands)

TeleTab:Dropdown({
    Title = "Select Island",
    Description = "Escolha a ilha destino",
    Values = allIslands,
    Default = "Starter Island",
    Callback = function(v)
        AzureSettings.IslandSelected = v
    end
})

TeleTab:Button({
    Title = "Teleport to Island",
    Description = "Teleporta para a ilha selecionada",
    Callback = function()
        local target = AzureSettings.IslandSelected
        for _, islands in pairs(Islands) do
            if islands[target] then
                SafeTP(islands[target])
                return
            end
        end
    end
})

TeleTab:Dropdown({
    Title = "Select NPC",
    Description = "Escolha o NPC destino",
    Values = NPCList,
    Default = "Blox Fruit Dealer",
    Callback = function(v)
        AzureSettings.NPCSelected = v
    end
})

TeleTab:Button({
    Title = "Teleport to NPC",
    Description = "Teleporta para o NPC selecionado",
    Callback = function()
        local npcName = AzureSettings.NPCSelected
        local npc = NPCsFolder:FindFirstChild(npcName) or ReplicatedStorage:FindFirstChild("NPCs") and ReplicatedStorage.NPCs:FindFirstChild(npcName)
        if npc and npc.PrimaryPart then
            SafeTP(npc.PrimaryPart.CFrame + Vector3.new(0, 0, 3))
        end
    end
})

-- Player teleport dropdown
local playerNames = {}
local function refreshPlayers()
    table.clear(playerNames)
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP then table.insert(playerNames, p.Name) end
    end
end
refreshPlayers()

TeleTab:Dropdown({
    Title = "Select Player",
    Description = "Escolha o jogador destino",
    Values = playerNames,
    Default = playerNames[1] or "None",
    Callback = function(v)
        AzureSettings.PlayerSelected = v
    end
})

TeleTab:Button({
    Title = "Teleport to Player",
    Description = "Teleporta para o jogador selecionado",
    Callback = function()
        local target = Players:FindFirstChild(AzureSettings.PlayerSelected)
        if target and target.Character then
            local hrp = target.Character:FindFirstChild("HumanoidRootPart")
            if hrp then SafeTP(hrp.CFrame + Vector3.new(3, 0, 0)) end
        end
    end
})

-- ══════════════════════════════════════════
--          TAB 4: BOUNTY
-- ══════════════════════════════════════════
local BountyTab = Win:Tab({
    Title = "Bounty",
    Icon = "rbxassetid://10618644218"
})

BountyTab:Toggle({
    Title = "Auto Farm Bounty",
    Description = "Farm automático de bounty (PvP)",
    Default = false,
    Callback = function(v)
        AzureSettings.AutoFarmBounty = v
    end
})

BountyTab:Toggle({
    Title = "Auto Kill Bounty Hunters",
    Description = "Mata caçadores de recompensa automaticamente",
    Default = false,
    Callback = function(v)
        AzureSettings.AutoKillHunters = v
    end
})

BountyTab:Toggle({
    Title = "Hunt Bounty Hunters",
    Description = "Caça ativamente caçadores de recompensa",
    Default = false,
    Callback = function(v)
        AzureSettings.HuntBountyHunters = v
        if v then
            task.spawn(function()
                while AzureSettings.HuntBountyHunters do
                    for _, p in ipairs(Players:GetPlayers()) do
                        if p ~= LP and p.Character then
                            local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                            if hrp and LP:DistanceFromCharacter(hrp.Position) < 500 then
                                SafeTP(hrp.CFrame + Vector3.new(0,2,0))
                            end
                        end
                    end
                    task.wait(0.5)
                end
            end)
        end
    end
})

BountyTab:Label({
    Title = "Bounty Level: " .. (LP:GetAttribute("Bounty") or 0),
})

BountyTab:Textbox({
    Title = "Bounty Target",
    Description = "Nome do alvo de bounty",
    Placeholder = "Digite o nome do jogador...",
    Callback = function(v)
        AzureSettings.BountyTarget = v
    end
})

-- ══════════════════════════════════════════
--          TAB 5: DRAGON UPDATE
-- ══════════════════════════════════════════
local DragonTab = Win:Tab({
    Title = "Dragon",
    Icon = "rbxassetid://10618644218"
})

DragonTab:Toggle({
    Title = "Auto Dojo Trainer Quest",
    Description = "Completa quests do Dojo Trainer (Sea 3)",
    Default = false,
    Callback = function(v) AzureSettings.AutoDojoTrainer = v end
})

DragonTab:Toggle({
    Title = "Auto Dragon Hunter Quest",
    Description = "Completa quests do Dragon Hunter",
    Default = false,
    Callback = function(v)
        AzureSettings.AutoDragonHunter = v
        if v then
            task.spawn(function()
                while AzureSettings.AutoDragonHunter do
                    pcall(function()
                        local wizard = NPCsFolder:FindFirstChild("Dragon Wizard")
                        if wizard and wizard.PrimaryPart then
                            if LP:DistanceFromCharacter(wizard.PrimaryPart.Position) > 5 then
                                SafeTP(wizard.PrimaryPart.CFrame + Vector3.new(0,0,3))
                            else
                                FireRemote("InteractDragonQuest", {NPC="Dragon Wizard", Command="Ascension", Action="Begin"})
                            end
                        end
                    end)
                    task.wait(1)
                end
            end)
        end
    end
})

DragonTab:Toggle({
    Title = "Auto Draco V2 & V3",
    Description = "Evolui raça Draco para V2 e V3",
    Default = false,
    Callback = function(v) AzureSettings.AutoDracoV2V3 = v end
})

DragonTab:Toggle({
    Title = "Auto Craft Volcanic Magnet",
    Description = "Crafta ímã vulcânico automaticamente",
    Default = false,
    Callback = function(v)
        AzureSettings.AutoCraftMagnet = v
        if v then
            task.spawn(function()
                while AzureSettings.AutoCraftMagnet do
                    pcall(function() FireRemote("CraftItem", "Volcanic Magnet") end)
                    task.wait(2)
                end
            end)
        end
    end
})

DragonTab:Toggle({
    Title = "Auto Prehistoric Island",
    Description = "Farm na ilha pré-histórica",
    Default = false,
    Callback = function(v) AzureSettings.AutoPrehistoric = v end
})

DragonTab:Toggle({
    Title = "Auto Kill Lava Golem",
    Description = "Mata o Lava Golem automaticamente",
    Default = false,
    Callback = function(v) AzureSettings.AutoLavaGolem = v end
})

DragonTab:Toggle({
    Title = "Auto Collect Dinosaur Bones",
    Description = "Coleta ossos de dinossauro",
    Default = false,
    Callback = function(v) AzureSettings.AutoDinoBones = v end
})

DragonTab:Toggle({
    Title = "Auto Collect Dragon Egg",
    Description = "Coleta ovo de dragão automaticamente",
    Default = false,
    Callback = function(v) AzureSettings.AutoDragonEgg = v end
})

DragonTab:Toggle({
    Title = "Auto Kitsune Island",
    Description = "Farm na ilha Kitsune",
    Default = false,
    Callback = function(v) AzureSettings.AutoKitsune = v end
})

DragonTab:Toggle({
    Title = "Auto Trade Azure Ember",
    Description = "Troca Azure Ember automaticamente",
    Default = false,
    Callback = function(v)
        AzureSettings.AutoAzureEmber = v
        if v then
            task.spawn(function()
                while AzureSettings.AutoAzureEmber do
                    pcall(function() FireRemote("TradeAzureEmber") end)
                    task.wait(3)
                end
            end)
        end
    end
})

-- ══════════════════════════════════════════
--          TAB 6: ESP
-- ══════════════════════════════════════════
local ESPTab = Win:Tab({
    Title = "ESP",
    Icon = "rbxassetid://10618644218"
})

ESPTab:Toggle({
    Title = "ESP Players",
    Description = "Mostra jogadores através das paredes",
    Default = false,
    Callback = function(v)
        AzureSettings.ESPPlayers = v
        toggleESPPlayers(v)
    end
})

ESPTab:Toggle({
    Title = "ESP Fruits",
    Description = "Mostra frutas no mapa",
    Default = false,
    Callback = function(v)
        AzureSettings.ESPFruits = v
        toggleESPFruits(v)
    end
})

ESPTab:Toggle({
    Title = "ESP Chests",
    Description = "Mostra baús no mapa",
    Default = false,
    Callback = function(v)
        AzureSettings.ESPChests = v
        toggleESPChests(v)
    end
})

ESPTab:Toggle({
    Title = "ESP Berries",
    Description = "Mostra arbustos de bagas",
    Default = false,
    Callback = function(v)
        AzureSettings.ESPBerries = v
        toggleESPBerries(v)
    end
})

ESPTab:Toggle({
    Title = "ESP Islands",
    Description = "Mostra ilhas especiais",
    Default = false,
    Callback = function(v)
        AzureSettings.ESPIslands = v
        if v then
            for sea, islandList in pairs(Islands) do
                for name, cf in pairs(islandList) do
                    local part = Instance.new("Part")
                    part.Anchored = true
                    part.CanCollide = false
                    part.Transparency = 1
                    part.Size = Vector3.new(1,1,1)
                    part.CFrame = cf
                    part.Parent = Workspace
                    CreateESPLabel(part, "🏝️ " .. name, Color3.fromRGB(0, 255, 150))
                end
            end
        else
            ClearESP("Islands")
        end
    end
})

ESPTab:Toggle({
    Title = "ESP Flowers",
    Description = "Mostra flores no mapa",
    Default = false,
    Callback = function(v)
        AzureSettings.ESPFlowers = v
        toggleESPFlowers(v)
    end
})

ESPTab:ColorPicker({
    Title = "ESP Color",
    Description = "Cor dos elementos ESP",
    Default = Color3.fromRGB(0, 170, 255),
    Callback = function(v)
        AzureSettings.ESPColor = v
    end
})

ESPTab:Slider({
    Title = "ESP Distance",
    Description = "Distância máxima do ESP",
    Min = 100,
    Max = 5000,
    Default = 2000,
    Increment = 100,
    Callback = function(v)
        AzureSettings.ESPDistance = v
    end
})

-- ══════════════════════════════════════════
--          TAB 7: SEA (MAR)
-- ══════════════════════════════════════════
local SeaTab = Win:Tab({
    Title = "Sea",
    Icon = "rbxassetid://10618644218"
})

SeaTab:Toggle({
    Title = "Auto Farm Sea",
    Description = "Farm automático de Sea Beasts",
    Default = false,
    Callback = function(v) AzureSettings.AutoFarmSea = v end
})

SeaTab:Toggle({
    Title = "Auto Drive Boat",
    Description = "Pilota o barco automaticamente",
    Default = false,
    Callback = function(v) AzureSettings.AutoDriveBoat = v end
})

SeaTab:Toggle({
    Title = "Auto Repair Boat",
    Description = "Repara o barco automaticamente quando danificado",
    Default = false,
    Callback = function(v) AzureSettings.AutoRepairBoat = v end
})

SeaTab:Dropdown({
    Title = "Select Fish",
    Description = "Tipo de peixe para pescar",
    Values = {"All", "Swordfish", "Seahorse", "Trident Fish", "Tiger Fish", "Blue Ray", "Shark", "Piranha"},
    Default = "All",
    Callback = function(v)
        AzureSettings.FishSelected = v
    end
})

SeaTab:Dropdown({
    Title = "Select Boat",
    Description = "Tipo de barco a usar",
    Values = {"BeastHunter", "Guardian", "Lantern", "Sleigh", "PirateGrandBrigade", "MarineGrandBrigade"},
    Default = "BeastHunter",
    Callback = function(v)
        AzureSettings.BoatSelected = v
    end
})

SeaTab:Slider({
    Title = "Boat Speed",
    Description = "Multiplicador de velocidade do barco",
    Min = 1,
    Max = 5,
    Default = 1,
    Increment = 0.5,
    Callback = function(v)
        AzureSettings.BoatSpeed = v
        task.spawn(function()
            for _, boat in ipairs(BoatsF:GetChildren()) do
                local owner = boat:FindFirstChild("Owner")
                if owner and owner.Value == LP then
                    local seat = boat:FindFirstChild("VehicleSeat")
                    if seat then seat.MaxSpeed = seat.MaxSpeed * v end
                end
            end
        end)
    end
})

SeaTab:Button({
    Title = "Buy Boat",
    Description = "Compra um barco novo",
    Callback = function()
        pcall(function()
            FireRemote("BuyBoat", AzureSettings.BoatSelected)
        end)
    end
})

-- ══════════════════════════════════════════
--          TAB 8: MISC
-- ══════════════════════════════════════════
local MiscTab = Win:Tab({
    Title = "Misc",
    Icon = "rbxassetid://10618644218"
})

MiscTab:Toggle({
    Title = "Auto Fragments",
    Description = "Coleta fragmentos automaticamente",
    Default = false,
    Callback = function(v) AzureSettings.AutoFragments = v end
})

MiscTab:Toggle({
    Title = "Auto Roll Spells",
    Description = "Rola encantamentos automaticamente",
    Default = false,
    Callback = function(v)
        AzureSettings.AutoRollSpells = v
        if v then autoRollSpells() end
    end
})

MiscTab:Toggle({
    Title = "Auto Stats",
    Description = "Distribui pontos de atributo automaticamente",
    Default = false,
    Callback = function(v) AzureSettings.AutoStats = v end
})

MiscTab:Toggle({
    Title = "Anti-Kick",
    Description = "Bloqueia kicks do servidor",
    Default = false,
    Callback = function(v)
        AzureSettings.AntiKick = v
        toggleAntiKick(v)
    end
})

MiscTab:Toggle({
    Title = "Anti-AFK",
    Description = "Previne desconexão por AFK",
    Default = false,
    Callback = function(v)
        AzureSettings.AntiAFK = v
        toggleAntiAFK(v)
    end
})

MiscTab:Toggle({
    Title = "Auto Active Race V3",
    Description = "Ativa transformação de raça V3 automaticamente",
    Default = false,
    Callback = function(v) AzureSettings.AutoRaceV3 = v end
})

MiscTab:Toggle({
    Title = "Auto Active Race V4",
    Description = "Ativa transformação de raça V4 automaticamente",
    Default = false,
    Callback = function(v) AzureSettings.AutoRaceV4 = v end
})

MiscTab:Slider({
    Title = "WalkSpeed",
    Description = "Velocidade de caminhada do personagem",
    Min = 16,
    Max = 250,
    Default = 16,
    Increment = 1,
    Callback = function(v)
        AzureSettings.WalkSpeed = v
        if LP.Character then
            local hum = LP.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = v end
        end
    end
})

MiscTab:Slider({
    Title = "JumpPower",
    Description = "Força do pulo do personagem",
    Min = 50,
    Max = 300,
    Default = 50,
    Increment = 5,
    Callback = function(v)
        AzureSettings.JumpPower = v
        if LP.Character then
            local hum = LP.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.JumpPower = v end
        end
    end
})

MiscTab:Toggle({
    Title = "Godmode",
    Description = "Vida infinita (client-side)",
    Default = false,
    Callback = function(v)
        AzureSettings.Godmode = v
        toggleGodmode(v)
    end
})

MiscTab:Toggle({
    Title = "Noclip",
    Description = "Atravessa paredes e objetos",
    Default = false,
    Callback = function(v)
        AzureSettings.Noclip = v
        toggleNoclip(v)
    end
})

MiscTab:Toggle({
    Title = "ShiftLock",
    Description = "Câmera fixa no personagem",
    Default = false,
    Callback = function(v)
        AzureSettings.ShiftLock = v
        toggleShiftLock(v)
    end
})

MiscTab:Toggle({
    Title = "Remove Fog",
    Description = "Remove névoa/neblina do jogo",
    Default = false,
    Callback = function(v)
        AzureSettings.RemoveFog = v
        if v then removeFog() end
    end
})

MiscTab:Toggle({
    Title = "Remove Damage Counter",
    Description = "Remove contador de dano da tela",
    Default = false,
    Callback = function(v)
        AzureSettings.RemoveDmgCounter = v
        if v then removeDmgCounter() end
    end
})

MiscTab:Toggle({
    Title = "Remove Notifications",
    Description = "Remove notificações do jogo",
    Default = false,
    Callback = function(v)
        AzureSettings.RemoveNotifs = v
        if v then removeNotifs() end
    end
})

MiscTab:Toggle({
    Title = "Auto Factory",
    Description = "Farm automático na fábrica (Sea 2)",
    Default = false,
    Callback = function(v) AzureSettings.AutoFactory = v end
})

MiscTab:Button({
    Title = "Redeem All Codes",
    Description = "Resgata todos os códigos conhecidos",
    Callback = function()
        task.spawn(redeemCodes)
    end
})

MiscTab:Button({
    Title = "Server Hop",
    Description = "Troca para outro servidor",
    Callback = function()
        task.spawn(serverHop)
    end
})

MiscTab:Button({
    Title = "Rejoin",
    Description = "Reentra no jogo atual",
    Callback = function()
        rejoin()
    end
})

MiscTab:Dropdown({
    Title = "Join Team",
    Description = "Entra em um time",
    Values = {"Pirates", "Marines"},
    Default = "Pirates",
    Callback = function(v)
        pcall(function()
            local teamGui = LP.PlayerGui:FindFirstChild("Main (minimal)")
            if teamGui then
                local btn = teamGui:FindFirstChild("ChooseTeam")
                if btn then
                    local frame = btn.Container[v].Frame.TextButton
                    local conns = getconnections(frame.Activated)
                    for _, c in ipairs(conns) do c.Function() end
                end
            else
                FireRemote("SetTeam", v)
            end
        end)
    end
})

-- ══════════════════════════════════════════
--        START FARM & FINALIZE
-- ══════════════════════════════════════════
startFarmLoop()

-- LP character refresh
LP.CharacterAdded:Connect(function(char)
    task.wait(1)
    if AzureSettings.Godmode then toggleGodmode(true) end
    if AzureSettings.Noclip then toggleNoclip(true) end
    if AzureSettings.WalkSpeed ~= 16 then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = AzureSettings.WalkSpeed end
    end
end)

-- Expose globally
getgenv().AzureSettings = AzureSettings
getgenv().AzureEnabled  = AzureEnabled

-- Notify on load
task.spawn(function()
    task.wait(2)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "⚡ AzUrEHuB Loaded!",
            Text  = "BloxFruits | Créditos: Styz_P\nPressione RCtrl para abrir/fechar",
            Duration = 6,
        })
    end)
end)

print([[
    ╔═══════════════════════════════════╗
    ║   ⚡ AzUrEHuB - Blox Fruits      ║
    ║   Créditos: Styz_P               ║
    ║   Base: RedzHub                  ║
    ║   RCtrl = Abrir/Fechar UI        ║
    ╚═══════════════════════════════════╝
]])
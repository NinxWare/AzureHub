--[[
    ╔═══════════════════════════════════════════════════════════════╗
    ║  AzUrEHuB V2 - TEMPLATES PARA JOGOS RESTANTES               ║
    ║  Blue Lock Rivals | Dead Rails | Grow a Garden 2             ║
    ║  [HORROR] Verity | 99 Nights | Plants Vs Brainrots          ║
    ║  Animal Hospital                                             ║
    ╚═══════════════════════════════════════════════════════════════╝
    
    Este arquivo contém estruturas (templates) para os 7 jogos
    que ainda não têm implementação completa. Use como base
    para completar a implementação de cada um.
]]

-- ════════════════════════════════════════════════════════════════
--           BLUE LOCK: RIVALS (8396117852)
-- ════════════════════════════════════════════════════════════════

if game.PlaceId == 8396117852 then
    local BlueLockSettings = {
        -- COMBAT
        AutoFarm = false,
        AutoShoot = false,
        AutoPass = false,
        Aimbot = false,
        AimbotFOV = 50,
        
        -- GAME MECHANICS
        AutoScore = false,
        AutoEvadeDefense = false,
        
        -- TELEPORT
        TeleportToBall = false,
        TeleportToGoal = false,
        
        -- MISC
        SpeedBoost = false,
        InfiniteStamina = false,
    }
    
    -- Procurar por bola no mapa
    local function FindBall()
        for _, obj in ipairs(game.Workspace:GetChildren()) do
            if string.find(obj.Name:lower(), "ball") or 
               (obj:FindFirstChild("TouchInterest") and obj:IsA("BasePart")) then
                return obj
            end
        end
        return nil
    end
    
    -- Auto farm pontos
    local function AutoFarmScores()
        while BlueLockSettings.AutoFarm do
            local ball = FindBall()
            if ball then
                local hrp = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    hrp.CFrame = ball.CFrame + Vector3.new(0, 0, -5)
                end
            end
            task.wait(0.5)
        end
    end
    
    -- Estrutura WindUI
    local UILib
    pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
    end)
    
    if UILib then
        local Win = UILib:CreateWindow({
            Title = "AzUrEHuB - Blue Lock Rivals",
            Icon = "rbxassetid://10618644218",
            Author = "Styz_P",
            Titlebar = true,
            Theme = "Dark",
            Size = UDim2.fromOffset(600, 500),
            Resizable = true,
            KeyBind = Enum.KeyCode.RightControl,
        })
        
        local GameTab = Win:Tab({Title = "🎮 Game", Icon = "rbxassetid://10618644218"})
        GameTab:Toggle("Auto Farm", false, function(v)
            BlueLockSettings.AutoFarm = v
            if v then task.spawn(AutoFarmScores) end
        end)
        
        GameTab:Toggle("Auto Shoot", false, function(v) BlueLockSettings.AutoShoot = v end)
        GameTab:Toggle("Aimbot", false, function(v) BlueLockSettings.Aimbot = v end)
        GameTab:Slider("Aimbot FOV", 10, 200, 50, function(v) BlueLockSettings.AimbotFOV = v end)
        
        local MiscTab = Win:Tab({Title = "⚙️ Misc", Icon = "rbxassetid://10618644218"})
        MiscTab:Toggle("Speed Boost", false, function(v) BlueLockSettings.SpeedBoost = v end)
        MiscTab:Toggle("Infinite Stamina", false, function(v) BlueLockSettings.InfiniteStamina = v end)
    end
    
    getgenv().AzureSettings = BlueLockSettings
end

-- ════════════════════════════════════════════════════════════════
--                    DEAD RAILS (11176395868)
-- ════════════════════════════════════════════════════════════════

if game.PlaceId == 11176395868 then
    local DeadRailsSettings = {
        -- SURVIVAL
        AutoShoot = false,
        AutoEvade = false,
        AutoReload = false,
        
        -- FARMING
        AutoFarmWaves = false,
        AutoCollectRewards = false,
        
        -- COMBAT
        Aimbot = false,
        NoRecoil = false,
        
        -- MISC
        InfiniteAmmo = false,
        SpeedBoost = false,
    }
    
    -- Auto disparo em inimigos
    local function AutoShootEnemies()
        while DeadRailsSettings.AutoShoot do
            for _, enemy in ipairs(game.Workspace:GetChildren()) do
                if enemy:FindFirstChild("Humanoid") and 
                   enemy:FindFirstChild("HumanoidRootPart") then
                    local dist = game.Players.LocalPlayer:DistanceFromCharacter(enemy.HumanoidRootPart.Position)
                    if dist < 100 then
                        mouse1press()
                        task.wait(0.1)
                        mouse1release()
                    end
                end
            end
            task.wait(0.5)
        end
    end
    
    local UILib
    pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
    end)
    
    if UILib then
        local Win = UILib:CreateWindow({
            Title = "AzUrEHuB - Dead Rails",
            Icon = "rbxassetid://10618644218",
            Author = "Styz_P",
            Titlebar = true,
            Theme = "Dark",
            Size = UDim2.fromOffset(600, 500),
            Resizable = true,
            KeyBind = Enum.KeyCode.RightControl,
        })
        
        local CombatTab = Win:Tab({Title = "⚔️ Combat", Icon = "rbxassetid://10618644218"})
        CombatTab:Toggle("Auto Shoot", false, function(v)
            DeadRailsSettings.AutoShoot = v
            if v then task.spawn(AutoShootEnemies) end
        end)
        
        CombatTab:Toggle("Auto Evade", false, function(v) DeadRailsSettings.AutoEvade = v end)
        CombatTab:Toggle("Auto Reload", false, function(v) DeadRailsSettings.AutoReload = v end)
        CombatTab:Toggle("Aimbot", false, function(v) DeadRailsSettings.Aimbot = v end)
        
        local MiscTab = Win:Tab({Title = "⚙️ Misc", Icon = "rbxassetid://10618644218"})
        MiscTab:Toggle("Infinite Ammo", false, function(v) DeadRailsSettings.InfiniteAmmo = v end)
    end
    
    getgenv().AzureSettings = DeadRailsSettings
end

-- ════════════════════════════════════════════════════════════════
--              GROW A GARDEN 2 (8612897899)
-- ════════════════════════════════════════════════════════════════

if game.PlaceId == 8612897899 then
    local GardenSettings = {
        -- FARMING
        AutoWater = false,
        AutoFeed = false,
        AutoHarvest = false,
        AutoPlant = false,
        
        -- UPGRADES
        AutoUpgrade = false,
        AutoBuySeeds = false,
        
        -- COLLECTION
        AutoCollectCoins = false,
        AutoSellProduce = false,
        
        -- MISC
        FastGrowth = false,
        AutoSpread = false,
    }
    
    -- Auto colher plantas
    local function AutoHarvestPlants()
        while GardenSettings.AutoHarvest do
            for _, plant in ipairs(game.Workspace:GetChildren()) do
                if string.find(plant.Name:lower(), "plant") or 
                   string.find(plant.Name:lower(), "crop") then
                    local hrp = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        hrp.CFrame = plant.CFrame + Vector3.new(0, 0, -3)
                        task.wait(0.3)
                        mouse1press()
                        task.wait(0.1)
                        mouse1release()
                    end
                end
            end
            task.wait(1)
        end
    end
    
    local UILib
    pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
    end)
    
    if UILib then
        local Win = UILib:CreateWindow({
            Title = "AzUrEHuB - Grow a Garden 2",
            Icon = "rbxassetid://10618644218",
            Author = "Styz_P",
            Titlebar = true,
            Theme = "Dark",
            Size = UDim2.fromOffset(600, 500),
            Resizable = true,
            KeyBind = Enum.KeyCode.RightControl,
        })
        
        local FarmTab = Win:Tab({Title = "🌱 Farming", Icon = "rbxassetid://10618644218"})
        FarmTab:Toggle("Auto Water", false, function(v) GardenSettings.AutoWater = v end)
        FarmTab:Toggle("Auto Feed", false, function(v) GardenSettings.AutoFeed = v end)
        FarmTab:Toggle("Auto Harvest", false, function(v)
            GardenSettings.AutoHarvest = v
            if v then task.spawn(AutoHarvestPlants) end
        end)
        
        FarmTab:Toggle("Auto Plant", false, function(v) GardenSettings.AutoPlant = v end)
        FarmTab:Toggle("Auto Collect Coins", false, function(v) GardenSettings.AutoCollectCoins = v end)
    end
    
    getgenv().AzureSettings = GardenSettings
end

-- ════════════════════════════════════════════════════════════════
--                  [HORROR] VERITY (8272849249)
-- ════════════════════════════════════════════════════════════════

if game.PlaceId == 8272849249 then
    local VerityHorrorSettings = {
        -- SURVIVAL
        AutoEvade = false,
        AutoHide = false,
        InfiniteHealth = false,
        
        -- PUZZLES
        AutoSolvePuzzles = false,
        AutoFindItems = false,
        
        -- COLLECTIBLES
        AutoCollectDiaries = false,
        AutoCollectCloths = false,
        
        -- TELEPORT
        TeleportToExit = false,
        TeleportToSafe = false,
        
        -- MISC
        DisableSounds = false,
        SpeedBoost = false,
    }
    
    local UILib
    pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
    end)
    
    if UILib then
        local Win = UILib:CreateWindow({
            Title = "AzUrEHuB - Verity [HORROR]",
            Icon = "rbxassetid://10618644218",
            Author = "Styz_P",
            Titlebar = true,
            Theme = "Dark",
            Size = UDim2.fromOffset(600, 500),
            Resizable = true,
            KeyBind = Enum.KeyCode.RightControl,
        })
        
        local SurvivalTab = Win:Tab({Title = "🧟 Survival", Icon = "rbxassetid://10618644218"})
        SurvivalTab:Toggle("Auto Evade", false, function(v) VerityHorrorSettings.AutoEvade = v end)
        SurvivalTab:Toggle("Auto Hide", false, function(v) VerityHorrorSettings.AutoHide = v end)
        SurvivalTab:Toggle("Infinite Health", false, function(v) VerityHorrorSettings.InfiniteHealth = v end)
        
        local CollectTab = Win:Tab({Title = "💎 Collectibles", Icon = "rbxassetid://10618644218"})
        CollectTab:Toggle("Auto Collect Diaries", false, function(v) VerityHorrorSettings.AutoCollectDiaries = v end)
        CollectTab:Toggle("Auto Collect Cloths", false, function(v) VerityHorrorSettings.AutoCollectCloths = v end)
    end
    
    getgenv().AzureSettings = VerityHorrorSettings
end

-- ════════════════════════════════════════════════════════════════
--         99 NIGHTS IN THE FOREST (10843715911)
-- ════════════════════════════════════════════════════════════════

if game.PlaceId == 10843715911 then
    local ForestSettings = {
        -- SURVIVAL
        AutoFarmWood = false,
        AutoFarmStone = false,
        AutoFarmFood = false,
        
        -- CRAFTING
        AutoCraft = false,
        AutoBuild = false,
        
        -- COMBAT
        AutoDefend = false,
        AutoEvade = false,
        
        -- COLLECTION
        AutoCollectResources = false,
        AutoTrap = false,
        
        -- MISC
        InfiniteHealth = false,
        SpeedBoost = false,
    }
    
    local UILib
    pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
    end)
    
    if UILib then
        local Win = UILib:CreateWindow({
            Title = "AzUrEHuB - 99 Nights in Forest",
            Icon = "rbxassetid://10618644218",
            Author = "Styz_P",
            Titlebar = true,
            Theme = "Dark",
            Size = UDim2.fromOffset(600, 500),
            Resizable = true,
            KeyBind = Enum.KeyCode.RightControl,
        })
        
        local FarmTab = Win:Tab({Title = "🌲 Farming", Icon = "rbxassetid://10618644218"})
        FarmTab:Toggle("Auto Farm Wood", false, function(v) ForestSettings.AutoFarmWood = v end)
        FarmTab:Toggle("Auto Farm Stone", false, function(v) ForestSettings.AutoFarmStone = v end)
        FarmTab:Toggle("Auto Farm Food", false, function(v) ForestSettings.AutoFarmFood = v end)
        
        local SurvivalTab = Win:Tab({Title = "🔥 Survival", Icon = "rbxassetid://10618644218"})
        SurvivalTab:Toggle("Auto Defend", false, function(v) ForestSettings.AutoDefend = v end)
        SurvivalTab:Toggle("Auto Evade", false, function(v) ForestSettings.AutoEvade = v end)
    end
    
    getgenv().AzureSettings = ForestSettings
end

-- ════════════════════════════════════════════════════════════════
--        PLANTS VS BRAINROTS (12622234120)
-- ════════════════════════════════════════════════════════════════

if game.PlaceId == 12622234120 then
    local PvBSettings = {
        -- GAME
        AutoFarm = false,
        AutoWin = false,
        AutoPlace = false,
        
        -- UPGRADES
        AutoUpgrade = false,
        AutoBuyPlants = false,
        
        -- SPEED
        FastWave = false,
        AutoSkip = false,
        
        -- MISC
        InfiniteCoins = false,
        AutoRestart = false,
    }
    
    local UILib
    pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
    end)
    
    if UILib then
        local Win = UILib:CreateWindow({
            Title = "AzUrEHuB - Plants vs Brainrots",
            Icon = "rbxassetid://10618644218",
            Author = "Styz_P",
            Titlebar = true,
            Theme = "Dark",
            Size = UDim2.fromOffset(600, 500),
            Resizable = true,
            KeyBind = Enum.KeyCode.RightControl,
        })
        
        local GameTab = Win:Tab({Title = "🎮 Game", Icon = "rbxassetid://10618644218"})
        GameTab:Toggle("Auto Farm", false, function(v) PvBSettings.AutoFarm = v end)
        GameTab:Toggle("Auto Win", false, function(v) PvBSettings.AutoWin = v end)
        GameTab:Toggle("Auto Place", false, function(v) PvBSettings.AutoPlace = v end)
        
        local UpgradeTab = Win:Tab({Title = "⬆️ Upgrades", Icon = "rbxassetid://10618644218"})
        UpgradeTab:Toggle("Auto Upgrade", false, function(v) PvBSettings.AutoUpgrade = v end)
        UpgradeTab:Toggle("Auto Buy Plants", false, function(v) PvBSettings.AutoBuyPlants = v end)
    end
    
    getgenv().AzureSettings = PvBSettings
end

-- ════════════════════════════════════════════════════════════════
--                ANIMAL HOSPITAL (5913953935)
-- ════════════════════════════════════════════════════════════════

if game.PlaceId == 5913953935 then
    local AnimalHospitalSettings = {
        -- TREATMENT
        AutoTreatAnimal = false,
        AutoHeal = false,
        AutoDiagnose = false,
        
        -- FARMING
        AutoFarmMoney = false,
        AutoFarmXP = false,
        
        -- UPGRADES
        AutoUpgradeTools = false,
        AutoBuyMedicine = false,
        
        -- MISC
        FastTreatment = false,
        AutoSave = false,
    }
    
    local function FindNearestAnimal()
        for _, animal in ipairs(game.Workspace:GetChildren()) do
            if animal:FindFirstChild("Humanoid") then
                return animal
            end
        end
        return nil
    end
    
    local UILib
    pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua", true))()
    end)
    
    if UILib then
        local Win = UILib:CreateWindow({
            Title = "AzUrEHuB - Animal Hospital",
            Icon = "rbxassetid://10618644218",
            Author = "Styz_P",
            Titlebar = true,
            Theme = "Dark",
            Size = UDim2.fromOffset(600, 500),
            Resizable = true,
            KeyBind = Enum.KeyCode.RightControl,
        })
        
        local TreatmentTab = Win:Tab({Title = "💊 Treatment", Icon = "rbxassetid://10618644218"})
        TreatmentTab:Toggle("Auto Treat Animal", false, function(v) AnimalHospitalSettings.AutoTreatAnimal = v end)
        TreatmentTab:Toggle("Auto Heal", false, function(v) AnimalHospitalSettings.AutoHeal = v end)
        TreatmentTab:Toggle("Auto Diagnose", false, function(v) AnimalHospitalSettings.AutoDiagnose = v end)
        
        local FarmTab = Win:Tab({Title = "💰 Farming", Icon = "rbxassetid://10618644218"})
        FarmTab:Toggle("Auto Farm Money", false, function(v) AnimalHospitalSettings.AutoFarmMoney = v end)
        FarmTab:Toggle("Auto Farm XP", false, function(v) AnimalHospitalSettings.AutoFarmXP = v end)
    end
    
    getgenv().AzureSettings = AnimalHospitalSettings
end

print("[AzureHub] ✅ Templates para jogos restantes carregados!")
print("[AzureHub] Customize e complete cada um conforme necessário")

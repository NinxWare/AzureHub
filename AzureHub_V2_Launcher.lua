--[[
    ╔═══════════════════════════════════════════════════════════════╗
    ║          AzUrEHuB V2 - LAUNCHER & GAME DETECTION            ║
    ║     Multi-Game Hub for Roblox | Delta Executor Compatible   ║
    ║          Credits: Styz_P | Base: RedzHub v83+               ║
    ╚═══════════════════════════════════════════════════════════════╝

    SISTEMA DE DETECÇÃO AUTOMÁTICA
    ════════════════════════════════════════════════════════════════
    Este arquivo detecta automaticamente qual jogo está sendo
    executado via game.PlaceId e carrega o script correspondente.
]]

-- ════════════════════════════════════════════════════════════════
--                    PLACEIDS MAPPING
-- ════════════════════════════════════════════════════════════════

local GAME_MAPPING = {
 -- Blox Fruits
[2753915549] = "BloxFruits",

--- [GOOD ENDING] Verity™
[117401848527669] = "VerityGoodEnding",

-- [HORROR] Verity
[102512776849655] = "VerityHorror",

-- Brookhaven RP
[4924922222] = "Brookhaven",

-- Murder Mystery 2
[142823291] = "MurderMystery2",

-- Adopt Me!
[920587237] = "AdoptMe",

-- RIVALS
[5801602951] = "RIVALS",

-- Animal Hospital
[5913953935] = "AnimalHospital",

-- Dress To Impress
[3551247592] = "DressToImpress",

-- The Strongest Battlegrounds
[8737889207] = "StrongestBattlegrounds",

-- Dead Rails
[11176395868] = "DeadRails",

-- Fisch
[16732694052] = "Fisch",

-- Blue Lock: Rivals
[8396117852] = "BlueLockRivals",

-- Tower of Hell
[1220701603] = "TowerOfHell",

-- Arsenal
[286090429] = "Arsenal",

-- Evade
[9872472334] = "Evade", -- (o seu 9847920144 está incorreto)

-- Grow a Garden
[126884695634066] = "GrowAGarden",

-- Theme Park Tycoon 2
[69184822] = "ThemeParkTycoon2",

-- Pet Simulator X
[6284583030] = "PetSimulatorX",

-- 99 Nights in the Forest
[79546208627805] = "99NightsInTheForest",

-- Plants Vs Brainrots
[12622234120] = "PlantsVsBrainrots",

-- Steal a Brainrot
[109983668079237] = "StealABrainrot",
}
-- ════════════════════════════════════════════════════════════════
--                    GITHUB REPOSITORY SETUP
-- ════════════════════════════════════════════════════════════════
-- Mude estas URLs para suas URLs do repositório GitHub
local GITHUB_RAW_URL = "https://raw.githubusercontent.com/NinxWare/AzureHub/main"
local FALLBACK_URL = "https://raw.githubusercontent.com/NinxWare/AzureHub/main"
-- ════════════════════════════════════════════════════════════════
--                    CORE LAUNCHER CODE
-- ════════════════════════════════════════════════════════════════

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")

local LP = Players.LocalPlayer
local PlaceId = game.PlaceId

-- Tabela para rastrear notificações
local NotificationHistory = {}

-- ════════════════════════════════════════════════════════════════
--                    NOTIFICATION SYSTEM
-- ════════════════════════════════════════════════════════════════

local function CreateNotification(title, message, duration)
    duration = duration or 5
    
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "AzureNotification_" .. tick()
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = CoreGui
    
    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "NotificationFrame"
    MainFrame.Size = UDim2.fromOffset(300, 80)
    MainFrame.Position = UDim2.new(1, -320, 0, 20)
    MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 50)
    MainFrame.BorderSizePixel = 0
    MainFrame.Parent = ScreenGui
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 10)
    Corner.Parent = MainFrame
    
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Name = "Title"
    TitleLabel.Size = UDim2.new(1, -20, 0, 30)
    TitleLabel.Position = UDim2.new(0, 10, 0, 5)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = title
    TitleLabel.TextColor3 = Color3.fromRGB(0, 170, 255)
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.TextSize = 13
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.Parent = MainFrame
    
    local MessageLabel = Instance.new("TextLabel")
    MessageLabel.Name = "Message"
    MessageLabel.Size = UDim2.new(1, -20, 0, 40)
    MessageLabel.Position = UDim2.new(0, 10, 0, 35)
    MessageLabel.BackgroundTransparency = 1
    MessageLabel.Text = message
    MessageLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    MessageLabel.Font = Enum.Font.Gotham
    MessageLabel.TextSize = 11
    MessageLabel.TextXAlignment = Enum.TextXAlignment.Left
    MessageLabel.TextWrapped = true
    MessageLabel.Parent = MainFrame
    
    task.wait(duration)
    
    -- Animação de saída
    local TweenService = game:GetService("TweenService")
    local tweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
    local tween = TweenService:Create(MainFrame, tweenInfo, {Position = UDim2.new(1, 0, 0, 20)})
    tween:Play()
    
    task.wait(0.5)
    ScreenGui:Destroy()
end

-- ════════════════════════════════════════════════════════════════
--                    LOADER FUNCTIONS
-- ════════════════════════════════════════════════════════════════

local function ShowLoadingScreen(message)
    local sg = Instance.new("ScreenGui")
    sg.Name = "AzureLoading"
    sg.ResetOnSpawn = false
    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    sg.Parent = CoreGui
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromScale(1, 1)
    frame.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
    frame.BorderSizePixel = 0
    frame.Parent = sg
    
    local logo = Instance.new("TextLabel")
    logo.Size = UDim2.fromOffset(400, 100)
    logo.Position = UDim2.new(0.5, -200, 0.4, -50)
    logo.BackgroundTransparency = 1
    logo.Text = "⚡ AzUrEHuB V2"
    logo.TextColor3 = Color3.fromRGB(0, 170, 255)
    logo.Font = Enum.Font.GothamBold
    logo.TextSize = 42
    logo.Parent = frame
    
    local status = Instance.new("TextLabel")
    status.Size = UDim2.fromOffset(400, 50)
    status.Position = UDim2.new(0.5, -200, 0.5, 30)
    status.BackgroundTransparency = 1
    status.Text = message or "Iniciando..."
    status.TextColor3 = Color3.fromRGB(150, 150, 200)
    status.Font = Enum.Font.Gotham
    status.TextSize = 14
    status.Parent = frame
    
    return sg
end

local function LoadGameScript(gameName)
    local loadingScreen = ShowLoadingScreen("Carregando script de " .. gameName .. "...")
    
    local scriptUrl = GITHUB_RAW_URL .. "/Games/" .. gameName .. ".lua"
    
    CreateNotification("AzureHub V2", "Detectado: " .. gameName, 3)
    
    local success = false
    local scriptContent = nil
    
    -- Tentar carregar
    local ok, result = pcall(function()
        return game:HttpGet(scriptUrl, true)
    end)
    
    if ok and result then
        success = true
        scriptContent = result
    else
        -- Fallback URL
        local ok2, result2 = pcall(function()
            return game:HttpGet(FALLBACK_URL .. "/Games/" .. gameName .. ".lua", true)
        end)
        if ok2 and result2 then
            success = true
            scriptContent = result2
        end
    end
    
    task.wait(1)
    loadingScreen:Destroy()
    
    if success and scriptContent then
        CreateNotification("✅ Sucesso", gameName .. " carregado com êxito!", 4)
        -- Executar script
        local fn = loadstring(scriptContent)
        if fn then
            fn()
        else
            CreateNotification("❌ Erro", "Falha ao executar script de " .. gameName, 5)
        end
    else
        CreateNotification("⚠️ Aviso", "Script não encontrado. Usando Universal.lua...", 5)
        LoadUniversalScript()
    end
end

local function LoadUniversalScript()
    local loadingScreen = ShowLoadingScreen("Carregando Universal...")
    
    local scriptUrl = GITHUB_RAW_URL .. "/Games/Universal.lua"
    
    local ok, scriptContent = pcall(function()
        return game:HttpGet(scriptUrl, true)
    end)
    
    task.wait(1)
    loadingScreen:Destroy()
    
    if ok and scriptContent then
        CreateNotification("✅ Sucesso", "Universal.lua carregado!", 4)
        local fn = loadstring(scriptContent)
        if fn then
            fn()
        end
    else
        CreateNotification("❌ Erro Fatal", "Impossível carregar qualquer script.", 5)
    end
end

-- ════════════════════════════════════════════════════════════════
--                    MAIN LAUNCHER LOGIC
-- ════════════════════════════════════════════════════════════════

-- Aguardar carregamento do jogo
if not game.IsLoaded then
    game.Loaded:Wait()
end

task.wait(1)

-- Detectar jogo
local DetectedGame = GAME_MAPPING[PlaceId]

if DetectedGame then
    LoadGameScript(DetectedGame)
else
    -- Fallback para Universal
    CreateNotification("⚠️ Jogo Desconhecido", "PlaceId: " .. PlaceId, 3)
    LoadUniversalScript()
end

-- Exportar para usuário
getgenv().AzureHubVersion = "2.0.0"
getgenv().AzureHub = {
    Version = "2.0.0",
    CurrentGame = DetectedGame or "Universal",
    PlaceId = PlaceId,
    LoadGame = LoadGameScript,
    LoadUniversal = LoadUniversalScript,
}

print("[AzureHub V2] ✅ Launcher inicializado com sucesso!")
print("[AzureHub V2] 🎮 Jogo detectado: " .. (DetectedGame or "Universal"))
print("[AzureHub V2] Use getgenv().AzureHub para acessar as funções")

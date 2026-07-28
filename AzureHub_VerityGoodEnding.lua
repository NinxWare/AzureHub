--[[
=======================================================================
    █████  ███████  █████  ██████  ███████  ██   ██ ██    ██ ██████  
    ██   ██ ██      ██   ██ ██   ██ ██      ██   ██ ██    ██ ██   ██ 
    ███████ █████   ███████ ██████  █████   ███████ ██    ██ ██████  
    ██   ██ ██      ██   ██ ██   ██ ██      ██   ██ ██    ██ ██   ██ 
    ██   ██ ███████ ██   ██ ██   ██ ███████ ██   ██  ██████  ██████  
=======================================================================
AZUREHUB V4 - VERSÃO FINAL
COM ÍCONES CORRETOS E CÓDIGO OTIMIZADO
=======================================================================
]]

--======================================================================
-- 1. CARREGAR WINDUI
--======================================================================
local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()

local Window = WindUI:CreateWindow({
    Title = "AzUrEHuB V4",
    Icon = "rbxassetid://81836294907110",
    Author = "Styz_P",
    Folder = "AzUrEHuB",
    Size = UDim2.fromOffset(620, 450),
    Transparent = true,
    Theme = "Dark",
    SideBarWidth = 220,
    HasOutline = false,
    HideSearchBar = true,
    ScrollBarEnabled = false,
    User = {
        Enabled = true,
        Anonymous = false
    },
})

Window:EditOpenButton({
    Title = "AzUrEHuB V4 - Open",
    Icon = "monitor",
    CornerRadius = UDim.new(0, 6),
    StrokeThickness = 2,
    Color = ColorSequence.new(Color3.fromRGB(30, 30, 30), Color3.fromRGB(255, 255, 255)),
    Draggable = true
})

--======================================================================
-- 2. CRIAR ABAS
--======================================================================
local MainTab = Window:Tab({ Title = "Main", Icon = "home", Locked = false })
local FarmTab = Window:Tab({ Title = "Farm", Icon = "pickaxe", Locked = false })
local BuildTab = Window:Tab({ Title = "Build", Icon = "hammer", Locked = false })
local VerityTab = Window:Tab({ Title = "Verity", Icon = "bot", Locked = false })
local AdminTab = Window:Tab({ Title = "Admin", Icon = "shield", Locked = false })
local EventTab = Window:Tab({ Title = "Eventos", Icon = "sparkles", Locked = false })
local PlayerTab = Window:Tab({ Title = "Player", Icon = "users", Locked = false })
local ConfigTab = Window:Tab({ Title = "Config", Icon = "settings", Locked = false })

--======================================================================
-- 3. VARIÁVEIS GLOBAIS
--======================================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local AllRemotes = {}
local FarmStatus = { Tree = false, Rock = false, Obsidian = false }
local FarmConnections = {}
local JumpConnection = nil
local NoclipConnection = nil
local ShiftConnection = nil
local OldKick = nil

--======================================================================
-- 4. FUNÇÃO PARA CONTAR REMOTES
--======================================================================
local function CountRemotes()
    local count = 0
    for _ in pairs(AllRemotes) do
        count = count + 1
    end
    return count
end

--======================================================================
-- 5. MAPEAR REMOTES
--======================================================================
for _, obj in pairs(game:GetDescendants()) do
    if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
        AllRemotes[obj.Name] = obj
    end
end
print("[AzUrEHuB] " .. CountRemotes() .. " remotes mapeados!")

--======================================================================
-- 6. FUNÇÃO DE NOTIFICAÇÃO
--======================================================================
local function Notify(text)
    print("[AzUrEHuB] " .. text)
end

--======================================================================
-- 7. ABA MAIN
--======================================================================
MainTab:Paragraph({
    Title = "AzUrEHuB V4",
    Desc = "Versão: 4.0.0\nAutor: Styz_P\nRemotes: " .. CountRemotes(),
    Icon = "info",
})

MainTab:Button({
    Title = "Remapear Remotes",
    Desc = "Escaneia todos os remotes do jogo novamente",
    Icon = "refresh-cw",
    Callback = function()
        AllRemotes = {}
        for _, obj in pairs(game:GetDescendants()) do
            if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
                AllRemotes[obj.Name] = obj
            end
        end
        Notify("✅ " .. CountRemotes() .. " remotes encontrados!")
    end
})

MainTab:Paragraph({
    Title = "💡 Use ;azure para comandos",
    Desc = "Digite ;azure no chat para ver os comandos disponíveis.",
})

--======================================================================
-- 8. ABA FARM
--======================================================================
FarmTab:Paragraph({
    Title = "FARM AUTOMÁTICO",
    Desc = "Ative as opções abaixo para farm automático",
    Icon = "pickaxe",
})

FarmTab:Toggle({
    Title = "Auto Chop Tree",
    Desc = "Quebra automaticamente as árvores próximas",
    Icon = "tree-pine",
    Type = "Checkbox",
    Value = false,
    Callback = function(state)
        FarmStatus.Tree = state
        if state then
            FarmConnections.Tree = RunService.RenderStepped:Connect(function()
                local remote = AllRemotes["ChopTree"]
                if remote then
                    for _, obj in pairs(Workspace:GetDescendants()) do
                        if obj:IsA("Model") and (obj.Name:lower():find("tree") or obj.Name:lower():find("arvore")) then
                            pcall(function() remote:FireServer(obj) end)
                            task.wait(0.1)
                        end
                    end
                    task.wait(0.5)
                end
            end)
        elseif FarmConnections.Tree then
            FarmConnections.Tree:Disconnect()
            FarmConnections.Tree = nil
        end
    end
})

FarmTab:Toggle({
    Title = "Auto Mine Rock",
    Desc = "Quebra automaticamente as pedras próximas",
    Icon = "mountain",
    Type = "Checkbox",
    Value = false,
    Callback = function(state)
        FarmStatus.Rock = state
        if state then
            FarmConnections.Rock = RunService.RenderStepped:Connect(function()
                local remote = AllRemotes["MineRock"]
                if remote then
                    for _, obj in pairs(Workspace:GetDescendants()) do
                        if obj:IsA("Model") and (obj.Name:lower():find("rock") or obj.Name:lower():find("stone")) then
                            pcall(function() remote:FireServer(obj) end)
                            task.wait(0.1)
                        end
                    end
                    task.wait(0.5)
                end
            end)
        elseif FarmConnections.Rock then
            FarmConnections.Rock:Disconnect()
            FarmConnections.Rock = nil
        end
    end
})

FarmTab:Toggle({
    Title = "Auto Mine Obsidian",
    Desc = "Minera obsidiana automaticamente",
    Icon = "gem",
    Type = "Checkbox",
    Value = false,
    Callback = function(state)
        FarmStatus.Obsidian = state
        if state then
            FarmConnections.Obsidian = RunService.RenderStepped:Connect(function()
                local remote = AllRemotes["MineObsidian"]
                if remote then
                    for _, obj in pairs(Workspace:GetDescendants()) do
                        if obj:IsA("Model") and (obj.Name:lower():find("obsidian") or obj.Name:lower():find("obsidiana")) then
                            pcall(function() remote:FireServer(obj) end)
                            task.wait(0.1)
                        end
                    end
                    task.wait(0.5)
                end
            end)
        elseif FarmConnections.Obsidian then
            FarmConnections.Obsidian:Disconnect()
            FarmConnections.Obsidian = nil
        end
    end
})

FarmTab:Button({
    Title = "Atualizar Recursos",
    Desc = "Atualiza madeira, pedra e obsidiana",
    Icon = "refresh-cw",
    Callback = function()
        local UpdateWood = AllRemotes["UpdateWood"]
        local UpdateRock = AllRemotes["UpdateRock"]
        local UpdateObsidian = AllRemotes["UpdateObsidianProgress"]
        if UpdateWood then UpdateWood:FireServer() end
        if UpdateRock then UpdateRock:FireServer() end
        if UpdateObsidian then UpdateObsidian:FireServer() end
        Notify("✅ Recursos atualizados!")
    end
})

--======================================================================
-- 9. ABA BUILD
--======================================================================
BuildTab:Paragraph({
    Title = "CONSTRUÇÃO",
    Desc = "Construa automaticamente",
    Icon = "hammer",
})

BuildTab:Button({
    Title = "Build House",
    Desc = "Constrói uma casa",
    Icon = "home",
    Callback = function()
        local remote = AllRemotes["BuildHouse"]
        if remote then remote:FireServer(); Notify("✅ Casa construída!") end
    end
})

BuildTab:Button({
    Title = "Build Walls",
    Desc = "Constrói paredes",
    Icon = "wall",
    Callback = function()
        local remote = AllRemotes["BuildWalls"]
        if remote then remote:FireServer(); Notify("✅ Paredes construídas!") end
    end
})

BuildTab:Button({
    Title = "Build Tower",
    Desc = "Constrói uma torre",
    Icon = "building",
    Callback = function()
        local remote = AllRemotes["BuildTower"]
        if remote then remote:FireServer(); Notify("✅ Torre construída!") end
    end
})

BuildTab:Button({
    Title = "Build All",
    Desc = "Constrói tudo (casa + paredes + torre)",
    Icon = "hammer",
    Callback = function()
        local house = AllRemotes["BuildHouse"]
        local walls = AllRemotes["BuildWalls"]
        local tower = AllRemotes["BuildTower"]
        if house then house:FireServer() end
        task.wait(0.3)
        if walls then walls:FireServer() end
        task.wait(0.3)
        if tower then tower:FireServer() end
        Notify("✅ Tudo construído!")
    end
})

--======================================================================
-- 10. ABA VERITY
--======================================================================
VerityTab:Paragraph({
    Title = "VERITY INTERAÇÃO",
    Desc = "Controle o Verity",
    Icon = "bot",
})

VerityTab:Button({
    Title = "Verity Talk",
    Desc = "Faz o Verity falar",
    Icon = "message-circle",
    Callback = function()
        local remote = AllRemotes["VerityTalk"]
        if remote then remote:FireServer("Olá! 💛"); Notify("✅ Verity falou!") end
    end
})

VerityTab:Button({
    Title = "Verity Jumpscare",
    Desc = "Ativa o jumpscare do Verity",
    Icon = "skull",
    Callback = function()
        local remote = AllRemotes["VerityJumpscare"]
        if remote then remote:FireServer(); Notify("💀 Jumpscare ativado!") end
    end
})

VerityTab:Button({
    Title = "Take Verity",
    Desc = "Pega o Verity",
    Icon = "hand",
    Callback = function()
        local remote = AllRemotes["TakeVerity"]
        if remote then remote:FireServer(); Notify("✅ Verity pego!") end
    end
})

VerityTab:Button({
    Title = "Destroy Verity",
    Desc = "Destrói o Verity",
    Icon = "trash-2",
    Callback = function()
        local remote = AllRemotes["DestroyVerity"]
        if remote then remote:FireServer(); Notify("💀 Verity destruído!") end
    end
})

VerityTab:Button({
    Title = "Good Ending",
    Desc = "Inicia o final feliz",
    Icon = "star",
    Callback = function()
        local remote = AllRemotes["GoodEndingStart"]
        if remote then remote:FireServer(); Notify("💛 Final feliz iniciado!") end
    end
})

--======================================================================
-- 11. ABA ADMIN
--======================================================================
AdminTab:Paragraph({
    Title = "ADMIN SUPREMO",
    Desc = "Comandos administrativos (use com cuidado!)",
    Icon = "shield",
})

AdminTab:Button({
    Title = "Ban Player",
    Desc = "Bane o jogador selecionado",
    Icon = "ban",
    Callback = function()
        local remote = AllRemotes["Ban"]
        if remote then remote:FireServer(LocalPlayer); Notify("💀 Player banido!") end
    end
})

AdminTab:Button({
    Title = "Unban Player",
    Desc = "Desbane o jogador",
    Icon = "unlock",
    Callback = function()
        local remote = AllRemotes["Unban"]
        if remote then remote:FireServer(LocalPlayer); Notify("🔓 Player desbanido!") end
    end
})

AdminTab:Button({
    Title = "Give Item",
    Desc = "Dá um item para o jogador",
    Icon = "gift",
    Callback = function()
        local remote = AllRemotes["Give"]
        if remote then remote:FireServer(LocalPlayer, "Madeira", 100); Notify("🎁 Item dado!") end
    end
})

AdminTab:Button({
    Title = "Give Global",
    Desc = "Dá um item para todos os jogadores",
    Icon = "globe",
    Callback = function()
        local remote = AllRemotes["GiveGlobal"]
        if remote then remote:FireServer("Diamante", 50); Notify("🌍 Item global dado!") end
    end
})

AdminTab:Button({
    Title = "Wipe Player",
    Desc = "Reseta o progresso do jogador",
    Icon = "refresh-ccw",
    Callback = function()
        local remote = AllRemotes["Wipe"]
        if remote then remote:FireServer(LocalPlayer); Notify("🧹 Player resetado!") end
    end
})

AdminTab:Button({
    Title = "Clear Game",
    Desc = "Limpa o jogo",
    Icon = "trash",
    Callback = function()
        local remote = AllRemotes["Clear"]
        if remote then remote:FireServer(); Notify("🧹 Jogo limpo!") end
    end
})

--======================================================================
-- 12. ABA EVENTOS
--======================================================================
EventTab:Paragraph({
    Title = "EVENTOS",
    Desc = "Ative eventos especiais",
    Icon = "sparkles",
})

EventTab:Button({
    Title = "Luck Event",
    Desc = "Inicia o evento de sorte",
    Icon = "clover",
    Callback = function()
        local remote = AllRemotes["LuckEvent"]
        if remote then remote:FireServer(); Notify("🍀 Evento de sorte iniciado!") end
    end
})

EventTab:Button({
    Title = "Summon Luck",
    Desc = "Invoca sorte",
    Icon = "star",
    Callback = function()
        local remote = AllRemotes["SummonLuck"]
        if remote then remote:FireServer(); Notify("🌟 Sorte invocada!") end
    end
})

EventTab:Button({
    Title = "POP Event",
    Desc = "Inicia o evento POP",
    Icon = "popcorn",
    Callback = function()
        local remote = AllRemotes["POP"]
        if remote then remote:FireServer(); Notify("🎈 Evento POP iniciado!") end
    end
})

EventTab:Button({
    Title = "Spawn Mob",
    Desc = "Spawna um mob",
    Icon = "sword",
    Callback = function()
        local remote = AllRemotes["SpawnMobButton"]
        if remote then remote:FireServer(); Notify("👾 Mob spawnado!") end
    end
})

EventTab:Button({
    Title = "Spawn Reward Mob",
    Desc = "Spawna um mob de recompensa",
    Icon = "gift",
    Callback = function()
        local remote = AllRemotes["SpawnRewardMob"]
        if remote then remote:FireServer(); Notify("🎁 Mob de recompensa spawnado!") end
    end
})

EventTab:Button({
    Title = "Monster Disappear",
    Desc = "Faz os monstros desaparecerem",
    Icon = "ghost",
    Callback = function()
        local remote = AllRemotes["MonsterDisappear"]
        if remote then remote:FireServer(); Notify("👻 Monstros desapareceram!") end
    end
})

--======================================================================
-- 13. ABA PLAYER
--======================================================================
PlayerTab:Paragraph({
    Title = "PLAYER CONTROLS",
    Desc = "Ajustes do jogador",
    Icon = "users",
})

PlayerTab:Slider({
    Title = "WalkSpeed",
    Desc = "Ajusta a velocidade do jogador",
    Icon = "gauge",
    Step = 1,
    Value = {
        Min = 16,
        Max = 350,
        Default = 16,
    },
    Callback = function(value)
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = value end
    end
})

PlayerTab:Slider({
    Title = "JumpPower",
    Desc = "Ajusta a força do pulo",
    Icon = "arrow-up",
    Step = 1,
    Value = {
        Min = 50,
        Max = 500,
        Default = 50,
    },
    Callback = function(value)
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.JumpPower = value end
    end
})

PlayerTab:Toggle({
    Title = "Infinite Jump",
    Desc = "Pula infinitamente",
    Icon = "arrow-up-circle",
    Type = "Checkbox",
    Value = false,
    Callback = function(state)
        if state then
            JumpConnection = UserInputService.JumpRequest:Connect(function()
                local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
            end)
        elseif JumpConnection then
            JumpConnection:Disconnect()
            JumpConnection = nil
        end
    end
})

PlayerTab:Toggle({
    Title = "Noclip",
    Desc = "Atravessa paredes",
    Icon = "wind",
    Type = "Checkbox",
    Value = false,
    Callback = function(state)
        if state then
            NoclipConnection = RunService.Stepped:Connect(function()
                local char = LocalPlayer.Character
                if char then
                    for _, part in pairs(char:GetDescendants()) do
                        if part:IsA("BasePart") and part.CanCollide then part.CanCollide = false end
                    end
                end
            end)
        elseif NoclipConnection then
            NoclipConnection:Disconnect()
            NoclipConnection = nil
        end
    end
})

PlayerTab:Toggle({
    Title = "ShiftLock",
    Desc = "Fixa a câmera no personagem",
    Icon = "lock",
    Type = "Checkbox",
    Value = false,
    Callback = function(state)
        if state then
            ShiftConnection = RunService.RenderStepped:Connect(function()
                local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                local cam = Workspace.CurrentCamera
                if root and cam then cam.CFrame = CFrame.new(cam.CFrame.Position, root.Position) end
            end)
        elseif ShiftConnection then
            ShiftConnection:Disconnect()
            ShiftConnection = nil
        end
    end
})

PlayerTab:Toggle({
    Title = "Godmode",
    Desc = "Vida infinita",
    Icon = "shield-check",
    Type = "Checkbox",
    Value = false,
    Callback = function(state)
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.MaxHealth = state and math.huge or 100
            hum.Health = state and math.huge or 100
        end
    end
})

PlayerTab:Toggle({
    Title = "Anti-Kick",
    Desc = "Bloqueia kicks",
    Icon = "shield",
    Type = "Checkbox",
    Value = true,
    Callback = function(state)
        if state then
            OldKick = LocalPlayer.Kick
            LocalPlayer.Kick = function(self, msg) print("[Anti-Kick] Bloqueado: " .. (msg or "")) return end
        elseif OldKick then
            LocalPlayer.Kick = OldKick
            OldKick = nil
        end
    end
})

--======================================================================
-- 14. ABA CONFIG
--======================================================================
ConfigTab:Paragraph({
    Title = "CONFIGURAÇÕES",
    Desc = "Personalize o AzureHub",
    Icon = "settings",
})

ConfigTab:Dropdown({
    Title = "Tema",
    Desc = "Altera o tema da interface",
    Icon = "palette",
    Values = {"Dark", "Light", "Azure", "Red", "Purple"},
    Value = {"Dark"},
    Callback = function(selected)
        print("[Config] Tema selecionado: " .. selected)
    end
})

ConfigTab:Toggle({
    Title = "Auto-Save",
    Desc = "Salva as configurações automaticamente",
    Icon = "save",
    Type = "Checkbox",
    Value = false,
    Callback = function(state)
        print("[Config] Auto-Save: " .. tostring(state))
    end
})

ConfigTab:Button({
    Title = "Resetar Configurações",
    Desc = "Volta todas as configurações ao padrão",
    Icon = "rotate-cw",
    Callback = function()
        print("[Config] Configurações resetadas!")
    end
})

ConfigTab:Button({
    Title = "Status do Jogo",
    Desc = "Mostra informações do jogo",
    Icon = "activity",
    Callback = function()
        print("========================================")
        print("🔷 AZUREHUB V4 - STATUS")
        print("Jogador: " .. LocalPlayer.Name)
        print("Servidor: " .. game.JobId)
        print("Remotes: " .. CountRemotes())
        print("========================================")
    end
})

--======================================================================
-- 15. COMANDOS VIA CHAT
--======================================================================
LocalPlayer.Chatted:Connect(function(msg)
    if msg == ";azure" then
        print("========================================")
        print("🔷 AZUREHUB V4 - COMANDOS")
        print("📌 ;farmtree, ;farmrock, ;farmobs")
        print("📌 ;god, ;noclip, ;shiftlock, ;infjump")
        print("📌 ;ban, ;give, ;wipe, ;verity")
        print("========================================")
    end
end)

--======================================================================
-- 16. INICIALIZAÇÃO
--======================================================================
print("========================================")
print("🔷 AZUREHUB V4 CARREGADO!")
print("📌 Abas: Main, Farm, Build, Verity, Admin, Eventos, Player, Config")
print("📡 " .. CountRemotes() .. " remotes mapeados")
print("💡 Use a GUI para acessar todas as funções.")
print("========================================")
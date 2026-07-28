--[[
    ╔════════════════════════════════════════════════════════════╗
    ║         AzUrEHuB V2 - CORE LIBRARY (Shared)               ║
    ║       Base Functions & UI Utilities para todos os jogos   ║
    ╚════════════════════════════════════════════════════════════╝
]]

local AzureLib = {}

-- ════════════════════════════════════════════════════════════════
--                    ROBLOX SERVICES
-- ════════════════════════════════════════════════════════════════

AzureLib.Services = {
    Players = game:GetService("Players"),
    RunService = game:GetService("RunService"),
    ReplicatedStorage = game:GetService("ReplicatedStorage"),
    CollectionService = game:GetService("CollectionService"),
    TweenService = game:GetService("TweenService"),
    UserInputService = game:GetService("UserInputService"),
    Lighting = game:GetService("Lighting"),
    CoreGui = game:GetService("CoreGui"),
    HttpService = game:GetService("HttpService"),
    Workspace = game:GetService("Workspace"),
}

AzureLib.LocalPlayer = AzureLib.Services.Players.LocalPlayer
AzureLib.Camera = AzureLib.Services.Workspace.CurrentCamera
AzureLib.Mouse = AzureLib.LocalPlayer:GetMouse()

-- ════════════════════════════════════════════════════════════════
--                    NOTIFICATION SYSTEM
-- ════════════════════════════════════════════════════════════════

function AzureLib:Notify(title, message, duration, notifyType)
    duration = duration or 5
    notifyType = notifyType or "info" -- "success", "error", "warning", "info"
    
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "AzureNotif_" .. tick()
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = AzureLib.Services.CoreGui
    
    local colors = {
        success = Color3.fromRGB(0, 200, 100),
        error = Color3.fromRGB(255, 80, 80),
        warning = Color3.fromRGB(255, 200, 0),
        info = Color3.fromRGB(0, 170, 255),
    }
    
    local color = colors[notifyType] or colors.info
    
    local Frame = Instance.new("Frame")
    Frame.Name = "NotifFrame"
    Frame.Size = UDim2.fromOffset(320, 90)
    Frame.Position = UDim2.new(1, -340, 0, 20)
    Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 50)
    Frame.BorderSizePixel = 0
    Frame.Parent = ScreenGui
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 10)
    Corner.Parent = Frame
    
    local BorderFrame = Instance.new("Frame")
    BorderFrame.Name = "Border"
    BorderFrame.Size = UDim2.new(0, 4, 1, 0)
    BorderFrame.BackgroundColor3 = color
    BorderFrame.BorderSizePixel = 0
    BorderFrame.Parent = Frame
    
    local Title = Instance.new("TextLabel")
    Title.Name = "Title"
    Title.Size = UDim2.new(1, -24, 0, 30)
    Title.Position = UDim2.new(0, 14, 0, 5)
    Title.BackgroundTransparency = 1
    Title.Text = title
    Title.TextColor3 = color
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 13
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = Frame
    
    local Message = Instance.new("TextLabel")
    Message.Name = "Message"
    Message.Size = UDim2.new(1, -24, 0, 50)
    Message.Position = UDim2.new(0, 14, 0, 35)
    Message.BackgroundTransparency = 1
    Message.Text = message
    Message.TextColor3 = Color3.fromRGB(200, 200, 200)
    Message.Font = Enum.Font.Gotham
    Message.TextSize = 11
    Message.TextXAlignment = Enum.TextXAlignment.Left
    Message.TextWrapped = true
    Message.Parent = Frame
    
    task.wait(duration - 0.5)
    
    local tweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
    local tween = AzureLib.Services.TweenService:Create(Frame, tweenInfo, {Position = UDim2.new(1, 0, 0, 20)})
    tween:Play()
    
    task.wait(0.5)
    ScreenGui:Destroy()
end

-- ════════════════════════════════════════════════════════════════
--                    UTILITY FUNCTIONS
-- ════════════════════════════════════════════════════════════════

function AzureLib:GetCharacter()
    return AzureLib.LocalPlayer.Character
end

function AzureLib:GetHRP()
    local char = AzureLib:GetCharacter()
    return char and char:FindFirstChild("HumanoidRootPart")
end

function AzureLib:GetHumanoid()
    local char = AzureLib:GetCharacter()
    return char and char:FindFirstChildOfClass("Humanoid")
end

function AzureLib:IsAlive()
    local hum = AzureLib:GetHumanoid()
    return hum and hum.Health > 0
end

function AzureLib:DistanceFromCharacter(position)
    return AzureLib.LocalPlayer:DistanceFromCharacter(position)
end

function AzureLib:TeleportTo(cf, speed)
    speed = speed or 220
    local hrp = AzureLib:GetHRP()
    if not hrp then return end
    
    local distance = (hrp.Position - cf.Position).Magnitude
    
    if distance < 100 and not speed then
        hrp.CFrame = cf
    else
        local tween = AzureLib.Services.TweenService:Create(
            hrp,
            TweenInfo.new(distance / speed, Enum.EasingStyle.Linear),
            { CFrame = cf }
        )
        tween:Play()
    end
end

function AzureLib:GetClosestPlayer(maxDistance)
    maxDistance = maxDistance or 1500
    local closest, closestDist = nil, maxDistance
    
    for _, player in ipairs(AzureLib.Services.Players:GetPlayers()) do
        if player ~= AzureLib.LocalPlayer and player.Character then
            local dist = AzureLib:DistanceFromCharacter(player.Character.PrimaryPart.Position)
            if dist < closestDist then
                closest = player
                closestDist = dist
            end
        end
    end
    
    return closest, closestDist
end

function AzureLib:GetClosestModel(folder, maxDistance)
    maxDistance = maxDistance or 1500
    local closest, closestDist = nil, maxDistance
    
    for _, model in ipairs(folder:GetChildren()) do
        if model:FindFirstChild("PrimaryPart") or model:FindFirstChildWhichIsA("BasePart") then
            local part = model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
            if part then
                local dist = AzureLib:DistanceFromCharacter(part.Position)
                if dist < closestDist then
                    closest = model
                    closestDist = dist
                end
            end
        end
    end
    
    return closest, closestDist
end

-- ════════════════════════════════════════════════════════════════
--                    REMOTE FUNCTIONS
-- ════════════════════════════════════════════════════════════════

function AzureLib:FireRemote(remoteName, ...)
    local remote = AzureLib.Services.ReplicatedStorage:FindFirstChild(remoteName)
    if remote then
        if remote:IsA("RemoteEvent") then
            remote:FireServer(...)
            return true
        elseif remote:IsA("RemoteFunction") then
            return remote:InvokeServer(...)
        end
    end
    return false
end

function AzureLib:FindRemote(partialName)
    for _, remote in ipairs(AzureLib.Services.ReplicatedStorage:GetDescendants()) do
        if remote:IsA("RemoteEvent") or remote:IsA("RemoteFunction") then
            if string.find(remote.Name:lower(), partialName:lower()) then
                return remote
            end
        end
    end
    return nil
end

-- ════════════════════════════════════════════════════════════════
--                    CONFIGURATION SAVING
-- ════════════════════════════════════════════════════════════════

function AzureLib:SaveConfig(gameName, configTable)
    local jsonData = AzureLib.Services.HttpService:JSONEncode(configTable)
    writefile("AzureHub_" .. gameName .. ".json", jsonData)
    AzureLib:Notify("💾 Configuração", "Configuração salva para " .. gameName, 3, "success")
end

function AzureLib:LoadConfig(gameName)
    local filePath = "AzureHub_" .. gameName .. ".json"
    if isfile(filePath) then
        local jsonData = readfile(filePath)
        return AzureLib.Services.HttpService:JSONDecode(jsonData)
    end
    return nil
end

-- ════════════════════════════════════════════════════════════════
--                    ANTI-DETECTION
-- ════════════════════════════════════════════════════════════════

function AzureLib:DisableAntiCheat()
    -- Desabilita detecção básica
    local function FindAndDisable(obj, name)
        if obj:FindFirstChild(name) then
            obj[name]:Destroy()
        end
        for _, child in ipairs(obj:GetChildren()) do
            if child:IsA("LocalScript") or child:IsA("Script") then
                if string.find(child.Name:lower(), name:lower()) or 
                   string.find(child.Source:lower(), "anticheat") or
                   string.find(child.Source:lower(), "ban") then
                    child.Disabled = true
                end
            end
        end
    end
    
    FindAndDisable(AzureLib.Services.Workspace, "AntiCheat")
    FindAndDisable(AzureLib.Services.Workspace, "Admin")
    FindAndDisable(AzureLib.LocalPlayer, "AntiCheat")
end

-- ════════════════════════════════════════════════════════════════
--                    ESP SYSTEM
-- ════════════════════════════════════════════════════════════════

AzureLib.ESPEnabled = {}

function AzureLib:CreateESP(object, name, color, category)
    if not object or not object.Parent then return end
    category = category or "Default"
    
    if AzureLib.ESPEnabled[category] == false then return end
    
    local part = object:IsA("BasePart") and object or object:FindFirstChildWhichIsA("BasePart")
    if not part then return end
    
    local box = Instance.new("BoxHandleAdornment")
    box.Size = Vector3.new(3, 3, 3)
    box.AlwaysOnTop = true
    box.ZIndex = 10
    box.Transparency = 0.5
    box.Color3 = color or Color3.fromRGB(0, 170, 255)
    box.Adornee = part
    box.Parent = AzureLib.Services.CoreGui
    
    local bg = Instance.new("BillboardGui")
    bg.Adornee = part
    bg.Size = UDim2.new(0, 120, 0, 50)
    bg.StudsOffset = Vector3.new(0, 4, 0)
    bg.MaxDistance = 500
    bg.Parent = AzureLib.Services.CoreGui
    
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(1, 0, 1, 0)
    label.TextSize = 11
    label.TextColor3 = color or Color3.fromRGB(0, 170, 255)
    label.TextStrokeTransparency = 0
    label.RichText = true
    label.Text = name
    label.Parent = bg
    
    return box, bg
end

function AzureLib:DisableESP(category)
    AzureLib.ESPEnabled[category] = false
end

function AzureLib:EnableESP(category)
    AzureLib.ESPEnabled[category] = true
end

-- ════════════════════════════════════════════════════════════════
--                    UI HELPER FUNCTIONS
-- ════════════════════════════════════════════════════════════════

function AzureLib:LoadWindUI()
    local UILib
    local loadSuccess = pcall(function()
        UILib = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua"))()
    end)
    
    if not loadSuccess then
        AzureLib:Notify("⚠️ Erro", "WindUI não carregou. Verifique sua internet.", 5, "error")
        return nil
    end
    
    return UILib
end
    
    return UILib:CreateWindow({
        Title = title,
        Icon = "rbxassetid://10618644218",
        Author = author or "AzureHub",
        Titlebar = true,
        Theme = "Dark",
        Size = UDim2.fromOffset(600, 500),
        Resizable = true,
        KeyBind = Enum.KeyCode.RightControl,
    })
end

return AzureLib

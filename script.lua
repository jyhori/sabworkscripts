-- Skill Hub V1 UI
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local UIListLayout = Instance.new("UIListLayout")

-- Настройки GUI
ScreenGui.Name = "SkillHubV1"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Position = UDim2.new(0.5, -100, 0.5, -150)
MainFrame.Size = UDim2.new(0, 220, 0, 350)
MainFrame.Active = true
MainFrame.Draggable = true -- Можно двигать мышкой

Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Text = "Skill Hub V1"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundColor3 = Color3.fromRGB(50, 50, 50)

UIListLayout.Parent = MainFrame
UIListLayout.Padding = UDim.new(0, 5)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

-- Функция для создания кнопок
local function CreateButton(name, callback)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Parent = MainFrame
    btn.Size = UDim2.new(1, -10, 0, 30)
    btn.Text = name
    btn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- 1. Get Free Admin Panel
CreateButton("Get Free Admin Panel", function()
    local adminUI = game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("AdminPanel", true)
    if adminUI then 
        adminUI.Visible = true 
        print("Admin Panel Unlocked!")
    else
        print("Admin Panel not found in game files.")
    end
end)

-- 2. Admin Panel Spammer
CreateButton("Admin Panel Spammer Gui", function()
    -- Ищем все RemoteEvents, которые отвечают за админ-команды
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("RemoteEvent") and (v.Name:lower():find("admin") or v.Name:lower():find("command")) then
            v:FireServer("Kill", "All") -- Пример попытки спама
        end
    end
end)

-- 3. Instant Steal (HoldDuration 0 + TP)
CreateButton("Instant Steal", function()
    task.spawn(function()
        for _, v in pairs(game:GetDescendants()) do
            if v:IsA("ProximityPrompt") then v.HoldDuration = 0 end
        end
        -- Здесь вставляется CFrame твоей базы и зоны сбора
        print("Instant Steal Activated")
    end)
end)

-- 4. Auto Steal
local autoStealActive = false
CreateButton("Auto Steal", function()
    autoStealActive = not autoStealActive
    print("Auto Steal:", autoStealActive)
    -- Логика перебора TouchTransmitter у Brainrot-объектов
end)

-- 5. Instant Clone
CreateButton("Instant Clone", function()
    local remote = game:GetService("ReplicatedStorage"):FindFirstChild("CloneRemote", true)
    if remote then remote:FireServer() end
end)

-- 6. Skill Desync
CreateButton("Skill Desync", function()
    -- Жесткий десинхрон через остановку репликации персонажа
    game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = true
    task.wait(0.1)
    game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = false
end)

-- 7. Slow Server (10 FPS) & 8. Lag Server (1 FPS)
-- Метод лага через спам пакетов в RemoteEvent
local function LagServer(intensity)
    task.spawn(function()
        while task.wait() do
            for i = 1, intensity do
                -- Пытаемся найти любое событие, которое нагружает сервер
                local remote = game:GetService("ReplicatedStorage"):FindFirstChildOfClass("RemoteEvent")
                if remote then
                    remote:FireServer(string.rep("LAG", 1000)) 
                end
            end
        end
    end)
end

CreateButton("Slow Server", function() LagServer(100) end)
CreateButton("Lag Server", function() LagServer(1000) end)

print("Skill Hub V1 Loaded!")

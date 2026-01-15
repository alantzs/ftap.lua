-- LH FTAP GUI Script
local Player = game.Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Основной контейнер
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LH_FTAP_Menu"
ScreenGui.Parent = PlayerGui

-- Главная панель
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 400, 0, 300)
MainFrame.Position = UDim2.new(0.5, -200, 0.5, -150)
MainFrame.BackgroundColor3 = Color3.fromRGB(45, 0, 150) -- Фиолетовый фон как на скрине
MainFrame.BorderSizePixel = 4
MainFrame.Parent = ScreenGui

-- Логотип LH в углу
local Logo = Instance.new("TextLabel")
Logo.Size = UDim2.new(0, 50, 0, 50)
Logo.Position = UDim2.new(0, 10, 1, -60)
Logo.BackgroundColor3 = Color3.fromRGB(30, 0, 100)
Logo.Text = "LH"
Logo.Font = Enum.Font.FredokaOne -- Пока заменяем на похожий жирный, если Dela нет
Logo.TextColor3 = Color3.new(1, 1, 1)
Logo.TextSize = 24
Logo.Parent = MainFrame

-- Функция для создания кнопок в стиле ListHaten
local function createButton(name, position, toggleFunction)
    local btnFrame = Instance.new("Frame")
    btnFrame.Size = UDim2.new(0, 350, 0, 50)
    btnFrame.Position = position
    btnFrame.BackgroundColor3 = Color3.fromRGB(20, 0, 100)
    btnFrame.Parent = MainFrame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Text = name
    label.Font = Enum.Font.FredokaOne 
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextSize = 25
    label.BackgroundTransparency = 1
    label.Parent = btnFrame
    
    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.new(0, 40, 0, 40)
    toggle.Position = UDim2.new(0.85, 0, 0.1, 0)
    toggle.BackgroundColor3 = Color3.fromRGB(255, 0, 0) -- Красный по дефолту
    toggle.Text = "☺" -- Твой смайлик
    toggle.TextColor3 = Color3.new(0, 0, 0)
    toggle.Parent = btnFrame
    
    local enabled = false
    toggle.MouseButton1Click:Connect(function()
        enabled = not enabled
        if enabled then
            toggle.BackgroundColor3 = Color3.fromRGB(0, 255, 0) -- Зеленый
        else
            toggle.BackgroundColor3 = Color3.fromRGB(255, 0, 0) -- Красный
        end
        toggleFunction(enabled)
    end)
end

-- Добавляем твои функции
createButton("Anti-Fling", UDim2.new(0.06, 0, 0.1, 0), function(state)
    print("Anti-Fling: ", state)
    -- Тут будет код защиты
end)

createButton("Speed", UDim2.new(0.06, 0, 0.4, 0), function(state)
    Player.Character.Humanoid.WalkSpeed = state and 100 or 16
end)

createButton("Fly", UDim2.new(0.06, 0, 0.7, 0), function(state)
    print("Fly: ", state)
    -- Тут будет код полета
end)

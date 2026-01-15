-- LH RECORDS | FTAP EXPLOIT V2
-- Style: ListHaten / Dela Gothic

local lp = game.Players.LocalPlayer
local runService = game:GetService("RunService")
local userInput = game:GetService("UserInputService")

-- СОЗДАЕМ ИНТЕРФЕЙС
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LH_RECORDS_HUB"
ScreenGui.Parent = game:GetService("CoreGui") -- Чтобы не пропадал

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Parent = ScreenGui
Main.BackgroundColor3 = Color3.fromRGB(35, 0, 90) -- Тот самый фиолетовый
Main.BorderSizePixel = 4
Main.Position = UDim2.new(0.5, -150, 0.5, -200)
Main.Size = UDim2.new(0, 300, 0, 400)
Main.Active = true
Main.Draggable = true -- Можно таскать мышкой

-- Заголовок
local Title = Instance.new("TextLabel")
Title.Parent = Main
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundColor3 = Color3.fromRGB(20, 0, 60)
Title.Text = "LH SCRIPTS"
Title.Font = Enum.Font.FredokaOne -- Самый жирный в Роблоксе
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 25

-- КНОПКИ С ФУНКЦИЯМИ
local function AddButton(name, pos, callback)
    local btn = Instance.new("TextButton")
    btn.Parent = Main
    btn.Size = UDim2.new(0.9, 0, 0, 45)
    btn.Position = pos
    btn.BackgroundColor3 = Color3.fromRGB(255, 0, 0) -- По дефолту КРАСНЫЙ
    btn.Font = Enum.Font.FredokaOne
    btn.Text = name .. " ☹" -- Грустный смайл когда выключен
    btn.TextColor3 = Color3.new(0, 0, 0)
    btn.TextSize = 18
    
    local enabled = false
    btn.MouseButton1Click:Connect(function()
        enabled = not enabled
        if enabled then
            btn.BackgroundColor3 = Color3.fromRGB(0, 255, 0) -- ЗЕЛЕНЫЙ
            btn.Text = name .. " ☺" -- Улыбка когда включен
        else
            btn.BackgroundColor3 = Color3.fromRGB(255, 0, 0) -- КРАСНЫЙ
            btn.Text = name .. " ☹"
        end
        callback(enabled)
    end)
end

-- 1. Anti-Fling (Защита)
AddButton("Anti-Fling", UDim2.new(0.05, 0, 0.2, 0), function(val)
    _G.AntiFling = val
    runService.Stepped:Connect(function()
        if _G.AntiFling and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
            lp.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
            lp.Character.HumanoidRootPart.RotVelocity = Vector3.new(0, 0, 0)
        end
    end)
end)

-- 2. Speed (Скорость)
AddButton("Speed", UDim2.new(0.05, 0, 0.35, 0), function(val)
    lp.Character.Humanoid.WalkSpeed = val and 100 or 16
end)

-- 3. Fly (Полет через Jump)
AddButton("Infinite Jump", UDim2.new(0.05, 0, 0.5, 0), function(val)
    _G.InfJump = val
    userInput.JumpRequest:Connect(function()
        if _G.InfJump then lp.Character.Humanoid:ChangeState("Jumping") end
    end)
end)

-- 4. FOV (Вид)
AddButton("Max FOV", UDim2.new(0.05, 0, 0.65, 0), function(val)
    workspace.CurrentCamera.FieldOfView = val and 120 or 70
end)

print("LH SCRIPTS LOADED!")

-- LH RECORDS EXPLOIT | FTAP EDITION
-- STYLE: Dela Gothic One / ListHaten

local Player = game.Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")

-- Создаем GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LH_Scripts_FTAP"
ScreenGui.Parent = CoreGui -- Чтобы не удалялось при смерти

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 350, 0, 400)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -200)
MainFrame.BackgroundColor3 = Color3.fromRGB(35, 0, 110) -- Темно-фиолетовый
MainFrame.BorderSizePixel = 3
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "LH SCRIPTS [FTAP]"
Title.Font = Enum.Font.FredokaOne -- Самый жирный в Роблокс
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 22
Title.BackgroundColor3 = Color3.fromRGB(20, 0, 80)
Title.Parent = MainFrame

-- Функция создания кнопки-переключателя (Toggle)
local function CreateToggle(name, pos, func)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.9, 0, 0, 45)
    btn.Position = pos
    btn.BackgroundColor3 = Color3.fromRGB(255, 0, 0) -- Красный (выкл)
    btn.Text = name .. " [☺]"
    btn.Font = Enum.Font.FredokaOne
    btn.TextSize = 18
    btn.TextColor3 = Color3.new(0, 0, 0)
    btn.Parent = MainFrame
    
    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.BackgroundColor3 = state and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
        func(state)
    end)
end

-- ЛОГИКА ФУНКЦИЙ
CreateToggle("Anti-Fling", UDim2.new(0.05, 0, 0.15, 0), function(val)
    _G.AntiFling = val
    RunService.Stepped:Connect(function()
        if _G.AntiFling and Player.Character:FindFirstChild("HumanoidRootPart") then
            Player.Character.HumanoidRootPart.Velocity = Vector3.new(0,0,0)
            Player.Character.HumanoidRootPart.RotVelocity = Vector3.new(0,0,0)
        end
    end)
end)

CreateToggle("Super Speed", UDim2.new(0.05, 0, 0.3, 0), function(val)
    Player.Character.Humanoid.WalkSpeed = val and 100 or 16
end)

CreateToggle("Infinite Jump (Fly)", UDim2.new(0.05, 0, 0.45, 0), function(val)
    _G.Fly = val
    game:GetService("UserInputService").JumpRequest:Connect(function()
        if _G.Fly then Player.Character.Humanoid:ChangeState("Jumping") end
    end)
end)

CreateToggle("Max FOV", UDim2.new(0.05, 0, 0.6, 0), function(val)
    workspace.CurrentCamera.FieldOfView = val and 120 or 70
end)

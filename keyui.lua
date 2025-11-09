--// UI Tạo Bằng Script – Crash Server Key System
--// Tạo ScreenGui
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "CrashServerUI"

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 450, 0, 330)
frame.Position = UDim2.new(0.5, -225, 0.5, -165)
frame.BackgroundColor3 = Color3.fromRGB(10, 14, 25)
frame.BorderSizePixel = 0

local corner = Instance.new("UICorner", frame)
corner.CornerRadius = UDim.new(0, 20)

-- Title Text
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundTransparency = 1
title.Text = "Crash Server"
title.Font = Enum.Font.GothamBold
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 28

-- Subtitle
local subtitle = Instance.new("TextLabel", frame)
subtitle.Position = UDim2.new(0, 0, 0, 40)
subtitle.Size = UDim2.new(1, 0, 0, 30)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Sistema de Verificação"
subtitle.Font = Enum.Font.Gotham
subtitle.TextColor3 = Color3.fromRGB(150, 170, 255)
subtitle.TextSize = 18

-- Yellow Notice Box
local notice = Instance.new("TextLabel", frame)
notice.Position = UDim2.new(0.05, 0, 0.22, 0)
notice.Size = UDim2.new(0.9, 0, 0, 55)
notice.BackgroundColor3 = Color3.fromRGB(255, 210, 50)
notice.Text = "!  A Key é paga: 50 Robux\nCompre para ter acesso!"
notice.Font = Enum.Font.GothamBold
notice.TextSize = 16
notice.TextColor3 = Color3.fromRGB(40, 40, 40)
notice.TextWrapped = true

local noticeCorner = Instance.new("UICorner", notice)
noticeCorner.CornerRadius = UDim.new(0, 10)

-- Key Input
local keyBox = Instance.new("TextBox", frame)
keyBox.Position = UDim2.new(0.05, 0, 0.42, 0)
keyBox.Size = UDim2.new(0.9, 0, 0, 45)
keyBox.PlaceholderText = "Coloque a Key aqui..."
keyBox.BackgroundColor3 = Color3.fromRGB(30, 32, 45)
keyBox.Text = ""
keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 18

local kbCorner = Instance.new("UICorner", keyBox)
kbCorner.CornerRadius = UDim.new(0, 10)

-- Get Key Button
local getKey = Instance.new("TextButton", frame)
getKey.Position = UDim2.new(0.05, 0, 0.60, 0)
getKey.Size = UDim2.new(0.9, 0, 0, 45)
getKey.BackgroundColor3 = Color3.fromRGB(60, 120, 255)
getKey.Text = "🔑 Get Key"
getKey.Font = Enum.Font.GothamBold
getKey.TextSize = 20
getKey.TextColor3 = Color3.fromRGB(255, 255, 255)

local getCorner = Instance.new("UICorner", getKey)
getCorner.CornerRadius = UDim.new(0, 10)

-- Verify Button
local verify = Instance.new("TextButton", frame)
verify.Position = UDim2.new(0.05, 0, 0.75, 0)
verify.Size = UDim2.new(0.9, 0, 0, 45)
verify.BackgroundColor3 = Color3.fromRGB(60, 200, 120)
verify.Text = "✓ Verificar Key"
verify.Font = Enum.Font.GothamBold
verify.TextSize = 20
verify.TextColor3 = Color3.fromRGB(255, 255, 255)

local verCorner = Instance.new("UICorner", verify)
verCorner.CornerRadius = UDim.new(0, 10)

-- Toast (Notification)
local toast = Instance.new("TextLabel", gui)
toast.Size = UDim2.new(0, 300, 0, 40)
toast.Position = UDim2.new(0.5, -150, 1, -60)
toast.BackgroundColor3 = Color3.fromRGB(15, 20, 30)
toast.TextSize = 18
toast.Font = Enum.Font.GothamBold
toast.TextColor3 = Color3.fromRGB(200, 230, 255)
toast.Text = ""
toast.Visible = false

local toastCorner = Instance.new("UICorner", toast)
toastCorner.CornerRadius = UDim.new(0, 10)

-- Function Toast
local function showToast(msg)
    toast.Text = msg
    toast.Visible = true
    task.delay(2, function()
        toast.Visible = false
    end)
end

-- Key link
local KEY_URL = "https://www.roblox.com/game-pass/1576820781/Key"

-- Get Key Button Logic
getKey.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(KEY_URL)
    elseif toclipboard then
        toclipboard(KEY_URL)
    elseif writeclipboard then
        writeclipboard(KEY_URL)
    end

    showToast("Success copy link")
end)

-- Verify Button Logic
verify.MouseButton1Click:Connect(function()
    showToast("Key inválida. Tente novamente!")
end)

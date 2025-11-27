-- MENU VERMELHO ARRASTÁVEL PARA ROBLOX
-- Feito para executores (Fluxus, Delta, Hydrogen, etc.)

-- Criar ScreenGui
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.ResetOnSpawn = false

-- Criar main frame (menu)
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 300, 0, 220)
frame.Position = UDim2.new(0.5, -150, 0.4, 0)
frame.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
frame.Active = true
frame.Draggable = true

-- Cantos arredondados
local corner = Instance.new("UICorner", frame)
corner.CornerRadius = UDim.new(0, 8)

-- Título
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundTransparency = 1
title.Text = "Injection - Custom"
title.Font = Enum.Font.GothamBold
title.TextScaled = true
title.TextColor3 = Color3.fromRGB(255, 255, 255)

-- Texto posição
local posText = Instance.new("TextLabel", frame)
posText.Size = UDim2.new(1, -20, 0, 25)
posText.Position = UDim2.new(0, 10, 0, 35)
posText.BackgroundTransparency = 1
posText.Text = "Posição salva: nenhuma"
posText.Font = Enum.Font.Gotham
posText.TextScaled = true
posText.TextColor3 = Color3.fromRGB(255, 255, 255)

-- Posição salva
local savedPos = nil

-- Botão SALVAR POSIÇÃO
local saveBtn = Instance.new("TextButton", frame)
saveBtn.Size = UDim2.new(1, -40, 0, 40)
saveBtn.Position = UDim2.new(0, 20, 0, 70)
saveBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
saveBtn.Text = "Salvar posição"
saveBtn.Font = Enum.Font.GothamBold
saveBtn.TextScaled = true
saveBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", saveBtn)

saveBtn.MouseButton1Click:Connect(function()
    savedPos = frame.Position
    posText.Text = "Posição salva: SIM"
end)

-- Botão TELEPORTAR
local tpBtn = Instance.new("TextButton", frame)
tpBtn.Size = UDim2.new(1, -40, 0, 40)
tpBtn.Position = UDim2.new(0, 20, 0, 120)
tpBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
tpBtn.Text = "Teleportar"
tpBtn.Font = Enum.Font.GothamBold
tpBtn.TextScaled = true
tpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", tpBtn)

tpBtn.MouseButton1Click:Connect(function()
    if savedPos then
        frame.Position = savedPos
    end
end)

-- LOG ABAIXO
local log = Instance.new("TextLabel", frame)
log.Size = UDim2.new(1, -20, 0, 40)
log.Position = UDim2.new(0, 10, 0, 170)
log.BackgroundTransparency = 1
log.Text = "[LOG] Janela restaurada."
log.Font = Enum.Font.Gotham
log.TextScaled = true
log.TextColor3 = Color3.fromRGB(255, 255, 255)

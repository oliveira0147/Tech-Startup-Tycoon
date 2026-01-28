local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = script.Parent.Parent -- GameHUD é o pai, PlayerGui é o avô se estivermos dentro de um Frame, mas aqui estamos em StarterGui/GameHUD/LocalScript.
-- Ajustando hierarquia: Se o script está em GameHUD, o pai é o ScreenGui.

local screenGui = script.Parent

-- Vamos criar as labels via código por enquanto para ser mais rápido,
-- mas no futuro você desenha elas na tela.

local screen = Instance.new("Frame")
screen.Name = "StatsFrame"
screen.Size = UDim2.new(0, 250, 0, 100)
screen.Position = UDim2.new(0, 10, 0.5, -50) -- Meio da tela na esquerda
screen.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
screen.BorderSizePixel = 0
screen.Parent = screenGui

local uiCorner = Instance.new("UICorner")
uiCorner.Parent = screen

local heatLabel = Instance.new("TextLabel")
heatLabel.Name = "HeatLabel"
heatLabel.Size = UDim2.new(1, -20, 0.5, 0)
heatLabel.Position = UDim2.new(0, 10, 0, 0)
heatLabel.BackgroundTransparency = 1
heatLabel.TextColor3 = Color3.fromRGB(255, 100, 100) -- Vermelho
heatLabel.Font = Enum.Font.SourceSansBold
heatLabel.TextSize = 18
heatLabel.TextXAlignment = Enum.TextXAlignment.Left
heatLabel.Parent = screen

local energyLabel = Instance.new("TextLabel")
energyLabel.Name = "EnergyLabel"
energyLabel.Size = UDim2.new(1, -20, 0.5, 0)
energyLabel.Position = UDim2.new(0, 10, 0.5, 0)
energyLabel.BackgroundTransparency = 1
energyLabel.TextColor3 = Color3.fromRGB(255, 255, 100) -- Amarelo
energyLabel.Font = Enum.Font.SourceSansBold
energyLabel.TextSize = 18
energyLabel.TextXAlignment = Enum.TextXAlignment.Left
energyLabel.Parent = screen

-- Função de Atualizar
local function updateHUD()
	local stats = player:FindFirstChild("TycoonStats")
	if not stats then return end
	
	local heat = stats.HeatGeneration.Value
	local maxHeat = stats.CoolingCapacity.Value
	local energy = stats.EnergyUsage.Value
	local maxEnergy = stats.EnergyCapacity.Value
	
	heatLabel.Text = string.format("Calor: %d / %d ºC", heat, maxHeat)
	energyLabel.Text = string.format("Energia: %d / %d kW", energy, maxEnergy)
	
	if heat > maxHeat then
		heatLabel.Text = "Calor: CRÍTICO! (" .. heat .. "ºC)"
		heatLabel.TextColor3 = Color3.new(1, 0, 0) -- Vermelho puro piscando (imaginário)
	else
		heatLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
	end
	
	if energy > maxEnergy then
		energyLabel.Text = "Energia: SOBRECARGA!"
	end
end

-- Atualiza a cada frame
game:GetService("RunService").RenderStepped:Connect(updateHUD)

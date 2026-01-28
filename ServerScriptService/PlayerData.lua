local Players = game:GetService("Players")

-- Configurações Iniciais
local STARTING_CASH = 100 -- Dinheiro inicial (Garagem)
local STARTING_ENERGY_CAP = 100 -- Capacidade inicial do disjuntor da garagem
local STARTING_COOLING_CAP = 50 -- Capacidade inicial de resfriamento (ventilador velho)

local function onPlayerJoin(player)
	-- 1. Leaderstats (Aparece na tabela de jogadores no canto superior direito)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player

	local cash = Instance.new("NumberValue")
	cash.Name = "Cash" -- Dinheiro
	cash.Value = STARTING_CASH
	cash.Parent = leaderstats

	local rebirths = Instance.new("IntValue")
	rebirths.Name = "Rebirths"
	rebirths.Value = 0
	rebirths.Parent = leaderstats

	-- 2. Status Internos (Não aparecem na tabela, usados para lógica)
	local tycoonStats = Instance.new("Folder")
	tycoonStats.Name = "TycoonStats"
	tycoonStats.Parent = player

	-- Energia
	local currentEnergy = Instance.new("NumberValue")
	currentEnergy.Name = "EnergyUsage" -- Quanto está usando
	currentEnergy.Value = 0
	currentEnergy.Parent = tycoonStats

	local maxEnergy = Instance.new("NumberValue")
	maxEnergy.Name = "EnergyCapacity" -- Quanto aguenta
	maxEnergy.Value = STARTING_ENERGY_CAP
	maxEnergy.Parent = tycoonStats

	-- Calor
	local currentHeat = Instance.new("NumberValue")
	currentHeat.Name = "HeatGeneration" -- Quanto calor os servidores geram
	currentHeat.Value = 0
	currentHeat.Parent = tycoonStats

	local cooling = Instance.new("NumberValue")
	cooling.Name = "CoolingCapacity" -- Quanto o ar condicionado aguenta
	cooling.Value = STARTING_COOLING_CAP
	cooling.Parent = tycoonStats
	
	print(player.Name .. " entrou. Dados carregados.")
end

Players.PlayerAdded:Connect(onPlayerJoin)

local Players = game:GetService("Players")

-- Configuração de Tempo
local INCOME_TICK = 1 -- Ganha dinheiro a cada 1 segundo

while true do
	task.wait(INCOME_TICK)
	
	for _, player in pairs(Players:GetPlayers()) do
		-- Verificar se as pastas existem
		local leaderstats = player:FindFirstChild("leaderstats")
		local stats = player:FindFirstChild("TycoonStats")
		
		if leaderstats and stats then
			local cash = leaderstats.Cash
			local heat = stats.HeatGeneration.Value
			local cooling = stats.CoolingCapacity.Value
			local energyUsed = stats.EnergyUsage.Value
			local energyCap = stats.EnergyCapacity.Value
			
			-- Lógica de Eficiência
			local efficiency = 1
			local statusMessage = "Operando Normalmente"
			
			-- 1. Verifica Superaquecimento
			if heat > cooling then
				efficiency = 0
				statusMessage = "ALERTA: SUPERAQUECIMENTO! Servidores Desligados."
				-- Opcional: Dar dano nos servidores ou reduzir dinheiro
			end
			
			-- 2. Verifica Queda de Energia
			if energyUsed > energyCap then
				efficiency = 0
				statusMessage = "ALERTA: SEM ENERGIA! Faça upgrade no quadro de força."
			end
			
			-- 3. Calcular Ganho (Baseado nos servidores que o jogador tiver)
			-- Por enquanto, vamos simular um ganho base se tiver eficiência
			local baseIncome = 0
			
			-- AQUI VAMOS LER OS OBJETOS DO JOGADOR NO FUTURO
			-- Exemplo: Para cada servidor na garagem -> baseIncome = baseIncome + Server.Renda
			
			-- Se for o início (Garagem), dá uma renda mínima se tiver tudo ok
			if baseIncome == 0 and efficiency == 1 then
				baseIncome = 1 -- Renda do "PC velho" inicial
			end
			
			local finalIncome = baseIncome * efficiency
			
			if finalIncome > 0 then
				cash.Value = cash.Value + finalIncome
			else
				-- Se eficiência for 0, avisa no output (depois faremos aparecer na tela)
				-- print(player.Name .. ": " .. statusMessage) -- Descomente para debug
			end
		end
	end
end

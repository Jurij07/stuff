---
type: snippet
tags: [snippet, players, lifecycle]
created: {{CREATED}}
---
# Snippet: Spieler-Lebenszyklus

## Warum so?
- Skripte können **nach** dem Join der ersten Spieler starten (v. a. in Studio) → `PlayerAdded` allein verpasst sie.
- Pro Spieler entstehen Connections/Instanzen → beim Verlassen aufräumen, sonst Memory-Leaks.
- `CharacterAdded` feuert bei jedem Respawn → auch hier pro Charakter aufräumen.

## Code (Server)
```lua
--!strict
local Players = game:GetService("Players")

local Trove = require(game:GetService("ReplicatedStorage").Packages.Trove) -- oder Janitor o. ä.

local playerTroves: { [Player]: any } = {}

local function onCharacterAdded(player: Player, character: Model)
	-- Pro-Charakter-Setup; Cleanup an character.Destroying hängen
end

local function onPlayerAdded(player: Player)
	local trove = Trove.new()
	playerTroves[player] = trove

	if player.Character then
		task.spawn(onCharacterAdded, player, player.Character)
	end
	trove:Connect(player.CharacterAdded, function(character)
		onCharacterAdded(player, character)
	end)
end

local function onPlayerRemoving(player: Player)
	local trove = playerTroves[player]
	if trove then
		trove:Destroy()
		playerTroves[player] = nil
	end
end

Players.PlayerAdded:Connect(onPlayerAdded)
Players.PlayerRemoving:Connect(onPlayerRemoving)

-- Bereits verbundene Spieler (wichtig!)
for _, player in Players:GetPlayers() do
	task.spawn(onPlayerAdded, player)
end
```

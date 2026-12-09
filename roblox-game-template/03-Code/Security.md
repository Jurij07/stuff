---
type: code
tags: [code, security]
---
# Security
> Annahme: Der Client ist kompromittiert und kann jedes Remote mit beliebigen Werten spammen.

## Checkliste pro Remote
- [ ] Rate-Limit pro Spieler
- [ ] Typ prüfen (`typeof`), Zahlen endlich + im Bereich, Strings mit Maximallänge
- [ ] Instanzen: `IsA`, `IsDescendantOf(workspace)`, Distanz zum Spieler
- [ ] Zustand: Darf der Spieler das gerade? (Geld, Cooldown, lebt)
- [ ] Ergebnis berechnet der Server – nie Preise/Schaden vom Client übernehmen

## Muster
```lua
local lastCall: { [Player]: number } = {}

Remotes.RequestPurchase.OnServerEvent:Connect(function(player: Player, itemId: unknown)
	local now = os.clock()
	if now - (lastCall[player] or 0) < 0.25 then return end -- Rate-Limit
	lastCall[player] = now

	if typeof(itemId) ~= "string" or #itemId > 50 then return end -- Typ
	local item = ShopConfig.Items[itemId]
	if not item then return end -- existiert?
	if not ShopService.canAfford(player, item) then return end -- Zustand
	ShopService.purchase(player, item) -- Server rechnet
end)

Players.PlayerRemoving:Connect(function(player)
	lastCall[player] = nil
end)
```

Außerdem: Admin-Befehle serverseitig per UserId prüfen · keine Secrets in `ReplicatedStorage` (`HttpService:GetSecret`) · Nutzertext filtern

---
type: code
tags: [code, snippets]
---
# Snippets

## ProcessReceipt (Developer Products)
Roblox ruft den Callback erneut auf, bis `PurchaseGranted` kommt → PurchaseId merken, erst nach dem Speichern bestätigen. Nur **ein** Callback pro Spiel.
```lua
MarketplaceService.ProcessReceipt = function(info)
	local player = Players:GetPlayerByUserId(info.PlayerId)
	local profile = player and PlayerData.getProfile(player)
	if not profile then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	if PlayerData.hasProcessedPurchase(profile, info.PurchaseId) then
		return Enum.ProductPurchaseDecision.PurchaseGranted
	end

	local handler = ProductHandlers[info.ProductId]
	if not handler or not pcall(handler, player, profile) then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	PlayerData.markPurchaseProcessed(profile, info.PurchaseId)
	if not PlayerData.saveNow(player) then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	return Enum.ProductPurchaseDecision.PurchaseGranted
end
```
Game Passes: bei Join `UserOwnsGamePassAsync` (in `pcall`) + `PromptGamePassPurchaseFinished`.

## Spieler-Lebenszyklus
`PlayerAdded` verpasst Spieler, die vor dem Skript gejoint sind → beide behandeln, beim Verlassen aufräumen.
```lua
local function onPlayerAdded(player: Player)
	-- Setup, Connections in Trove/Janitor sammeln
end

Players.PlayerAdded:Connect(onPlayerAdded)
Players.PlayerRemoving:Connect(cleanup)
for _, player in Players:GetPlayers() do
	task.spawn(onPlayerAdded, player)
end
```

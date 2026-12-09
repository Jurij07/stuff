---
type: snippet
tags: [snippet, monetization, marketplace]
created: {{CREATED}}
---
# Snippet: ProcessReceipt (Developer Products)

## Warum so?
- Roblox ruft `ProcessReceipt` erneut auf, bis `PurchaseGranted` zurückkommt – auch auf anderen Servern und bei späteren Joins.
- Daher muss die Vergabe **idempotent** sein (PurchaseId merken) und `PurchaseGranted` darf erst nach erfolgreicher Vergabe **und** gesicherter Speicherung zurückgegeben werden.
- Pro Spiel darf nur **ein** `ProcessReceipt`-Callback gesetzt sein → zentral in einem Service.

## Code
```lua
--!strict
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")

local PlayerData = require(script.Parent.Parent.Data.PlayerData) -- eigenes Daten-Modul
local ProductHandlers = require(script.Parent.ProductHandlers) -- { [productId]: (Player, profile) -> () }

type ReceiptInfo = {
	PlayerId: number,
	ProductId: number,
	PurchaseId: string,
	CurrencySpent: number,
	PlaceIdWherePurchased: number,
}

local function processReceipt(receiptInfo: ReceiptInfo): Enum.ProductPurchaseDecision
	local player = Players:GetPlayerByUserId(receiptInfo.PlayerId)
	if not player then
		-- Spieler nicht (mehr) auf diesem Server → Roblox versucht es später erneut
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	local profile = PlayerData.getProfile(player)
	if not profile then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	-- Idempotenz: schon verarbeitet?
	if PlayerData.hasProcessedPurchase(profile, receiptInfo.PurchaseId) then
		return Enum.ProductPurchaseDecision.PurchaseGranted
	end

	local handler = ProductHandlers[receiptInfo.ProductId]
	if not handler then
		warn(`[Receipt] Unbekannte ProductId {receiptInfo.ProductId}`)
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	local ok, err = pcall(handler, player, profile)
	if not ok then
		warn(`[Receipt] Handler fehlgeschlagen: {err}`)
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	-- PurchaseId im Profil merken (Liste auf ~50 Einträge begrenzen)
	PlayerData.markPurchaseProcessed(profile, receiptInfo.PurchaseId)

	-- Speicherung sicherstellen:
	-- • Mit Session-Lock-Library: Profil ist gelockt und wird gespeichert (ggf. explizit speichern lassen).
	-- • Ohne Lock: hier synchron per UpdateAsync speichern und bei Fehler NotProcessedYet zurückgeben.
	if not PlayerData.saveNow(player) then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	return Enum.ProductPurchaseDecision.PurchaseGranted
end

MarketplaceService.ProcessReceipt = processReceipt
```

## Anpassen
- `PlayerData.getProfile / hasProcessedPurchase / markPurchaseProcessed / saveNow` an das eigene Daten-Modul anpassen (siehe [[Data-Model]]).
- Game Passes laufen **nicht** über `ProcessReceipt`: Besitz bei Join mit `MarketplaceService:UserOwnsGamePassAsync` (in `pcall`, Ergebnis cachen) prüfen und `PromptGamePassPurchaseFinished` für Käufe während der Session nutzen.

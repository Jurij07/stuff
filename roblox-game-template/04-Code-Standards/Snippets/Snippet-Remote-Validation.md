---
type: snippet
tags: [snippet, security, networking]
created: {{CREATED}}
---
# Snippet: Remote-Validierung

## Warum so?
Exploiter können jedes Remote mit beliebigen Werten spammen. Reihenfolge der Prüfungen: **Rate-Limit → Typ → Bereich → Zustand/Berechtigung → Ausführen.** Siehe [[Security]].

## Hilfsfunktionen (`src/shared/Util/Validate.luau`)
```lua
--!strict
local Validate = {}

function Validate.isFiniteNumber(value: unknown): boolean
	return typeof(value) == "number" and value == value and value ~= math.huge and value ~= -math.huge
end

function Validate.isIntegerInRange(value: unknown, min: number, max: number): boolean
	if not Validate.isFiniteNumber(value) then
		return false
	end
	local n = value :: number
	return n % 1 == 0 and n >= min and n <= max
end

function Validate.isShortString(value: unknown, maxLength: number): boolean
	return typeof(value) == "string" and #value > 0 and #value <= maxLength
end

return table.freeze(Validate)
```

## Rate-Limiter (`src/server/Util/RateLimiter.luau`)
```lua
--!strict
local Players = game:GetService("Players")

local RateLimiter = {}
RateLimiter.__index = RateLimiter

export type RateLimiter = typeof(setmetatable({} :: {
	interval: number,
	lastCall: { [Player]: number },
}, RateLimiter))

function RateLimiter.new(callsPerSecond: number): RateLimiter
	local self = setmetatable({
		interval = 1 / callsPerSecond,
		lastCall = {},
	}, RateLimiter)
	Players.PlayerRemoving:Connect(function(player)
		self.lastCall[player] = nil
	end)
	return self
end

function RateLimiter.allow(self: RateLimiter, player: Player): boolean
	local now = os.clock()
	local last = self.lastCall[player]
	if last and now - last < self.interval then
		return false
	end
	self.lastCall[player] = now
	return true
end

return RateLimiter
```

## Anwendung (Server)
```lua
local purchaseLimiter = RateLimiter.new(4) -- max. 4 Aufrufe pro Sekunde

Remotes.RequestPurchase.OnServerEvent:Connect(function(player: Player, itemId: unknown)
	if not purchaseLimiter:allow(player) then return end           -- Rate-Limit
	if not Validate.isShortString(itemId, 50) then return end        -- Typ + Länge
	local item = ShopConfig.Items[itemId :: string]
	if not item then return end                                      -- existiert?
	if not ShopService.canAfford(player, item) then return end       -- Zustand
	ShopService.purchase(player, item)                               -- Server rechnet
end)
```

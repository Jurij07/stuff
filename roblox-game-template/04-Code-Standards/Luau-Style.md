---
type: standard
tags: [standard, luau, style]
created: {{CREATED}}
updated: {{CREATED}}
---
# Luau-Style

> Formatierung erledigt StyLua, Lint erledigt Selene. Diese Notiz regelt, was die Tools nicht können.

## Grundsätze
- Jede Datei beginnt mit `--!strict`.
- Dateiendung `.luau`. Bootstrapper: `init.server.luau` / `init.client.luau`.
- Code-Bezeichner immer Englisch. Kommentare: eine Sprache festlegen und durchziehen.
- Keine Globals (`_G`, `shared`). Alles über `require`.
- Services immer über `game:GetService("…")`, nie `game.Players`.

## Benennung
| Was | Stil | Beispiel |
|---|---|---|
| Module, Services, Controller, Klassen | PascalCase | `CurrencyService`, `ShopController` |
| Funktionen, Variablen | camelCase | `getBalance`, `playerData` |
| Konstanten | UPPER_SNAKE_CASE | `MAX_INVENTORY_SLOTS` |
| Typen | PascalCase | `type PlayerProfile = { … }` |
| Booleans | `is/has/can/should…` | `isLoaded`, `canAfford` |
| Remotes | VerbNomen | `RequestPurchase`, `InventoryChanged` |
| Signals/Events | Partizip/Vergangenheit | `Changed`, `Died`, `Purchased` |

## Modul-Aufbau (Reihenfolge)
```lua
--!strict
-- CurrencyService – verwaltet Currencies. Doku: SYS-Currency

-- 1. Services
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- 2. Module
local Config = require(ReplicatedStorage.Shared.Config.Economy)

-- 3. Typen
type Balances = { [Player]: number }

-- 4. Konstanten
local MAX_COINS = Config.MaxCoins

-- 5. Privater Zustand
local balances: Balances = {}

-- 6. Private Funktionen
local function clampCoins(amount: number): number
	return math.clamp(amount, 0, MAX_COINS)
end

-- 7. Öffentliche API
local CurrencyService = {}

function CurrencyService.get(player: Player): number
	return balances[player] or 0
end

function CurrencyService.add(player: Player, amount: number)
	assert(amount >= 0, "amount must be >= 0")
	balances[player] = clampCoins(CurrencyService.get(player) + amount)
end

-- 8. Lebenszyklus
function CurrencyService.init() end

function CurrencyService.start()
	Players.PlayerRemoving:Connect(function(player)
		balances[player] = nil
	end)
end

return CurrencyService
```

## Typen
- Gemeinsame Typen in `src/shared/Types/` exportieren (`export type …`).
- `any` vermeiden. Remote-Payloads als `unknown` annehmen und mit `typeof` eingrenzen.
- Config-Tabellen mit `table.freeze` einfrieren.

## Fehlerbehandlung
- Alle yieldenden Web-Aufrufe in `pcall`: DataStore, MemoryStore, `MarketplaceService:*Async`, `HttpService`, `TeleportService`, `TextService:FilterStringAsync`.
- Bei transienten Fehlern: Retry mit exponentiellem Backoff (z. B. 1 s, 2 s, 4 s; max. 3–5 Versuche).
- `error()`/`assert()` für Programmierfehler, `warn()` für behebbare Fehler. **Nie** Fehler stumm verschlucken.

## Moderne APIs
| Statt | Nutze |
|---|---|
| `wait()`, `spawn()`, `delay()` | `task.wait()`, `task.spawn()`, `task.delay()`, `task.defer()` |
| `Instance.new("Part", parent)` | Eigenschaften setzen, **zuletzt** `Parent` |
| `:connect()`, `:disconnect()` | `:Connect()`, `:Disconnect()` |
| `while true do wait() … end` | Events, `RunService.Heartbeat` mit Bedacht, `task.delay` |
| String-Verkettung in Schleifen | `table.concat` bzw. String-Interpolation `` `{x}` `` |

## Cleanup
- Pro Spieler und pro dynamischem Objekt ein Cleanup-Objekt (Trove/Janitor) – bei `PlayerRemoving`/`Destroying` aufräumen.
- Verbindungen auf `Players.PlayerAdded` **und** existierende Spieler: [[Snippet-Player-Lifecycle]].

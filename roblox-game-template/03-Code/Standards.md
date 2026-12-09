---
type: code
tags: [code]
---
# Code-Standards

## Stil
- Jede Datei `--!strict`, Endung `.luau`, Bezeichner auf Englisch
- `PascalCase` Module/Typen · `camelCase` Funktionen/Variablen · `UPPER_SNAKE` Konstanten
- Reihenfolge im Modul: Services → requires → Typen → Konstanten → Zustand → Funktionen → `return`

## Moderne APIs
| Statt | Nutze |
|---|---|
| `wait()`, `spawn()`, `delay()` | `task.wait()`, `task.spawn()`, `task.delay()` |
| `Instance.new("Part", parent)` | erst Eigenschaften, zuletzt `Parent` |
| `while true do wait() end` | Events, `Heartbeat` |

## Fehler
- Web-Aufrufe (DataStore, Marketplace, HTTP, Teleport) immer in `pcall` + Retry mit Backoff
- Fehler nie stumm verschlucken – mindestens `warn()`

## Performance
- Effekte, Tweens, Animationen nur auf dem Client
- Viele gleiche Objekte: ein Manager über `CollectionService`-Tags
- Remotes bündeln, Deltas statt ganzer Zustände
- Ziel-Gerät ist ein günstiges Handy – mit MicroProfiler / F9-Konsole messen

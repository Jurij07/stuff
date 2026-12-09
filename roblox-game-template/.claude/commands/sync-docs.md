---
description: Code in src/ mit der Doku abgleichen
---
Vergleiche Code und Doku, Code ist die Wahrheit:

| Code | Doku |
|---|---|
| `src/shared/Net/` + alle `OnServerEvent` | `02-Tech/Networking.md` |
| `src/server/Data/` | `02-Tech/Data-Model.md` (inkl. `schema_version`) |
| `src/server/Services/`, `src/client/Controllers/` | `02-Tech/SYS-*.md` + Liste in `Architecture.md` |
| `src/shared/Config/Assets.luau` | `04-Assets/Asset-Registry.md` |
| `src/shared/Config/Products.luau` | `01-Design/Economy.md` |

1. Liste alle Abweichungen auf.
2. Aktualisiere nur die **Doku**. Code nicht ändern – wirkt er falsch (z. B. Remote ohne Validierung), als Befund melden.

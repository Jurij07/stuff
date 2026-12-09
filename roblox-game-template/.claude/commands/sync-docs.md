---
description: Code in src/ mit der Obsidian-Doku abgleichen (Remotes, Datenmodell, Systeme, Assets, Produkte)
argument-hint: "[optional: Bereich, z. B. remotes | data | systems | assets | products]"
---
Gleiche den Code mit der Dokumentation ab. Bereich (leer = alles): $ARGUMENTS

Prüfe jeweils Code ↔ Doku und sammle Abweichungen:

| Bereich | Code | Doku |
|---|---|---|
| remotes | `src/shared/Net/` (+ alle `OnServerEvent`/`OnServerInvoke`) | `02-Architecture/Networking.md` |
| data | `src/server/Data/` (Schema, Migrationen) | `02-Architecture/Data-Model.md` (inkl. `schema_version`) |
| systems | `src/server/Services/`, `src/client/Controllers/` | `03-Systems/SYS-*.md` + `MOC-Systems.md` |
| assets | `src/shared/Config/Assets.luau` | `05-Assets/Asset-Registry.md` |
| products | `src/shared/Config/Products.luau` | `01-Game-Design/Monetization.md` |
| glossary | Bezeichner im Code | `00-Home/Glossary.md` |

Vorgehen:
1. Liste alle Abweichungen als Tabelle (Bereich · fehlt in Doku · fehlt im Code · widersprüchlich).
2. Aktualisiere die **Doku** so, dass sie den Code widerspiegelt (Code ist die Wahrheit), setze `updated:` auf heute.
3. **Ändere keinen Code.** Wenn der Code falsch wirkt (z. B. Remote ohne Validierung, Feld ohne Migration), melde es als Befund und schlage eine Bug-Notiz vor.
4. Fasse am Ende zusammen, was geändert wurde.

# CLAUDE.md – 02-Architecture

**Zweck:** WIE das Spiel technisch aufgebaut ist – systemübergreifend. Einzelne Systeme stehen in `03-Systems`.

## Dateien
- `Architecture-Overview.md` – Schichten, Startreihenfolge, Kommunikationsregeln.
- `Architecture.canvas` – visuelles Diagramm (Obsidian Canvas).
- `Project-Structure.md` – Ordnerbaum `src/` + Rojo-Mapping.
- `Networking.md` – **Remote-Registry**: jedes Remote steht hier.
- `Data-Model.md` – **DataStore-Schema**, Schema-Version, Migrationen.
- `Decisions/` – ADRs (`ADR-0001-Titel.md`, Vorlage `TPL-ADR`), Index in `MOC-Decisions.md`.

## Pflicht-Updates (gleicher Arbeitsschritt wie die Code-Änderung)
| Wenn im Code … | dann hier … |
|---|---|
| ein Remote hinzukommt / sich ändert / entfernt wird | Zeile in `Networking.md` anpassen |
| ein gespeichertes Feld hinzukommt / sich ändert | `Data-Model.md` + Schema-Version + Migration |
| ein neues Framework / Library / Muster eingeführt wird | neue ADR **vor** der Umsetzung |
| ein neuer Top-Level-Ordner in `src/` entsteht | `Project-Structure.md` |

## Regeln
- ADRs sind unveränderlich, sobald `accepted`. Änderungen = neue ADR, alte auf `superseded` setzen.
- Remote-Namen: `VerbNomen` (z. B. `RequestPurchase`, `InventoryChanged`). Richtung immer angeben.
- Keine Architektur-Diagramme als Bild – Mermaid oder Canvas, damit Claude sie lesen und ändern kann.

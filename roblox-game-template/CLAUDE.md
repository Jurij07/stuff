# CLAUDE.md – {{GAME_NAME}}

> Roblox-Spiel. Dieser Ordner ist Obsidian-Vault (Doku) **und** Rojo-Projekt (Code in `src/`).

## Projekt
- **Pitch:** TODO (1 Satz)
- **Genre / Plattformen:** TODO
- **Status / Version:** Prototyp · 0.0.1

@00-Home/Current-Focus.md
@00-Home/Glossary.md

## Stack & Befehle
Luau (`--!strict`) · Rojo · Wally · Rokit · Selene · StyLua · luau-lsp
```bash
rojo serve                      # Live-Sync mit Studio
rojo build -o build/game.rbxl   # Place bauen
selene src && stylua src        # Lint + Format
```
Code: `src/server` → ServerScriptService · `src/client` → StarterPlayerScripts · `src/shared` → ReplicatedStorage

## Goldene Regeln
1. Server ist autoritativ – Client sendet nur Absichten, nie Ergebnisse.
2. Jedes Remote prüft Rate-Limit, Typ, Wertebereich, Berechtigung → [[Security]]
3. Spielerdaten nur über das Daten-Modul (Session-Lock, Schema-Version) → [[Data-Model]]
4. Käufe: `ProcessReceipt` idempotent, `PurchaseGranted` erst nach dem Speichern → [[Snippets]]
5. Nutzertext, den andere sehen, immer über `TextService` filtern.
6. `task.*` statt `wait/spawn/delay`; Services über `game:GetService()`.
7. Zahlen, Produkt- und Asset-IDs nur in `src/shared/Config/` – keine Magic Numbers.

## Vault – wo steht was?
| Ordner | Inhalt | Regel für Claude |
|---|---|---|
| `00-Home` | Startseite, Fokus, Glossar | Fokus am Session-Ende aktualisieren, neue Begriffe ins Glossar |
| `01-Design` | GDD, Economy, Features, `FEAT-*.md` | GDD nur mit Zustimmung ändern; Features brauchen Akzeptanzkriterien |
| `02-Tech` | Architektur, Remotes, Datenmodell, `SYS-*.md` | Neues Remote / Datenfeld → im selben Schritt hier eintragen |
| `03-Code` | Standards, Security, Snippets | gilt verbindlich für jeden Code |
| `04-Assets` | Asset-IDs, UI-Richtlinien | neue Asset-ID → [[Asset-Registry]] |
| `05-Tasks` | Roadmap, Backlog, Bugs | Erledigtes abhaken, Bugs mit Ursache + Fix |
| `06-Devlog` | ein Log pro Tag (`YYYY-MM-DD.md`) | nur anhängen, nie umschreiben |
| `07-Release` | Testing, Release-Checkliste, Changelog | Changelog in Spielersprache |
| `99-Templates` | Vorlagen | neue Notizen immer daraus anlegen |

## Workflow
1. Feature lesen oder anlegen (`/feature`) → betroffene `SYS-*`, [[Networking]], [[Data-Model]] lesen
2. Plan vorschlagen → umsetzen → `selene` + `stylua`
3. Studio-Testschritte nennen (Claude kann Studio nicht bedienen)
4. Doku nachziehen (`/sync-docs`) → Session abschließen (`/devlog`)

## Konventionen
- Wikilinks `[[Name]]`, Frontmatter mit `type`, `status`, `tags`
- Status: `idea` → `planned` → `in-progress` → `done` / `cut`
- Dateinamen ohne Umlaute und Leerzeichen; Präfixe `FEAT-` (Feature), `SYS-` (System)
- Code ist die Wahrheit für Zahlen/IDs – die Doku erklärt das *Warum*

## Nicht tun
- `.obsidian/`, `Packages/`, `build/`, `*.rbxl` nicht anfassen
- Gespeicherte Datenfelder nie ohne Migration ändern
- Keine neuen Packages/Frameworks ohne Rückfrage
- Keine Secrets oder echten Spielerdaten in Code oder Doku

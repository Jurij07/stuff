# CLAUDE.md – {{GAME_NAME}}

> Roblox-Spiel. Dieser Ordner ist **gleichzeitig** Obsidian-Vault (Doku) und Rojo-Projekt (Code in `src/`).
> Diese Datei ist Claudes Gedächtnis: kurz halten, Details stehen in den verlinkten Notizen.
> Jeder Unterordner hat eine eigene `CLAUDE.md` mit Ordner-Regeln (wird geladen, sobald dort gearbeitet wird).

## Projekt auf einen Blick
- **Spiel:** {{GAME_NAME}}
- **Pitch (1 Satz):** TODO
- **Genre:** TODO
- **Plattformen (Priorität):** TODO – z. B. Mobile > PC > Konsole
- **Status:** Prototyp | Alpha | Beta | Live
- **Version:** 0.0.1

Aktueller Fokus und Glossar (werden automatisch mitgeladen):
@00-Home/Current-Focus.md
@00-Home/Glossary.md

## Tech-Stack
| Tool | Zweck |
|---|---|
| Luau (`--!strict`) | Sprache |
| Rojo | Sync Dateisystem ↔ Roblox Studio |
| Wally | Packages (`wally.toml`) |
| Rokit | Toolchain-Versionen (`rokit.toml`) |
| Selene | Linter (`selene.toml`) |
| StyLua | Formatter (`stylua.toml`) |
| luau-lsp | Typen & Autocomplete (braucht `sourcemap.json`) |
| optional: Jest-Lua / TestEZ, Lune | Tests, Build-Skripte |

Framework-/Library-Entscheidungen (Networking, Daten, UI) stehen als ADR in `02-Architecture/Decisions/`.

## Befehle
```bash
rokit install                       # Toolchain installieren
wally install                       # Packages installieren
rojo serve                          # Live-Sync mit Studio (Rojo-Plugin verbinden)
rojo build -o build/game.rbxl       # Place-Datei bauen
rojo sourcemap -o sourcemap.json    # für luau-lsp
selene src                          # Lint
stylua src                          # Formatieren (CI: stylua --check src)
```

## Code-Struktur (Kurzfassung)
```
src/server  → ServerScriptService.Server            (Services – nur Server)
src/client  → StarterPlayerScripts.Client           (Controllers, UI)
src/shared  → ReplicatedStorage.Shared              (Config, Types, Util, Net)
```
Details & `default.project.json`: [[Project-Structure]]

## Goldene Regeln (nie brechen)
1. **Server ist autoritativ.** Der Client sendet nur Absichten („will Item X kaufen"), nie Ergebnisse („habe jetzt 500 Coins").
2. **Jedes Remote validiert** Typ, Wertebereich, Berechtigung und Rate-Limit → [[Security]]
3. **Daten nur über das Daten-Modul** (Session-Lock, `UpdateAsync`, Schema-Version). Nie direkt `DataStoreService` aus Gameplay-Code → [[Data-Model]]
4. **Käufe:** `ProcessReceipt` idempotent (PurchaseId merken), `PurchaseGranted` erst nach erfolgreicher Vergabe + Speicherung → [[Snippet-ProcessReceipt]]
5. **Nutzertext**, den andere Spieler sehen, immer über `TextService` filtern.
6. **Moderne APIs:** `task.wait/spawn/defer/delay` statt `wait/spawn/delay`; `game:GetService()`; keine deprecated APIs.
7. **Aufräumen:** Jede Connection/Instanz hat einen Besitzer, der sie freigibt (Trove/Janitor o. ä.).
8. **Keine Magic Numbers:** Balancing-Werte, Produkt-IDs, Asset-IDs nur in `src/shared/Config/`.
9. **Keine Secrets im Code** oder in `ReplicatedStorage` – API-Keys über den Secrets Store (`HttpService:GetSecret`).

## Vault-Navigation – wo steht was?
| Ordner | Inhalt | Lesen, wenn … |
|---|---|---|
| `00-Home` | Dashboard, aktueller Fokus, Glossar | immer (Fokus + Glossar werden importiert) |
| `01-Game-Design` | GDD, Core Loop, Progression, Monetarisierung, Features | ein Feature gebaut oder geändert wird |
| `02-Architecture` | Architektur, Remote-Registry, Datenmodell, ADRs | Systeme, Netzwerk oder Daten angefasst werden |
| `03-Systems` | eine Notiz pro Code-System | ein System geändert wird |
| `04-Code-Standards` | Stil, Security, Performance, Snippets | Code geschrieben wird |
| `05-Assets` | Asset-Registry, UI-Richtlinien | UI oder Assets eingebaut werden |
| `06-Tasks` | Roadmap, Backlog, Bugs | Arbeit geplant oder ein Bug gefixt wird |
| `07-Devlog` | ein Log pro Tag | am Ende jeder Session |
| `08-Testing` | Testplan, Playtests | getestet wird |
| `09-LiveOps` | Release-Checkliste, Changelog, Analytics, Releases | veröffentlicht wird |
| `10-Research` | Recherche, Roblox-API-Notizen | Wissen gesammelt wird |
| `99-Templates` | Vorlagen für neue Notizen | eine neue Notiz angelegt wird |

## Benennung neuer Notizen
| Typ | Ordner | Dateiname | Vorlage |
|---|---|---|---|
| Feature | `01-Game-Design/Features` | `FEAT-Name.md` | `TPL-Feature` |
| Entscheidung | `02-Architecture/Decisions` | `ADR-0001-Titel.md` | `TPL-ADR` |
| System | `03-Systems` | `SYS-Name.md` | `TPL-System` |
| Bug | `06-Tasks/Bugs` | `BUG-0001-Titel.md` | `TPL-Bug` |
| Devlog | `07-Devlog` | `YYYY-MM-DD.md` | `TPL-Devlog` |
| Playtest | `08-Testing/Playtests` | `PT-YYYY-MM-DD.md` | `TPL-Playtest` |
| Release | `09-LiveOps/Releases` | `REL-v0.1.0.md` | `TPL-Release` |
| Recherche | `10-Research` | `RES-Thema.md` | `TPL-Research` |

## Workflow für ein Feature
1. Feature-Notiz lesen oder anlegen (`/feature <Name>`).
2. Betroffene `SYS-*`-Notizen, [[Networking]] und [[Data-Model]] lesen.
3. Plan vorschlagen. Bei Architektur-Entscheidungen zuerst eine ADR anlegen.
4. Implementieren → `selene src` + `stylua src` → Tests.
5. Studio-Testschritte nennen (Claude kann Studio nicht bedienen): Play Solo, *Server + 2 Clients*, Rejoin, Mobile-Emulator.
6. Doku synchron halten (`/sync-docs`): System-Notiz, Remote-Registry, Datenmodell, Feature-Status.
7. Session abschließen (`/devlog`): Devlog-Eintrag + [[Current-Focus]] aktualisieren.

## Doku-Konventionen (Obsidian)
- Links als Wikilinks `[[Notizname]]`; Notiznamen sind vault-weit eindeutig (Ausnahme: `CLAUDE.md` – nie verlinken).
- Jede Notiz hat YAML-Frontmatter (`type`, `status`, `tags`, `created`, `updated`) – siehe Vorlagen.
- Legt Claude eine Notiz aus einer Vorlage an, ersetzt Claude `{{title}}` und `{{date}}` selbst.
- Neue Notiz immer in der passenden `MOC-*.md` (Map of Content) verlinken.
- Status-Werte: `idea` → `planned` → `in-progress` → `done` (oder `cut`).
- Dateinamen ohne Umlaute, Leer- und Sonderzeichen; Bindestriche statt Leerzeichen.
- Verlinken statt kopieren. Code ist die Wahrheit für Zahlen/IDs – die Doku erklärt das *Warum*.
- Bilder/Anhänge landen in `05-Assets/Attachments/`.

## Was Claude NICHT tun soll
- `.obsidian/` nicht verändern (außer auf ausdrückliche Bitte).
- `Packages/`, `build/`, `*.rbxl(x)`, `sourcemap.json` nicht bearbeiten oder committen.
- Gespeicherte Datenfelder nicht umbenennen/löschen ohne Migration + Erhöhung der Schema-Version.
- Keine neuen Wally-Packages oder Frameworks ohne Rückfrage (→ ADR).
- Keine echten Spielernamen, UserIds, Gruppen-Secrets oder API-Keys in Doku oder Code.
- Keine Inhalte (Namen, Figuren, Assets, Level) anderer Spiele nachbauen – Mechaniken als Inspiration ja, Kopien nein.

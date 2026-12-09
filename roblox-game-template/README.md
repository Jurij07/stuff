# Roblox-Game-Template – Obsidian-Vault mit CLAUDE.md-Struktur

Allgemeine Vorlage für **jedes neue Roblox-Spiel**: ein Ordner, der gleichzeitig
- **Obsidian-Vault** (Game Design, Architektur, Planung, Devlog) und
- **Rojo-Projekt** (Luau-Code in `src/`) ist –
mit einer **CLAUDE.md-Hierarchie**, damit Claude Code das Projekt versteht und die Doku selbst aktuell hält.

## Neues Spiel anlegen
```bash
./new-game.sh "Mein Spiel" ../MeinSpiel
```
Kopiert das Template, ersetzt `{{GAME_NAME}}` / `{{CREATED}}`, legt eine Projekt-README an und macht `git init`.
(Alternativ: Ordner manuell kopieren und die Platzhalter per Suchen & Ersetzen füllen.)

## Struktur
```
MeinSpiel/
├── CLAUDE.md                     ← Hauptgedächtnis: Stack, Befehle, goldene Regeln, Vault-Karte
├── .claude/commands/             ← Slash-Commands für Claude Code
│   ├── devlog.md                 ← /devlog     Session abschließen
│   ├── feature.md                ← /feature    neues Feature anlegen
│   └── sync-docs.md              ← /sync-docs  Code ↔ Doku abgleichen
├── .obsidian/                    ← Vault-Config (Vorlagen, Tägliche Notizen, Ausschlüsse)
│
├── 00-Home/                      ← Home (Dashboard), Current-Focus*, Glossary*   (* auto-importiert)
├── 01-Game-Design/   CLAUDE.md   ← GDD, Core-Loop, Progression, Monetization, Features/
├── 02-Architecture/  CLAUDE.md   ← Overview, Canvas, Project-Structure, Networking, Data-Model, Decisions/
├── 03-Systems/       CLAUDE.md   ← SYS-*.md – eine Notiz pro Code-System
├── 04-Code-Standards/CLAUDE.md   ← Luau-Style, Security, Performance, Snippets/
├── 05-Assets/        CLAUDE.md   ← Asset-Registry, UI-Guidelines, Attachments/
├── 06-Tasks/         CLAUDE.md   ← Roadmap, Backlog, Bugs/
├── 07-Devlog/        CLAUDE.md   ← YYYY-MM-DD.md (Tägliche Notizen)
├── 08-Testing/       CLAUDE.md   ← Test-Plan, Playtests/
├── 09-LiveOps/       CLAUDE.md   ← Release-Checklist, Changelog, Analytics, Releases/
├── 10-Research/      CLAUDE.md   ← RES-*.md
├── 99-Templates/                 ← TPL-Feature, -System, -Bug, -ADR, -Devlog, -Playtest, -Release, -Research
│
└── src/ …                        ← dein Rojo-Code (kommt dazu, siehe 02-Architecture/Project-Structure.md)
```

## Wie Claude Code die Dateien nutzt
| Datei | Wann geladen |
|---|---|
| `CLAUDE.md` (Root) | bei jedem Start |
| `00-Home/Current-Focus.md`, `Glossary.md` | bei jedem Start (per `@`-Import in der Root-CLAUDE.md) |
| `<Ordner>/CLAUDE.md` | sobald Claude in diesem Ordner liest/schreibt |
| Alle anderen Notizen | bei Bedarf – die Root-CLAUDE.md sagt, wann welche Notiz zu lesen ist |

So bleibt der Start-Kontext klein, und Ordner-Regeln (z. B. „jedes Remote in Networking.md eintragen") greifen genau dort, wo sie gebraucht werden.

## Obsidian einrichten
1. Ordner in Obsidian als Vault öffnen („Ordner als Vault öffnen").
2. Kern-Plugins *Vorlagen* und *Tägliche Notizen* sind vorkonfiguriert (`99-Templates`, `07-Devlog`).
3. Empfohlene Community-Plugins (optional):
   - **Dataview** – Live-Tabellen auf der Home-Seite (offene Features, Bugs, Systeme)
   - **Tasks** – Aufgaben über den ganzen Vault filtern
   - **Git** – Vault automatisch committen
4. `src/`, `Packages/`, `build/` sind aus der Obsidian-Suche ausgeschlossen.

## Konventionen in Kürze
- Präfixe: `FEAT-` Feature · `SYS-` System · `ADR-0001-` Entscheidung · `BUG-0001-` Bug · `PT-` Playtest · `REL-` Release · `RES-` Recherche · `MOC-` Index
- Jede Notiz hat Frontmatter (`type`, `status`, `tags`, …) → filterbar mit Dataview/Bases.
- Code ist die Wahrheit für Zahlen und IDs (`src/shared/Config/`), die Doku erklärt das *Warum*.

## Typischer Ablauf mit Claude
1. `/feature Daily-Rewards` → Feature-Notiz + Rückfragen
2. „Implementiere FEAT-Daily-Rewards" → Claude liest Feature, Systeme, Networking, Datenmodell, Standards
3. `/sync-docs` → Remote-Registry, Datenmodell, System-Notizen aktualisiert
4. `/devlog` → Tageslog + Current-Focus für die nächste Session

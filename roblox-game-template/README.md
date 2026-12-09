# Roblox-Game-Template (Obsidian + CLAUDE.md)

Vorlage für neue Roblox-Spiele: Obsidian-Vault (Doku) und Rojo-Projekt (Code in `src/`) in einem Ordner.

## Neues Spiel
```bash
./new-game.sh "Mein Spiel" ../MeinSpiel
```
Danach den neuen Ordner in Obsidian mit **„Ordner als Vault öffnen“** öffnen.

## Struktur
```
CLAUDE.md        Regeln + Wegweiser für Claude
00-Home/         Home · Current-Focus · Glossary
01-Design/       GDD · Economy · Features   (+ FEAT-*.md)
02-Tech/         Architecture · Networking · Data-Model   (+ SYS-*.md)
03-Code/         Standards · Security · Snippets
04-Assets/       Asset-Registry · UI
05-Tasks/        Roadmap · Backlog · Bugs
06-Devlog/       YYYY-MM-DD.md (Tägliche Notizen)
07-Release/      Testing · Release-Checklist · Changelog
99-Templates/    TPL-Feature · TPL-System · TPL-Devlog
```

## Claude Code
`claude` im Spiel-Ordner starten. Befehle: `/feature`, `/sync-docs`, `/devlog`.

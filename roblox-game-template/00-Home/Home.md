---
type: home
tags: [home, moc]
created: {{CREATED}}
---
# 🎮 {{GAME_NAME}}

> Startseite des Vaults. Von hier aus ist alles max. 2 Klicks entfernt.

## Jetzt
- [[Current-Focus]] – woran gerade gearbeitet wird
- [[Roadmap]] · [[Backlog]] · [[MOC-Bugs]]

## Design
- [[GDD]] – Vision, Pillars, Zielgruppe
- [[Core-Loop]] · [[Progression]] · [[Monetization]]
- [[MOC-Features]]

## Technik
- [[Architecture-Overview]] · [[Project-Structure]]
- [[Networking]] (Remote-Registry) · [[Data-Model]] (DataStore-Schema)
- [[MOC-Systems]] · [[MOC-Decisions]]
- Standards: [[Luau-Style]] · [[Security]] · [[Performance]]

## Inhalte
- [[Asset-Registry]] · [[UI-Guidelines]]

## Qualität & Release
- [[Test-Plan]] · [[MOC-Playtests]]
- [[Release-Checklist]] · [[Changelog]] · [[Analytics]]

## Wissen
- [[Glossary]] · [[MOC-Research]]

---

## Live-Übersichten (optional, benötigt Community-Plugin *Dataview*)
> Ohne Dataview werden die Blöcke unten nur als Code angezeigt – dann einfach die MOC-Links oben nutzen.

### Offene Features
```dataview
TABLE status, priority, milestone
FROM "01-Game-Design/Features"
WHERE type = "feature" AND status != "done" AND status != "cut"
SORT priority ASC
```

### Offene Bugs
```dataview
TABLE severity, status, system
FROM "06-Tasks/Bugs"
WHERE type = "bug" AND (status = "open" OR status = "in-progress")
SORT severity ASC
```

### Systeme
```dataview
TABLE status, owner
FROM "03-Systems"
WHERE type = "system"
SORT file.name ASC
```

### Letzte Devlogs
```dataview
LIST
FROM "07-Devlog"
WHERE type = "devlog"
SORT file.name DESC
LIMIT 7
```

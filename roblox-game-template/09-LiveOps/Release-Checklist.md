---
type: checklist
tags: [liveops, release]
created: {{CREATED}}
updated: {{CREATED}}
---
# Release-Checkliste

> Für jedes Release kopieren bzw. in der `REL-…`-Notiz abhaken.

## Vorbereitung
- [ ] Version erhöht (`Config/Version.luau`, [[Changelog]], `CLAUDE.md`)
- [ ] `selene src` und `stylua --check src` ohne Fehler, Tests grün
- [ ] Schema-Version + Migration geprüft → [[Data-Model]]
- [ ] Neue Remotes geprüft → [[Networking]] / [[Security]]
- [ ] Manuelle Checkliste aus [[Test-Plan]] durchlaufen
- [ ] Changelog in Spielersprache geschrieben

## Test-Place
- [ ] Zuerst auf separaten **Test-Place** publishen (nicht Live!)
- [ ] Team Test mit mind. 2 Personen
- [ ] Käufe auf dem Test-Place geprüft

## Live-Publish
- [ ] Place in Studio publishen
- [ ] Bei Daten-/Breaking-Änderungen: Server auf neue Version migrieren (Creator Hub)
- [ ] Spiel-Einstellungen geprüft: Geräte, Genre, Beschreibung, Server-Größe, Private Server
- [ ] Fragebogen zu Inhaltsreife / Compliance aktuell (bei neuen Inhalten)
- [ ] Icon & Thumbnails aktuell → [[Asset-Registry]]

## Nach dem Release
- [ ] 15 min selbst live spielen
- [ ] Fehlerberichte / Konsole beobachten (erste Stunde)
- [ ] Analytics nach 24 h und 7 Tagen prüfen → [[Analytics]]
- [ ] Changelog an Community gepostet
- [ ] Devlog-Eintrag

## Rollback-Plan
- Vorherige Place-Version über den Versionsverlauf wiederherstellen und Server migrieren.
- **Achtung:** Wurde das Datenschema migriert, muss die alte Version mit neuen Profilen umgehen können (Abwärtskompatibilität vorher prüfen!).

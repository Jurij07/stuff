---
type: release
tags: [release]
---
# Release-Checkliste

- [ ] Version erhöht (`Config/Version.luau`, [[Changelog]])
- [ ] `selene src` + `stylua --check src` sauber
- [ ] Datenmigration geprüft → [[Data-Model]]
- [ ] [[Testing]] durchlaufen
- [ ] Erst auf **Test-Place** publishen, dann Live
- [ ] Spiel-Einstellungen, Icon, Thumbnails, Inhaltsreife-Fragebogen aktuell
- [ ] Nach Release: 1 h Konsole/Fehler beobachten, nach 24 h Analytics prüfen

**Rollback:** alte Place-Version wiederherstellen + Server migrieren (vorher prüfen, ob sie mit neuen Daten klarkommt).

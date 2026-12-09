# CLAUDE.md – 07-Devlog

**Zweck:** Tagebuch der Entwicklung. Eine Datei pro Tag: `YYYY-MM-DD.md` (Vorlage `TPL-Devlog`, auch Obsidian-„Tägliche Notiz").

## Regeln
- Am Ende jeder Claude-Session (oder per `/devlog`) einen Abschnitt anhängen:
  `## Session – Claude (HH:MM)` mit **Erledigt**, **Entscheidungen**, **Geänderte Dateien** (kurz), **Offen**.
- Existiert die Tagesdatei noch nicht: aus `99-Templates/TPL-Devlog.md` anlegen, `{{date}}`/`{{title}}` ersetzen.
- Vergangene Einträge **nie** umschreiben – nur anhängen. Korrekturen als neuer Eintrag.
- Entscheidungen mit Links: `[[ADR-…]]`, `[[FEAT-…]]`, `[[BUG-…]]`.
- Danach `00-Home/Current-Focus.md` aktualisieren (In Arbeit / Als Nächstes / Zuletzt erledigt).
- Kurz und stichpunktartig. Der Devlog ist für den Menschen in 3 Monaten, nicht für einen Roman.

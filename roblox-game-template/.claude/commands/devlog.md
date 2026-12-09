---
description: Session abschließen – Devlog-Eintrag schreiben und Current-Focus aktualisieren
argument-hint: "[optionale Notiz]"
---
Schließe die aktuelle Arbeits-Session in der Doku ab.

1. Bestimme das heutige Datum (`date +%Y-%m-%d`).
2. Öffne `07-Devlog/<Datum>.md`. Existiert sie nicht, lege sie aus `99-Templates/TPL-Devlog.md` an und ersetze `{{date}}`/`{{title}}`.
3. Hänge einen Abschnitt `## Session – Claude (<HH:MM>)` an mit:
   - **Erledigt** – was in dieser Session umgesetzt wurde
   - **Entscheidungen** – mit Links auf `[[ADR-…]]`, `[[FEAT-…]]`, `[[BUG-…]]`
   - **Geänderte Dateien** – kurz, gruppiert (Grundlage: `git status` / `git diff --stat`)
   - **Offen** – was als Nächstes ansteht oder unklar ist
4. Aktualisiere `00-Home/Current-Focus.md` (In Arbeit / Als Nächstes / Blocker / Zuletzt erledigt) und halte sie unter 30 Zeilen.
5. Hake erledigte Aufgaben in `06-Tasks/Backlog.md` ab (`- [x] … ✅ <Datum>`).

Bestehende Devlog-Einträge nicht umschreiben – nur anhängen.

Zusätzliche Notiz vom Nutzer: $ARGUMENTS

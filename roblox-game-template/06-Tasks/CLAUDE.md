# CLAUDE.md – 06-Tasks

**Zweck:** Planung – was als Nächstes passiert und was kaputt ist.

## Dateien
- `Roadmap.md` – Meilensteine (M0 Prototyp → Launch → LiveOps) mit Exit-Kriterien.
- `Backlog.md` – priorisierte Aufgaben als Obsidian-Tasks (`- [ ]`).
- `Bugs/` – ein Bug pro Notiz (`BUG-0001-Titel.md`, Vorlage `TPL-Bug`), Index in `MOC-Bugs.md`.

## Regeln
- Aufgaben-Format: `- [ ] Beschreibung [[FEAT-…]] #P1` – Priorität als Tag `#P0` (kritisch) … `#P3` (irgendwann).
- Erledigte Aufgabe: abhaken `- [x]` und Datum anhängen (`✅ YYYY-MM-DD`). Einmal pro Meilenstein aufräumen.
- Bugs fortlaufend nummerieren (höchste vorhandene Nummer + 1).
- Beim Bugfix: Ursache und Fix in der Bug-Notiz dokumentieren, `status: fixed`, `fixed_in` setzen, möglichst Regressionstest nennen.
- S0/S1-Bugs (Crash, Datenverlust, Exploit, Kauf kaputt) sofort in [[Current-Focus]] unter „Blocker" eintragen.
- Roadmap-Meilensteine nur mit Zustimmung des Nutzers verschieben.

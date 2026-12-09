# CLAUDE.md – 04-Code-Standards

**Zweck:** Verbindliche Regeln für jeden Luau-Code in `src/`. Beim Schreiben von Code gelten diese Notizen.

## Dateien
- `Luau-Style.md` – Benennung, Modul-Aufbau, Typen, Fehlerbehandlung.
- `Security.md` – Exploit-Schutz, Checkliste für jedes Remote.
- `Performance.md` – Server-/Client-Performance, Mobile-Budget.
- `Snippets/` – geprüfte Code-Muster (`Snippet-Name.md`). Bevorzugt diese Muster wiederverwenden.

## Regeln
- Bei Konflikt zwischen bestehendem Code und diesen Standards: Standards gelten für neuen Code; bestehenden Code nur im Rahmen der aktuellen Aufgabe anpassen und Abweichung melden.
- Neue Muster, die sich bewährt haben, als Snippet festhalten (mit Erklärung *warum*).
- Standards nur ändern, wenn der Nutzer zustimmt – sie gelten für das ganze Projekt.
- Roblox-APIs ändern sich: bei Unsicherheit die offizielle Doku (create.roblox.com/docs) prüfen statt raten.

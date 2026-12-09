# CLAUDE.md – 01-Game-Design

**Zweck:** WAS gebaut wird und WARUM – aus Spielersicht. Kein Code, keine Implementierungsdetails (die gehören in `03-Systems`).

## Dateien
- `GDD.md` – Vision, Zielgruppe, Pillars, Scope. **Nur mit Zustimmung des Nutzers ändern.**
- `Core-Loop.md` – zentraler Spielablauf auf allen Zeitskalen.
- `Progression.md` – Fortschritt, Unlocks, Economy (Quellen & Senken).
- `Monetization.md` – Game Passes, Developer Products, Premium Payouts, Preise.
- `Features/` – eine Notiz pro Feature (`FEAT-Name.md`, Vorlage `TPL-Feature`), verlinkt in `MOC-Features.md`.

## Regeln
- Feature-Notizen enthalten immer **Akzeptanzkriterien** – sie sind die Definition of Done beim Implementieren.
- Beim Implementieren: Frontmatter `status` aktualisieren und `systems:` mit den `[[SYS-…]]`-Notizen füllen.
- Neue Ideen gegen die **Design-Pillars** im GDD prüfen. Widerspricht etwas einem Pillar → darauf hinweisen, nicht stillschweigend umsetzen.
- Zahlen (Preise, Drop-Raten, XP-Kurven) stehen hier nur als Absicht + Begründung. Die echten Werte liegen in `src/shared/Config/`. Bei Abweichung: Code ist die Wahrheit → Doku nachziehen und Abweichung melden.
- Monetarisierung: Paid Random Items (Lootboxen) nur mit angezeigten Wahrscheinlichkeiten und `PolicyService`-Prüfung. Kein Pay-to-Win ohne dokumentierte Entscheidung.
- Neue Begriffe sofort ins [[Glossary]] übernehmen.

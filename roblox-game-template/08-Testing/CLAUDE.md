# CLAUDE.md – 08-Testing

**Zweck:** Wie getestet wird (automatisch + manuell) und was Playtests ergeben haben.

## Dateien
- `Test-Plan.md` – Teststrategie und manuelle Checklisten.
- `Playtests/` – eine Notiz pro Playtest (`PT-YYYY-MM-DD.md`, Vorlage `TPL-Playtest`), Index in `MOC-Playtests.md`.

## Regeln
- Reine Logik (Berechnungen, Validierung, Migrationen) in `src/shared` bzw. testbaren Modulen halten → automatisierte Tests.
- Claude kann Roblox Studio nicht selbst bedienen: nach jeder Gameplay-Änderung **konkrete manuelle Testschritte** nennen (Modus, Spieleranzahl, Gerät, erwartetes Ergebnis).
- Datenmigrationen immer mit alten Beispiel-Profilen testen.
- Erkenntnisse aus Playtests als Aufgaben ins [[Backlog]] übertragen (mit Link zurück zur PT-Notiz).
- Gefundene Fehler → Bug-Notiz in `06-Tasks/Bugs/`.

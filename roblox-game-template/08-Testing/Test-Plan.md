---
type: testing
tags: [testing]
created: {{CREATED}}
updated: {{CREATED}}
---
# Testplan

## Automatisiert
- **Framework:** TODO (z. B. Jest-Lua oder TestEZ) → ADR
- **Was:** reine Funktionen in `src/shared`, Validierung, Economy-Formeln, Daten-Migrationen
- **Wo:** `*.spec.luau` neben dem getesteten Modul
- **CI:** `selene src`, `stylua --check src`, Tests (falls Runner vorhanden)

## Manuell in Studio
| Modus | Wofür |
|---|---|
| Play Solo | schneller Funktionstest |
| *Server + 2–3 Clients* | Replikation, Remotes, Multiplayer-Interaktion |
| Geräte-Emulator | Mobile/Tablet/Konsole-Layout |
| Netzwerk-Simulation (Lag) | Verhalten bei hoher Latenz |
| Team Test | mit echten Personen auf dem Test-Place |

## Checkliste vor jedem Release
### Daten
- [ ] Neuer Spieler: Default-Profil korrekt
- [ ] Bestehender Spieler: Migration korrekt, nichts verloren
- [ ] Rejoin direkt nach Änderung: Daten erhalten
- [ ] Server-Shutdown (`BindToClose`): Daten gespeichert
- [ ] Gleichzeitig zweiter Server (Teleport/Rejoin): kein Datenverlust (Session-Lock)

### Käufe
- [ ] Jedes Developer Product einmal gekauft (Studio-Testkauf) → Vergabe korrekt
- [ ] Spieler verlässt während Kauf → Vergabe beim nächsten Join
- [ ] Game Pass: Vorteil sofort nach Kauf und nach Rejoin

### Plattformen
- [ ] Kleines Handy (Touch, Safe Area)
- [ ] PC (Maus/Tastatur)
- [ ] Gamepad / Konsole
- [ ] Niedrige Grafikqualität

### Sicherheit
- [ ] Neue Remotes gegen [[Security]]-Checkliste geprüft
- [ ] Keine Fehler/Warnungen in der Server-Konsole (F9)

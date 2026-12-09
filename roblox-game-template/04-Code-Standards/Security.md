---
type: standard
tags: [standard, security, anti-exploit]
created: {{CREATED}}
updated: {{CREATED}}
---
# Security & Anti-Exploit

> Grundannahme: **Der Client ist kompromittiert.** Exploiter können jedes Remote mit beliebigen Argumenten beliebig oft feuern, alle Client-Skripte lesen und ändern, und alles in `ReplicatedStorage`/`Workspace` sehen.

## Checkliste für jedes Remote (Server-Seite)
- [ ] **Rate-Limit** pro Spieler (Zeitstempel oder Token-Bucket)
- [ ] **Typ** jedes Arguments prüfen (`typeof`), unbekannte Argumente ignorieren
- [ ] **Zahlen:** endlich (`x == x`, nicht `±math.huge`), Bereich (`min ≤ x ≤ max`), ggf. ganzzahlig
- [ ] **Strings:** Maximallänge, erlaubte Werte (Lookup in Config statt freier Text)
- [ ] **Instanzen:** `IsA`, `IsDescendantOf(workspace)`, gehört dem Spieler / ist in Reichweite (Distanz-Check)
- [ ] **Zustand/Berechtigung:** Darf der Spieler das gerade? (lebt, genug Currency, Cooldown abgelaufen, im richtigen Bereich)
- [ ] **Ergebnis berechnet der Server** – Preise, Schaden, Belohnungen nie vom Client übernehmen
→ Muster: [[Snippet-Remote-Validation]]

## Typische Lücken
| Lücke | Richtig |
|---|---|
| Client schickt Preis/Menge mit | Server liest Preis aus Config |
| Cooldown nur im Client | Cooldown auf dem Server speichern |
| Schaden vom Client gemeldet | Server prüft Waffe, Distanz, Sichtlinie, Feuerrate |
| „Belohnung abholen" ohne Zustandsprüfung | Server prüft, ob Ziel wirklich erreicht wurde |
| Admin-Befehle per Remote ohne Check | Server prüft UserId/Gruppenrang bei **jedem** Aufruf |
| Teleport-/Speed-Hacks | Server-seitige Plausibilitätsprüfung von Position/Geschwindigkeit (Charakter-Physik gehört dem Client!) |
| Secrets/Keys in ReplicatedStorage | Secrets Store (`HttpService:GetSecret`), nur Server |

## Weitere Regeln
- Nutzertext für andere sichtbar → `TextService:FilterStringAsync` (+ passende Filter-Methode für Empfänger).
- Keine fremden Module per Asset-ID `require`n. `LoadStringEnabled` aus.
- Netzwerk-Ownership von physikalischen Objekten bewusst setzen (`SetNetworkOwner`) – sonst kann der Client sie bewegen.
- Client-seitiges Anti-Cheat nur als Heuristik/Logging, nie als einzige Sicherung.
- Verdächtiges Verhalten loggen (Analytics/Logs) statt sofort zu bannen – False Positives vermeiden.

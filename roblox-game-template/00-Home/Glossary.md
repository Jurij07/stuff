---
type: glossary
tags: [home, glossary]
created: {{CREATED}}
---
# Glossar

> Begriff im Spiel ↔ Name im Code. Verhindert, dass Design („Gems") und Code („Diamonds") auseinanderlaufen.
> Wird bei jeder Claude-Session automatisch geladen. Neue Begriffe sofort hier eintragen.

| Begriff (Spiel/UI) | Name im Code | Bedeutung |
|---|---|---|
| Coins *(Beispiel)* | `Coins` | Soft Currency, durch Gameplay verdient |
| Gems *(Beispiel)* | `Gems` | Premium Currency, primär über Developer Products |
| Rebirth *(Beispiel)* | `Rebirths` | Fortschritt zurücksetzen gegen permanenten Bonus |

## Allgemeine Roblox-Begriffe
| Begriff | Bedeutung |
|---|---|
| Service (Server) | Modul in `src/server/Services`, besitzt Spiellogik + Zustand eines Bereichs |
| Controller (Client) | Modul in `src/client/Controllers`, Input, UI, Effekte eines Bereichs |
| Remote | `RemoteEvent` / `UnreliableRemoteEvent` / `RemoteFunction` – siehe [[Networking]] |
| Profile | Gespeicherte Spielerdaten (eine Session pro Spieler, gelockt) – siehe [[Data-Model]] |
| Game Pass | Einmalkauf, dauerhafter Vorteil |
| Developer Product | Wiederholbarer Kauf (Verbrauchsgut) |
| CCU | Concurrent Users – gleichzeitige Spieler |
| D1/D7/D30 | Retention nach 1/7/30 Tagen |

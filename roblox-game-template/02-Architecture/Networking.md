---
type: architecture
status: draft
tags: [architecture, networking, remotes]
created: {{CREATED}}
updated: {{CREATED}}
---
# Networking & Remote-Registry

> **Jedes Remote steht in der Tabelle unten.** Claude aktualisiert sie im selben Schritt wie den Code.
> Code-Definition an genau einer Stelle: `src/shared/Net/`. Validierungsmuster: [[Snippet-Remote-Validation]].

## Konventionen
- Name: `VerbNomen` – Client→Server meist `Request…`, Server→Client meist `…Changed` / `…Updated`.
- Client → Server: nur **Absichten** mit minimalem Payload (IDs statt Objekte, keine Preise, keine Mengen, die der Server kennt).
- Server → Client: Zustand/Deltas, gebündelt statt pro Frame.
- `UnreliableRemoteEvent` für häufige, verzichtbare Daten (VFX, Cursor, Positionen-Hints).
- `RemoteFunction` nur Client→Server und nur wenn eine Antwort zwingend nötig ist. **Nie** `InvokeClient` (Server würde auf den Client warten).
- Jede Server-Seite: Rate-Limit → Typ prüfen → Wertebereich → Berechtigung/Zustand → ausführen.
- Instanzen als Argument (z. B. ein Part) immer prüfen: `typeof(x) == "Instance"`, `x:IsA(...)`, `x:IsDescendantOf(workspace)`, Distanz zum Spieler.

## Registry
| Remote | Typ | Richtung | Payload | Validierung | Rate-Limit | System |
|---|---|---|---|---|---|---|
| `RequestPurchase` *(Beispiel)* | RemoteEvent | C→S | `itemId: string` | existiert in Config, genug Currency | 4/s | [[SYS-Shop]] |
| `CurrencyChanged` *(Beispiel)* | RemoteEvent | S→C | `currency: string, amount: number` | – | – | [[SYS-Currency]] |
|  |  |  |  |  |  |  |

> Beispielzeilen löschen, sobald echte Remotes existieren.

## Optionale Netzwerk-Libraries
Wenn eine Library genutzt wird (z. B. eine IDL-basierte mit Code-Generierung oder Typ-Serialisierung), als ADR festhalten und hier verlinken: → [[MOC-Decisions]]

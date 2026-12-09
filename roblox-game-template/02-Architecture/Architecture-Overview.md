---
type: architecture
status: draft
tags: [architecture]
created: {{CREATED}}
updated: {{CREATED}}
---
# Architektur-Überblick

> Visuell: [[Architecture.canvas]] · Ordner: [[Project-Structure]] · Entscheidungen: [[MOC-Decisions]]

## Schichten
```mermaid
flowchart LR
    subgraph Client["Client (StarterPlayerScripts)"]
        CTRL[Controllers] --> UI[UI]
        CTRL --> FX[VFX / Sound]
    end
    subgraph Shared["Shared (ReplicatedStorage)"]
        CFG[Config]
        TYP[Types]
        NET[Net / Remotes]
    end
    subgraph Server["Server (ServerScriptService)"]
        SVC[Services] --> DATA[(Daten-Modul)]
    end
    CTRL -- "Absicht (Request)" --> NET
    NET --> SVC
    SVC -- "Zustand (Update)" --> NET
    NET --> CTRL
    DATA --> DS[(DataStore)]
```

## Verantwortlichkeiten
| Schicht | Darf | Darf NICHT |
|---|---|---|
| **Server / Services** | Spielzustand besitzen, validieren, speichern, belohnen | dem Client glauben |
| **Client / Controllers** | Input, UI, Animationen, Vorhersage (Prediction), Effekte | Zustand festlegen, Belohnungen vergeben |
| **Shared** | Config, Typen, reine Funktionen, Remote-Definitionen | Zustand halten, Server-Geheimnisse enthalten |

## Startreihenfolge
**Server**
1. Config + Typen laden
2. Alle Services `init()` (keine Yields, keine Abhängigkeiten auf andere Services nutzen)
3. Alle Services `start()` (ab hier dürfen Services einander nutzen)
4. `Players.PlayerAdded` verbinden **und** bereits verbundene Spieler (`Players:GetPlayers()`) behandeln
5. `game:BindToClose()` → Daten aller Spieler speichern

**Client**
1. Warten, bis der Server „Daten geladen" signalisiert
2. Controllers `init()` → `start()`
3. UI aufbauen

## Kommunikation
- Client → Server: nur über Remotes in [[Networking]], nur Absichten.
- Server → Client: Zustandsänderungen (möglichst Deltas, gebündelt).
- Service ↔ Service: direkte `require`-Aufrufe oder Signals – keine Remotes, keine `BindableEvents` über Kreuz.
- Zyklische `require`s vermeiden → gemeinsamen Teil nach `shared` oder in einen dritten Service auslagern.

## Muster
- Ein Service pro Domäne (`CurrencyService`, `InventoryService`, …) → Notiz `SYS-…` in `03-Systems`.
- Tags (`CollectionService`) für Weltobjekte mit Verhalten (Türen, Pickups, Zonen).
- Cleanup mit Trove/Janitor pro Spieler bzw. pro Objekt.
- StreamingEnabled: Client nutzt `WaitForChild` mit Timeout bzw. reagiert auf gestreamte Instanzen.

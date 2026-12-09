---
type: tech
tags: [tech]
created: {{CREATED}}
---
# Architektur

```mermaid
flowchart LR
    C[Client<br/>Controllers + UI] -- Absicht --> N[Remotes]
    N --> S[Server<br/>Services]
    S -- Update --> N --> C
    S --> D[(DataStore)]
```

## Ordner (`src/`)
```
server/  → ServerScriptService   Services/, Data/
client/  → StarterPlayerScripts  Controllers/, UI/
shared/  → ReplicatedStorage     Config/, Types/, Net/, Util/
```

## Start
- **Server:** Services `init()` → `start()` → `PlayerAdded` + bereits verbundene Spieler → `BindToClose` speichert
- **Client:** auf „Daten geladen" warten → Controllers starten → UI

## Systeme
> Pro Domäne eine Notiz `SYS-Name.md` (Vorlage `TPL-System`) in diesem Ordner.
- 

## Entscheidungen
| Datum | Entscheidung | Warum |
|---|---|---|
|  | Daten-Library: TODO |  |
|  | UI-Ansatz: TODO |  |

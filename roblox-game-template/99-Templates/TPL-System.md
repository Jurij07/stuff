---
type: system
status: planned
owner: server
server_path: src/server/Services/
client_path: src/client/Controllers/
features: []
tags: [system]
created: {{date}}
updated: {{date}}
---
# {{title}}

## Verantwortung
- **Macht:** 
- **Macht NICHT:** 

## Öffentliche API
```lua
-- Server
-- XService.doSomething(player: Player, …): boolean

-- Client
-- XController.show(): ()
```

## Remotes (Auszug aus [[Networking]])
| Remote | Richtung | Payload | Validierung |
|---|---|---|---|
|  |  |  |  |

## Daten (Auszug aus [[Data-Model]])
| Feld | Typ | Default | Persistiert? |
|---|---|---|---|
|  |  |  |  |

## Abhängigkeiten
- Nutzt: 
- Wird genutzt von: 

## Lebenszyklus
- `init()`: 
- `start()`: 
- PlayerAdded: 
- PlayerRemoving: 

## Edge Cases
- [ ] Spieler verlässt mitten in einer Aktion
- [ ] Doppelte / gespammte Requests
- [ ] Daten noch nicht geladen
- [ ] Respawn / Charakter fehlt

## Tests
- 

## Bekannte Probleme / TODO
- 

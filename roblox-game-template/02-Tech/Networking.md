---
type: tech
tags: [tech, remotes]
created: {{CREATED}}
---
# Networking
> **Jedes Remote steht hier.** Definition im Code nur in `src/shared/Net/`.

Regeln: Name `VerbNomen` · Client→Server nur Absichten (IDs, keine Preise) · `UnreliableRemoteEvent` für Effekte · nie `InvokeClient` · Validierung → [[Security]]

| Remote | Richtung | Payload | Validierung | System |
|---|---|---|---|---|
| `RequestPurchase` *(Beispiel)* | C→S | `itemId: string` | existiert, genug Geld, 4/s | |
|  |  |  |  |  |

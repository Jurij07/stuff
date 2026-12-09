---
type: moc
tags: [moc, adr]
---
# Architektur-Entscheidungen (ADRs)

> Eine Notiz pro Entscheidung: `ADR-0001-Titel.md`, Vorlage `TPL-ADR`. Fortlaufend nummerieren.
> `accepted` ADRs nicht mehr ändern – stattdessen neue ADR, die alte auf `superseded` setzen.

## Index
| Nr. | Titel | Status | Datum |
|---|---|---|---|
|  |  |  |  |

## Typische erste Entscheidungen für ein neues Roblox-Spiel
- [ ] Code-Organisation: eigener Service/Controller-Loader oder Framework?
- [ ] Daten: Session-Lock-Library (z. B. ProfileStore) oder eigenes Modul?
- [ ] Networking: plain Remotes mit eigenem Wrapper oder Library?
- [ ] UI: deklaratives Framework (z. B. Fusion, Vide, React-Lua) oder Instanzen + Controller?
- [ ] Cleanup-Utility: Trove, Janitor, Maid?
- [ ] Tests: Jest-Lua, TestEZ oder nur manuell?
- [ ] Map: komplett in Studio (Place) oder Teile per Rojo (`.rbxm`)?
- [ ] StreamingEnabled: an/aus, Streaming-Radius?

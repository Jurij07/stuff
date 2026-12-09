# CLAUDE.md – 03-Systems

**Zweck:** Eine Notiz pro Code-System (`SYS-Name.md`, Vorlage `TPL-System`). Brücke zwischen Design (`01`) und Code (`src/`).

## Wann eine System-Notiz?
- Für jeden Service (Server) und/oder Controller (Client) einer Domäne – Server- und Client-Teil derselben Domäne teilen sich **eine** Notiz (z. B. `SYS-Inventory` für `InventoryService` + `InventoryController`).
- Reine Utilities in `shared/Util` brauchen keine eigene Notiz.

## Regeln
- **Vor** dem Ändern eines Systems: seine Notiz lesen (Verantwortung, Edge Cases, bekannte Probleme).
- **Nach** dem Ändern: Öffentliche API, Remotes, Datenfelder und Abhängigkeiten in der Notiz aktualisieren, `updated` setzen.
- Die Abschnitte „Remotes" und „Daten" sind Auszüge – die vollständigen Tabellen stehen in [[Networking]] und [[Data-Model]]. Beide Stellen konsistent halten.
- Frontmatter `server_path` / `client_path` müssen auf existierende Dateien zeigen.
- Neue Systeme in `MOC-Systems.md` eintragen und mit den Features verlinken (`features:`).
- „Verantwortung" auch negativ formulieren („macht NICHT …") – verhindert God-Services.

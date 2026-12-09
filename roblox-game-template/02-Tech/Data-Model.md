---
type: tech
schema_version: 1
tags: [tech, data]
created: {{CREATED}}
---
# Datenmodell
> Code: `src/server/Data/`. **Schema-Version: 1**

Regeln: Session-Lock (z. B. ProfileStore) oder `UpdateAsync` · speichern bei Auto-Save, `PlayerRemoving`, `BindToClose` · neues Feld = Default · umbenennen/löschen = Migration + Version erhöhen

| Feld | Typ | Default | Seit |
|---|---|---|---|
| `Coins` *(Beispiel)* | number | 0 | v1 |
| `ProcessedPurchases` | `{ string }` | `{}` | v1 |
|  |  |  |  |

## Migrationen
| Version | Datum | Änderung |
|---|---|---|
| v1 | {{CREATED}} | Start |

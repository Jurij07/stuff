---
type: architecture
status: draft
schema_version: 1
tags: [architecture, data, datastore]
created: {{CREATED}}
updated: {{CREATED}}
---
# Datenmodell (DataStore-Schema)

> Code-Wahrheit: `src/server/Data/Schema.luau` (Default-Profil) + `src/server/Data/Migrations.luau`.
> **Aktuelle Schema-Version: 1** (auch im Frontmatter pflegen)

## Regeln
- Spielerdaten nur über das Daten-Modul – mit **Session-Locking** (z. B. ProfileStore), damit zwei Server nie gleichzeitig dasselbe Profil schreiben.
- Ohne Lock-Library: `UpdateAsync` statt `SetAsync`, mit Retry + Backoff, in `pcall`.
- Speichern: periodisch (Auto-Save), bei `PlayerRemoving` und in `game:BindToClose()`.
- Nur serialisierbare Daten speichern (keine Instanzen, keine Funktionen, keine Mixed-Tables, keine `NaN`/`inf`).
- Jedes neue Feld bekommt einen Default in `Schema.luau` → alte Profile werden beim Laden ergänzt („Reconcile").
- Umbenennen / Typ ändern / Löschen = **Migration** + `schema_version` erhöhen + Eintrag unten.
- Limits (u. a. Größe pro Key, Schreib-Cooldown pro Key, Request-Budget) beachten – aktuelle Werte in der offiziellen Roblox-Doku prüfen.
- **Right-to-Erasure:** Funktion vorhalten, die alle Daten zu einer UserId löscht (Roblox schickt solche Anfragen).

## Keys
| DataStore | Key-Format | Inhalt |
|---|---|---|
| `PlayerData` | `Player_<UserId>` | Spielerprofil (unten) |
| `Leaderboard_<Name>` (OrderedDataStore) | `<UserId>` | Rangliste |
|  |  |  |

Kurzlebige, serverübergreifende Daten (Matchmaking, globale Events) → `MemoryStoreService`, nicht DataStore.

## Profil-Schema (v1)
| Feld | Typ | Default | Seit | System | Notiz |
|---|---|---|---|---|---|
| `Coins` *(Beispiel)* | number | 0 | v1 | [[SYS-Currency]] | |
| `Inventory` *(Beispiel)* | `{ [string]: number }` | `{}` | v1 | [[SYS-Inventory]] | ItemId → Anzahl |
| `ProcessedPurchases` | `{ string }` | `{}` | v1 | Monetarisierung | letzte ~50 PurchaseIds (Idempotenz) |
| `Settings` | `{ [string]: any }` | `{}` | v1 | | Musik, Grafik usw. |
|  |  |  |  |  |  |

## Migrationen
| Von → Nach | Datum | Änderung | Getestet mit alten Profilen? |
|---|---|---|---|
| – → v1 | {{CREATED}} | Initiales Schema | – |

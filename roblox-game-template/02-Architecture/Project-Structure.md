---
type: architecture
status: draft
tags: [architecture, rojo]
created: {{CREATED}}
updated: {{CREATED}}
---
# Projekt-Struktur

> Der Projekt-Ordner ist gleichzeitig Obsidian-Vault. Obsidian blendet `src/`, `Packages/` usw. über *Ausgeschlossene Dateien* aus der Suche aus.

## Gesamtbaum
```
{{GAME_NAME}}/
├── CLAUDE.md                ← Claudes Hauptgedächtnis
├── .claude/commands/        ← Slash-Commands (/devlog, /feature, /sync-docs)
├── .obsidian/               ← Vault-Einstellungen
├── 00-Home … 99-Templates/  ← Doku (dieser Vault)
├── src/                     ← Luau-Code (Rojo)
├── Packages/                ← Wally (generiert, nicht committen)
├── default.project.json     ← Rojo-Mapping
├── wally.toml               ← Abhängigkeiten
├── rokit.toml               ← Toolchain-Versionen
├── selene.toml              ← Linter-Config (std = "roblox")
└── stylua.toml              ← Formatter-Config
```

## `src/` im Detail
```
src/
├── server/                      → ServerScriptService.Server
│   ├── init.server.luau         ← Bootstrapper: lädt + startet Services
│   ├── Services/                ← ein Modul pro Domäne (XService.luau)
│   └── Data/                    ← Daten-Modul, Schema, Migrationen
├── client/                      → StarterPlayer.StarterPlayerScripts.Client
│   ├── init.client.luau         ← Bootstrapper: lädt + startet Controllers
│   ├── Controllers/             ← ein Modul pro Domäne (XController.luau)
│   └── UI/                      ← UI-Komponenten / Screens
└── shared/                      → ReplicatedStorage.Shared
    ├── Config/                  ← Balancing, Products, Assets (Werte!)
    ├── Types/                   ← exportierte Luau-Typen
    ├── Net/                     ← Remote-Definitionen (eine Stelle!)
    └── Util/                    ← reine Hilfsfunktionen
```

## `default.project.json` (Vorlage)
```json
{
  "name": "{{GAME_NAME}}",
  "tree": {
    "$className": "DataModel",
    "ReplicatedStorage": {
      "Shared": { "$path": "src/shared" },
      "Packages": { "$path": "Packages" }
    },
    "ServerScriptService": {
      "Server": { "$path": "src/server" }
    },
    "ServerStorage": {
      "ServerPackages": { "$path": "ServerPackages" }
    },
    "StarterPlayer": {
      "StarterPlayerScripts": {
        "Client": { "$path": "src/client" }
      }
    }
  }
}
```

## Was lebt NICHT in Git?
- Map / Gebäude / Terrain → im Place (Studio). Wichtige Stände über Studio-Versionsverlauf sichern oder als `.rbxm` exportieren.
- Assets (Bilder, Sounds, Meshes) → auf Roblox hochgeladen, IDs in [[Asset-Registry]] + `src/shared/Config/Assets.luau`.

# CLAUDE.md – 05-Assets

**Zweck:** Überblick über alle hochgeladenen Roblox-Assets (Bilder, Sounds, Meshes, Animationen) und UI-Richtlinien.

## Dateien
- `Asset-Registry.md` – Tabelle aller Asset-IDs mit Code-Key, Quelle und Lizenz.
- `UI-Guidelines.md` – Farben, Schriften, Layout, Plattform-Regeln.
- `Attachments/` – Bilder/Skizzen für die Doku (Obsidian legt eingefügte Bilder hier ab). **Keine Spiel-Assets.**

## Regeln
- Asset-IDs im Code nur über `src/shared/Config/Assets.luau` – nie als Literal im Gameplay-Code (`rbxassetid://…`).
- Neue Asset-ID im Code ⇒ gleiche Zeile in `Asset-Registry.md` ergänzen (gleicher Arbeitsschritt).
- Quelle + Lizenz immer angeben. Keine Assets unklarer Herkunft oder aus fremden Spielen.
- Animationen und Audio müssen dem Besitzer des Spiels (User oder Gruppe) gehören bzw. für das Spiel freigegeben sein – sonst laden sie nicht.
- UI-Änderungen gegen `UI-Guidelines.md` prüfen (Mobile, Gamepad, Safe Area).

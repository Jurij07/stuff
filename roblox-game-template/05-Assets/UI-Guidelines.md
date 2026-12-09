---
type: standard
tags: [assets, ui, ux]
created: {{CREATED}}
updated: {{CREATED}}
---
# UI-Richtlinien

## Stil
| Element | Wert |
|---|---|
| Primärfarbe | `#______` |
| Sekundärfarbe | `#______` |
| Erfolg / Fehler | `#______` / `#______` |
| Schrift Überschriften | TODO |
| Schrift Text | TODO |
| Ecken-Radius (`UICorner`) | TODO |
| Strich (`UIStroke`) | TODO |

## Layout
- Größen in **Scale**, nicht Offset; Seitenverhältnis mit `UIAspectRatioConstraint` sichern.
- Text: `TextScaled` nur mit `UITextSizeConstraint` (Min/Max).
- Safe Area beachten (Notch, Roblox-Topbar): `ScreenGui.ScreenInsets` / Safe-Area-Einstellungen nutzen, keine Buttons in die Ecken oben.
- Wiederverwendbare Komponenten statt kopierter Frames.

## Plattformen
- **Mobile:** Touch-Ziele groß genug (Daumen!), wichtige Buttons unten rechts, nichts unter dem Thumbstick-Bereich unten links.
- **Gamepad/Konsole:** Jeder Screen per Gamepad bedienbar (`GuiService.SelectedObject`, `Selectable`, `NextSelection*`), Button-Hinweise (A/B/X/Y) anzeigen.
- **PC:** Tastenkürzel anzeigen, Hover-Zustände.
- Test im Studio-Geräte-Emulator: kleines Handy, Tablet, 1080p, 4K, Konsole.

## UX-Regeln
- Jede Aktion gibt sofortiges Feedback (Sound, Animation, Zahl).
- Max. 2 Klicks zu jedem wichtigen Screen.
- Kaufbuttons zeigen den Robux-Preis, Bestätigung kommt vom Roblox-Prompt.
- Neue Inhalte mit Badge/Hinweis kennzeichnen.

## Screens
| Screen | Zweck | Status | Notiz |
|---|---|---|---|
| HUD |  |  |  |
| Shop |  |  |  |
| Inventar |  |  |  |
| Einstellungen |  |  |  |

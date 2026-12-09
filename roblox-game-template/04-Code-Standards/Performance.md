---
type: standard
tags: [standard, performance]
created: {{CREATED}}
updated: {{CREATED}}
---
# Performance

> Ziel-Gerät ist ein **günstiges Handy**, nicht der Entwickler-PC. Messen statt raten.

## Werkzeuge
- Developer Console (F9): Speicher, Netzwerk, Fehler – im laufenden Server
- MicroProfiler (Strg+Alt+F6 bzw. Studio-Menü): Frame-Zeiten
- Script Profiler (Studio): teure Funktionen finden
- Studio: Geräte-Emulator, Netzwerk-Simulation (Lag), *Server + mehrere Clients*

## Server
- Ereignisgesteuert statt Polling; keine `while true`-Schleifen pro Objekt.
- Viele gleichartige Objekte: **ein** Loop/Manager über `CollectionService`-Tags statt ein Skript pro Objekt.
- Remotes bündeln und drosseln; Deltas statt kompletter Zustände senden.
- Teure Berechnungen über Frames verteilen (`task.wait()` in Batches) oder cachen.
- DataStore-Budget im Blick behalten (Auto-Save-Intervall, keine Speicherung pro Aktion).

## Client
- Visuelle Effekte, Tweens und Animationen nur auf dem Client.
- Object Pooling für häufig erzeugte Objekte (Projektile, Damage-Numbers, Partikel).
- UI: unsichtbare Screens deaktivieren (`Enabled = false`), nicht nur verstecken; keine UI-Updates pro Frame ohne Änderung.
- `RunService.RenderStepped` nur für Kamera/Input – sonst `Heartbeat` bzw. Events.

## Welt / Assets
- StreamingEnabled nutzen; Modelle mit sinnvollem `ModelStreamingMode`.
- Part-Anzahl reduzieren (MeshParts, Unions sparsam), `CanCollide/CanTouch/CanQuery` aus, wo unnötig.
- Statische Teile `Anchored`. Texturgrößen begrenzen.
- Sounds: nicht dutzende gleichzeitig; 3D-Sounds an Parts statt global.

## Budget (pro Projekt festlegen)
| Metrik | Ziel |
|---|---|
| Client-Speicher (Mobile) | < ___ MB |
| Server-Herzfrequenz | ≈ 60 Hz stabil |
| Instanzen in Workspace | < ___ |
| Netzwerk empfangen pro Client | < ___ KB/s |

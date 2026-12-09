---
description: Neues Feature als Obsidian-Notiz anlegen (FEAT-Name) und einplanen
argument-hint: "<Feature-Name> [Kurzbeschreibung]"
---
Lege ein neues Feature an: $ARGUMENTS

1. Lies `01-Game-Design/GDD.md` (Pillars, Scope) und `01-Game-Design/Features/MOC-Features.md`.
2. Prüfe, ob es das Feature (oder etwas Ähnliches) schon gibt. Falls ja: Nutzer darauf hinweisen statt Duplikat anlegen.
3. Lege `01-Game-Design/Features/FEAT-<Name-mit-Bindestrichen>.md` aus `99-Templates/TPL-Feature.md` an (`{{title}}`, `{{date}}` ersetzen).
4. Fülle aus, was aus der Beschreibung hervorgeht. Für alles Unklare (Zahlen, Akzeptanzkriterien, Monetarisierung) **stelle gezielte Fragen** statt zu raten – höchstens 5 Fragen auf einmal.
5. Prüfe gegen die Design-Pillars und nenne Konflikte.
6. Verlinke das Feature in `MOC-Features.md` und lege eine Aufgabe in `06-Tasks/Backlog.md` an (`- [ ] … [[FEAT-…]] #P2`).
7. Skizziere am Ende kurz, welche Systeme (`03-Systems`), Remotes und Datenfelder voraussichtlich betroffen sind – noch **keinen** Code schreiben.

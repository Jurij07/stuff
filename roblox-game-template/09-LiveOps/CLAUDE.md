# CLAUDE.md – 09-LiveOps

**Zweck:** Alles rund um Veröffentlichung und Betrieb des Live-Spiels.

## Dateien
- `Release-Checklist.md` – vor jedem Publish komplett durchgehen.
- `Changelog.md` – öffentliche Änderungen pro Version (neueste oben).
- `Analytics.md` – KPIs und Custom-Event-Katalog.
- `Releases/` – eine Notiz pro Release (`REL-v0.1.0.md`, Vorlage `TPL-Release`).

## Regeln
- Versionierung: `MAJOR.MINOR.PATCH` – PATCH = Bugfix/Hotfix, MINOR = Content/Feature-Update, MAJOR = großer Umbau/Relaunch.
- Version im Code (`src/shared/Config/Version.luau`), in `CLAUDE.md` und im Changelog synchron halten.
- Changelog in Spielersprache schreiben (kein Code-Jargon) – kann direkt in Discord/Gruppe gepostet werden.
- Claude veröffentlicht nie selbst. Claude bereitet Changelog, Release-Notiz und Checkliste vor; der Nutzer publisht in Studio.
- Neue Analytics-Events zuerst in `Analytics.md` eintragen (Name, Parameter), dann implementieren.

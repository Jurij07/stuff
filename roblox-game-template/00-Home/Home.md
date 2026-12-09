---
type: home
tags: [home]
---
# 🎮 {{GAME_NAME}}

**Jetzt:** [[Current-Focus]] · [[Roadmap]] · [[Backlog]] · [[Bugs]]
**Design:** [[GDD]] · [[Economy]] · [[Features]]
**Technik:** [[Architecture]] · [[Networking]] · [[Data-Model]]
**Code:** [[Standards]] · [[Security]] · [[Snippets]]
**Inhalte:** [[Asset-Registry]] · [[UI]]
**Release:** [[Testing]] · [[Release-Checklist]] · [[Changelog]]
**Wissen:** [[Glossary]]

---
*Optional mit Community-Plugin Dataview:*

### Offene Features
```dataview
TABLE status, priority
FROM "01-Design"
WHERE type = "feature" AND status != "done" AND status != "cut"
SORT priority ASC
```

### Systeme
```dataview
TABLE status
FROM "02-Tech"
WHERE type = "system"
```

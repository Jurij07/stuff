---
type: design
status: draft
tags: [design, monetization]
created: {{CREATED}}
updated: {{CREATED}}
---
# Monetarisierung

> IDs und Preise sind im Code die Wahrheit: `src/shared/Config/Products.luau`. Diese Notiz erklärt das *Warum*.

## Grundsätze
- Kaufen soll sich gut anfühlen, Nicht-Kaufen nicht bestrafen.
- Kein Pay-to-Win ohne dokumentierte Entscheidung (ADR).
- Paid Random Items: Wahrscheinlichkeiten im Spiel anzeigen + `PolicyService:GetPolicyInfoForPlayerAsync()` → `ArePaidRandomItemsRestricted` beachten.
- Alle Käufe serverseitig verarbeiten → [[Snippet-ProcessReceipt]].

## Game Passes (Einmalkauf)
| Name | Pass-ID | Preis (Robux) | Vorteil | Begründung |
|---|---|---|---|---|
|  |  |  |  |  |

## Developer Products (wiederholbar)
| Name | Product-ID | Preis (Robux) | Inhalt | Begründung |
|---|---|---|---|---|
|  |  |  |  |  |

## Weitere Einnahmequellen
- [ ] Premium Payouts (Engagement von Premium-Spielern) – evtl. kleine Premium-Vorteile
- [ ] Private Server (Preis: __)
- [ ] Subscriptions (wiederkehrend)
- [ ] Werbung / Rewarded Ads (falls verfügbar & passend zur Zielgruppe)

## Preis-Anker
- Einstiegskauf (Impulse): ~ __ Robux
- Bester Wert (Bundle): ~ __ Robux
- Wal-Angebot: ~ __ Robux

## Kennzahlen
- Payer-Conversion, ARPDAU, ARPPU → [[Analytics]]

Siehe auch: [[Progression]] · [[GDD]]

# ccnl-registro

Registro CNEL dei CCNL/AEC: status, tipo, sottosezione e firmatari
normalizzati, una riga per codice.

## Fonte

`documento-riepilogativo-testi-depositati.xlsx` — foglio
**`1 - tutti i codici`** (snapshot locale 2026-12-08; workbook modificato il
2026-12-02).
Licenza dati: Italian Open Data License v2.0.

## Output

| Tabella | Grano |
|---|---|
| `clean` | `codice_ccnl` — 1.667 codici |
| `mart_ccnl_registro` | `codice_ccnl` + flag firmatari e classificazioni |
| `mart_firmatari_stats` | `confederazione` × `tipo` |

## Perché serve

L’API open data non dà lo status reale (sempre `acquisito`) né i firmatari in
forma normalizzata. Questo foglio colma il buco:
- `status`: 1.181 vigente, 296 confluito, 190 cessato;
- `tipo`: 1.605 dipendenti, 44 AEC, 18 parasubordinati;
- flag per Confindustria, Confapi, Confcommercio, Confesercenti,
  Confartigianato/CNA/Casa, Legacoop/Confcooperative/AGCI, CGIL/CISL/UIL,
  Confsal, Cisal, UGL.

Join consigliato: `codice_ccnl` con `ccnl-metadata`, `ccnl-applicazione` e
`mart_ccnl_classifica` (compose `mart_ccnl_intelligence` e
`mart_ccnl_firmatari`).

## Cave

- I flag sono **storici**: “almeno una stesura firmata”, non il testo corrente.
  La stringa `firmatari_*` è l’ultimo deposito e può non coincidere coi flag.
- Le quote per confederazione non sono una partizione: un codice può avere più
  firmatari e la somma può superare il 100%.
- 44 AEC + 18 parasubordinati sono nel registro; 59 non hanno teste Uniemens
  (41 AEC + 18 parasubordinati). I 3 AEC con teste (S241/S251/S261) valgono
  84.943 dipendenti nel 2024 (83.217 nel 2025).
- Cella vuota → `NULL`, non `false`: 22 codici hanno almeno un flag non
  dichiarato (20 `CCNL di nuovo deposito` + 2 AEC); 19 tutti vuoti (17 + 2 AEC)
  finiscono in `C_non_dichiarato`, non in “solo minori”.

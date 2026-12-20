# Note tecniche — ccnl-analisi

## Support e architettura

Compose mart-only che unisce i 6 dataset sibling del repo:

| Support | Mart usati |
|---|---|
| `applicazione` | `mart_ccnl_top`, `mart_ccnl_classifica` |
| `metadata` | `mart_ccnl_codici`, `mart_ccnl_ateco` |
| `confluenze` | `mart_ccnl_vigenti_confluenze` |
| `territorio` | `mart_ccnl_provincia`, `mart_ccnl_regione` |
| `argomenti` | `mart_codici_argomenti`, `mart_codici_pivot` |
| `registro` | `mart_ccnl_registro` |

I support sono `type: dataset` dello stesso repo: il compose va eseguito dopo i
dataset (in `Makefile` il batch li ordina prima dei compose; gli output già
presenti in `out/` vengono riusati).

## Mart e chiavi

| Tabella | Grano / `primary_key` | Contenuto |
|---|---|---|
| `mart_ccnl_intelligence` | `codice_ccnl` | peso Uniemens, classifica, anagrafica depositi, ATECO, storia confluenze, registro/firmatari |
| `mart_ccnl_settori` | `codice_ccnl × settore_ateco` | una riga per CCNL × sezione ATECO |
| `mart_ccnl_geo` | `codice_ccnl × sigla_provincia` | top 5 province dei top 30 CCNL, stesso `anno_riferimento` della classifica |
| `mart_ccnl_firmatari` | `confederazione × tipo` | peso 2024 per confederazione firmataria |

## Cautele

- `mart_ccnl_settori.n_dipendenti` è il peso del CCNL intero, non ripartito per
  divisione ATECO.
- La PA non ha dettaglio provinciale in questa fonte: `mart_ccnl_geo` copre le
  province dei CCNL con dato disponibile.
- In `mart_ccnl_firmatari` i flag sono **storici** (almeno una stesura firmata),
  non il testo corrente; le quote non sono una partizione e possono superare il
  100%.
- `mart_ccnl_intelligence` è filtrato ai CCNL presenti nei support applicazione;
  le confluenze non presenti nei vigenti non aggiungono righe.

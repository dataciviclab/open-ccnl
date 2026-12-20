# Note — ccnl-confluenze

- Excel verificati 2026-10-09.
- Header colonne storici: "CCNL confluito - cod", "CCNL vigente in cui è confluito - cod", ecc.
- **2026-11-22**: il file `principali-ccnl-storici.xlsx` ha cambiato header
  (`CCNL id confluito` / `CCNL id vigente`). L'extract ora riconosce entrambe
  le varianti (test in `tests/test_extract_logic.py`).
- Join utile: `codice_vigente` → `ccnl-metadata.codice_ccnl` / `ccnl-applicazione.codice_ccnl`.
- **Chiave clean**: `[fonte, codice_confluito, codice_vigente, confluenze_intermedie, sezione_ateco, inizio_storia, fine_storia]`, verificata unica sui 611 record locali (0 duplicati). `(fonte, codice_confluito)` da solo non è univoco (più righe per storia/sezione); il mart dedupa con `row_number` prioritizando `documento_riepilogativo`.

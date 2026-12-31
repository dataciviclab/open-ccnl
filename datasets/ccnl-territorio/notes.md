# Note — ccnl-territorio

- Snapshot locale 2026-12-08: 2023=54.614 righe, 2024=55.623, 2025=56.665
  (totale 166.902).
- Somma provinciale 2025: 16.207.072 incl. `CPUB`/`CDIV`; escluse le due
  aggregazioni non-CCNL 15.576.962 vs nazionale 2025 15.664.048. Vicini, non
  stesso universo.
- Header: 2023 usa `CODICE_CCNL`, 2024-25 `CODICE_CONTRATTO`.
- Join con applicazione: `(codice_ccnl, anno)`.
- **Aggregati non-CCNL**: `CPUB` (~475k) e `CDIV` (~155k) non esistono in
  `ccnl_applicazione`; non sono contratti, non vanno sommati ai CCNL.
- **PA**: il territorio non ha il dettaglio PA (Conto Annuale).
- **H501**: presente dal 2025 (518.234 dipendenti, 109 province, 217 righe);
  assente nei fogli 2023–2024. Nazionale 2025: 523.618.
- **Geografia**: 108 sigle nel 2023–2024, 113 nel 2025 (aggiunte `BT`, `FM`,
  `FO`, `MB`, `SU`); includono ESTERO (`EE`) e 4 province sarde soppresse nel
  2016 (`CI`, `OG`, `OT`, `VS`). Mappare prima di join con ISTAT.

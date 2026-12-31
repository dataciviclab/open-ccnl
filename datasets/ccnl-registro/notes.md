# ccnl-registro

Registro piatto dei CCNL/AEC depositati al CNEL: una riga per codice, con
status reale, tipo, sottosezione e firmatari normalizzati.

## Fonte

`documento-riepilogativo-testi-depositati.xlsx`, foglio **`1 - tutti i codici`**
(snapshot locale 2026-12-08; workbook modificato il 2026-12-02). È lo stesso
file delle confluenze, ma il foglio 1 non era usato.

## Output

- **clean**: 1 riga = 1 codice (`codice_ccnl`), 1.667 righe.
- **mart_ccnl_registro**: una riga per codice con flag booleani, conteggio
  firmatari e classificazioni (`is_aec`, `is_parasubordinato`,
  `is_nuovo_deposito`, `is_pubblico`, `is_dirigenti_privato`).
- **mart_firmatari_stats**: una riga per confederazione×tipo con numero di
  codici firmati, % sul totale, vigenti, dipendenti/AEC/parasubordinati.

## Cave

- Il campo `status` qui è quello reale (`vigente`/`confluito`/`cessato`);
  nell’API open data `stato` è sempre `acquisito`.
- I flag sono Sì/No della fonte. Cella vuota → **NULL** (non `false`):
  22 codici hanno almeno una cella vuota: 20 `CCNL di nuovo deposito` e 2 AEC
  (`Settore privato - AEC`). Di questi, 19 hanno tutte le celle vuote (17 nuovo
  deposito + 2 AEC) → `fascia_firmatari = 'C_non_dichiarato'`; gli altri 3 sono
  parziali. I 19 non hanno dipendenti Uniemens in nessun anno.
- **I flag sono storici**: indicano che la confederazione ha firmato **almeno
  una stesura** del codice, non necessariamente il testo/ultimo deposito.
  Esempio: H011/C011/H05Y hanno `UGL = Sì`, ma la stringa
  `firmatari_sindacali` dell’ultimo deposito non elenca UGL.
- La stringa `firmatari_datoriali/sindacali` è l’ultimo deposito e resta il
  riferimento per “chi firma il testo corrente”; i flag servono per “chi ha
  firmato almeno una volta”. Non usare i flag come firmatari correnti.
- Un codice può avere più firmatari: le somme per confederazione non sono una
  partizione e possono superare il totale.
- **44 AEC + 18 parasubordinati** sono nel registro; 59 non hanno teste
  Uniemens (41 AEC + 18 parasubordinati; agenti/collaboratori non sono
  dipendenti). I 3 con teste sono **AEC** (S241/S251/S261) con **84.943**
  dipendenti nel 2024 (83.217 nel 2025).
- Gli 11 codici “catch-all” 2025–2026 sono tutti `CCNL di nuovo deposito`,
  con i grandi firmatari a `No` (solo H566/H185 hanno UGL).
- `n_firmatari_*` conta le voci separate da `;` nella stringa fonte: è un
  indicatore, non una validazione legale.

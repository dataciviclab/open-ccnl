-- CNEL territorio — CLEAN
-- RAW = workbook originale; 3 fogli provinciali letti insieme da sheet_name
-- (lista). Ogni foglio ha la metrica dell'anno nel nome colonna, e il codice
-- CCNL cambia header tra 2023 (CODICE_CCNL) e 2024-25 (CODICE_CONTRATTO):
-- qui si ricompone. Grana: codice × anno × provincia × sesso.

SELECT
    cast_int(regexp_extract("__sheet_name", '(\d{4})', 1)) AS anno,
    upper(normalize_string(coalesce("CODICE_CCNL", "CODICE_CONTRATTO"))) AS codice_ccnl,
    normalize_string("REGIONE") AS regione,
    upper(normalize_string("SIGLA_PROVINCIA")) AS sigla_provincia,
    normalize_string("PROVINCIA") AS provincia,
    upper(normalize_string("SESSO")) AS sesso,
    -- Le celle vuote valgono 0, come nello script rimosso (`dip or 0`).
    -- Snapshot 2026-12-08: nessuna cella vuota (0 righe); il coalesce resta
    -- come guardia. Non e' un NULL: cambiarlo sarebbe un cambio di dato.
    coalesce(
        cast_bigint("dipendenti 2023"),
        cast_bigint("dipendenti 2024"),
        cast_bigint("dipendenti 2025"),
        0
    ) AS n_dipendenti
FROM raw_input
WHERE upper(normalize_string(coalesce("CODICE_CCNL", "CODICE_CONTRATTO"))) <> ''
  AND nullif(upper(normalize_string("SIGLA_PROVINCIA")), '') IS NOT NULL
  AND upper(normalize_string("SESSO")) IN ('F', 'M')

-- CNEL applicazione CCNL — CLEAN
-- RAW = workbook originale, foglio "1 - dati quantitativi".
-- Il foglio è wide (una colonna per anno e metrica): qui si fa l'unpivot a
-- una riga per CCNL × anno. 2018-2022 hanno solo datori/dipendenti; dal 2023
-- ci sono anche F e M. La colonna "n° dipendenti 2026" è ignorata (fuori
-- perimetro 2018-2025, come nello script precedente).

WITH src AS (
    SELECT * FROM raw_input
),
long AS (
    SELECT
        upper(normalize_string("CCNL id")) AS codice_ccnl,
        normalize_string("Settore privato e pubblico - sottosezione") AS sottosezione,
        lower(normalize_string("status")) AS status,
        lower(normalize_string("tipo CCNL")) AS tipo_ccnl,
        normalize_string("CCNL titolo") AS titolo,
        normalize_string("firmatari datoriali") AS firmatari_datoriali,
        normalize_string("firmatari sindacali") AS firmatari_sindacali,
        2018 AS anno,
        cast_bigint("n° datori di lavoro 2018") AS n_datori,
        cast_bigint("n° dipendenti 2018") AS n_dipendenti,
        NULL::BIGINT AS n_dipendenti_f,
        NULL::BIGINT AS n_dipendenti_m,
        normalize_string("filtri su conto annuale PPAA") AS filtri_conto_annuale_ppaa,
        (nullif(trim("filtri su conto annuale PPAA"), '') IS NOT NULL) AS is_conto_annuale_ppaa,
        normalize_string("fonte dei dati e altre note") AS fonte_note
    FROM src
    UNION ALL
    SELECT upper(normalize_string("CCNL id")),
           normalize_string("Settore privato e pubblico - sottosezione"),
           lower(normalize_string("status")),
           lower(normalize_string("tipo CCNL")),
           normalize_string("CCNL titolo"),
           normalize_string("firmatari datoriali"),
           normalize_string("firmatari sindacali"),
           2019,
           cast_bigint("n° datori di lavoro 2019"),
           cast_bigint("n° dipendenti 2019"),
           NULL::BIGINT,
           NULL::BIGINT,
           normalize_string("filtri su conto annuale PPAA"),
           (nullif(trim("filtri su conto annuale PPAA"), '') IS NOT NULL),
           normalize_string("fonte dei dati e altre note")
    FROM src
    UNION ALL
    SELECT upper(normalize_string("CCNL id")),
           normalize_string("Settore privato e pubblico - sottosezione"),
           lower(normalize_string("status")),
           lower(normalize_string("tipo CCNL")),
           normalize_string("CCNL titolo"),
           normalize_string("firmatari datoriali"),
           normalize_string("firmatari sindacali"),
           2020,
           cast_bigint("n° datori di lavoro 2020"),
           cast_bigint("n° dipendenti 2020"),
           NULL::BIGINT,
           NULL::BIGINT,
           normalize_string("filtri su conto annuale PPAA"),
           (nullif(trim("filtri su conto annuale PPAA"), '') IS NOT NULL),
           normalize_string("fonte dei dati e altre note")
    FROM src
    UNION ALL
    SELECT upper(normalize_string("CCNL id")),
           normalize_string("Settore privato e pubblico - sottosezione"),
           lower(normalize_string("status")),
           lower(normalize_string("tipo CCNL")),
           normalize_string("CCNL titolo"),
           normalize_string("firmatari datoriali"),
           normalize_string("firmatari sindacali"),
           2021,
           cast_bigint("n° datori di lavoro  2021"),  -- doppio spazio nell'header CNEL
           cast_bigint("n° dipendenti 2021"),
           NULL::BIGINT,
           NULL::BIGINT,
           normalize_string("filtri su conto annuale PPAA"),
           (nullif(trim("filtri su conto annuale PPAA"), '') IS NOT NULL),
           normalize_string("fonte dei dati e altre note")
    FROM src
    UNION ALL
    SELECT upper(normalize_string("CCNL id")),
           normalize_string("Settore privato e pubblico - sottosezione"),
           lower(normalize_string("status")),
           lower(normalize_string("tipo CCNL")),
           normalize_string("CCNL titolo"),
           normalize_string("firmatari datoriali"),
           normalize_string("firmatari sindacali"),
           2022,
           cast_bigint("n° datori di lavoro 2022"),
           cast_bigint("n° dipendenti 2022"),
           NULL::BIGINT,
           NULL::BIGINT,
           normalize_string("filtri su conto annuale PPAA"),
           (nullif(trim("filtri su conto annuale PPAA"), '') IS NOT NULL),
           normalize_string("fonte dei dati e altre note")
    FROM src
    UNION ALL
    SELECT upper(normalize_string("CCNL id")),
           normalize_string("Settore privato e pubblico - sottosezione"),
           lower(normalize_string("status")),
           lower(normalize_string("tipo CCNL")),
           normalize_string("CCNL titolo"),
           normalize_string("firmatari datoriali"),
           normalize_string("firmatari sindacali"),
           2023,
           cast_bigint("n° datori di lavoro 2023"),
           cast_bigint("n° dipendenti 2023"),
           cast_bigint("n° dipendenti F 2023"),
           cast_bigint("n° dipendenti M 2023"),
           normalize_string("filtri su conto annuale PPAA"),
           (nullif(trim("filtri su conto annuale PPAA"), '') IS NOT NULL),
           normalize_string("fonte dei dati e altre note")
    FROM src
    UNION ALL
    SELECT upper(normalize_string("CCNL id")),
           normalize_string("Settore privato e pubblico - sottosezione"),
           lower(normalize_string("status")),
           lower(normalize_string("tipo CCNL")),
           normalize_string("CCNL titolo"),
           normalize_string("firmatari datoriali"),
           normalize_string("firmatari sindacali"),
           2024,
           cast_bigint("n° datori di lavoro 2024"),
           cast_bigint("n° dipendenti 2024"),
           cast_bigint("n° dipendenti F 2024"),
           cast_bigint("n° dipendenti M 2024"),
           normalize_string("filtri su conto annuale PPAA"),
           (nullif(trim("filtri su conto annuale PPAA"), '') IS NOT NULL),
           normalize_string("fonte dei dati e altre note")
    FROM src
    UNION ALL
    SELECT upper(normalize_string("CCNL id")),
           normalize_string("Settore privato e pubblico - sottosezione"),
           lower(normalize_string("status")),
           lower(normalize_string("tipo CCNL")),
           normalize_string("CCNL titolo"),
           normalize_string("firmatari datoriali"),
           normalize_string("firmatari sindacali"),
           2025,
           cast_bigint("n° datori di lavoro 2025"),
           cast_bigint("n° dipendenti 2025"),
           cast_bigint("n° dipendenti F 2025"),
           cast_bigint("n° dipendenti M 2025"),
           normalize_string("filtri su conto annuale PPAA"),
           (nullif(trim("filtri su conto annuale PPAA"), '') IS NOT NULL),
           normalize_string("fonte dei dati e altre note")
    FROM src
)
SELECT
    codice_ccnl,
    sottosezione,
    status,
    tipo_ccnl,
    titolo,
    firmatari_datoriali,
    firmatari_sindacali,
    anno,
    n_datori,
    n_dipendenti,
    n_dipendenti_f,
    n_dipendenti_m,
    filtri_conto_annuale_ppaa,
    is_conto_annuale_ppaa,
    fonte_note
FROM long
WHERE codice_ccnl IS NOT NULL
  AND codice_ccnl <> ''
  AND anno IS NOT NULL

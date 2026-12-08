-- CNEL registro CCNL/AEC — CLEAN
-- Fonte: documento-riepilogativo-testi-depositati.xlsx, foglio "1 - tutti i codici".
-- RAW = workbook originale; qui si mappano gli header CNEL e si normalizzano
-- spazi (le celle contengono doppi spazi e un newline) e flag "Sì"/"No".

SELECT
    upper(normalize_string("CCNL id")) AS codice_ccnl,
    nullif(regexp_replace(normalize_string("Settore privato - sottosezione"), '\s+', ' ', 'g'), '') AS sottosezione,
    lower(nullif(regexp_replace(normalize_string("status"), '\s+', ' ', 'g'), '')) AS status,
    lower(nullif(regexp_replace(normalize_string("tipo CCNL"), '\s+', ' ', 'g'), '')) AS tipo_ccnl,
    nullif(regexp_replace(normalize_string("CCNL titolo"), '\s+', ' ', 'g'), '') AS titolo,
    nullif(regexp_replace(normalize_string("firmatari datoriali"), '\s+', ' ', 'g'), '') AS firmatari_datoriali,
    nullif(regexp_replace(normalize_string("firmatari sindacali"), '\s+', ' ', 'g'), '') AS firmatari_sindacali,
    nullif(regexp_replace(normalize_string("firmatari sindacali su tavolo separato con i soli datoriali"), '\s+', ' ', 'g'), '') AS firmatari_sindacali_tavolo_separato,
    nullif(regexp_replace(normalize_string("firmatari sindacali per adesione con i soli datoriali"), '\s+', ' ', 'g'), '') AS firmatari_sindacali_adesione,
    CASE lower(normalize_string("dirigenti"))
        WHEN 'sì' THEN true WHEN 'si' THEN true WHEN 's' THEN true
        WHEN 'true' THEN true WHEN '1' THEN true WHEN 'yes' THEN true
        WHEN 'no' THEN false WHEN 'false' THEN false WHEN '0' THEN false
        ELSE NULL
    END AS is_dirigenti,
    CASE lower(normalize_string("confindustria"))
        WHEN 'sì' THEN true WHEN 'si' THEN true WHEN 's' THEN true
        WHEN 'true' THEN true WHEN '1' THEN true WHEN 'yes' THEN true
        WHEN 'no' THEN false WHEN 'false' THEN false WHEN '0' THEN false
        ELSE NULL
    END AS confindustria,
    CASE lower(normalize_string("Confapi"))
        WHEN 'sì' THEN true WHEN 'si' THEN true WHEN 's' THEN true
        WHEN 'true' THEN true WHEN '1' THEN true WHEN 'yes' THEN true
        WHEN 'no' THEN false WHEN 'false' THEN false WHEN '0' THEN false
        ELSE NULL
    END AS confapi,
    CASE lower(normalize_string("confcommercio"))
        WHEN 'sì' THEN true WHEN 'si' THEN true WHEN 's' THEN true
        WHEN 'true' THEN true WHEN '1' THEN true WHEN 'yes' THEN true
        WHEN 'no' THEN false WHEN 'false' THEN false WHEN '0' THEN false
        ELSE NULL
    END AS confcommercio,
    CASE lower(normalize_string("Confesercenti"))
        WHEN 'sì' THEN true WHEN 'si' THEN true WHEN 's' THEN true
        WHEN 'true' THEN true WHEN '1' THEN true WHEN 'yes' THEN true
        WHEN 'no' THEN false WHEN 'false' THEN false WHEN '0' THEN false
        ELSE NULL
    END AS confesercenti,
    CASE lower(normalize_string("confartigianato cna casa"))
        WHEN 'sì' THEN true WHEN 'si' THEN true WHEN 's' THEN true
        WHEN 'true' THEN true WHEN '1' THEN true WHEN 'yes' THEN true
        WHEN 'no' THEN false WHEN 'false' THEN false WHEN '0' THEN false
        ELSE NULL
    END AS confartigianato_cna_casa,
    CASE lower(normalize_string("legacoop confcooperative agci"))
        WHEN 'sì' THEN true WHEN 'si' THEN true WHEN 's' THEN true
        WHEN 'true' THEN true WHEN '1' THEN true WHEN 'yes' THEN true
        WHEN 'no' THEN false WHEN 'false' THEN false WHEN '0' THEN false
        ELSE NULL
    END AS legacoop_confcooperative_agci,
    CASE lower(normalize_string("CGIL CISL UIL"))
        WHEN 'sì' THEN true WHEN 'si' THEN true WHEN 's' THEN true
        WHEN 'true' THEN true WHEN '1' THEN true WHEN 'yes' THEN true
        WHEN 'no' THEN false WHEN 'false' THEN false WHEN '0' THEN false
        ELSE NULL
    END AS cgil_cisl_uil,
    CASE lower(normalize_string("Confsal"))
        WHEN 'sì' THEN true WHEN 'si' THEN true WHEN 's' THEN true
        WHEN 'true' THEN true WHEN '1' THEN true WHEN 'yes' THEN true
        WHEN 'no' THEN false WHEN 'false' THEN false WHEN '0' THEN false
        ELSE NULL
    END AS confsal,
    CASE lower(normalize_string("Cisal"))
        WHEN 'sì' THEN true WHEN 'si' THEN true WHEN 's' THEN true
        WHEN 'true' THEN true WHEN '1' THEN true WHEN 'yes' THEN true
        WHEN 'no' THEN false WHEN 'false' THEN false WHEN '0' THEN false
        ELSE NULL
    END AS cisal,
    CASE lower(normalize_string("UGL"))
        WHEN 'sì' THEN true WHEN 'si' THEN true WHEN 's' THEN true
        WHEN 'true' THEN true WHEN '1' THEN true WHEN 'yes' THEN true
        WHEN 'no' THEN false WHEN 'false' THEN false WHEN '0' THEN false
        ELSE NULL
    END AS ugl
FROM raw_input
WHERE upper(normalize_string("CCNL id")) IS NOT NULL
  AND upper(normalize_string("CCNL id")) <> ''

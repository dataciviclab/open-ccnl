"""Fonti dati per la dashboard Open CCNL.

Wrappa lab_connectors.duckdb.queries con @st.cache_data.
Risoluzione: GCS (dati sincronizzati dalla pipeline) o out/data/ locale
(auto-detect).
"""

from __future__ import annotations

from pathlib import Path

import streamlit as st
from lab_connectors.duckdb.queries import (
    detect_local_root,
)
from lab_connectors.duckdb.queries import (
    load_mart_table as _load_mart_table,
)

ROOT = Path(__file__).parent.parent
PREFIX = "open-ccnl/"
YEAR = 2026
LOCAL_ROOT = detect_local_root(repo_root=ROOT)

SLUG_APPLICAZIONE = "ccnl_applicazione"
SLUG_METADATA = "ccnl_metadata"
SLUG_TERRITORIO = "ccnl_territorio"
SLUG_ARGOMENTI = "ccnl_argomenti"
SLUG_ANALISI = "ccnl_analisi"

TERRITORIO_ANNO = 2025
_CODICI_NON_CCNL = ("CPUB", "CDIV")


@st.cache_data(ttl=3600, show_spinner=False)
def load_mart(slug: str, table: str, year: int = YEAR):
    """Carica un singolo mart table (cached 1h)."""
    return _load_mart_table(slug, table, year, prefix=PREFIX, local_root=LOCAL_ROOT)


# ── Views di comodo sulle pagine ────────────────────────────────────

@st.cache_data(ttl=3600, show_spinner=False)
def intelligence():
    """Mart intelligence: 1 riga per CCNL con peso, storia e argomenti."""
    return load_mart(SLUG_ANALISI, "mart_ccnl_intelligence")


@st.cache_data(ttl=3600, show_spinner=False)
def totali_anno():
    """Totali per anno con flag pa_inclusa e quote donne corrette."""
    return load_mart(SLUG_APPLICAZIONE, "mart_ccnl_totali_anno")


@st.cache_data(ttl=3600, show_spinner=False)
def classifica():
    """Classifica omogenea sull'ultimo anno con PA."""
    return load_mart(SLUG_APPLICAZIONE, "mart_ccnl_classifica")


@st.cache_data(ttl=3600, show_spinner=False)
def argomenti_stats():
    return load_mart(SLUG_ARGOMENTI, "mart_argomenti_stats")


@st.cache_data(ttl=3600, show_spinner=False)
def codici_pivot():
    return load_mart(SLUG_ARGOMENTI, "mart_codici_pivot")


@st.cache_data(ttl=3600, show_spinner=False)
def mercati():
    return load_mart(SLUG_APPLICAZIONE, "mart_ccnl_mercati")


@st.cache_data(ttl=3600, show_spinner=False)
def regioni():
    """Mart regione (run 2026, colonna anno = 2023–2025), senza CPUB/CDIV."""
    df = load_mart(SLUG_TERRITORIO, "mart_ccnl_regione")
    return df[~df["codice_ccnl"].isin(_CODICI_NON_CCNL)].reset_index(drop=True)


@st.cache_data(ttl=3600, show_spinner=False)
def province():
    """Sintesi provincia da mart_ccnl_provincia, esclusi CPUB/CDIV."""
    df = load_mart(SLUG_TERRITORIO, "mart_ccnl_provincia")
    df = df[~df["codice_ccnl"].isin(_CODICI_NON_CCNL)]
    out = df.groupby(["anno", "sigla_provincia"], as_index=False).agg(
        provincia=("provincia", "first"),
        regione=("regione", "first"),
        n_dipendenti=("n_dipendenti", "sum"),
        n_dipendenti_f=("n_dipendenti_f", "sum"),
        n_dipendenti_m=("n_dipendenti_m", "sum"),
        n_codici_ccnl=("codice_ccnl", "nunique"),
    )
    out["quota_dipendenti_f"] = out["n_dipendenti_f"] / out[
        "n_dipendenti"
    ].where(out["n_dipendenti"] > 0)
    return out.sort_values(["anno", "sigla_provincia"]).reset_index(drop=True)


@st.cache_data(ttl=3600, show_spinner=False)
def rinnovi():
    """Radar rinnovi: ultimo accordo per codice su tutte le tipologie."""
    return load_mart(SLUG_METADATA, "mart_ccnl_rinnovi")


from lab_connectors.formatters import fmt_eur, fmt_num, fmt_pct  # noqa: E402

__all__ = [
    "intelligence",
    "totali_anno",
    "classifica",
    "argomenti_stats",
    "codici_pivot",
    "rinnovi",
    "mercati",
    "regioni",
    "province",
    "load_mart",
    "SLUG_METADATA",
    "SLUG_APPLICAZIONE",
    "TERRITORIO_ANNO",
    "fmt_eur",
    "fmt_num",
    "fmt_pct",
]

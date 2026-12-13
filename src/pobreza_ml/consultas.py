"""Funciones para consultar la base de datos DuckDB de la ENIGH 2024.

La ruta de la base se toma de la variable de entorno DB (definida en .envrc
o en docker-compose.yml). Si no existe, se usa la ruta por defecto del proyecto.
"""

import os
from pathlib import Path

import duckdb
import pandas as pd

RUTA_POR_DEFECTO = Path(__file__).resolve().parents[2] / "data/db/enigh.duckdb"
DB_PATH = Path(os.environ.get("DB", RUTA_POR_DEFECTO))


def myquery(sql: str, parametros: list | None = None) -> pd.DataFrame:
    """Ejecuta una consulta SQL sobre la base DuckDB y devuelve un DataFrame.

    La conexión se abre en modo de solo lectura y se cierra al terminar.

    Parámetros
    ----------
    sql : str
        Consulta SQL a ejecutar, por ejemplo "SELECT * FROM model.hogares_pobreza".
    parametros : list, opcional
        Valores para los signos ? de la consulta. Nunca se concatenan al texto SQL.

    Regresa
    -------
    pd.DataFrame
        Resultado de la consulta.
    """
    with duckdb.connect(str(DB_PATH), read_only=True) as con:
        return con.execute(sql, parametros or []).df()
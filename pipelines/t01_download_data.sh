#!/usr/bin/env bash
set -e

# Fuente: INEGI, Encuesta Nacional de Ingresos y Gastos de los Hogares (ENIGH) 2024, Nueva serie
# Tabla: concentradohogar (un renglón por hogar)
URL="https://www.inegi.org.mx/contenidos/programas/enigh/nc/2024/microdatos/enigh2024_ns_concentradohogar_csv.zip"

mkdir -p data/raw

# Descargar el zip
curl -fL --retry 3 "$URL" -o data/raw/concentradohogar.zip

# Descomprimir el CSV en data/raw
unzip -o data/raw/concentradohogar.zip -d data/raw

# Borrar el zip, ya no se necesita
rm data/raw/concentradohogar.zip

echo "Datos descargados en data/raw/concentradohogar.csv"
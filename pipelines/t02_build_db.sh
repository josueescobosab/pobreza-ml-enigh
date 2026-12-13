#!/usr/bin/env bash
set -e

mkdir -p data/db

# Utilizar la ruta configurada en el ambiente (.envrc o docker-compose.yml)
: "${DB:?La variable DB no está definida, ¿ya hiciste direnv allow?}"

# Reconstruir desde una base vacía para no conservar tablas de versiones anteriores
rm -f "$DB"

duckdb -bail "$DB" -f sql/01_raw.sql
duckdb -bail "$DB" -f sql/02_clean.sql
duckdb -bail "$DB" -f sql/03_model.sql

echo "Base de datos construida correctamente en $DB"
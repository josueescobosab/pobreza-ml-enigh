CREATE SCHEMA IF NOT EXISTS raw;

CREATE OR REPLACE TABLE raw.concentradohogar AS
SELECT *
FROM read_csv('data/raw/concentradohogar.csv', all_varchar = true);
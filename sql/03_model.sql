CREATE SCHEMA IF NOT EXISTS model;

-- Tabla para el modelo: un renglón por hogar, con las variables predictoras (X)
-- y la variable objetivo (pobre).
-- Líneas de pobreza por ingresos (CONEVAL), agosto 2024, mensuales por persona:
--   rural: 3,296.89   urbano: 4,564.96
CREATE OR REPLACE TABLE model.hogares_pobreza AS
SELECT
    folioviv,
    foliohog,
    factor,

    -- Variables predictoras (X)
    entidad,
    tam_localidad,
    CASE WHEN tam_localidad = 4 THEN 1 ELSE 0 END AS rural,
    estrato_socio,
    clase_hogar,
    sexo_jefe,
    edad_jefe,
    educa_jefe,
    integrantes,
    menores,
    personas_65_mas,
    ocupados,
    perceptores_ingreso,

    -- Ingreso mensual por persona: solo para construir la variable objetivo, NO es predictor
    ingreso_corriente_trim / 3 / integrantes AS ingreso_pc_mensual,

    -- Variable objetivo (y): 1 = hogar en pobreza por ingresos, 0 = no
    CASE
        WHEN tam_localidad = 4 AND ingreso_corriente_trim / 3 / integrantes < 3296.89 THEN 1
        WHEN tam_localidad < 4 AND ingreso_corriente_trim / 3 / integrantes < 4564.96 THEN 1
        ELSE 0
    END AS pobre
FROM clean.hogares;
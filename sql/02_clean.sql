CREATE SCHEMA IF NOT EXISTS clean;

CREATE OR REPLACE TABLE clean.hogares AS
SELECT
    -- Identificadores y factor de expansión
    folioviv,
    foliohog,
    factor::INTEGER AS factor,

    -- Ubicación
    LEFT(ubica_geo, 2) AS entidad,
    tam_loc::INTEGER AS tam_localidad,
    est_socio::INTEGER AS estrato_socio,

    -- Características del hogar
    clase_hog::INTEGER AS clase_hogar,
    sexo_jefe::INTEGER AS sexo_jefe,
    edad_jefe::INTEGER AS edad_jefe,
    educa_jefe::INTEGER AS educa_jefe,
    tot_integ::INTEGER AS integrantes,
    hombres::INTEGER AS hombres,
    mujeres::INTEGER AS mujeres,
    mayores::INTEGER AS mayores,
    menores::INTEGER AS menores,
    p12_64::INTEGER AS personas_12_64,
    p65mas::INTEGER AS personas_65_mas,
    ocupados::INTEGER AS ocupados,
    percep_ing::INTEGER AS perceptores_ingreso,

    -- Ingreso: solo para construir la variable objetivo, NO es predictor
    ing_cor::DOUBLE AS ingreso_corriente_trim
FROM raw.concentradohogar;
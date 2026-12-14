# pobreza-ml-enigh
Repositorio - Clasificación de hogares en pobreza con Machine Learning (ENIGH 2024)
# Predicción de pobreza por ingresos en hogares mexicanos (ENIGH 2024)

Modelos de machine learning que identifican hogares en pobreza por ingresos a partir de características observables del hogar, **sin usar su ingreso**, con datos de la Encuesta Nacional de Ingresos y Gastos de los Hogares (ENIGH) 2024 del INEGI.

## Motivación

Los programas sociales necesitan identificar a los hogares que requieren apoyo, pero el ingreso es difícil de verificar: se reporta de forma incompleta y cambia con el tiempo. Este proyecto explora si características fáciles de observar (tamaño y composición del hogar, escolaridad del jefe, estrato socioeconómico, entidad) permiten aproximar quién está en pobreza por ingresos, y qué tan bien lo hacen distintos modelos.

## Resultados principales

![Comparación de modelos](reports/figuras/comparacion_modelos.png)

| Modelo | Precisión (Pobre) | Recall (Pobre) | F1 (Pobre) | F1 macro |
|---|---|---|---|---|
| KNN | 0.697 | 0.454 | 0.550 | 0.712 |
| Árbol de decisión | 0.650 | 0.387 | 0.485 | 0.673 |
| **Random Forest** | 0.524 | **0.776** | **0.626** | **0.721** |

- **Random Forest identifica al 78% de los hogares pobres**, frente a 45% de KNN y 39% del árbol de decisión. Es el modelo más adecuado cuando la prioridad es no excluir hogares pobres de un programa social.
- **Hay un intercambio entre precisión y recall**: KNN se equivoca menos al señalar un hogar como pobre, pero deja fuera a más de la mitad. Elegir entre ambos es una decisión de política pública, no solo técnica.
- **Las variables más importantes** son el número de integrantes y de menores en el hogar, el estrato socioeconómico y la escolaridad del jefe del hogar.
- En la exploración, la pobreza por ingresos va de **43.2% en hogares cuyo jefe no tiene instrucción a 1.8% con posgrado**, y alcanza **59.9% en Chiapas**.

## Datos

- **ENIGH 2024, tabla `concentradohogar`** (INEGI): 91,414 hogares.
- **Líneas de pobreza por ingresos** (CONEVAL, agosto 2024): $3,296.89 rural y $4,564.96 urbano, mensuales por persona.
- Un hogar se clasifica como pobre si su ingreso corriente mensual per cápita está por debajo de la línea correspondiente a su localidad.

Los datos no se incluyen en el repositorio; se descargan con el pipeline.

## Estructura del repositorio

```
├── pipelines/          # scripts de descarga de datos y construcción de la base
├── sql/                # capas raw → clean → model en DuckDB
├── src/pobreza_ml/     # módulo de Python: consultas y evaluación de modelos
├── notebooks/
│   ├── nb01_exploracion.ipynb   # análisis exploratorio
│   └── nb02_modelos.ipynb       # KNN, árbol de decisión y Random Forest
└── reports/figuras/    # gráficas exportadas
```

## Cómo reproducirlo

Requisitos: [uv](https://docs.astral.sh/uv/), [direnv](https://direnv.net/), la CLI de [DuckDB](https://duckdb.org/), `curl` y `unzip`.

```bash
git clone https://github.com/josueescobosab/pobreza-ml-enigh.git
cd pobreza-ml-enigh
uv sync --locked            # instala las dependencias exactas
direnv allow                # define la variable DB y activa el entorno
bash pipelines/t01_download_data.sh   # descarga la ENIGH 2024
bash pipelines/t02_build_db.sh        # construye la base en DuckDB
uv run jupyter lab                    # abre los notebooks
```

## Herramientas

Python 3.13 · DuckDB · SQL · pandas · scikit-learn · matplotlib · uv · Git

## Limitaciones

- La pobreza se mide solo por ingresos y de forma simplificada (sin escalas de equivalencia); no equivale a la medición multidimensional oficial.
- Solo se usan características del jefe del hogar, no del resto de los integrantes ni de la vivienda.
- Random Forest usó pesos balanceados entre clases y los otros modelos no.
- Los modelos se entrenaron con la muestra sin ponderar por el factor de expansión.

## Siguientes pasos

- Ajuste de hiperparámetros con validación cruzada.
- Incorporar variables de vivienda y de todos los integrantes del hogar.
- Exponer el mejor modelo mediante una API.

## Autor

Josué Escobosa · Maestría en Ciencia de Datos y Políticas Públicas, Tecnológico de Monterrey
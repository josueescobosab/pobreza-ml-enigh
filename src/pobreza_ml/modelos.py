"""Funciones para evaluar modelos de clasificación de pobreza por ingresos."""

import matplotlib.pyplot as plt
import pandas as pd
from sklearn.metrics import (
    ConfusionMatrixDisplay,
    accuracy_score,
    f1_score,
    precision_score,
    recall_score,
)

ETIQUETAS = ["No pobre", "Pobre"]


def evaluar_modelo(modelo, X_test: pd.DataFrame, y_test: pd.Series, nombre: str) -> dict:
    """Evalúa un modelo entrenado sobre el conjunto de prueba.

    Muestra la matriz de confusión y regresa las principales métricas,
    calculadas para la clase Pobre (1) y como promedio macro.

    Parámetros
    
    modelo :
        Modelo o Pipeline de scikit-learn ya entrenado (con .fit).
    X_test : pd.DataFrame
        Variables predictoras del conjunto de prueba.
    y_test : pd.Series
        Valores reales de la variable objetivo (0 = no pobre, 1 = pobre).
    nombre : str
        Nombre del modelo, para el título de la gráfica y la tabla de resultados.

    Regresa

    dict
        Diccionario con accuracy, precision, recall y f1 de la clase Pobre, y f1 macro.
    """
    pred = modelo.predict(X_test)

    ConfusionMatrixDisplay.from_predictions(y_test, pred, display_labels=ETIQUETAS, cmap="Blues")
    plt.title(f"Matriz de confusión: {nombre}")
    plt.show()

    return {
        "modelo": nombre,
        "accuracy": round(accuracy_score(y_test, pred), 3),
        "precision_pobre": round(precision_score(y_test, pred, zero_division=0), 3),
        "recall_pobre": round(recall_score(y_test, pred), 3),
        "f1_pobre": round(f1_score(y_test, pred), 3),
        "f1_macro": round(f1_score(y_test, pred, average="macro"), 3),
    }
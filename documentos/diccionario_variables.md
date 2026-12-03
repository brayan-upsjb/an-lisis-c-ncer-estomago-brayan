# Diccionario de variables — Análisis de Cáncer de Estómago

Fuente del archivo: Kaggle (`cancer_data.csv`, 35 tipos de cáncer y 11 variables).

| Variable | Tipo | Descripción |
| :--- | :--- | :--- |
| `cancer_type` | Categórica nominal | Tipo o localización anatómica del cáncer (en este proyecto se filtra `Stomach`). |
| `new_cases_number` | Numérica discreta | Número de casos nuevos reportados. |
| `new_cases_rank` | Numérica ordinal / ranking | Posición o ranking del tipo de cáncer según el número de casos nuevos. |
| `new_case_percent` | Numérica continua | Porcentaje de casos nuevos correspondiente al tipo de cáncer. |
| `new_cases_cum_risk` | Numérica continua | Riesgo acumulado de casos nuevos. |
| `Deaths.Number` | Numérica discreta | Número de muertes reportadas asociadas al tipo de cáncer. |
| `death_rank` | Numérica ordinal / ranking | Posición o ranking según el número de muertes. |
| `death_percentage` | Numérica continua | Porcentaje de muertes correspondiente al tipo de cáncer. |
| `Deaths_cum_risk` | Numérica continua | Riesgo acumulado de mortalidad. |
| `risk_of_prevalence_5yr` | Numérica discreta | Prevalencia estimada a 5 años (número de casos prevalentes). |
| `per100k_5yr_prevalence` | Numérica continua | Tasa de prevalencia a 5 años por cada 100,000 habitantes. |

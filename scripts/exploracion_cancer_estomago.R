# Script inicial de exploración y filtrado: Cáncer de estómago
# Autor: Brayan Jesus Quispe Gutierrez

library(readr)
library(dplyr)

# 1. Cargar la base de datos desde la carpeta datos/ del repositorio
# (Si corres el script fuera del directorio del repositorio, usa la ruta local como respaldo)
ruta_repo <- "datos/cancer_data.csv"
ruta_local <- "C:/Users/BRAYAN/Downloads/archive/cancer_data.csv"

datos_cancer <- if (file.exists(ruta_repo)) {
  read_csv(ruta_repo, show_col_types = FALSE)
} else {
  read_csv(ruta_local, show_col_types = FALSE)
}

# 2. Revisar nombres de columnas y estructura general
names(datos_cancer)
glimpse(datos_cancer)

# 3. Filtrar el registro correspondiente a cáncer de estómago (Stomach)
datos_estomago <- datos_cancer %>%
  filter(grepl("stomach|gastric", cancer_type, ignore.case = TRUE))

print(datos_estomago)

# 4. Seleccionar todas las variables de incidencia, mortalidad y prevalencia a 5 años
resumen_estomago <- datos_estomago %>%
  select(
    cancer_type,
    new_cases_number,
    new_cases_rank,
    new_case_percent,
    new_cases_cum_risk,
    `Deaths.Number`,
    death_rank,
    death_percentage,
    Deaths_cum_risk,
    risk_of_prevalence_5yr,
    per100k_5yr_prevalence
  )

print(resumen_estomago)

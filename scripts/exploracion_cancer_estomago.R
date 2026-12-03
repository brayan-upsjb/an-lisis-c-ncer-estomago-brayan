# Script inicial de exploración y filtrado: Cáncer de estómago
# Autor: Brayan Jesus Quispe Gutierrez

library(readr)
library(dplyr)

# 1. Cargar la base de datos desde la carpeta datos/
datos_cancer <- read_csv("datos/cancer_data.csv", show_col_types = FALSE)

# 2. Revisar nombres de columnas y estructura general
names(datos_cancer)
glimpse(datos_cancer)

# 3. Ver los tipos de cáncer disponibles (ajusta el nombre de columna si es distinto)
# unique(datos_cancer$tipo_de_cancer)

# 4. Filtrar registros vinculados a estómago
# datos_estomago <- datos_cancer %>%
#   filter(grepl("stomach|gastric|estomago|estómago", tipo_de_cancer, ignore.case = TRUE))
#
# print(datos_estomago)

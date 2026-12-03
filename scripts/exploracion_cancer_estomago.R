# Script de exploracion, filtrado, tablas resumen y grafico: Cancer de estomago
# Autor: Brayan Jesus Quispe Gutierrez

library(readr)
library(dplyr)
library(ggplot2)

# 1. Cargar la base de datos desde la carpeta datos/ del repositorio o ruta local
ruta_repo <- "datos/cancer_data.csv"
ruta_local <- "C:/Users/BRAYAN/Downloads/archive/cancer_data.csv"

cancer_data <- if (file.exists(ruta_repo)) {
  read_csv(ruta_repo, show_col_types = FALSE)
} else {
  read_csv(ruta_local, show_col_types = FALSE)
}

# 2. Revisar nombres de columnas y estructura general
names(datos_cancer <- cancer_data)
glimpse(cancer_data)

# 3. Filtrar el registro correspondiente a cancer de estomago (Stomach)
datos_estomago <- cancer_data %>%
  filter(grepl("stomach|gastric", cancer_type, ignore.case = TRUE))

print(datos_estomago)

# 4. Exportar tablas resumen a resultados/
dir.create("resultados", showWarnings = FALSE)

tabla_estomago <- datos_estomago %>%
  select(
    cancer_type,
    new_cases_number,
    new_cases_rank,
    new_case_percent,
    new_cases_cum_risk,
    matches("^deaths.*number$", ignore.case = TRUE),
    death_rank,
    death_percentage,
    matches("^deaths_cum_risk$", ignore.case = TRUE),
    risk_of_prevalence_5yr,
    per100k_5yr_prevalence
  )

write_csv(tabla_estomago, "resultados/resumen_cancer_estomago.csv")

top10_incidencia <- cancer_data %>%
  arrange(desc(new_cases_number)) %>%
  slice_head(n = 10) %>%
  select(
    cancer_type,
    new_cases_number,
    new_cases_rank,
    new_case_percent,
    matches("^deaths.*number$", ignore.case = TRUE),
    death_rank,
    death_percentage,
    per100k_5yr_prevalence
  )

write_csv(top10_incidencia, "resultados/top10_incidencia_y_mortalidad.csv")

# 5. Generar y guardar grafico comparativo en graficos/
dir.create("graficos", showWarnings = FALSE)

datos_grafico <- cancer_data %>%
  arrange(desc(new_cases_number)) %>%
  slice_head(n = 10) %>%
  mutate(
    es_estomago = ifelse(grepl("stomach|gastric", cancer_type, ignore.case = TRUE), "Stomach", "Other cancers"),
    cancer_type = reorder(cancer_type, new_cases_number)
  )

grafico_casos <- ggplot(datos_grafico, aes(x = cancer_type, y = new_cases_number, fill = es_estomago)) +
  geom_col() +
  coord_flip() +
  scale_fill_manual(values = c("Stomach" = "#D95F02", "Other cancers" = "#7570B3")) +
  labs(
    title = "Top 10 cancer types by new cases (highlighting Stomach)",
    subtitle = "Stomach ranks 6th in new cases (60,222) and 6th in deaths (53,253)",
    x = "Cancer type",
    y = "Number of new cases",
    fill = "Category"
  ) +
  theme_minimal()

ggsave(
  filename = "graficos/top10_new_cases_stomach.png",
  plot = grafico_casos,
  width = 8,
  height = 5,
  dpi = 300
)

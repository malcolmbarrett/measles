library(tidyverse)
cases_year <- readr::read_csv('https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2025/2025-06-24/cases_year.csv')
regions <- cases_year$region |>
  unique()
rm(cases_year)

if (!dir.exists("reports/")) {
  dir.create("reports/")
}


# render the quarto document by region
render_quarto <- function(region) {
  quarto::quarto_render(
    "report.qmd",
    output_file = glue::glue("{region}_report.html"),
    execute_params = list(region = region)
  )
}

walk(regions, render_quarto)

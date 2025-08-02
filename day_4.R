library(tidyverse)
cases_year <- readr::read_csv('https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2025/2025-06-24/cases_year.csv')
regions <- cases_year$region |>
  unique()

render_quarto <- function(region) {
  quarto::quarto_render(
    "report.qmd",
    output_file = glue::glue("{region}_report.html"),
    execute_params = list(region = region),
    # Each region needs its own output directory to prevent overwriting
    # of plot images when rendering multiple reports sequentially
    quarto_args = c("--output-dir", region)
  )
}

walk(regions, render_quarto)

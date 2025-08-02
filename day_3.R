library(tidyverse)
cases_year <- readr::read_csv('https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2025/2025-06-24/cases_year.csv')

# sum of all case types and population by region and year
regional_incidence <- cases_year |>
  group_by(region, year) |>
  summarise(
    across(
      c(measles_lab_confirmed:measles_clinical, rubella_lab_confirmed:rubella_clinical, total_population),
      sum
    ),
    .groups = "drop"
  ) |>
  mutate(
    total_measles = measles_lab_confirmed + measles_epi_linked + measles_clinical,
    total_rubella = rubella_lab_confirmed + rubella_epi_linked + rubella_clinical,
    incidence_measles = (total_measles / total_population) * 1000000,
    incidence_rubella  = (total_rubella / total_population) * 1000000
  )


# plot the regional incidence * 1000000
regional_incidence |>
  ggplot(aes(year, incidence_measles, color = region)) +
  geom_line()

# fit a regression model for all regions of measles_total ~ splines::ns(year, df = 3)


# predict for years 2026-2030

# plot them

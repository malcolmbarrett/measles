cases_year <- readr::read_csv('https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2025/2025-06-24/cases_year.csv')
library(tidyverse)
cases_year |>
  summarize(n_iso3 = n_distinct(iso3), n_countries = n_distinct(country), n_year = n_distinct(year))

cases_year |>
  group_by(country) |>
  summarize(n_year = n_distinct(year)) |>
  arrange(n_year)

cases_year |>
  filter(is.na(country))

cases_year |>
  mutate(
    sum_of_cols = measles_lab_confirmed + measles_epi_linked + measles_clinical,
    is_the_same = sum_of_cols == measles_total
  ) |>
  summarize(all_true = all(is_the_same))


cases_year |>
  ggplot(aes(x = year, y = measles_incidence_rate_per_1000000_total_population, color = country)) +
  geom_line() +
  geom_point() +
  theme(legend.position = "none") +
  #scale_y_log10() +
  ylab("incidence rate")

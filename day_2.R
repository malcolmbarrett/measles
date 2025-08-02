library(tidyverse)
cases_year <- readr::read_csv('https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2025/2025-06-24/cases_year.csv')

countries <- cases_year |>
  filter(measles_incidence_rate_per_1000000_total_population > 2500) |>
  pull(country) |>
  unique()

high_lines <- cases_year |>
  mutate(high_incidence = measles_incidence_rate_per_1000000_total_population > 2500) |>
  filter(country %in% countries)

low_lines <- cases_year |>
  mutate(high_incidence = measles_incidence_rate_per_1000000_total_population > 2500) |>
  filter(!(country %in% countries))

`%nin%` <- Negate(`%in%`)

cases_year |>
  mutate(high_incidence = measles_incidence_rate_per_1000000_total_population > 2500) |>
  filter(country %nin% countries)

any(low_lines$country == "Magonolia", na.rm = TRUE)

low_lines |>
  ggplot(aes(x = year, y = measles_incidence_rate_per_1000000_total_population, group = country)) +
  geom_line(color = "grey60") +
  geom_line(data = high_lines, mapping = aes(color = country)) +
  theme(legend.position = "none") +
  ylab("incidence rate") +
  theme_minimal(base_size = 14) +
  theme(legend.position = "bottom")


plot_highest_incidence <- function(variable, rate) {
  countries <- cases_year |>
    filter({{ variable }} > rate) |>
    pull(country) |>
    unique()

  high_lines <- cases_year |>
    mutate(high_incidence = {{ variable }} > rate) |>
    filter(country %in% countries)

  low_lines <- cases_year |>
    mutate(high_incidence = {{ variable }} > rate) |>
    filter(!(country %in% countries))

  `%nin%` <- Negate(`%in%`)

  cases_year |>
    mutate(high_incidence = {{ variable }} > rate) |>
    filter(country %nin% countries)

  any(low_lines$country == "Magonolia", na.rm = TRUE)

  low_lines |>
    ggplot(aes(x = year, y = {{ variable }}, group = country)) +
    geom_line(color = "grey60") +
    geom_line(data = high_lines, mapping = aes(color = country)) +
    theme(legend.position = "none") +
    ylab("incidence rate") +
    theme_minimal(base_size = 14) +
    theme(legend.position = "bottom")
}

plot_highest_incidence(
  measles_incidence_rate_per_1000000_total_population,
  rate = 2500
)

plot_highest_incidence(
  rubella_incidence_rate_per_1000000_total_population,
  rate = 200
)



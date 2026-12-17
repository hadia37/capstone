#Estimating the impact of New Jersey's exit from RGGI on CO2 emissions
#Pre-treatment period: 2009-2011 (exit in 2012)
#Donor states: RGGI states that were members within pre-treatment period
    #Connecticut
    #Delaware
    #Maine
    #Maryland
    #Massachusetts
    #New Hampshire
    #New York
    #Rhode Island
    #Vermont
#Predictor variables: 
  # 1. monthly electricity generation mix percentage of natural gas, coal, nuclear
  # 2. annual heating and cooling degree days (HDD/CDD)
  # 3. monthly total electricity generation
  # 4. average pre-treatment emissions (historical emissions lag)

#Downloading data
#&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz
library(httr)
library(jsonlite)
library(tidyverse)

####Monthly electricity generation by fuel####
##Separate batches for All fuels, NG, and all coal products. A: Jan 2000-Dec 2007, B: Jan 2008-Dec 2016, and C: Jan 2017-Dec 2024
##Million British Thermal Units or MMBTU

##AllfuelsA
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=ALL&facets[location][]=AK&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CO&facets[location][]=CT&facets[location][]=DC&facets[location][]=DE&facets[location][]=FL&facets[location][]=GA&facets[location][]=HI&facets[location][]=IA&facets[location][]=ID&facets[location][]=IL&facets[location][]=IN&facets[location][]=KS&facets[location][]=KY&facets[location][]=LA&facets[location][]=MA&facets[location][]=MD&facets[location][]=ME&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=MT&facets[location][]=NC&facets[location][]=ND&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NM&facets[location][]=NV&facets[location][]=NY&facets[location][]=OH&facets[location][]=OK&facets[location][]=OR&facets[location][]=PA&facets[location][]=RI&facets[location][]=SC&facets[location][]=SD&facets[location][]=TN&facets[location][]=TX&facets[location][]=UT&facets[location][]=VA&facets[location][]=VT&facets[location][]=WA&facets[location][]=WI&facets[location][]=WV&facets[location][]=WY&facets[sectorid][]=99&start=2001-01&end=2008-12&sort[0][column]=location&sort[0][direction]=asc&sort[1][column]=period&sort[1][direction]=asc&sort[2][column]=fueltypeid&sort[2][direction]=asc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

AllfuelsA <- data$response$data
head(AllfuelsA)

##AllfuelsB
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=ALL&facets[location][]=AK&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CO&facets[location][]=CT&facets[location][]=DC&facets[location][]=DE&facets[location][]=FL&facets[location][]=GA&facets[location][]=HI&facets[location][]=IA&facets[location][]=ID&facets[location][]=IL&facets[location][]=IN&facets[location][]=KS&facets[location][]=KY&facets[location][]=LA&facets[location][]=MA&facets[location][]=MD&facets[location][]=ME&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=MT&facets[location][]=NC&facets[location][]=ND&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NM&facets[location][]=NV&facets[location][]=NY&facets[location][]=OH&facets[location][]=OK&facets[location][]=OR&facets[location][]=PA&facets[location][]=RI&facets[location][]=SC&facets[location][]=SD&facets[location][]=TN&facets[location][]=TX&facets[location][]=UT&facets[location][]=VA&facets[location][]=VT&facets[location][]=WA&facets[location][]=WI&facets[location][]=WV&facets[location][]=WY&facets[sectorid][]=99&start=2009-01&end=2016-12&sort[0][column]=location&sort[0][direction]=asc&sort[1][column]=period&sort[1][direction]=asc&sort[2][column]=fueltypeid&sort[2][direction]=asc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

AllfuelsB <- data$response$data
head(AllfuelsB)

##AllfuelsC
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=ALL&facets[location][]=AK&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CO&facets[location][]=CT&facets[location][]=DC&facets[location][]=DE&facets[location][]=FL&facets[location][]=GA&facets[location][]=HI&facets[location][]=IA&facets[location][]=ID&facets[location][]=IL&facets[location][]=IN&facets[location][]=KS&facets[location][]=KY&facets[location][]=LA&facets[location][]=MA&facets[location][]=MD&facets[location][]=ME&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=MT&facets[location][]=NC&facets[location][]=ND&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NM&facets[location][]=NV&facets[location][]=NY&facets[location][]=OH&facets[location][]=OK&facets[location][]=OR&facets[location][]=PA&facets[location][]=RI&facets[location][]=SC&facets[location][]=SD&facets[location][]=TN&facets[location][]=TX&facets[location][]=UT&facets[location][]=VA&facets[location][]=VT&facets[location][]=WA&facets[location][]=WI&facets[location][]=WV&facets[location][]=WY&facets[sectorid][]=99&start=2017-01&end=2024-12&sort[0][column]=location&sort[0][direction]=asc&sort[1][column]=period&sort[1][direction]=asc&sort[2][column]=fueltypeid&sort[2][direction]=asc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

AllfuelsC <- data$response$data
head(AllfuelsC)

##Combine
Allfuels <- bind_rows(AllfuelsA, AllfuelsB, AllfuelsC) |>
  arrange(stateDescription, period) |>
  distinct() |>
  rename(total_gen = "consumption-for-eg-btu")

##NGA
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=NG&facets[location][]=AK&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CO&facets[location][]=CT&facets[location][]=DC&facets[location][]=DE&facets[location][]=FL&facets[location][]=GA&facets[location][]=HI&facets[location][]=IA&facets[location][]=ID&facets[location][]=IL&facets[location][]=IN&facets[location][]=KS&facets[location][]=KY&facets[location][]=LA&facets[location][]=MA&facets[location][]=MD&facets[location][]=ME&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=MT&facets[location][]=NC&facets[location][]=ND&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NM&facets[location][]=NV&facets[location][]=NY&facets[location][]=OH&facets[location][]=OK&facets[location][]=OR&facets[location][]=PA&facets[location][]=RI&facets[location][]=SC&facets[location][]=SD&facets[location][]=TN&facets[location][]=TX&facets[location][]=UT&facets[location][]=VA&facets[location][]=VT&facets[location][]=WA&facets[location][]=WI&facets[location][]=WV&facets[location][]=WY&facets[sectorid][]=99&start=2000-01&end=2008-12&sort[0][column]=location&sort[0][direction]=asc&sort[1][column]=period&sort[1][direction]=asc&sort[2][column]=fueltypeid&sort[2][direction]=asc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

NGA <- data$response$data
head(NGA)

##NGB
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=NG&facets[location][]=AK&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CO&facets[location][]=CT&facets[location][]=DC&facets[location][]=DE&facets[location][]=FL&facets[location][]=GA&facets[location][]=IA&facets[location][]=ID&facets[location][]=IL&facets[location][]=IN&facets[location][]=KS&facets[location][]=KY&facets[location][]=LA&facets[location][]=MA&facets[location][]=MD&facets[location][]=ME&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=MT&facets[location][]=NC&facets[location][]=ND&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NM&facets[location][]=NV&facets[location][]=NY&facets[location][]=OH&facets[location][]=OK&facets[location][]=OR&facets[location][]=PA&facets[location][]=RI&facets[location][]=SC&facets[location][]=SD&facets[location][]=TN&facets[location][]=TX&facets[location][]=UT&facets[location][]=VA&facets[location][]=VT&facets[location][]=WA&facets[location][]=WI&facets[location][]=WV&facets[location][]=WY&facets[sectorid][]=99&start=2009-01&end=2016-12&sort[0][column]=location&sort[0][direction]=asc&sort[1][column]=period&sort[1][direction]=asc&sort[2][column]=fueltypeid&sort[2][direction]=asc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

NGB <- data$response$data
head(NGB)

##NGC
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=NG&facets[location][]=AK&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CO&facets[location][]=CT&facets[location][]=DC&facets[location][]=DE&facets[location][]=FL&facets[location][]=GA&facets[location][]=IA&facets[location][]=ID&facets[location][]=IL&facets[location][]=IN&facets[location][]=KS&facets[location][]=KY&facets[location][]=LA&facets[location][]=MA&facets[location][]=MD&facets[location][]=ME&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=MT&facets[location][]=NC&facets[location][]=ND&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NM&facets[location][]=NV&facets[location][]=NY&facets[location][]=OH&facets[location][]=OK&facets[location][]=OR&facets[location][]=PA&facets[location][]=RI&facets[location][]=SC&facets[location][]=SD&facets[location][]=TN&facets[location][]=TX&facets[location][]=UT&facets[location][]=VA&facets[location][]=VT&facets[location][]=WA&facets[location][]=WI&facets[location][]=WV&facets[location][]=WY&facets[sectorid][]=99&start=2017-01&end=2024-12&sort[0][column]=location&sort[0][direction]=asc&sort[1][column]=period&sort[1][direction]=asc&sort[2][column]=fueltypeid&sort[2][direction]=asc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

NGC <- data$response$data
head(NGC)

##Combine
NG <- bind_rows(NGA, NGB, NGC) |>
  arrange(stateDescription, period) |>
  distinct() |>
  rename(NG_gen = "consumption-for-eg-btu")

##AllcoalA
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=COW&facets[location][]=AK&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CO&facets[location][]=CT&facets[location][]=DE&facets[location][]=FL&facets[location][]=GA&facets[location][]=HI&facets[location][]=IA&facets[location][]=ID&facets[location][]=IL&facets[location][]=IN&facets[location][]=KS&facets[location][]=KY&facets[location][]=LA&facets[location][]=MA&facets[location][]=MD&facets[location][]=ME&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=MT&facets[location][]=NC&facets[location][]=ND&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NM&facets[location][]=NV&facets[location][]=NY&facets[location][]=OH&facets[location][]=OK&facets[location][]=OR&facets[location][]=PA&facets[location][]=RI&facets[location][]=SC&facets[location][]=SD&facets[location][]=TN&facets[location][]=TX&facets[location][]=UT&facets[location][]=VA&facets[location][]=WA&facets[location][]=WI&facets[location][]=WV&facets[location][]=WY&facets[sectorid][]=99&start=2000-01&end=2008-12&sort[0][column]=location&sort[0][direction]=asc&sort[1][column]=period&sort[1][direction]=asc&sort[2][column]=fueltypeid&sort[2][direction]=asc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

AllcoalA <- data$response$data
head(AllcoalA)

##AllcoalB
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=COW&facets[location][]=AK&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CO&facets[location][]=CT&facets[location][]=DE&facets[location][]=FL&facets[location][]=GA&facets[location][]=HI&facets[location][]=IA&facets[location][]=ID&facets[location][]=IL&facets[location][]=IN&facets[location][]=KS&facets[location][]=KY&facets[location][]=LA&facets[location][]=MA&facets[location][]=MD&facets[location][]=ME&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=MT&facets[location][]=NC&facets[location][]=ND&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NM&facets[location][]=NV&facets[location][]=NY&facets[location][]=OH&facets[location][]=OK&facets[location][]=OR&facets[location][]=PA&facets[location][]=RI&facets[location][]=SC&facets[location][]=SD&facets[location][]=TN&facets[location][]=TX&facets[location][]=UT&facets[location][]=VA&facets[location][]=WA&facets[location][]=WI&facets[location][]=WV&facets[location][]=WY&facets[sectorid][]=99&start=2009-01&end=2016-12&sort[0][column]=location&sort[0][direction]=asc&sort[1][column]=period&sort[1][direction]=asc&sort[2][column]=fueltypeid&sort[2][direction]=asc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

AllcoalB <- data$response$data
head(AllcoalB)

##AllcoalC
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=COW&facets[location][]=AK&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CO&facets[location][]=CT&facets[location][]=DE&facets[location][]=FL&facets[location][]=GA&facets[location][]=IA&facets[location][]=ID&facets[location][]=IL&facets[location][]=IN&facets[location][]=KS&facets[location][]=KY&facets[location][]=LA&facets[location][]=MA&facets[location][]=MD&facets[location][]=ME&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=MT&facets[location][]=NC&facets[location][]=ND&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NM&facets[location][]=NV&facets[location][]=NY&facets[location][]=OH&facets[location][]=OK&facets[location][]=PA&facets[location][]=RI&facets[location][]=SC&facets[location][]=SD&facets[location][]=TN&facets[location][]=TX&facets[location][]=UT&facets[location][]=VA&facets[location][]=WA&facets[location][]=WI&facets[location][]=WV&facets[location][]=WY&facets[sectorid][]=99&start=2017-01&end=2024-12&sort[0][column]=location&sort[0][direction]=asc&sort[1][column]=period&sort[1][direction]=asc&sort[2][column]=fueltypeid&sort[2][direction]=asc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

AllcoalC <- data$response$data
head(AllcoalC)

##Combine
Allcoal <- bind_rows(AllcoalA, AllcoalB, AllcoalC) |>
  arrange(stateDescription, period) |>
  distinct() |>
  rename(coal_gen = "consumption-for-eg-btu")

##NuclearA
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=NUC&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CT&facets[location][]=FL&facets[location][]=GA&facets[location][]=IA&facets[location][]=IL&facets[location][]=KS&facets[location][]=LA&facets[location][]=MA&facets[location][]=MD&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=NC&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NY&facets[location][]=OH&facets[location][]=PA&facets[location][]=SC&facets[location][]=TN&facets[location][]=TX&facets[location][]=VA&facets[location][]=VT&facets[location][]=WA&facets[location][]=WI&facets[sectorid][]=99&start=2008-09&end=2016-08&sort[0][column]=period&sort[0][direction]=desc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

NuclearA <- data$response$data
head(NuclearA)

##NuclearB
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=NUC&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CT&facets[location][]=FL&facets[location][]=GA&facets[location][]=IA&facets[location][]=IL&facets[location][]=KS&facets[location][]=LA&facets[location][]=MA&facets[location][]=MD&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=NC&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NY&facets[location][]=OH&facets[location][]=PA&facets[location][]=SC&facets[location][]=TN&facets[location][]=TX&facets[location][]=VA&facets[location][]=WA&facets[location][]=WI&facets[sectorid][]=99&start=2016-09&end=2024-08&sort[0][column]=period&sort[0][direction]=desc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

NuclearB <- data$response$data
head(NuclearB)

##NuclearC
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=NUC&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CT&facets[location][]=FL&facets[location][]=GA&facets[location][]=IL&facets[location][]=KS&facets[location][]=LA&facets[location][]=MD&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=NC&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NY&facets[location][]=OH&facets[location][]=PA&facets[location][]=SC&facets[location][]=TN&facets[location][]=TX&facets[location][]=VA&facets[location][]=WA&facets[location][]=WI&facets[sectorid][]=99&start=2024-09&end=2026-08&sort[0][column]=period&sort[0][direction]=desc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

NuclearC <- data$response$data
head(NuclearC)

##Combine
Nuclear <- bind_rows(NuclearA, NuclearB, NuclearC) |>
  arrange(stateDescription, period) |>
  distinct() |>
  rename(nuclear_gen = "consumption-for-eg-btu")

##Calculate Fuel Percentages
elec_gen_fuel <- Allfuels |>
  left_join(
    Allcoal |>
      select(stateDescription, period, coal_gen),
    by = c("stateDescription", "period")
  ) |>
  left_join(
    NG |>
      select(stateDescription, period, NG_gen),
    by = c("stateDescription", "period")
  ) |>
  left_join(
    Nuclear |>
      select(stateDescription, period, nuclear_gen),
    by = c("stateDescription", "period")
  ) |>
  mutate(
    coal_gen = as.numeric(coal_gen),
    NG_gen = as.numeric(NG_gen),
    nuclear_gen = as.numeric(nuclear_gen),
    total_gen = as.numeric(total_gen)
    ) |>
  mutate(
    coal_gen = replace_na(coal_gen, 0),
    NG_gen = replace_na(NG_gen, 0),
    nuclear_gen = replace_na(nuclear_gen, 0)
  )
elec_gen_fuel <- elec_gen_fuel |>
  mutate(
    coal_share = coal_gen / total_gen,
    NG_share = NG_gen / total_gen,
    nuclear_share = nuclear_gen / total_gen,
    coal_pct = 100 * coal_gen / total_gen,
    NG_pct = 100 * NG_gen / total_gen,
    nuclear_pct = 100 * nuclear_gen / total_gen,
  )
head(elec_gen_fuel)
#### end ####

####Monthly total electricity generation####
##MMBTU

#Divide total generation by population from indicator data
Pop <- read.csv("AnnualPopulation.csv")
names(Pop) <- sub("^X", "", names(Pop))
population_long <- Pop |>
  pivot_longer(
    cols = starts_with("20"), #years
    names_to = "year",
    values_to = "population"
  )
population_long <- population_long |>
  mutate(
    population = parse_number(population),
    population = as.numeric(population),
    population_raw = 1000 * population,
    year = as.integer(year)
  ) |>
  select(State, year, population_raw)
head(population_long)

elec_per_cap <- Allfuels |>
  mutate(
    year = as.integer(substr(period, 1, 4))
  ) |>
  left_join(population_long, by = c("location"="State", "year"="year")) |>
  mutate(
    total_gen = as.numeric(total_gen),
    gen_per_capita = total_gen / population_raw
  )

#### end ####

####Annual HDD/CDD####
##Degree days
HDD <- read.csv("AnnualHDD.csv")
names(HDD) <- sub("^X", "", names(HDD))
HDD_long <- HDD |>
  pivot_longer(
    cols = starts_with("20"), #years
    names_to = "year",
    values_to = "Heating_degree_days"
  ) |>
  mutate(
    Heating_degree_days = parse_number(Heating_degree_days)
  )
head(HDD_long)

CDD <- read.csv("AnnualCDD.csv")
names(CDD) <- sub("^X", "", names(CDD))
CDD_long <- CDD |>
  pivot_longer(
    cols = starts_with("20"), #years
    names_to = "year",
    values_to = "Cooling_degree_days"
  )|>
  mutate(
    Cooling_degree_days = parse_number(Cooling_degree_days)
  )
head(CDD_long)
##### end #####

####Annual CO2 emissions from electric power####
##Thousand metric tons CO2

##Emissions
emissions <- read.csv("CO2_electricpower.csv")
names(emissions) <- sub("^X", "", names(emissions))
emissions_long <- emissions |>
  pivot_longer(
    cols = starts_with("20"), #years
    names_to = "year",
    #names_transform = list(year = as.integer),
    values_to = "emissions"
  )|>
  mutate(
    emissions = parse_number(emissions),
    emissions = as.numeric(emissions)
  )
head(emissions_long)

##Historical average lags (one average for exit, one for re-entry)
pre_treatment_emissions_exit <- emissions_long |>
  filter(year >= 2009, year <= 2011) |>
  group_by(State) |> 
  summarise(
    avg_emissions_09_11 = mean(emissions, na.rm = TRUE) 
  )
pre_treatment_emissions_reentry <- emissions_long |>
  filter(year >= 2012, year <= 2019) |>
  group_by(State) |> 
  summarise(
    avg_emissions_12_19 = mean(emissions, na.rm = TRUE) 
  )
pre_treatment_emissions_launch <- emissions_long |>
  filter(year >= 2001, year <= 2008) |>
  group_by(State) |> 
  summarise(
    avg_emissions_01_08 = mean(emissions, na.rm = TRUE) 
  )

#### end ####

#Not using below

####Monthly electricity generation by sector####
##Separate batches for All sectors and Industrial. A: Sept 2008-Aug2016, B: Sept 2016-Aug 2024, and C:Sept 2024-Aug 2026
##Million British Thermal Units or MMBTU

##AllsectorsA
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=ALL&facets[location][]=AK&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CO&facets[location][]=CT&facets[location][]=DC&facets[location][]=DE&facets[location][]=FL&facets[location][]=GA&facets[location][]=HI&facets[location][]=IA&facets[location][]=ID&facets[location][]=IL&facets[location][]=IN&facets[location][]=KS&facets[location][]=KY&facets[location][]=LA&facets[location][]=MA&facets[location][]=MD&facets[location][]=ME&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=MT&facets[location][]=NC&facets[location][]=ND&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NM&facets[location][]=NV&facets[location][]=NY&facets[location][]=OH&facets[location][]=OK&facets[location][]=OR&facets[location][]=PA&facets[location][]=RI&facets[location][]=SC&facets[location][]=SD&facets[location][]=TN&facets[location][]=TX&facets[location][]=UT&facets[location][]=VA&facets[location][]=VT&facets[location][]=WA&facets[location][]=WI&facets[location][]=WV&facets[location][]=WY&facets[sectorid][]=99&start=2008-09&end=2016-08&sort[0][column]=location&sort[0][direction]=asc&sort[1][column]=period&sort[1][direction]=asc&sort[2][column]=fueltypeid&sort[2][direction]=asc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

AllsectorsA <- data$response$data
head(AllsectorsA)

##AllsectorsB
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=ALL&facets[location][]=AK&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CO&facets[location][]=CT&facets[location][]=DC&facets[location][]=DE&facets[location][]=FL&facets[location][]=GA&facets[location][]=HI&facets[location][]=IA&facets[location][]=ID&facets[location][]=IL&facets[location][]=IN&facets[location][]=KS&facets[location][]=KY&facets[location][]=LA&facets[location][]=MA&facets[location][]=MD&facets[location][]=ME&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=MT&facets[location][]=NC&facets[location][]=ND&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NM&facets[location][]=NV&facets[location][]=NY&facets[location][]=OH&facets[location][]=OK&facets[location][]=OR&facets[location][]=PA&facets[location][]=RI&facets[location][]=SC&facets[location][]=SD&facets[location][]=TN&facets[location][]=TX&facets[location][]=UT&facets[location][]=VA&facets[location][]=VT&facets[location][]=WA&facets[location][]=WI&facets[location][]=WV&facets[location][]=WY&facets[sectorid][]=99&start=2016-09&end=2024-08&sort[0][column]=location&sort[0][direction]=asc&sort[1][column]=period&sort[1][direction]=asc&sort[2][column]=fueltypeid&sort[2][direction]=asc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

AllsectorsB <- data$response$data
head(AllsectorsB)

##AllsectorsC
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=ALL&facets[location][]=AK&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CO&facets[location][]=CT&facets[location][]=DC&facets[location][]=DE&facets[location][]=FL&facets[location][]=GA&facets[location][]=HI&facets[location][]=IA&facets[location][]=ID&facets[location][]=IL&facets[location][]=IN&facets[location][]=KS&facets[location][]=KY&facets[location][]=LA&facets[location][]=MA&facets[location][]=MD&facets[location][]=ME&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=MT&facets[location][]=NC&facets[location][]=ND&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NM&facets[location][]=NV&facets[location][]=NY&facets[location][]=OH&facets[location][]=OK&facets[location][]=OR&facets[location][]=PA&facets[location][]=RI&facets[location][]=SC&facets[location][]=SD&facets[location][]=TN&facets[location][]=TX&facets[location][]=UT&facets[location][]=VA&facets[location][]=VT&facets[location][]=WA&facets[location][]=WI&facets[location][]=WV&facets[location][]=WY&facets[sectorid][]=99&start=2024-09&end=2026-08&sort[0][column]=location&sort[0][direction]=asc&sort[1][column]=period&sort[1][direction]=asc&sort[2][column]=fueltypeid&sort[2][direction]=asc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

AllsectorsC <- data$response$data
head(AllsectorsC)

##Combine
Allsectors <- bind_rows(AllsectorsA, AllsectorsB, AllsectorsC) |>
  arrange(stateDescription, period) |>
  distinct() |>
  rename(total_gen = "consumption-for-eg-btu")

##IndustrialsectorA
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=NG&facets[location][]=AK&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CO&facets[location][]=CT&facets[location][]=DC&facets[location][]=DE&facets[location][]=FL&facets[location][]=GA&facets[location][]=HI&facets[location][]=IA&facets[location][]=ID&facets[location][]=IL&facets[location][]=IN&facets[location][]=KS&facets[location][]=KY&facets[location][]=LA&facets[location][]=MA&facets[location][]=MD&facets[location][]=ME&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=MT&facets[location][]=NC&facets[location][]=ND&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NM&facets[location][]=NV&facets[location][]=NY&facets[location][]=OH&facets[location][]=OK&facets[location][]=OR&facets[location][]=PA&facets[location][]=RI&facets[location][]=SC&facets[location][]=SD&facets[location][]=TN&facets[location][]=TX&facets[location][]=UT&facets[location][]=VA&facets[location][]=VT&facets[location][]=WA&facets[location][]=WI&facets[location][]=WV&facets[location][]=WY&facets[sectorid][]=99&start=2008-09&end=2016-08&sort[0][column]=location&sort[0][direction]=asc&sort[1][column]=period&sort[1][direction]=asc&sort[2][column]=fueltypeid&sort[2][direction]=asc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

IndustrialsectorA <- data$response$data
head(IndustrialsectorA)

##IndustrialsectorB
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=NG&facets[location][]=AK&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CO&facets[location][]=CT&facets[location][]=DC&facets[location][]=DE&facets[location][]=FL&facets[location][]=GA&facets[location][]=IA&facets[location][]=ID&facets[location][]=IL&facets[location][]=IN&facets[location][]=KS&facets[location][]=KY&facets[location][]=LA&facets[location][]=MA&facets[location][]=MD&facets[location][]=ME&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=MT&facets[location][]=NC&facets[location][]=ND&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NM&facets[location][]=NV&facets[location][]=NY&facets[location][]=OH&facets[location][]=OK&facets[location][]=OR&facets[location][]=PA&facets[location][]=RI&facets[location][]=SC&facets[location][]=SD&facets[location][]=TN&facets[location][]=TX&facets[location][]=UT&facets[location][]=VA&facets[location][]=VT&facets[location][]=WA&facets[location][]=WI&facets[location][]=WV&facets[location][]=WY&facets[sectorid][]=99&start=2016-09&end=2024-08&sort[0][column]=location&sort[0][direction]=asc&sort[1][column]=period&sort[1][direction]=asc&sort[2][column]=fueltypeid&sort[2][direction]=asc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

IndustrialsectorB <- data$response$data
head(IndustrialsectorB)

##IndustrialsectorC
url <- "https://api.eia.gov/v2/electricity/electric-power-operational-data/data/?frequency=monthly&data[0]=consumption-for-eg-btu&facets[fueltypeid][]=ALL&facets[location][]=AK&facets[location][]=AL&facets[location][]=AR&facets[location][]=AZ&facets[location][]=CA&facets[location][]=CO&facets[location][]=CT&facets[location][]=DC&facets[location][]=DE&facets[location][]=FL&facets[location][]=GA&facets[location][]=HI&facets[location][]=IA&facets[location][]=ID&facets[location][]=IL&facets[location][]=IN&facets[location][]=KS&facets[location][]=KY&facets[location][]=LA&facets[location][]=MA&facets[location][]=MD&facets[location][]=ME&facets[location][]=MI&facets[location][]=MN&facets[location][]=MO&facets[location][]=MS&facets[location][]=MT&facets[location][]=NC&facets[location][]=ND&facets[location][]=NE&facets[location][]=NH&facets[location][]=NJ&facets[location][]=NM&facets[location][]=NV&facets[location][]=NY&facets[location][]=OH&facets[location][]=OK&facets[location][]=OR&facets[location][]=PA&facets[location][]=RI&facets[location][]=SC&facets[location][]=SD&facets[location][]=TN&facets[location][]=TX&facets[location][]=UT&facets[location][]=VA&facets[location][]=VT&facets[location][]=WA&facets[location][]=WI&facets[location][]=WV&facets[location][]=WY&facets[sectorid][]=99&start=2024-09&end=2026-08&sort[0][column]=location&sort[0][direction]=asc&sort[1][column]=period&sort[1][direction]=asc&sort[2][column]=fueltypeid&sort[2][direction]=asc&offset=0&length=5000&api_key=hrk9FD7QcBQGJ7CBdPwJRzcQtctrbdfbqNqtwthz"
response <- GET(url)
content_json <- content(response, as = "text")
data <- fromJSON(content_json)
str(data)

IndustrialsectorC <- data$response$data
head(IndustrialsectorC)

##Combine
Industrialsector <- bind_rows(IndustrialsectorA, IndustrialsectorB, IndustrialsectorC) |>
  arrange(stateDescription, period) |>
  distinct() |>
  rename(Industrial_gen = "consumption-for-eg-btu")

##Calculate Industrial percentage
elec_gen_sector <- Allsectors |>
  left_join(
    Industrialsector |>
      select(stateDescription, period, Industrial_gen),
    by = c("stateDescription", "period")
  ) |>
  mutate(
    Industrial_gen = as.numeric(Industrial_gen),
    total_gen = as.numeric(total_gen)
  ) |>
  mutate(
    Industrial_gen = replace_na(Industrial_gen, 0),
  )
elec_gen_sector <- elec_gen_sector |>
  mutate(
    Industrial_share = Industrial_gen / total_gen,
    Industrial_pct = 100 * Industrial_gen / total_gen,
  )
head(elec_gen_sector)
#### end ####

####Natural gas prices####
##Nominal dollars per Thousand Cubic Feet

gasprices <- read.csv("NGPrices_ElectricPower.csv", check.names = FALSE)
citygate_NG_price <- read.csv("NGPrices_Citygate.csv", check.names = FALSE)
head(gasprices)
head(citygate_NG_price)

gasprices_long <- gasprices |>
  pivot_longer(
    cols = -Date,
    names_to = "State",
    values_to = "NG_price"
  ) |>
  mutate(
    Date = my(Date),
    year = year(Date),
    NG_price = as.numeric(NG_price)
  )

citygate_long <- citygate_NG_price |>
  pivot_longer(
    cols = -Date,
    names_to = "State",
    values_to = "citygate_NG_price"
  ) |>
  mutate(
    Date = my(Date),
    year = year(Date),
    citygate_NG_price = as.numeric(citygate_NG_price)
  )

#### end ####


#Creating SCM exit panel
library(Synth)
library(SCtools)
library(lubridate)
####Making one panel with selected variables by state (select years and RGGI states)####
datapanel <- elec_gen_fuel |> #selecting needed variables and repeat annual values for all 12 months
  select(location, stateDescription, period, coal_pct, NG_pct, nuclear_pct) |>
  mutate(period = ym(period),
         year = year(period)
         )|>
  left_join(
    Allfuels |>
      mutate(period = ym(period),
             total_gen = as.numeric(total_gen)) |>
      select(location, period, total_gen),
    by = c("location", "period")
  )|>
  left_join(
    HDD_long|>
      mutate(year = as.numeric(year),
             Heating_degree_days = as.numeric(Heating_degree_days)
             ) |>
      select(State, year, Heating_degree_days),
    by = c("location" = "State", "year"="year")
  )|>
  left_join(
    CDD_long|>
      mutate(year = as.numeric(year),
             Cooling_degree_days = as.numeric(Cooling_degree_days)
             ) |>
      select(State, year, Cooling_degree_days),
    by = c("location" = "State", "year"="year")
  )|>
  left_join(
    emissions_long |>
      mutate(year = as.numeric(year),
             emissions = as.numeric(emissions)
             ) |>
      select(State, year, emissions),
    by = c("location" = "State", "year"="year")
  )|>
  left_join(
    pre_treatment_emissions_exit |>
      select(State, avg_emissions_09_11),
    by = c("location" = "State")
  )|>
  left_join(
    pre_treatment_emissions_reentry |>
      select(State, avg_emissions_12_19),
    by = c("location" = "State")
  ) |>
  left_join(
    pre_treatment_emissions_launch |>
      select(State, avg_emissions_01_08),
    by = c("location" = "State")
  ) 
datapanel <- datapanel|>
  group_by(stateDescription) |>
  mutate(state_id = cur_group_id(),
         state_id = as.numeric(state_id)) |>
  ungroup()

#Aggregate by year
annual_panel <- datapanel |>
  group_by(state_id, stateDescription, year) |>
  summarise(
    coal_pct = mean(coal_pct, na.rm = TRUE),
    NG_pct = mean(NG_pct, na.rm = TRUE),
    nuclear_pct = mean(nuclear_pct, na.rm = TRUE),
    total_gen = sum(total_gen, na.rm = TRUE),
    Heating_degree_days = first(Heating_degree_days),
    Cooling_degree_days = first(Cooling_degree_days),
    emissions = first(emissions),
    avg_emissions_09_11 = first(avg_emissions_09_11),
    avg_emissions_12_19 = first(avg_emissions_12_19),
    avg_emissions_01_08 = first(avg_emissions_01_08),
    .groups = "drop"
  )

annual_panel <- annual_panel |>
  mutate(
    covid = ifelse(year %in% c(2020, 2021), 1, 0),
    recession_2008 = ifelse(year %in% c(2008, 2009), 1, 0)
  )

write.csv(annual_panel, "Emissions SCM Data Panel.csv")

#### end ####

#Creating exit panel: includes all RGGI states but SCM removes PJM states (Maryland and Delaware)
exit_panel <- annual_panel[annual_panel$stateDescription %in% c("Connecticut", "Delaware", "Maine", "Maryland", "Massachusetts", "New Hampshire", "New Jersey", "New York", "Rhode Island", "Vermont"), ]
exit_panel <- as.data.frame(exit_panel)

#Analysis
####Running synth####
exit_dataprep <- dataprep(
  foo = exit_panel,
                          # the predictor variables to be used in the model
                          predictors = c("coal_pct", "NG_pct", "nuclear_pct", "total_gen",
                                         "avg_emissions_09_11", "Heating_degree_days", "Cooling_degree_days"),
                          
                          predictors.op = "mean",  # operation to be applied on the predictors
                          
                          time.predictors.prior = 2009:2011,  # time period for the predictors
                          
                          dependent = 10,  # the dependent variable
                          
                          unit.variable = 1,  # the variable representing the unit of observation
                          
                          unit.names.variable = 2,  # the variable representing the names of the units
                          
                          time.variable = 3,  # the variable representing the time period
                          
                          treatment.identifier = 31,  # the identifier for the treatment group/NJ
                          
                          controls.identifier = c(7, 20, 22, 30, 33, 40, 46),  # the identifiers for the control groups, exlcudes MD and DE
                          
                          time.optimize.ssr = 2009:2011,  # the time period over which the sum of squared residuals (SSR) is minimized to estimate the weights
                          
                          time.plot = 2009:2024  # the time period for the plot
)
exit_dataprep$X0
exit_dataprep$X1
exit_dataprep$Z0
exit_dataprep$Z1

exit_synth <- synth(data.prep.obj = exit_dataprep,
                   method = "BFGS" #   set optim() to use the BFGS quasi-Newton algorithm. 
)
exit_synth$loss.v  #loss.v is the MSPE

exit_treatment_effect <- exit_dataprep$Y1plot - (exit_dataprep$Y0plot %*% exit_synth$solution.w)
exit_treatment_effect

#Tables of weights and SCM plots
exit.tables <- synth.tab(dataprep.res = exit_dataprep,
                          synth.res    = exit_synth
)
exit.tables$tab.pred   #   compares pre-treatment predictor values for the treated unit, the synthetic control unit, and the whole donor pool
exit.tables$tab.v   #   shows the weight corresponding to each predictor
exit.tables$tab.w   #   shows the weight corresponding to each potential control unit

#### end ####

#### SCM Plots ####
path.plot(synth.res = exit_synth,
          dataprep.res = exit_dataprep,
          Ylab = "CO2 emissions from electrcty consumption (Thousand metric tons)",
          Xlab = "year",
          Ylim = c(0,25),
          Legend = c("New Jersey", "synthetic New Jersey"),
          Legend.position = "bottomright"
)
abline(v   = 2012,
       lty = 2)

#aka treatment effect

gaps.plot(synth.res = exit_synth,
          dataprep.res = exit_dataprep,
          Ylab = "Effect of RGGI exit on CO2 emissions (Thousand metric tons)",
          Xlab = "year",
          Ylim = c(-5,10),
          Main = NA
)
abline(v   = 2012,
       lty = 2)

#### end ####

#### Placebo tests ####
#Conducts synth but changes treated state to each UNtreated state
exit_donors <- c(7, 20, 22, 30, 31, 33, 40, 46)

exit_placebo_store <- matrix(NA, nrow = length(2009:2019), ncol = length(exit_donors))
colnames(exit_placebo_store) <- exit_donors

# placebo dataprep
for(i in seq_along(exit_donors))
{
  iter <- exit_donors[i]
  
  exit_placebo <-
    dataprep(foo = exit_panel,
             predictors = c("coal_pct", "NG_pct", "nuclear_pct", "total_gen",
                            "avg_emissions_09_11", "Heating_degree_days", "Cooling_degree_days"),
             predictors.op = "mean",
             time.predictors.prior = 2009:2011,  
             dependent = 10,  
             unit.variable = 1,
             unit.names.variable = 2, 
             time.variable = 3,
             treatment.identifier = iter,
             controls.identifier = setdiff(exit_donors, iter),
             time.optimize.ssr = 2009:2011,
             time.plot = 2009:2019
    )

  # run placebo synth
  exit_placebo_synth <- synth(
    data.prep.obj = exit_placebo,
    method = "BFGS"
  )
  
  # store gaps
  exit_placebo_store[, i] <- exit_placebo$Y1plot - (exit_placebo$Y0plot %*% exit_placebo_synth$solution.w)
}

exit_placebo_effect <- exit_placebo_store
rownames(exit_placebo_effect) <- 2009:2019

# To do figure... Set bounds in gaps data
gap.start     <- 1
gap.end       <- nrow(exit_placebo_effect)
years         <- 2009:2019
gap.end.pre  <- which(rownames(exit_placebo_effect)=="2011")

#  MSPE Calculation to Exclude states with 5 times higher MSPE than NJ
mse <- apply(exit_placebo_effect[gap.start:gap.end.pre,]^2,2,mean)
nj_mse <- as.numeric(mse[7])  #identifying NJ
exit_placebo_effect <- exit_placebo_effect[,mse<5*nj_mse]

# Setting up Plot
plot(years, exit_placebo_effect[gap.start:gap.end,which(colnames(exit_placebo_effect)==31)],
     ylim=c(-5,10),xlab="year",
     xlim=c(2009,2019),ylab="Effect of RGGI exit on CO2 emissions (Thousand metric tons)",
     type="l",lwd=2,col="black",
     xaxs="i",yaxs="i")

# Add lines for control states
for (i in 1:ncol(exit_placebo_effect)) {
  lines(years, exit_placebo_effect[gap.start:gap.end,i],col="gray") }

# Add NJ Line
lines(years, exit_placebo_effect[gap.start:gap.end,which(colnames(exit_placebo_effect)==31)],lwd=2,col="black")

# Annotations
Cex.set <- .8
abline(v=2012,lty="dotted",lwd=2)
abline(h=0,lty="dashed",lwd=2)
legend("bottomright",legend=c("New Jersey","other RGGI states"),
       lty=c(1,1),col=c("black","gray"),lwd=c(2,1),cex=.8)
arrows(2011,-1.5,2012,-1.5,col="black",length=.1)
text(2010,-1.5,"RGGI Exit",cex=Cex.set)


#alt version with ribbon of 5th and 95th percentile
lower <- apply(exit_placebo_effect, 1, quantile, probs = 0.05, na.rm = TRUE)
upper <- apply(exit_placebo_effect, 1, quantile, probs = 0.95, na.rm = TRUE)
years <- 2009:2019
plot_df <- data.frame(
  year = years,
  gap = as.numeric(exit_treatment_effect),
  lower = as.numeric(lower),
  upper = as.numeric(upper)
)
library(ggplot2)

ggplot(plot_df, aes(year, gap)) +
  geom_ribbon(
    aes(ymin = lower,
        ymax = upper),
    fill = "lightblue",
    alpha = 0.3
  ) +
  geom_line(size = 1) +
  geom_vline(
    xintercept = 2012,
    linetype = "dashed"
  ) +
  labs(
    y = "Effect of RGGI exit on CO2 emissions",
    x = "Year"
  )

# MSPE  ratios of outcome variable post vs pre treatment (NJ should have highest ratio to substantiate treatment effect)

#For NJ
emissions.actual <- exit_dataprep$Y1plot
emissions.synthetic <- exit_dataprep$Y0plot %*% exit_synth$solution.w

years <- exit_dataprep$tag$time.plot
treat.year <- 2012
pre.idx  <- years < treat.year
post.idx <- years >= treat.year
pre.rmspe <- sqrt(mean((emissions.actual[pre.idx] -
                          emissions.synthetic[pre.idx])^2))
post.rmspe <- sqrt(mean((emissions.actual[post.idx] -
                           emissions.synthetic[post.idx])^2))
rmspe.ratio <- post.rmspe / pre.rmspe

pre.rmspe
post.rmspe
rmspe.ratio

#For placebos
exit.placebos <- generate.placebos(exit_dataprep, exit_synth)
mspe.ratios <- mspe.test(exit.placebos)
mspe.ratios$RMSPE.ratios = sqrt(mspe.ratios$test$MSPE.ratios)
mspe.ratios  #make neat in table for report

#### end ####


#Estimating the impact of New Jersey's re-entry from RGGI on CO2 emissions
#Pre-treatment period: 2012-2019 (re-entry in 2020)
#Donor states: non-RGGI, non-PJM states during pre-treatment period
    #Excluded states are RGGI states, PJM states, and California 
#Predictor variables: 
  # 1. monthly electricity generation mix percentage of natural gas, coal, nuclear
  # 2. annual heating and cooling degree days (HDD/CDD)
  # 3. monthly total electricity generation
  # 4. average pre-treatment emissions (historical emissions lag)

#Creating SCM re-entry panel
excluded_states <- c("Connecticut", "Delaware", "Maine", "Maryland", "Massachusetts", "New Hampshire", "New York", "Rhode Island", "Vermont",
                     "California", "Illinois", "Indiana", "Kentucky", "Michigan", "North Carolina", "Ohio", "District of Columbia", "Pennsylvania", "Tennessee", "Virginia", "West Virginia")

reentry_panel <- annual_panel |>
  filter(!stateDescription %in% excluded_states)
reentry_panel <- as.data.frame(reentry_panel)

#Analysis
####Running synth####

reentry_dataprep <- dataprep(
  foo = reentry_panel,
  # the predictor variables to be used in the model
  predictors = c("coal_pct", "NG_pct", "nuclear_pct", "total_gen",
                 "avg_emissions_12_19", "Heating_degree_days", "Cooling_degree_days"),
  
  predictors.op = "mean",  # operation to be applied on the predictors
  
  time.predictors.prior = 2012:2019,  # time period for the predictors
  
  dependent = 10,  # the dependent variable
  
  unit.variable = 1,  # the variable representing the unit of observation
  
  unit.names.variable = 2,  # the variable representing the names of the units
  
  time.variable = 3,  # the variable representing the time period
  
  treatment.identifier = 31,  # the identifier for the treatment group/NJ
  
  controls.identifier = c(1:4, 6, 10:13, 16, 17, 19, 24:29, 32, 35, 37, 38, 41, 42, 44, 45, 48, 50, 51),  # the identifiers for the control groups
  
  time.optimize.ssr = 2012:2019,  # the time period over which the sum of squared residuals (SSR) is minimized to estimate the weights
  
  time.plot = 2012:2024  # the time period for the plot
)
reentry_dataprep$X0
reentry_dataprep$X1
reentry_dataprep$Z0
reentry_dataprep$Z1

reentry_synth <- synth(data.prep.obj = reentry_dataprep,
                    method = "BFGS" #   set optim() to use the BFGS quasi-Newton algorithm. 
)
reentry_synth$loss.v  #loss.v is the MSPE

reentry_treatment_effect <- reentry_dataprep$Y1plot - (reentry_dataprep$Y0plot %*% reentry_synth$solution.w)
reentry_treatment_effect

#Tables of weights and SCM plots
reentry.tables <- synth.tab(dataprep.res = reentry_dataprep,
                         synth.res    = reentry_synth
)
reentry.tables$tab.pred   #   compares pre-treatment predictor values for the treated unit, the synthetic control unit, and the whole donor pool
reentry.tables$tab.v   #   shows the weight corresponding to each predictor
reentry.tables$tab.w   #   shows the weight corresponding to each potential control unit

#### end ####


#### SCM Plots ####
path.plot(synth.res = reentry_synth,
          dataprep.res = reentry_dataprep,
          Ylab = "CO2 emissions from electrcty consumption (Thousand metric tons)",
          Xlab = "year",
          Ylim = c(0,25),
          Legend = c("New Jersey", "synthetic New Jersey"),
          Legend.position = "bottomleft"
)
abline(v   = 2020,
       lty = 2)

#aka treatment effect
gaps.plot(synth.res = reentry_synth,
          dataprep.res = reentry_dataprep,
          Ylab = "Effect of RGGI re-entry on CO2 emissions (Thousand metric tons)",
          Xlab = "year",
          Ylim = c(-10,5),
          Main = NA
)
abline(v   = 2020,
       lty = 2)

#### end ####

#### Placebo tests ####
#Conducts synth but changes treated state to each UNtreated state
reentry_donors <- c(1:4, 6, 10:13, 16, 17, 19, 24:29, 31, 32, 35, 37, 38, 41, 42, 44, 45, 48, 50, 51)

reentry_placebo_store <- matrix(NA, nrow = length(2012:2024), ncol = length(reentry_donors))
colnames(reentry_placebo_store) <- reentry_donors

# placebo dataprep
for(i in seq_along(reentry_donors))
{
  iter <- reentry_donors[i]
  
  reentry_placebo <-
    dataprep(foo = reentry_panel,
             predictors = c("coal_pct", "NG_pct", "nuclear_pct", "total_gen",
                            "avg_emissions_12_19", "Heating_degree_days", "Cooling_degree_days"),
             predictors.op = "mean",
             time.predictors.prior = 2012:2019,  
             dependent = 10,  
             unit.variable = 1,
             unit.names.variable = 2, 
             time.variable = 3,
             treatment.identifier = iter,
             controls.identifier = setdiff(reentry_donors, iter),
             time.optimize.ssr = 2012:2019,
             time.plot = 2012:2024
    )
  
  # run placebo synth
  reentry_placebo_synth <- synth(
    data.prep.obj = reentry_placebo,
    method = "BFGS"
  )
  
  # store gaps
  reentry_placebo_store[, i] <- reentry_placebo$Y1plot - (reentry_placebo$Y0plot %*% reentry_placebo_synth$solution.w)
}

reentry_placebo_effect <- reentry_placebo_store
rownames(reentry_placebo_effect) <- 2012:2024

# To do figure... Set bounds in gaps data
gap.start     <- 1
gap.end       <- nrow(reentry_placebo_effect)
years         <- 2012:2024
gap.end.pre  <- which(rownames(reentry_placebo_effect)=="2019")

#  MSPE Calculation to Exclude states with 5 times higher MSPE than NJ
mse <- apply(reentry_placebo_effect[gap.start:gap.end.pre,]^2,2,mean)
nj_mse <- as.numeric(mse[19])  #identifying NJ
reentry_placebo_effect <- reentry_placebo_effect[,mse<5*nj_mse]

# Setting up Plot
Cex.set <- 0.8  #text size
plot(years, reentry_placebo_effect[gap.start:gap.end,which(colnames(reentry_placebo_effect)==31)],
     ylim=c(-10,10),xlab="year",
     xlim=c(2012,2024),ylab="Effect of RGGI re-entry on CO2 emissions (Thousand metric tons)",
     type="l",lwd=2,col="black",
     xaxs="i",yaxs="i")

# Add lines for control states
for (i in 1:ncol(reentry_placebo_effect)) {
  lines(years, reentry_placebo_effect[gap.start:gap.end,i],col="gray") }

# Add NJ Line
lines(years, reentry_placebo_effect[gap.start:gap.end,which(colnames(reentry_placebo_effect)==31)],lwd=2,col="black")

# Annotations
abline(v=2020,lty="dotted",lwd=2)
abline(h=0,lty="dashed",lwd=2)
legend("topright",legend=c("New Jersey","other non-RGGI states"),
       lty=c(1,1),col=c("black","gray"),lwd=c(2,1),cex=.8)
arrows(2021,-1.5,2020,-1.5,col="black",length=.1)
text(2022,-1.5,"RGGI Re-Entry",cex=Cex.set)

#alt version with ribbon of 5th and 95th percentile
lower <- apply(reentry_placebo_effect, 1, quantile, probs = 0.05, na.rm = TRUE)
upper <- apply(reentry_placebo_effect, 1, quantile, probs = 0.95, na.rm = TRUE)
years <- 2012:2024
plot_df <- data.frame(
  year = years,
  gap = as.numeric(reentry_treatment_effect),
  lower = as.numeric(lower),
  upper = as.numeric(upper)
)

ggplot(plot_df, aes(year, gap)) +
  geom_ribbon(
    aes(ymin = lower,
        ymax = upper),
    fill = "lightblue",
    alpha = 0.3
  ) +
  geom_line(size = 1) +
  geom_vline(
    xintercept = 2020,
    linetype = "dashed"
  ) +
  labs(
    y = "Effect of RGGI reentry on CO2 emissions",
    x = "Year"
  )


# MSPE  ratios of outcome variable post vs pre treatment (NJ should have highest ratio to substantiate treatment effect)
# Compare excluding COVID years

#For NJ (including 2020, 2021)
emissions.actual <- reentry_dataprep$Y1plot
emissions.synthetic <- reentry_dataprep$Y0plot %*% reentry_synth$solution.w

years <- reentry_dataprep$tag$time.plot
treat.year <- 2020
pre.idx  <- years < treat.year
post.idx <- years >= treat.year
pre.rmspe <- sqrt(mean((emissions.actual[pre.idx] -
                          emissions.synthetic[pre.idx])^2))
post.rmspe <- sqrt(mean((emissions.actual[post.idx] -
                           emissions.synthetic[post.idx])^2))
rmspe.ratio <- post.rmspe / pre.rmspe

pre.rmspe
post.rmspe
rmspe.ratio

#For placebos (MSPE)
reentry.placebos <- generate.placebos(reentry_dataprep, reentry_synth)
mspe.ratios <- mspe.test(reentry.placebos)
mspe.ratios$RMSPE.ratios = sqrt(mspe.ratios$test$MSPE.ratios)
mspe.ratios  #make neat in table for report, include both NJ RMSPEs

#Excluding 2020, 2021 RMSPE
df <- reentry.placebos$df
years <- df$year
pre.idx  <- years <= 2019
post.idx <- years >= 2022 & years <= 2024
state.ids <- reentry.placebos$names.and.numbers$unit.numbers
state.names <- reentry.placebos$names.and.numbers$unit.names

mspe.table <- data.frame(
  state = state.names,
  pre.mspe = NA,
  post.mspe = NA,
  ratio = NA
)

for(i in seq_along(state.ids)) {
  
  id <- state.ids[i]
  
  actual <- df[[as.character(id)]]
  synth  <- df[[paste0("synthetic.", id)]]
  
  pre.mspe <- mean((actual[pre.idx] - synth[pre.idx])^2)
  post.mspe <- mean((actual[post.idx] - synth[post.idx])^2)
  
  mspe.table$pre.mspe[i] <- pre.mspe
  mspe.table$post.mspe[i] <- post.mspe
  mspe.table$ratio[i] <- post.mspe/pre.mspe
}

mspe.table <- mspe.table[order(-mspe.table$ratio), ]

actual.nj <- df$Y1
synth.nj  <- df$synthetic.Y1
nj.pre <- mean((actual.nj[pre.idx] -
                       synth.nj[pre.idx])^2)
nj.post <- mean((actual.nj[post.idx] -
                        synth.nj[post.idx])^2)
nj.ratio <- nj.post / nj.pre
nj.results <- data.frame(
  state = "New Jersey",
  pre.mspe = nj.pre,
  post.mspe = nj.post,
  ratio = nj.ratio
)

#### end ####


#Estimating the impact of New Jersey's initial entry to RGGI on CO2 emissions
#Pre-treatment period: 2001-2008 (entry in 2009)
#Donor states: non-RGGI, non-PJM states during pre-treatment period
  #Excluded states are RGGI states, PJM states, and California 
#Predictor variables: 
  # 1. monthly electricity generation mix percentage of natural gas, coal, nuclear
  # 2. annual heating and cooling degree days (HDD/CDD) OR peak demand
  # 3. monthly total electricity generation
  # 4. Annual HDD/CDD (Weather profile)
  # 5. average pre-treatment emissions (historical emissions lag)

#Creating SCM initial entry panel
launch_panel <- annual_panel |>
  filter(!stateDescription %in% excluded_states)
launch_panel <- as.data.frame(launch_panel)

#Analysis
####Running synth####
launch_dataprep <- dataprep(
  foo = launch_panel,
  # the predictor variables to be used in the model
  predictors = c("coal_pct", "NG_pct", "nuclear_pct", "total_gen",
                 "avg_emissions_01_08", "Heating_degree_days", "Cooling_degree_days"),
  
  predictors.op = "mean",  # operation to be applied on the predictors
  
  time.predictors.prior = 2001:2008,  # time period for the predictors
  
  dependent = 10,  # the dependent variable MIGHT CHANGE
  
  unit.variable = 1,  # the variable representing the unit of observation
  
  unit.names.variable = 2,  # the variable representing the names of the units
  
  time.variable = 3,  # the variable representing the time period
  
  treatment.identifier = 31,  # the identifier for the treatment group/NJ
  
  controls.identifier = c(1:4, 6, 10:13, 16, 17, 19, 24:29, 32, 35, 37, 38, 41, 42, 44, 45, 48, 50, 51),  # the identifiers for the control groups
  
  time.optimize.ssr = 2001:2008,  # the time period over which the sum of squared residuals (SSR) is minimized to estimate the weights
  
  time.plot = 2001:2024  # the time period for the plot
)
launch_dataprep$X0
launch_dataprep$X1
launch_dataprep$Z0
launch_dataprep$Z1

launch_synth <- synth(data.prep.obj = launch_dataprep,
                    method = "BFGS" #   set optim() to use the BFGS quasi-Newton algorithm. 
)
launch_synth$loss.v  #loss.v is the MSPE

launch_treatment_effect <- launch_dataprep$Y1plot - (launch_dataprep$Y0plot %*% launch_synth$solution.w)
launch_treatment_effect

#Tables of weights and SCM plots
launch.tables <- synth.tab(dataprep.res = launch_dataprep,
                         synth.res    = launch_synth
)
launch.tables$tab.pred   #   compares pre-treatment predictor values for the treated unit, the synthetic control unit, and the whole donor pool
launch.tables$tab.v   #   shows the weight corresponding to each predictor
launch.tables$tab.w   #   shows the weight corresponding to each potential control unit

#### end ####

#### SCM Plots ####
path.plot(synth.res = launch_synth,
          dataprep.res = launch_dataprep,
          Ylab = "CO2 emissions from electrcty consumption (Thousand metric tons)",
          Xlab = "year",
          Ylim = c(0,25),
          Legend = c("New Jersey", "synthetic New Jersey"),
          Legend.position = "bottomleft"
)
abline(v   = 2009,
       lty = 2)

#aka treatment effect
gaps.plot(synth.res = launch_synth,
          dataprep.res = launch_dataprep,
          Ylab = "Effect of RGGI launch on CO2 emissions (Thousand metric tons)",
          Xlab = "year",
          Ylim = c(-10,5),
          Main = NA
)
abline(v   = 2009,
       lty = 2)

#### end ####

#### Placebo tests ####
launch_donors <- c(1:4, 6, 10:13, 16, 17, 19, 24:29, 31, 32, 35, 37, 38, 41, 42, 44, 45, 48, 50, 51)

launch_placebo_store <- matrix(NA, nrow = length(2001:2011), ncol = length(launch_donors))
colnames(launch_placebo_store) <- launch_donors

# placebo dataprep
for(i in seq_along(launch_donors))
{
  iter <- launch_donors[i]
  
  launch_placebo <-
    dataprep(foo = launch_panel,
             predictors = c("coal_pct", "NG_pct", "nuclear_pct", "total_gen",
                            "avg_emissions_01_08", "Heating_degree_days", "Cooling_degree_days"),
             predictors.op = "mean",
             time.predictors.prior = 2001:2008,  
             dependent = 10,
             unit.variable = 1,
             unit.names.variable = 2, 
             time.variable = 3,
             treatment.identifier = iter,
             controls.identifier = setdiff(launch_donors, iter),
             time.optimize.ssr = 2001:2008,
             time.plot = 2001:2011
    )
  
  # run placebo synth
  launch_placebo_synth <- synth(
    data.prep.obj = launch_placebo,
    method = "BFGS"
  )
  
  # store gaps
  launch_placebo_store[, i] <- launch_placebo$Y1plot - (launch_placebo$Y0plot %*% launch_placebo_synth$solution.w)
}

launch_placebo_effect <- launch_placebo_store
rownames(launch_placebo_effect) <- 2001:2011

# To do figure... Set bounds in gaps data
gap.start     <- 1
gap.end       <- nrow(launch_placebo_effect)
years         <- 2001:2011
gap.end.pre  <- which(rownames(launch_placebo_effect)=="2009")

#  MSPE Calculation to Exclude states with 5 times higher MSPE than NJ
mse <- apply(launch_placebo_effect[gap.start:gap.end.pre,]^2,2,mean)
nj_mse <- as.numeric(mse[19])  #identifying NJ
#launch_placebo_effect <- launch_placebo_effect[,mse<5*nj_mse]

# Setting up Plot
Cex.set <- 0.8  #text size
plot(years, launch_placebo_effect[gap.start:gap.end,which(colnames(launch_placebo_effect)==31)],
     ylim=c(-10,10),xlab="year",
     xlim=c(2001,2011),ylab="Effect of RGGI launch on CO2 emissions (Thousand metric tons)",
     type="l",lwd=2,col="black",
     xaxs="i",yaxs="i")

# Add lines for control states
for (i in 1:ncol(launch_placebo_effect)) {
  lines(years, launch_placebo_effect[gap.start:gap.end,i],col="gray") }

# Add NJ Line
lines(years, launch_placebo_effect[gap.start:gap.end,which(colnames(launch_placebo_effect)==31)],lwd=2,col="black")

# Annotations
abline(v=2009,lty="dotted",lwd=2)
abline(h=0,lty="dashed",lwd=2)
legend("topright",legend=c("New Jersey","other non-RGGI states"),
       lty=c(1,1),col=c("black","gray"),lwd=c(2,1),cex=.8)
arrows(2007,-1.5,2009,-1.5,col="black",length=.1)
text(2006,-1.5,"RGGI Launch",cex=Cex.set)

#alt version with ribbon of 5th and 95th percentile
lower <- apply(launch_placebo_effect, 1, quantile, probs = 0.05, na.rm = TRUE)
upper <- apply(launch_placebo_effect, 1, quantile, probs = 0.95, na.rm = TRUE)
years <- 2001:2024
plot_df <- data.frame(
  year = years,
  gap = as.numeric(launch_treatment_effect),
  lower = as.numeric(lower),
  upper = as.numeric(upper)
)

ggplot(plot_df, aes(year, gap)) +
  geom_ribbon(
    aes(ymin = lower,
        ymax = upper),
    fill = "lightblue",
    alpha = 0.3
  ) +
  geom_line(size = 1) +
  geom_vline(
    xintercept = 2009,
    linetype = "dashed"
  ) +
  labs(
    y = "Effect of RGGI entry on CO2 emissions",
    x = "Year"
  )

# MSPE  ratios of outcome variable post vs pre treatment (NJ should have highest ratio to substantiate treatment effect)
# Compare excluding Recession years

#For NJ (including 2008, 2009)
emissions.actual <- launch_dataprep$Y1plot
emissions.synthetic <- launch_dataprep$Y0plot %*% launch_synth$solution.w

years <- launch_dataprep$tag$time.plot
treat.year <- 2009
pre.idx  <- years < treat.year
post.idx <- years >= treat.year
pre.mspe <- mean((emissions.actual[pre.idx] -
                          emissions.synthetic[pre.idx])^2)
post.mspe <- mean((emissions.actual[post.idx] -
                           emissions.synthetic[post.idx])^2)
mspe.ratio <- post.mspe / pre.mspe

pre.mspe
post.mspe
mspe.ratio

#for placebos (including/excluding 2008 and 2009)
years <- as.numeric(rownames(launch_placebo_effect))
pre.idx  <- years <= 2007
post.idx <- years >= 2010

mspe.table <- data.frame(
  state = colnames(launch_placebo_effect),
  pre.mspe = apply(launch_placebo_effect[pre.idx, ], 2, function(x)
    mean(x^2, na.rm = TRUE)),
  post.mspe = apply(launch_placebo_effect[post.idx, ], 2, function(x)
    mean(x^2, na.rm = TRUE))
)

mspe.table$ratio <- mspe.table$post.mspe /
  mspe.table$pre.mspe

mspe.table <- mspe.table[order(-mspe.table$ratio), ]

#### end ####


####Combined figure of NJ actual emissions outcome and counterfactuals (A: never entered RGGI in the first place, B: never left RGGI *extended to 2024 now, and C: never rejoined RGGI)####

#Creating dataframe of all scenarios
exit_df <- data.frame(
  year = exit_dataprep$tag$time.plot,
  remain_in_rggi = as.numeric(
    exit_dataprep$Y0plot %*% exit_synth$solution.w
  )
)
reentry_df <- data.frame(
  year = reentry_dataprep$tag$time.plot,
  remain_out_rggi = as.numeric(
    reentry_dataprep$Y0plot %*% reentry_synth$solution.w
  )
)

launch_df <- data.frame(
  year = launch_dataprep$tag$time.plot,
  actual = as.numeric(launch_dataprep$Y1plot),
  never_joined_rggi = as.numeric(
    launch_dataprep$Y0plot %*% launch_synth$solution.w
  )
)

years_df <- data.frame(
  year = 2000:2024
)
plot_df <- years_df |>
  left_join(exit_df, by = "year") |>
  left_join(reentry_df, by = "year") |>
  left_join(launch_df, by = "year") 

#Masking years prior to treatment for remaining in RGGI and remaining out of RGGI (this creates the counterfactuals alongside the actual outcome)
plot_df <- plot_df %>%
  mutate(
    remain_in_rggi =
      ifelse(year >= 2012,
             remain_in_rggi,
             NA),
    
    remain_out_rggi =
      ifelse(year >= 2020,
             remain_out_rggi,
             NA),
    
    never_joined_rggi = 
      ifelse(year >= 2009,
             never_joined_rggi,
             NA)
  )
plot_long <- plot_df %>%
  pivot_longer(
    cols = c(actual,
             remain_in_rggi,
             remain_out_rggi,
             never_joined_rggi),
    names_to = "series",
    values_to = "value"
  )

#Plotting figure
ggplot(plot_long, aes(x = year, y = value, color = series, linetype = series)) +
  geom_line(linewidth = 1.2) +
  geom_vline(
    xintercept = 2012,
    linetype = "dashed"
  ) +                        #adding labels for treatments
  geom_vline(
    xintercept = 2020,
    linetype = "dashed"
  ) +
  geom_vline(
    xintercept = 2009,
    linetype = "dashed"
  ) +
  scale_color_manual(
    values = c(
      actual = "black",
      remain_in_rggi = "blue",
      remain_out_rggi = "red",
      never_joined_rggi = "purple"
    ),
    labels = c(
      actual = "Actual NJ",
      remain_in_rggi = "Remained in RGGI post-2012",
      remain_out_rggi = "Remained out of RGGI post-2020",
      never_joined_rggi = "Never joined RGGI in 2009"
    )
  ) +
  scale_linetype_manual(
    values = c(
      actual = "solid", 
      remain_in_rggi = "dashed", 
      remain_out_rggi = "dashed",
      never_joined_rggi = "dashed"
      ),
  labels = c(
    actual = "Actual NJ",
    remain_in_rggi = "Remained in RGGI post-2012",
    remain_out_rggi = "Remained out of RGGI post-2020",
    never_joined_rggi = "Never joined RGGI in 2009"
    )
  ) +
  labs(
    x = "Year",
    y = "CO2 Emissions (thousand metric tons)",
    title = "CO2 Emissions Scenarios Based on New Jersey's Membership in RGGI",
    color = NULL,
    linetype = NULL
  ) +
  theme_minimal()

### end ####
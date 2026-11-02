-- CREATE TABLE covid_deaths (
--     iso_code TEXT,
--     continent TEXT,
--     location TEXT,
--     date DATE,
--     population DOUBLE PRECISION,
--     total_cases DOUBLE PRECISION,
--     new_cases DOUBLE PRECISION,
--     new_cases_smoothed DOUBLE PRECISION,
--     total_deaths DOUBLE PRECISION,
--     new_deaths DOUBLE PRECISION,
--     new_deaths_smoothed DOUBLE PRECISION,
--     total_cases_per_million DOUBLE PRECISION,
--     new_cases_per_million DOUBLE PRECISION,
--     new_cases_smoothed_per_million DOUBLE PRECISION,
--     total_deaths_per_million DOUBLE PRECISION,
--     new_deaths_per_million DOUBLE PRECISION,
--     new_deaths_smoothed_per_million DOUBLE PRECISION,
--     reproduction_rate DOUBLE PRECISION,
--     icu_patients DOUBLE PRECISION,
--     icu_patients_per_million DOUBLE PRECISION,
--     hosp_patients DOUBLE PRECISION,
--     hosp_patients_per_million DOUBLE PRECISION,
--     weekly_icu_admissions DOUBLE PRECISION,
--     weekly_icu_admissions_per_million DOUBLE PRECISION,
--     weekly_hosp_admissions DOUBLE PRECISION,
--     weekly_hosp_admissions_per_million DOUBLE PRECISION
-- );

-- CREATE TABLE CovidVaccinations (
--     iso_code                                VARCHAR(10),
--     continent                               VARCHAR(50),
--     location                                VARCHAR(100),
--     date                                     DATE,
--     new_tests                               FLOAT,
--     total_tests                             FLOAT,
--     total_tests_per_thousand                FLOAT,
--     new_tests_per_thousand                  FLOAT,
--     new_tests_smoothed                      FLOAT,
--     new_tests_smoothed_per_thousand         FLOAT,
--     positive_rate                           FLOAT,
--     tests_per_case                          FLOAT,
--     tests_units                             VARCHAR(50),
--     total_vaccinations                      FLOAT,
--     people_vaccinated                       FLOAT,
--     people_fully_vaccinated                 FLOAT,
--     new_vaccinations                        FLOAT,
--     new_vaccinations_smoothed               FLOAT,
--     total_vaccinations_per_hundred          FLOAT,
--     people_vaccinated_per_hundred           FLOAT,
--     people_fully_vaccinated_per_hundred     FLOAT,
--     new_vaccinations_smoothed_per_million   FLOAT,
--     stringency_index                        FLOAT,
--     population_density                      FLOAT,
--     median_age                              FLOAT,
--     aged_65_older                           FLOAT,
--     aged_70_older                           FLOAT,
--     gdp_per_capita                          FLOAT,
--     extreme_poverty                         FLOAT,
--     cardiovasc_death_rate                   FLOAT,
--     diabetes_prevalence                     FLOAT,
--     female_smokers                          FLOAT,
--     male_smokers                            FLOAT,
--     handwashing_facilities                  FLOAT,
--     hospital_beds_per_thousand              FLOAT,
--     life_expectancy                         FLOAT,
--     human_development_index                 FLOAT
-- );

SELECT location, date, total_cases, 
new_cases, total_deaths, population 
FROM covid_deaths order by 1,2;

--looking at total cases vs total deaths
SELECT location, date, total_cases, 
total_deaths, (total_deaths/total_cases)*100 as Deathpercentage
FROM covid_deaths 
where location like '%n'
order by 1,2;

--percentage of population
SELECT location, date, total_cases, 
total_deaths,population, (total_deaths/population)*100 as Deathpercentage
FROM covid_deaths 
where location like '%n'
order by 1,2;

-- countinries with hoghest infcetion rate comapred to population
SELECT 
    location, 
    date, 
    MAX(total_cases) AS highest_infection_count,
    MAX(total_deaths) AS highest_death_count,
    population, 
    MAX(total_deaths/population)*100 AS death_percentage
FROM covid_deaths 
GROUP BY location, population, date
ORDER BY death_percentage DESC;

SELECT 
    location, 
    MAX(cast(total_deaths as int)) AS highest_death_count
FROM covid_deaths 
where continent is not null
GROUP BY location
ORDER BY highest_death_count DESC;


SELECT 
    continent, 
    MAX(cast(total_deaths as int)) AS highest_death_count
FROM covid_deaths 
where continent is not null
GROUP BY continent
ORDER BY highest_death_count DESC;

--Global Numbers
SELECT date, total_cases, total_deaths, (total_d)
# COVID-19 SQL Data Exploration

A SQL data exploration project where I practiced analyzing real-world COVID-19 data using PostgreSQL.

## Dataset

The original data is a single COVID-19 dataset (`Covid Data.xlsx`) covering 219 countries/locations from January 2020 to April 2021. After filtering, I separated it into two tables:

- **CovidDeaths (`covid_deaths`):** cases, deaths, population, reproduction rate, and ICU/hospital data
- **CovidVaccinations (`CovidVaccinations`):** testing, vaccinations, and country details like population density, median age, GDP per capita, and life expectancy

Each table has about 85,000 rows and is also saved as a CSV file.

## What I practiced

- Creating tables and loading data from CSV files
- Selecting and ordering data by location and date
- Total cases vs total deaths (death percentage)
- Total deaths vs population
- Finding countries with the highest death counts
- Breaking data down by continent
- Using `GROUP BY`, `MAX`, `CAST`, `LIKE` and filtering out null continents

## Tools

PostgreSQL (pgAdmin), Excel

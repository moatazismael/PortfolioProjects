Select * from CovidDeaths 
order by 3,4;




-- Select the data that we are going to be using
SELECT location, date, new_cases, total_deaths, population
FROM CovidDeaths order by 1,2;











-- looking at total cases vs total death
SELECT location, date, total_deaths, (total_deaths/NULLIF(new_cases, 0))*100 as DeathPercentage
FROM CovidDeaths order by 1,2;
-- ERROR --> datatype
 

-- clean the dataset
SELECT COUNT(*)
FROM CovidDeaths
WHERE continent = '';

UPDATE CovidDeaths
SET continent = NULL
WHERE continent = '';









--> Create a view with the right datatype columns

CREATE OR ALTER VIEW covid_clean AS
SELECT
    iso_code,
    continent,
    location,
    CAST(date AS DATE) AS date,

    CAST(population AS BIGINT) AS population,
    CAST(new_cases AS FLOAT) AS new_cases,

    -- create total cases column to calculate on
    SUM(CAST(new_cases AS FLOAT)) OVER (
        PARTITION BY location
        ORDER BY CAST(date AS DATE)
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS total_cases_till_date,

    CAST(new_cases_smoothed AS FLOAT) AS new_cases_smoothed,
    CAST(total_deaths AS FLOAT) AS total_deaths,
    CAST(new_deaths AS FLOAT) AS new_deaths,
    CAST(new_deaths_smoothed AS FLOAT) AS new_deaths_smoothed,

    CAST(total_cases_per_million AS FLOAT) AS total_cases_per_million,
    CAST(new_cases_per_million AS FLOAT) AS new_cases_per_million,
    CAST(new_cases_smoothed_per_million AS FLOAT) AS new_cases_smoothed_per_million,

    CAST(total_deaths_per_million AS FLOAT) AS total_deaths_per_million,
    CAST(new_deaths_per_million AS FLOAT) AS new_deaths_per_million,
    CAST(new_deaths_smoothed_per_million AS FLOAT) AS new_deaths_smoothed_per_million,

    CAST(reproduction_rate AS FLOAT) AS reproduction_rate,
    CAST(icu_patients AS FLOAT) AS icu_patients,
    CAST(icu_patients_per_million AS FLOAT) AS icu_patients_per_million,

    CAST(hosp_patients AS FLOAT) AS hosp_patients,
    CAST(hosp_patients_per_million AS FLOAT) AS hosp_patients_per_million,

    CAST(weekly_icu_admissions AS FLOAT) AS weekly_icu_admissions,
    CAST(weekly_icu_admissions_per_million AS FLOAT) AS weekly_icu_admissions_per_million,

    CAST(weekly_hosp_admissions AS FLOAT) AS weekly_hosp_admissions,
    CAST(weekly_hosp_admissions_per_million AS FLOAT) AS weekly_hosp_admissions_per_million,

    CAST(population_density AS FLOAT) AS population_density,
    CAST(median_age AS FLOAT) AS median_age,
    CAST(aged_65_older AS FLOAT) AS aged_65_older,
    CAST(aged_70_older AS FLOAT) AS aged_70_older,

    CAST(gdp_per_capita AS FLOAT) AS gdp_per_capita,
    CAST(extreme_poverty AS FLOAT) AS extreme_poverty,

    CAST(cardiovasc_death_rate AS FLOAT) AS cardiovasc_death_rate,
    CAST(diabetes_prevalence AS FLOAT) AS diabetes_prevalence,

    CAST(female_smokers AS FLOAT) AS female_smokers,
    CAST(male_smokers AS FLOAT) AS male_smokers,

    CAST(handwashing_facilities AS FLOAT) AS handwashing_facilities,
    CAST(hospital_beds_per_thousand AS FLOAT) AS hospital_beds_per_thousand,

    CAST(life_expectancy AS FLOAT) AS life_expectancy,
    CAST(human_development_index AS FLOAT) AS human_development_index

FROM CovidDeaths;
-----










-- looking at total cases vs total death
SELECT location, date, total_deaths, total_cases_till_date,(total_deaths/nullif(total_cases_till_date, 0))*100 as DeathPercentage
FROM covid_clean order by 1,2;










-- looking at total cases vs total death in Egypt
SELECT location, date, total_cases_till_date, total_deaths, (total_deaths/nullif(total_cases_till_date, 0))*100 as DeathPercentage
FROM covid_clean
WHERE location LIKE '%EGY%'
order by 2; 
--> shows the likelihood of someone dying if he contract covid in egypt











-- looking at total cases vs total death in Egypt
SELECT location, date, population, total_cases_till_date, (nullif(total_cases_till_date, 0)/population)*100 as COVIDPercentage
FROM covid_clean
WHERE location LIKE '%EGY%'
order by 2; 
--> shows the likelihood of someone dying if he contract covid in egypt









-- looking for countries with highest infection rate compared to populatioin        
SELECT location, population, MAX(total_cases_till_date) as Hightest_Infection, MAX((nullif(total_cases_till_date, 0)/nullif(population, 0)))*100 as COVIDPercentage
FROM covid_clean
WHERE continent IS NOT NULL
group by location, population
order by Hightest_Infection desc; 






-- Let's break things down by Continet
-- Showing the continents with highest death count
SELECT continent, MAX(total_cases_till_date) as Hightest_Infection
FROM covid_clean
WHERE continent IS NOT NULL
group by continent
order by Hightest_Infection desc; 








-------------------------
SELECT
    continent,
    SUM(latest_total_cases) AS total_cases_continent
FROM (
    SELECT
        continent,
        location,
        MAX(total_cases_till_date) AS latest_total_cases
    FROM covid_clean
    WHERE continent IS NOT NULL
    GROUP BY continent, location
) t
GROUP BY continent
ORDER BY total_cases_continent DESC;

--> Although Europe does not contain the single most infected country, 
--  it has the highest total number of COVID-19 cases when aggregating all countries.






-- Let's do it Globally

SELECT 
    date, 
    SUM(new_cases) AS total_cases, 
    SUM(new_deaths) AS total_deaths,
    (NULLIF(SUM(new_deaths), 0) / SUM(new_cases)) *100 AS death_percentage
    FROM covid_clean
WHERE continent IS NOT NULL
GROUP BY date
ORDER BY 1;



---------------------------------
SELECT 
    SUM(new_cases) AS total_cases, 
    SUM(new_deaths) AS total_deaths,
    (NULLIF(SUM(new_deaths), 0) / SUM(new_cases)) *100 AS death_percentage
    FROM covid_clean
WHERE continent IS NOT NULL;





SELECT * FROM covid_clean;


-- looking for countries with highest death count
SELECT location, max(total_deaths) as totalDeaths
FROM covid_clean
WHERE continent IS NOT NULL
GROUP BY location
ORDER BY totalDeaths DESC;


SELECT * FROM covid_clean;









----------------------------------

SELECT 
    C.date,
    C.continent,
    C.location,
    C.population,
    V.new_vaccinations
FROM
    CovidDeaths C
    JOIN CovidVaccinations V
ON 
    C.location = V.location
    and C.date = V.date
WHERE C.continent IS NOT NULL
ORDER BY 2,3;

-------------------------


SELECT 
    C.date,
    C.continent,
    C.location,
    C.population,
    V.new_vaccinations
FROM
    CovidDeaths C
    JOIN CovidVaccinations V
ON 
    C.location = V.location
    and C.date = V.date
WHERE C.continent IS NOT NULL
ORDER BY 2,3;





SELECT 
    C.continent,
    C.location,
    C.date,    
    C.population,
    V.new_vaccinations,
    SUM(CONVERT(INT, V.new_vaccinations)) OVER (PARTITION BY C.location Order By C.location, c.date) AS total_vaccinations
FROM
    CovidDeaths C
    JOIN CovidVaccinations V
ON 
    C.location = V.location
    and C.date = V.date
WHERE C.continent IS NOT NULL
ORDER BY 2,3;
-- alot of duplicate rows (data set issue)






-- Using CTE
WITH VaccinationsPerDay AS (
    SELECT
        location,
        date,
        SUM(CONVERT(INT, ISNULL(new_vaccinations, 0))) AS daily_vaccinations
    FROM CovidVaccinations
    GROUP BY location, date
)
SELECT
    C.continent,
    C.location,
    C.date,
    C.population,
    V.daily_vaccinations,
    SUM(V.daily_vaccinations) 
        OVER (PARTITION BY C.location ORDER BY C.date)
        AS total_vaccinations
FROM CovidDeaths C
JOIN VaccinationsPerDay V
    ON C.location = V.location
   AND C.date = V.date
WHERE C.continent IS NOT NULL
ORDER BY C.location, C.date;


-------------------------

With vaccinations As
(
SELECT 
    C.continent,
    C.location,
    C.date,    
    C.population,
    V.new_vaccinations,
    SUM(CONVERT(INT, V.new_vaccinations)) OVER (PARTITION BY C.location Order By C.location, c.date) AS total_vaccinations
FROM
    CovidDeaths C
    JOIN CovidVaccinations V
ON 
    C.location = V.location
    and C.date = V.date
WHERE C.continent IS NOT NULL
)
Select *, (total_vaccinations / population)*100 as vaccinationPercentage from vaccinations;


---



WITH VaccinationsPerDay AS (
    SELECT
        location,
        date,
        SUM(CONVERT(INT, ISNULL(new_vaccinations, 0))) AS daily_vaccinations
    FROM CovidVaccinations
    GROUP BY location, date
),
Vaccinations AS (
    SELECT 
        C.continent,
        C.location,
        C.date,    
        C.population,
        V.daily_vaccinations,
        SUM(V.daily_vaccinations) 
            OVER (PARTITION BY C.location ORDER BY C.date) 
            AS total_vaccinations
    FROM CovidDeaths C
    JOIN VaccinationsPerDay V
        ON C.location = V.location
       AND C.date = V.date
    WHERE C.continent IS NOT NULL
)
SELECT *,
       (total_vaccinations / population) * 100 AS vaccinationPercentage
FROM Vaccinations
ORDER BY location, date;


-- Temp table
Drop Table if exists #VaccinationPercentage;
CREATE TABLE #VaccinationPercentage
(
continent nvarchar(255),
location nvarchar(255),
date datetime,
population numeric,
new_vaccination numeric,
total_vaccinations numeric
)


Insert Into #VaccinationPercentage
SELECT 
    C.continent,
    C.location,
    C.date,    
    C.population,
    CONVERT(INT, V.new_vaccinations),
    SUM(CONVERT(INT, V.new_vaccinations)) OVER (PARTITION BY C.location Order By C.location, c.date) AS total_vaccinations
FROM
    CovidDeaths C
    JOIN CovidVaccinations V
ON 
    C.location = V.location
    and C.date = V.date
WHERE C.continent IS NOT NULL

select 
    *,
    (total_vaccinations / population)*100 as percentage
    
from #VaccinationPercentage;
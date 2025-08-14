select * from CovidDeaths
select * from CovidVaccinations

select Location,date,total_cases,total_deaths
from CovidDeaths

--total cases vs total deaths



SELECT 
    Location,
    date,
    total_cases,
    total_deaths,
    CASE 
        WHEN total_cases = 0 OR total_cases IS NULL THEN NULL
        ELSE (total_deaths * 100.0 / total_cases)
    END AS death_percentage
FROM CovidDeaths
where location = 'india';

select count(*) from coviddeaths
-- based on population
SELECT 
    Location,
    date,
    total_cases,
    population,
    CASE 
        WHEN total_cases = 0 OR total_cases IS NULL THEN NULL
        ELSE (population * 100.0 / total_cases)
    END AS death_percentage
FROM CovidDeaths
where location = 'india';


--countries with highest infection rate based on population
SELECT 
Location,
    MAX(total_cases) as highestinfected,
    population
	FROM CovidDeaths
	group by location,population
   order by highestinfected desc

   -- countries with highest death count by population

   SELECT 
Location,
    MAX(total_deaths) as deathcount,
    population
	FROM CovidDeaths
	where continent is not null
	group by location,population
   order by deathcount desc
   
   -- showing continents with highest death count

   SELECT 
continent,
    MAX(total_deaths) as deathcount
	FROM CovidDeaths
	where continent is not null
	group by continent
   order by deathcount desc

   -- joining the 2 tables

   select*from CovidDeaths as dea
 Join CovidVaccinations as vac
   on dea.date=vac.date
   and dea.location=vac.location

   -- new vaccinations

    select dea.continent,dea.location,dea.date,dea.population,vac.new_vaccinations
	from CovidDeaths as dea
 Join CovidVaccinations as vac
   on dea.date=vac.date
   and dea.location=vac.location

   -- percentage of vaccinations on the population

   select dea.continent,dea.location,dea.date,dea.population,vac.new_vaccinations
	from CovidDeaths as dea
 Join CovidVaccinations as vac
   on dea.date=vac.date
   and dea.location=vac.location
   where dea.continent is not null
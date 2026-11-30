use world;

-- muestra nombre, poblacion, esperanza de vida y region de paises de europa entre 10 y 50 millones de habitantes, ordenados por esperanza de vida descendente y nombre ascendente
select name, population, lifeexpectancy, region
from country
where continent = 'Europe'
  and population between 10000000 and 50000000
order by lifeexpectancy desc, name asc;

-- muestra nombre, continente y region de paises que empiezan por a en europa o africa, ordenados por continente y nombre
select name, continent, region
from country
where name like 'A%'
  and continent in ('Europe', 'Africa')
order by continent, name;

-- muestra nombre, ano de independencia, forma de gobierno y poblacion de republicas independizadas entre 1950 y 1970 con mas de 1 millon de habitantes
select name, indepyear, governmentform, population
from country
where governmentform like '%Republic%'
  and indepyear between 1950 and 1970
  and population > 1000000
order by indepyear, name;

-- muestra nombre, continente, poblacion y forma de gobierno de paises sin ano de independencia registrado y con poblacion mayor que 0
select name, continent, population, governmentform
from country
where indepyear is null
  and population > 0
order by population desc, name;

-- muestra nombre, continente, gnp y esperanza de vida de paises cuyo gnp actual es menor que el anterior y tienen esperanza de vida menor que 60
select name, continent, gnp, lifeexpectancy
from country
where gnp < gnpold
  and lifeexpectancy < 60
order by continent, name;

-- muestra codigo de pais, distrito y poblacion de ciudades de espana, francia, italia o alemania con al menos 500000 habitantes
select countrycode, district, population
from city
where countrycode in ('ESP', 'FRA', 'ITA', 'DEU')
  and population >= 500000
order by countrycode, population desc;

-- muestra las 10 primeras ciudades de china (nombre, distrito y poblacion)
select name, district, population
from city
where countrycode = 'CHN'
limit 10;

-- muestra codigo de pais, idioma y porcentaje de los idiomas oficiales
select countrycode, language, percentage
from countrylanguage
where isofficial = 'T';

-- muestra nombre, continente, superficie y poblacion de paises de africa u oceania con superficie mayor a 1000000 y poblacion mayor a 20000000
select name, continent, surfacearea, population
from country
where continent in ('Africa', 'Oceania')
  and surfacearea > 1000000
  and population > 20000000;

-- muestra nombre, forma de gobierno y poblacion de paises de europa que sean monarquia o superen los 50000000 de habitantes
select name, governmentform, population
from country
where continent = 'Europe'
  and (governmentform like '%Monarchy%' or population > 50000000)
order by population desc, name;

-- muestra continente, numero de paises y poblacion total de continentes con mas de 20 paises, ordenados por numero de paises descendente
select continent, count(*) as num_paises, sum(population) as poblacion_total
from country
group by continent
having count(*) > 20
order by num_paises desc;

-- muestra region, numero de paises y poblacion total de regiones con al menos 5 paises y mas de 100000000 de habitantes
select region, count(*) as num_paises, sum(population) as poblacion_total
from country
group by region
having count(*) >= 5 and sum(population) > 100000000
order by poblacion_total desc;

-- muestra forma de gobierno, numero de paises y poblacion media de formas de gobierno con al menos 3 paises y media superior a 20000000
select governmentform, count(*) as num_paises, avg(population) as poblacion_media
from country
group by governmentform
having count(*) >= 3 and avg(population) > 20000000
order by poblacion_media desc;

-- muestra ano de independencia, numero de paises y poblacion total de anos con 4 o mas paises independizados
select indepyear, count(*) as num_paises, sum(population) as poblacion_total
from country
where indepyear is not null
group by indepyear
having count(*) >= 4
order by num_paises desc, indepyear desc;

-- muestra continente, paises con dato de esperanza de vida y esperanza media de continentes con media mayor a 70 y al menos 10 paises con dato
select continent, count(lifeexpectancy) as paises_con_dato, avg(lifeexpectancy) as esperanza_media
from country
group by continent
having avg(lifeexpectancy) > 70 and count(lifeexpectancy) >= 10
order by esperanza_media desc;

-- muestra idioma y numero de paises donde es oficial para idiomas oficiales en mas de 5 paises
select language, count(*) as num_paises
from countrylanguage
where isofficial = 'T'
group by language
having count(*) > 5
order by num_paises desc, language asc;

-- muestra idioma, numero de paises donde esta registrado y porcentaje medio para idiomas en 3 o mas paises con media superior a 50
select language, count(*) num_paises, avg(percentage)  porcentaje_medio
from countrylanguage
group by language
having count(*) >= 3 and avg(percentage) > 50
order by porcentaje_medio desc, language desc;

-- paises con 50 ciudades o mas en la tabla city 
select countrycode, count(*) num_ciudades, max(population) ciudad_mas_poblada, sum(population)  poblacion_total_ciudades
from city
group by countrycode
having count(*) >= 50
order by num_ciudades desc;

-- muestra codigo de pais, distrito, numero de ciudades y poblacion total de los distritos con al menos 4 ciudades y mas de 10 millones de habitantes, ordenados por poblacion total descendente
select countrycode, district, count(*) as num_ciudades, sum(population) as poblacion_total
from city
group by countrycode, district
having count(*) >= 4 and sum(population) > 10000000
order by poblacion_total desc;

-- muestra region, numero de paises, esperanza de vida minima y maxima para regiones con 5 paises o mas donde la esperanza minima sea menor a 50 y la maxima mayor a 75, ordenadas por esperanza minima y region
select region, count(*) as num_paises, min(lifeexpectancy) as esperanza_minima, max(lifeexpectancy) as esperanza_maxima
from country
group by region
having count(*) >= 5 and min(lifeexpectancy) < 50 and max(lifeexpectancy) > 75
order by esperanza_minima asc, region asc;









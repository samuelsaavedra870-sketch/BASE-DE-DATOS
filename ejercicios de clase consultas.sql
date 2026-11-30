USE reservas;

-- MOSTRAR TIDAS LAS FILAS DE ÑA TABLA USUARIOS 
SELECT * 
FROM usuarios;

-- mostrar los nombres de todos los usuarios 
SELECT nombre
FROM usuarios;

-- mostrar el listado de usuarios sin repeticiones 
select distinct nombre
from usuarios;

-- mostrar los polideportivos que hay en zaragosa 
select* 
from polideportivos
where ciudad='Zaragoza';

-- mostrar un listado de los usuarios ordenados por apellidos y nombre 
-- el orden poir defecto es ascendente 
select *
FROM usuarios 
order by apellidos , nombre;

-- mostrar el listado anterior, pero apellidos se ordenara descendentemente y nombre ascendentemente 
select *
FROM usuarios 
order by apellidos desc, nombre ;

-- mostramos los nombres de los usuarios usando un alias para el nombre 
select nombre "NOMBRE DE USUARIO" 
FROM usuarios; 

-- creamos una columna calcualada con el alias precio_iva 
select id,codigo,tipo, precio, 1.21 * precio "precio_iva"
from pistas;

-- muestra aquellos ususarios que no sean de zaragosa 
select *
from usuarios 
where ciudad != 'Zaragoza'; 

-- muestrame aquellos usuarios con un id mayor a 10 y que sean de la ciudad zaragoza
select * 
from usuarios 
where id > 10 and ciudad = 'Zaragoza'; 

-- muestra aquellos usuarios que sean de la ciudad de zaragoza o de huesca 
select *
from usuarios 
where ciudad= 'Zaragoza' or ciudad = 'huesca';

-- muestrame usuarios que no sean de la ciudad de zaragoza 
select *
from usuarios
where not (ciudad= 'Zaragoza'); 

-- nombres de los polideportivos que estan en una ciudad 
-- cuyo nombre empieza por z y tiene 8 caracteres 
select nombre
from usuarios 
where ciudad like 'Z_______';

-- nombre de los polideportivos cuya ciudad empiezen por z
select nombre 
from polideportivos 
where ciudad like 'Z%';

-- nombres de los polideportivos que esten en una ciudad cuyo nombre tenga una 'a' en la 2ª posicion y uina t en la 4ª posicion 
select nombre 
from usuarios 
where nombre like '_a_t%';

-- nombre y apellidos de los usuarios que no indicaron su fecha de nacimiento
select nombre, apellidos 
from usuarios where fecha_nacimiento is not null;

-- muestra los polideportivos que se encuentran en la ciudad de zaragoza, huesca y teruel 
select *
from polideportivos 
where (ciudad= 'Zaragoza') or (ciudad= 'Huesca') or (ciudad= 'Teruel');

select * 
from polideportivos 
where ciudad in ('Zaragoza', 'Huesca', 'Teruel');

-- muestras los polideportios que no se encuentran en la ciudad de zaradosa 
-- Huesca y Teruel 
select * 
from polideportivos 
where ciudad not in ('Zaragoza', 'Huesca', 'Teruel');

-- muestra las personas nacidas en el año 2013
select *from usuarios where fecha_nacimiento between '2013-01-01' and '2013-01-01';




-- muestra las personas 
select *from usuarios where fecha_nacimiento not between '2013-01-01' and '2013-01-01';


-- muestrame las personas por apellidos y nombre 
select concat(apellidos ',' , nombre) 
from usuarios 
order by apellidos, nombres; 

-- mostramos las 1 primeras filas de la tabla de usuarios ordenadas por apellidos y nombre
select *
from usuarios 
order by apellidos, nombre 
limit 10;

-- numero de polideportivos en Zaragosa 
select count(*) as "Num Polideportivos" from polideportivos where ciudad = 'Zaragosa';

-- cuanto dinero costaria alquilar todas las pistas del polideportivo cuyo id es 23 
select sum(precio) from pistas where id_polideportivo =23;

-- cuanto vale la pista mas barata?
select * from pistas order by precio limit 1;

select min(precio) as "pista mas barata"from pistas;

-- cuanto vale la pista mas cara?
select max(precio) as "pista mas cara" from pistas;

-- cual es el precio promedio de las pistas?
select upper('SQL es un lenguaje de consulta estructurado');

-- convierte una cadena de caracteres a miniscula.
select lower('SQL es un lenguaje de consulta estructurado');

-- devuelve la logintud de una cadena de caracteres 
select length('SQL es un lenguaje de consulta estructurado');
  
-- funcion concat()
select concat('buenos',' dias');

-- funcion trim 
select trim(' ¡curso de sql!');

-- funcion replace 
-- remplaza un caracter por otr caracter nuevo en una cadena de caracteres determinada
-- sustituye el caracter 'a' por el caracter 'c' en el texto 
select replace('ABC ABC ABC','AB','C');

-- funcion reverse 
-- ivierte una cadena de caracteres 
-- invierte una cadena de caracteres 
select reverse ('agalam');

-- funcion now() 
-- devuelve la fecha y hora actual 
select now();

-- funcion round ()
-- devuelve el valor numerico  
select round(235.415, 2);
























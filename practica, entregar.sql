use jardineria;
-- Obtener la ciudad y el teléfono de las oficinas de EEUU.
select ciudad, telefono 
from oficina
where pais= 'EEUU';

-- Obtener el cargo, nombre, apellidos e email del jefe de la empresa.
select puesto, nombre, apellido1, apellido2, email 
from empleado;

-- Obtener el nombre, apellidos y cargo de aquellos que no sean representantes de ventas.
select nombre, apellido1, apellido2, puesto
from empleado 
where puesto != 'Representante Ventas';

-- Obtener el número de clientes que tiene la empresa.
select count(*) total_cliente
from cliente;

-- Obtener el nombre de los clientes españoles
select nombre_cliente 
from cliente
where pais ='Spain';

-- Obtener cuántos clientes tiene la empresa en cada país.
select pais, COUNT(*) total_clientes
from cliente
group by pais;

-- Obtener cuántos clientes tiene la empresa en la ciudad de Madrid.
select ciudad, COUNT(*) total_clientes
from cliente
where ciudad ='Madrid';

-- Obtener el código de empleado y el número de clientes al que atiende cada representante de ventas.
select codigo_empleado_rep_ventas,  count(*) total_clientes
from cliente
group by codigo_empleado_rep_ventas;

-- Obtener cuál fue el primer y último pago que hizo el cliente cuyo código es el número 3.
select min(fecha_pago), max(fecha_pago) 
from pago 
where codigo_cliente ='3';

-- Obtener el código de cliente de aquellos clientes que hicieron pagos en 2008.
select distinct codigo_cliente 
from pago
where year (fecha_pago) between '2008-01-01' and '2008-12-31';

-- Obtener los distintos estados por los que puede pasar un pedido.
select concat(estado) estado 
from pedido 
group by estado


-- Obtener cuántos productos existen en cada línea de pedido.
select concat(*) total_producto
from producto;

 




use jardinera;
-- 1.	Obtener la ciudad y el teléfono de las oficinas de EEUU. 
SELECT ciudad, telefono
FROM oficina
WHERE pais = 'EEUU';

-- 2.	Obtener el cargo, nombre, apellidos e email del jefe de la empresa. 
select puesto, nombre, apellido1, apellido2, email
from empleado
where codigo_jefe is null;

-- 3.	Obtener el nombre, apellidos y cargo de aquellos que no sean representantes de ventas. 
select nombre, apellido1, apellido2, puesto
from empleado
where puesto <> 'Representante Ventas';

-- 4.	Obtener el número de clientes que tiene la empresa. 
select count(*) as total_clientes
from cliente;

-- 5.	Obtener el nombre de los clientes españoles. 
select nombre_cliente
from cliente
where pais = 'Spain';

-- 6.	Obtener cuántos clientes tiene la empresa en cada país. 
select pais, count(*)  total_clientes
from cliente
group by pais;

-- 7.	Obtener cuántos clientes tiene la empresa en la ciudad de Madrid. 
select count(*)  clientes_madrid 
from cliente 
where ciudad = 'madrid';

-- 8.	Obtener el código de empleado y el número de clientes al que atiende cada representante de ventas. 
select codigo_empleado_rep_ventas, count(*)  total_clientes
from cliente
where codigo_empleado_rep_ventas is not null
group by codigo_empleado_rep_ventas;

-- 9.	Obtener cuál fue el primer y último pago que hizo el cliente cuyo código es el número 3.  
select min(fecha_pago)  primer_pago, max(fecha_pago)  ultimo_pago
from pago
where codigo_cliente = 3;
 
-- 10.	Obtener el código de cliente de aquellos clientes que hicieron pagos en 2008
select distinct codigo_cliente
from pago
where year(fecha_pago) = 2008;

-- 11.	Obtener los distintos estados por los que puede pasar un pedido. 
select distinct estado
from pedido;

-- 12.	Obtener el número de pedido, código de cliente, fecha requerida y fecha de entrega de los pedidos que no han sido entregados a 
-- tiempo. 
select codigo_pedido, codigo_cliente, fecha_esperada, fecha_entrega
from pedido
where fecha_entrega > fecha_esperada;

-- 13. Obtener cuántos productos existen en cada línea de pedido.
select codigo_pedido, numero_linea, cantidad
from detalle_pedido;

-- 14.	Obtener un listado de los 20 códigos de productos más pedidos ordenado por cantidad pedida. 
select codigo_producto, sum(cantidad) as total_pedido
from detalle_pedido
group by codigo_producto
order by total_pedido desc
limit 20;

-- 15.	Obtener el número de pedido, código de cliente, fecha requerida 
-- y fecha de entrega de los pedidos cuya fecha de entrega ha sido al menos
-- dos días antes de la fecha requerida. (Usar la función addDate) 
select codigo_pedido, codigo_cliente, fecha_esperada, fecha_entrega
from pedido
where fecha_entrega <= adddate(fecha_esperada, interval -2 day);

-- 16.	Obtener el nombre, apellidos, oficina y cargo de aquellos que no sean representantes de ventas. 
select nombre, apellido1, apellido2, codigo_oficina, puesto
from empleado
where puesto <> 'Representante Ventas';

-- 17.	Obtener el número de clientes que tiene asignado cada representante de ventas.  
select e.codigo_empleado, e.nombre, e.apellido1, count(c.codigo_cliente) as total_clientes
from empleado e
left join cliente c on e.codigo_empleado = c.codigo_empleado_rep_ventas
where e.puesto = 'Representante Ventas'
group by e.codigo_empleado, e.nombre, e.apellido1;

-- 18.	Obtener un listado con el precio total de cada pedido.  
select codigo_pedido, sum(cantidad * precio_unidad) as precio_total
from detalle_pedido
group by codigo_pedido;

-- 19.	Obtener cuántos pedidos tiene cada cliente en cada estado. 
select codigo_cliente, estado, count(*) as total_pedidos
from pedido
group by codigo_cliente, estado;

-- 20.	Obtener una lista con el código de oficina, ciudad, 
-- región y país de aquellas oficinas que estén en países que cuyo nombre empiece por “E”. 
select codigo_oficina, ciudad, region, pais
from oficina
where pais like 'E%';

-- 21.	Obtener el nombre, gama, dimensiones, cantidad en stock y el precio de venta de los cinco productos más caros. 
select nombre, gama, dimensiones, cantidad_en_stock, precio_venta
from producto
order by precio_venta desc
limit 5;

-- 22.	Obtener el código y la facturación de aquellos pedidos mayores de 2000 euros. 
select codigo_pedido, sum(cantidad * precio_unidad) as facturacion
from detalle_pedido
group by codigo_pedido
having sum(cantidad * precio_unidad) > 2000;

-- 23.	Obtener una lista de los productos mostrando el stock total, la gama y el proveedor. 
select gama, proveedor, sum(cantidad_en_stock) as stock_total
from producto
group by gama, proveedor;

-- 24.	Obtener el número de pedidos y código de cliente de aquellos pedidos cuya fecha de pedido sea igual a la de la fecha de entrega. 
select codigo_pedido, codigo_cliente
from pedido
where fecha_pedido = fecha_entrega;

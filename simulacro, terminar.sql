-- Muestra el código de pedido, la fecha de pedido, la fecha esperada, la fecha de entrega y el código de
-- cliente de los pedidos cuyo estado es Entregado, cuya fecha de pedido pertenece al año 2008, que tienen
-- fecha de entrega y en los que esa entrega es posterior a la fecha esperada. Ordena por fecha de entrega
-- descendente y, en caso de empate, por código de pedido.
use jardineria;
select codigo_pedido, fecha_pedido, fecha_esperada, fecha_entrega, codigo_cliente 
from pedido 
where estado ='entregado' and fecha_pedido between '2008-01-01' and '2008-12-31' and fecha_esperada < fecha_entrega and fecha_entrega is not null
order by codigo_cliente desc, fecha_entrega desc;

-- Muestra el código de producto, el nombre, la gama, la cantidad en stock, el precio de venta y el precio de
-- proveedor de los productos de las gamas Frutales u Ornamentales. Deben tener precio de proveedor
-- informado, un precio de venta superior a 50, un stock entre 15 y 40 unidades (ambos inclusive) y un precio
-- de venta inferior al doble del precio de proveedor. Ordena por precio de venta descendente y, en caso de
--  empate, por código de producto.
select codigo_producto, nombre, gama, cantidad_en_stock, precio_venta, precio_proveedor 
from producto
where gama in ('frutales', 'ornamentales') and  precio_proveedor is not null and precio_venta > 50 and cantidad_en_stock between 15 and 40 and precio_venta < precio_proveedor *2
order by precio_venta desc, codigo_producto desc; 

-- Muestra el código de pedido, la fecha de pedido, la fecha esperada, el estado y el código de cliente de los
-- pedidos rechazados o pendientes que no tienen fecha de entrega, cuya fecha esperada es anterior al 1 de
-- febrero de 2009, que tienen comentarios y cuyo cliente no es el 5 ni el 7. Ordena por fecha esperada y, en
-- caso de empate, por código de pedido.
select codigo_pedido, fecha_pedido, fecha_esperada, estado, codigo_cliente
from pedido
where estado in  ('rechazado','pendiente') and fecha_entrega is null and fecha_esperada < '2009-02-01' and codigo_cliente not in ('5', '7')
order by fecha_esperada, codigo_pedido;

-- Muestra el nombre, el primer apellido, el email, el código de oficina y el puesto de los empleados que no
-- son representantes de ventas, que tienen jefe, cuyo email pertenece al dominio jardineria.es y que
-- trabajan en las oficinas TAL-ES, MAD-ES o BCN-ES. Ordena por código de oficina, primer apellido y
-- nombre.
select nombre, apellido1, apellido2, email, codigo_oficina, puesto
from empleado
where empleado != 'representante de ventas' and email like ('@jardineria.es') and codigo_oficina in ('TAL-ES', 'MAD-ES', 'BCN-ES') 
order by codigo_oficina, apellido1, nombre;
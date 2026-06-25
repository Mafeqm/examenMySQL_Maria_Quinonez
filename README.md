Pizzeria Campus - organizacion del servicio 🏢
El propósito es diseñar una base de datos que permita gestionar eficientemente los productos, combos, pedidos y clientes de una pizzería. El sistema debe almacenar información sobre pizzas, panzarottis, otros productos no elaborados (bebidas, postres, etc.), adiciones y el menú disponible. Además, se deberán registrar los pedidos de los clientes, que pueden ser para consumir en el lugar o para recoger.

📁 Estructura del Proyecto
El repositorio está organizado siguiendo las buenas prácticas de bases de datos, separando los scripts según su propósito:

ddl.sql (Data Definition Language): Contiene la creación de la base de datos rrhh_agencia y la estructura de la tabla empleados con sus respectivas restricciones de integridad.
dml.sql (Data Manipulation Language): Contiene la inserción de los  registros para las pruebas.
dql.sql (Data Query Language): Contiene la consulta de transformación que genera el reporte utilizando las funciones de texto requeridas.
🛠️ Tecnologías Utilizadas
Motor de Base de Datos: MySQL Server
Cliente GUI: MySQL Workbench
drawSQL: para la parte visual

📊 Transformaciones Aplicadas (DQL)
En el script de consulta se implementaron las siguientes funciones para el reporte final:

SELECT p.nombre, SUM(pd.cantidad) AS total_vendido 
FROM pedido_detalles pd
JOIN productos p ON pd.producto_id = p.id
GROUP BY p.id ORDER BY total_vendido DESC;

SELECT c.nombre, SUM(pd.cantidad * pd.precio_unitario) AS ingresos_totales
FROM pedido_detalles pd
JOIN combos c ON pd.combo_id = c.id
GROUP BY c.id;

SELECT tipo_entrega, COUNT(*) AS total_pedidos 
FROM pedidos 
GROUP BY tipo_entrega;

SELECT a.nombre, SUM(da.cantidad) AS total_solicitado
FROM detalle_adiciones da
JOIN adiciones a ON da.adicion_id = a.id
GROUP BY a.id ORDER BY total_solicitado DESC;

SELECT cat.nombre AS categoria, SUM(pd.cantidad) AS total_vendido
FROM pedido_detalles pd
JOIN productos p ON pd.producto_id = p.id
JOIN categorias cat ON p.categoria_id = cat.id
GROUP BY cat.id;

SELECT c.nombre, COALESCE(AVG(pd.cantidad), 0) AS promedio_pizzas
FROM clientes c
LEFT JOIN pedidos pe ON c.id = pe.cliente_id
LEFT JOIN pedido_detalles pd ON pe.id = pd.pedido_id
LEFT JOIN productos p ON pd.producto_id = p.id AND p.categoria_id = 1
GROUP BY c.id;

SELECT DAYNAME(fecha_hora) AS dia_semana, SUM(total) AS total_ventas
FROM pedidos
GROUP BY DAYOFWEEK(fecha_hora), DAYNAME(fecha_hora)
ORDER BY DAYOFWEEK(fecha_hora);

SELECT SUM(pd.cantidad) AS total_panzarottis_con_extra_queso
FROM pedido_detalles pd
JOIN productos p ON pd.producto_id = p.id
JOIN detalle_adiciones da ON pd.id = da.pedido_detalle_id
JOIN adiciones a ON da.adicion_id = a.id
WHERE p.categoria_id = 2 AND a.nombre = 'Extra Queso';

SELECT DISTINCT pd.pedido_id
FROM pedido_detalles pd
JOIN combo_productos cp ON pd.combo_id = cp.combo_id
JOIN productos p ON cp.producto_id = p.id
WHERE p.categoria_id = 3;

SELECT c.nombre, COUNT(p.id) AS total_pedidos
FROM pedidos p
JOIN clientes c ON p.cliente_id = c.id
WHERE p.fecha_hora >= DATE_SUB('2026-06-25', INTERVAL 1 MONTH)
GROUP BY c.id HAVING total_pedidos > 5;

SELECT SUM(pd.cantidad * pd.precio_unitario) AS ingresos_no_elaborados
FROM pedido_detalles pd
JOIN productos p ON pd.producto_id = p.id
WHERE p.categoria_id IN (3, 4);

SELECT AVG(total_adiciones) AS promedio_adiciones_por_pedido
FROM (
    SELECT p.id, COALESCE(SUM(da.cantidad), 0) AS total_adiciones
    FROM pedidos p
    LEFT JOIN pedido_detalles pd ON p.id = pd.pedido_id
    LEFT JOIN detalle_adiciones da ON pd.id = da.pedido_detalle_id
    GROUP BY p.id
) AS subconsulta;

SELECT COUNT(*) AS combos_vendidos
FROM pedido_detalles pd
JOIN pedidos p ON pd.pedido_id = p.id
WHERE pd.combo_id IS NOT NULL AND p.fecha_hora >= DATE_SUB('2026-06-25', INTERVAL 1 MONTH);

SELECT c.nombre 
FROM pedidos p
JOIN clientes c ON p.cliente_id = c.id
GROUP BY c.id
HAVING SUM(CASE WHEN p.tipo_entrega = 'Recoger' THEN 1 ELSE 0 END) > 0 
   AND SUM(CASE WHEN p.tipo_entrega = 'Local' THEN 1 ELSE 0 END) > 0;
   
   SELECT COUNT(DISTINCT pd.id) AS productos_personalizados
FROM pedido_detalles pd
JOIN detalle_adiciones da ON pd.id = da.pedido_detalle_id;

SELECT pedido_id, COUNT(DISTINCT producto_id) AS productos_distintos
FROM pedido_detalles
WHERE producto_id IS NOT NULL
GROUP BY pedido_id HAVING productos_distintos > 3;

SELECT AVG(ingreso_diario) AS promedio_ingresos_por_dia
FROM (
    SELECT DATE(fecha_hora) AS fecha, SUM(total) AS ingreso_diario
    FROM pedidos GROUP BY DATE(fecha_hora)
) AS sub_ingresos;

SELECT c.nombre 
FROM clientes c
JOIN pedidos p ON c.id = p.cliente_id
JOIN pedido_detalles pd ON p.id = pd.pedido_id
JOIN productos prod ON pd.producto_id = prod.id
WHERE prod.categoria_id = 1
GROUP BY c.id
HAVING SUM(CASE WHEN pd.id IN (SELECT pedido_detalle_id FROM detalle_adiciones) THEN 1 ELSE 0 END) / COUNT(pd.id) > 0.5;

SELECT AVG(ingreso_diario) AS promedio_ingresos_por_dia
FROM (
    SELECT DATE(fecha_hora) AS fecha, SUM(total) AS ingreso_diario
    FROM pedidos GROUP BY DATE(fecha_hora)
) AS sub_ingresos;

SELECT c.nombre 
FROM clientes c
JOIN pedidos p ON c.id = p.cliente_id
JOIN pedido_detalles pd ON p.id = pd.pedido_id
JOIN productos prod ON pd.producto_id = prod.id
WHERE prod.categoria_id = 1
GROUP BY c.id
HAVING SUM(CASE WHEN pd.id IN (SELECT pedido_detalle_id FROM detalle_adiciones) THEN 1 ELSE 0 END) / COUNT(pd.id) > 0.5;
SELECT 
    (SUM(CASE WHEN p.categoria_id IN (3,4) THEN pd.cantidad * pd.precio_unitario ELSE 0 END) / 
     SUM(pd.cantidad * pd.precio_unitario)) * 100 AS porcentaje_no_elaborados
FROM pedido_detalles pd
JOIN productos p ON pd.producto_id = p.id;

SELECT DAYNAME(fecha_hora) AS dia_semana, COUNT(*) AS total_pedidos
FROM pedidos
WHERE tipo_entrega = 'Recoger'
GROUP BY DAYNAME(fecha_hora)
ORDER BY total_pedidos DESC LIMIT 1;


🚀 Cómo Ejecutar el Proyecto
Clona este repositorio o descarga los archivos.
Abre tu cliente de MySQL Workbench y conéctate a tu servidor local.
Ejecuta los scripts en el siguiente orden estricto:
ddl.sql
dml.sql
dql.sql
Revisa la pestaña de resultados en Workbench para visualizar el reporte formateado.

-- PROYECTO CAPSTONE: INSTACART EDA
-- ARCHIVO: analisis.sql
-- OBJETIVO: Extraccion de insights, KPIs y funciones de ventana

-- -----------------------------------------------------------------------------
-- 1. KPIs GLOBALES: Facturación total y ticket promedio por pedido
WITH ventas_por_pedido AS (
    SELECT 
        dp.id_pedido,
        SUM(dp.cantidad * p.precio) AS total_pedido
    FROM detalle_pedidos dp
    JOIN productos p ON dp.id_producto = p.id_producto
    GROUP BY dp.id_pedido
)
SELECT 
    COUNT(id_pedido) AS total_pedidos,
    SUM(total_pedido) AS facturacion_total,
    ROUND(AVG(total_pedido), 2) AS ticket_promedio
FROM ventas_por_pedido;

-- 2. TOP PRODUCTOS POR FACTURACIÓN CON FUNCIÓN DE VENTANA (DENSE_RANK)

SELECT 
    p.nombre_producto,
    p.departamento,
    SUM(dp.cantidad) AS unidades_vendidas,
    SUM(dp.cantidad * p.precio) AS facturacion_producto,
    DENSE_RANK() OVER (ORDER BY SUM(dp.cantidad * p.precio) DESC) AS ranking_ventas
FROM detalle_pedidos dp
JOIN productos p ON dp.id_producto = p.id_producto
GROUP BY p.id_producto, p.nombre_producto, p.departamento
ORDER BY ranking_ventas;

-- 3. ANÁLISIS DE CLIENTES: Frecuencia de compra y valor total (LTV simple)
SELECT 
    c.id_cliente,
    c.nombre,
    c.segmento,
    COUNT(DISTINCT pe.id_pedido) AS total_pedidos_realizados,
    COALESCE(SUM(dp.cantidad * p.precio), 0) AS gasto_acumulado
FROM clientes c
LEFT JOIN pedidos pe ON c.id_cliente = pe.id_cliente
LEFT JOIN detalle_pedidos dp ON pe.id_pedido = dp.id_pedido
LEFT JOIN productos p ON dp.id_producto = p.id_producto
GROUP BY c.id_cliente, c.nombre, c.segmento
ORDER BY gasto_acumulado DESC;

-- 4. EVOLUCIÓN TEMPORAL: Facturación por fecha y suma acumulada (Running Total)
WITH ventas_diarias AS (
    SELECT 
        pe.fecha_pedido,
        SUM(dp.cantidad * p.precio) AS venta_del_dia
    FROM pedidos pe
    JOIN detalle_pedidos dp ON pe.id_pedido = dp.id_pedido
    JOIN productos p ON dp.id_producto = p.id_producto
    GROUP BY pe.fecha_pedido
)
SELECT 
    fecha_pedido,
    venta_del_dia,
    SUM(venta_del_dia) OVER (ORDER BY fecha_pedido) AS venta_acumulada_historica
FROM ventas_diarias
ORDER BY fecha_pedido;

-- 5. CANASTA DE COMPRA (Cross-selling): Departamentos más combinados
SELECT 
    p.departamento,
    COUNT(DISTINCT dp.id_pedido) AS pedidos_que_incluyen_depto,
    SUM(dp.cantidad) AS volumen_articulos
FROM detalle_pedidos dp
JOIN productos p ON dp.id_producto = p.id_producto
GROUP BY p.departamento
ORDER BY volumen_articulos DESC;

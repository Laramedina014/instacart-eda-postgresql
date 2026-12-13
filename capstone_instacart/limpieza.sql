-- PROYECTO CAPSTONE: INSTACART EDA
-- ARCHIVO: limpieza.sql
-- OBJETIVO: Identificación y tratamiento de nulos, y validación de consistencia.

-- 1. Deteccion de los valores nulos en la tabla productos
SELECT 
    id_producto,
    nombre_producto,
    departamento,
    precio
FROM productos
WHERE precio IS NULL;

-- 2. Uso de COALESCE para fijar un precio estimado en consultas de negocio
-- Si el precio es NULL, se asume un valor de mercado promedio de $1800.00
SELECT 
    id_producto,
    nombre_producto,
    departamento,
    COALESCE(precio, 1800.00) AS precio_fijo
FROM productos;

-- 3. Actualización 
UPDATE productos
SET precio = 1800.00
WHERE precio IS NULL;

-- 4. Validar consistencia: verificación de duplicados por gmail
SELECT 
    email, 
    COUNT(*) AS total_registros
FROM clientes
GROUP BY email
HAVING COUNT(*) > 1;

-- 5. Validar consistencia: verificar que no haya cantidades en cero o negativas
SELECT * 
FROM detalle_pedidos
WHERE cantidad <= 0;

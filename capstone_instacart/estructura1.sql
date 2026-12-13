-- PROYECTO CAPSTONE: INSTACART EDA
-- ARCHIVO: estructura.sql
-- OBJETIVO: crear base de datos, tablas y carga inicial de datos.
-----------------------------------------------------------------------------------
-- 1. Crear base de datos
-- CREATE DATABASE capstone_project;

-- 2. Limpeza de tablas previas

DROP TABLE IF EXISTS clientes CASCADE;
DROP TABLE IF EXISTS productos CASCADE;
DROP TABLE IF EXISTS pedidos CASCADE;
DROP TABLE IF EXISTS detalle_pedidos CASCADE;

-- 3. Definir tablas ddl
-- TABLA: CLIENTES
CREATE TABLE clientes (
	id_cliente SERIAL PRIMARY KEY,
	nombre VARCHAR(100) NOT NULL,
	emial VARCHAR(150) UNIQUE NOT NULL,
	segmento VARCHAR(50) DEFAULT 'Regular',
	fecha_registro DATE NOT NULL
);

-- TABLA: PRODUCTOS
CREATE TABLE productos (
	id_producto SERIAL PRIMARY KEY,
	nombre_producto VARCHAR(150) NOT NULL,
	departamento VARCHAR(100) NOT NULL,
	precio NUMERIC(10,2)
);

-- TABLA: PEDIDOS
CREATE TABLE pedidos (
	id_pedido SERIAL PRIMARY KEY,
	id_cliente INT NOT NULL,
	fecha_pedido INT NOT NULL,
	estado VARCHAR(30) DEFAULT 'Entragdo',
	CONSTRAINT fk_pedidos_cliente
		FOREIGN KEY (id_cliente) REFEREBCES clientes(id_cliente) ON DELETE CASCADE		
);

-- TABLA: DETALLE DE PEDIDOS (carrito de compra)
CREATE TABLE detalle_pedidos (
	id_detalle SERIAL PRIMARY KEY,
	id_pedido INT NOT NULL,
	id_producto INT NOT NULL,
	cantidad INT NOT NULL CHECK (cantidad > 0),
	CONSTRAINT fk_detalle_pedido
		FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido) ON DELETE CASCADE,
	CONSTRAINT fk_detalle_pedido
		FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE RESTRICT, 
	
);

-- 4. Insercion de datos 
-- CLIENTES
INSERT INTO clientes (nombre, gmail, segmento, fecha_registro) VALUES
('Martina Gómez', 'martina.gomez@gmail.com', 'Premium', '03-01-2026'),
('Joaquín Fernández', 'joaquin.fernandez@gmail.com', 'Regular', '17-02-2026'),
('Sofía Romero', 'sofia.romero@gmail.com', 'Nuevo', '25-03-2026'),
('Tomás Benítez', 'tomas.benitez@gmail.com', 'Regular', '09-04-2026'),
('Valentina Acosta', 'valentina.acosta@gmail.com', 'Premium', '14-05-2026'),
('Mateo Herrera', 'mateo.herrera@gmail.com', 'Nuevo', '30-06-2026'),
('Camila Sosa', 'camila.sosa@gmail.com', 'Regular', '22-07-2026'),
('Benjamín Ruiz', 'benjamin.ruiz@gmail.com', 'Premium', '08-09-2026'),
('Julieta Morales', 'julieta.morales@gmail.com', 'Nuevo', '19-10-2026'),
('Lautaro Díaz', 'lautaro.diaz@gmail.com', 'Regular', '05-11-2026');

-- PRODUCTOS (casos de canasta cruzada y un nulo controlado para COALESCE)
INSERT INTO productos (nombre_producto, departamento, precio) VALUES
('Macerado de Ajo', 'Despensa y Gourmet', 2000),
('Pan Artesanal', 'Panadería', 4000),
('Aceite de Oliva Extra Virgen', 'Despensa y Gourmet', 5000),
('Leche Entera 1L', 'Lácteos', 1500),
('Queso Parmesano', 'Lácteos', 2500),
('Manzanas Rojas 1kg', 'Frutas y Verduras', 1500),
('Té Verde Orgánico', 'Bebidas', NULL), -- Nulo a tratar con COALESCE
('Vino Malbec Reserva', 'Bebidas', 6000);


-- PEDIDOS HECHOS EN DISTINTOS MESES
INSERT INTO pedidos (id_pedido, fecha_pedido, estado) VALUES
(1, '2026-01-18', 'entregado'),
(2, '2026-01-22', 'entregado'),
(1, '2026-02-05', 'entregado'),
(3, '2026-02-14', 'entregado'),
(4, '2026-02-28', 'entregado'),
(1, '2026-03-02', 'entregado'),
(2, '2026-03-10', 'entregado'),
(5, '2026-03-15', 'entregado'),
(3, '2026-03-22', 'entregado'),
(6, '2026-03-25', 'entregado');

-- DETALLE DE PEDIDOS (relaciones de productos en la canasta)
INSERT INTO detalle_pedidos (id_pedido, id_producto, cantidad) VALUES
-- Pedido 1: Martina compra ajo + pan artesanal
(1, 1, 1),
(1, 2, 2),
(1, 3, 1),
-- Pedido 2: Joaquin compra leche y queso
(2, 4, 2),
(2, 5, 1),
-- Pedido 3: Sofia vuelve a comprar ajo + pan + aceite
(3, 1, 2),
(3, 2, 1),
(3, 3, 1),
-- Pedido 4: Tomas compra vino y queso
(4, 8, 2),
(4, 5, 1),
-- Pedido 5: Valentina compra producto con precio nulo (Té Verde) y pan
(5, 7, 1),
(5, 2, 1),
-- Pedido 6: Mateo compra vino
(6, 8, 3),
-- Pedido 7: Camila compra ajo + pan
(7, 1, 1),
(7, 2, 1),
-- Pedido 8: Benjamin compra manzanas y leche
(8, 6, 2),
(8, 4, 1),
-- Pedido 9: Julieta compra ajo + pan + manzanas
(9, 1, 1),
(9, 2, 1),
(9, 6, 1),
-- Pedido 10: Lautaro compra té verde
(10, 7, 2);
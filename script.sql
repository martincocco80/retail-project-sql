-- drop table if exists: para borrar las tablas si ya existen
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS categorias;

-- estructura de tablas

CREATE TABLE categorias (
  id_categoria SERIAL PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL UNIQUE
);

-- crear tabla clientes

CREATE TABLE clientes (
  id_cliente SERIAL PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  apellido VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  edad INTEGER CHECK (edad >= 18),
  fecha_registro DATE DEFAULT CURRENT_DATE
);

-- crear tabla productos

CREATE TABLE productos (
  id_producto SERIAL PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  id_categoria INTEGER NOT NULL,
  precio DECIMAL(10,2) NOT NULL CHECK (precio > 0),
  stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
  FOREIGN KEY (id_categoria) REFERENCES categorias (id_categoria)
);

-- crear tabla ventas (va ultima porque depende de clientes y productos)

CREATE TABLE ventas (
  id_venta SERIAL PRIMARY KEY,
  id_cliente INTEGER NOT NULL,
  id_producto INTEGER NOT NULL,
  cantidad INTEGER NOT NULL CHECK (cantidad > 0),
  precio_unitario DECIMAL(10,2) NOT NULL CHECK (precio_unitario > 0),
  fecha_venta TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_cliente) REFERENCES clientes (id_cliente),
  FOREIGN KEY (id_producto) REFERENCES productos (id_producto)
);

-- carga inicial de datos (todo dentro de una transaccion)

BEGIN;

-- categorias
INSERT INTO categorias (nombre) VALUES ('Ropa');
INSERT INTO categorias (nombre) VALUES ('Calzado');
INSERT INTO categorias (nombre) VALUES ('Hogar');
INSERT INTO categorias (nombre) VALUES ('Tecnologia');
INSERT INTO categorias (nombre) VALUES ('Accesorios');

-- clientes
INSERT INTO clientes (nombre, apellido, email, edad, fecha_registro) VALUES ('Lucia', 'Fernandez', 'lucia.fernandez@mail.com', 29, '2026-03-15');
INSERT INTO clientes (nombre, apellido, email, edad, fecha_registro) VALUES ('Diego', 'Gomez', 'diego.gomez@mail.com', 41, '2026-05-02');
INSERT INTO clientes (nombre, apellido, email, edad, fecha_registro) VALUES ('Carla', 'Benitez', 'carla.benitez@mail.com', 35, '2026-06-20');
INSERT INTO clientes (nombre, apellido, email, edad, fecha_registro) VALUES ('Javier', 'Rojas', 'javier.rojas@mail.com', 52, '2026-08-11');
INSERT INTO clientes (nombre, apellido, email, edad, fecha_registro) VALUES ('Sofia', 'Medina', 'sofia.medina@mail.com', 23, '2026-10-04');

-- productos
INSERT INTO productos (nombre, id_categoria, precio, stock) VALUES ('Remera basica', 1, 15000.00, 40);
INSERT INTO productos (nombre, id_categoria, precio, stock) VALUES ('Campera de abrigo', 1, 85000.00, 12);
INSERT INTO productos (nombre, id_categoria, precio, stock) VALUES ('Jean clasico', 1, 45000.00, 25);
INSERT INTO productos (nombre, id_categoria, precio, stock) VALUES ('Zapatillas urbanas', 2, 95000.00, 18);
INSERT INTO productos (nombre, id_categoria, precio, stock) VALUES ('Taza termica', 3, 12000.00, 30);
INSERT INTO productos (nombre, id_categoria, precio, stock) VALUES ('Auriculares bluetooth', 4, 38000.00, 15);
INSERT INTO productos (nombre, id_categoria, precio, stock) VALUES ('Mochila urbana', 5, 42000.00, 10);

-- ventas
INSERT INTO ventas (id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES (1, 1, 2, 15000.00, '2026-11-03 10:15:00');
INSERT INTO ventas (id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES (2, 4, 1, 95000.00, '2026-11-05 16:40:00');
INSERT INTO ventas (id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES (3, 6, 1, 38000.00, '2026-11-10 12:05:00');
INSERT INTO ventas (id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES (4, 2, 1, 85000.00, '2026-11-18 18:30:00');
INSERT INTO ventas (id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES (5, 5, 3, 12000.00, '2026-11-25 09:50:00');
INSERT INTO ventas (id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES (1, 7, 1, 42000.00, '2026-12-01 11:00:00'); -- venta de prueba, se elimina en el paso del DELETE

COMMIT;

-- mantenimiento: aumento del 10% en los precios de la categoria Ropa

-- control previo: muestra las filas que se van a modificar
SELECT id_producto, nombre, precio
FROM productos
WHERE id_categoria = (SELECT id_categoria FROM categorias WHERE nombre = 'Ropa');

UPDATE productos
SET precio = precio * 1.10
WHERE id_categoria = (SELECT id_categoria FROM categorias WHERE nombre = 'Ropa');

-- mantenimiento: eliminacion de la venta de prueba

-- control previo: confirma que el WHERE apunta a una sola venta
SELECT *
FROM ventas
WHERE id_venta = 6;

DELETE FROM ventas
WHERE id_venta = 6;

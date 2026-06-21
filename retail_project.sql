CREATE TABLE clientes (
	cliente_id SERIAL PRIMARY KEY,
	nombre VARCHAR(100)	NOT NULL,	
	email VARCHAR(150) NOT NULL UNIQUE,
	edad INT NOT NULL CHECK (edad >= 18)
);

CREATE TABLE productos (
	producto_id SERIAL PRIMARY KEY,
	nombre VARCHAR (100) NOT NULL,
	categoria VARCHAR (50) NOT NULL,
	precio DECIMAL (10,2) NOT NULL CHECK (precio > 0), 
	stock INT NOT NULL CHECK (stock >= 0)
);

CREATE TABLE ventas (
	venta_id SERIAL PRIMARY KEY,
	cliente_id INT NOT NULL, 						--fk_cliente,
	producto_id INT NOT NULL,  						--fk_producto,
	cantidad INT NOT NULL CHECK (cantidad >0 ),
	fecha_venta TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- DML - CARGA INICIAL DE DATOS

-- CLIENTES (5 registros)

INSERT INTO clientes (nombre, email, edad)
	VALUES
	('Juan Pérez', 'juan@email.com', 25),
	('María Gómez', 'maria@email.com', 32),
	('Carlos López', 'carlos@email.com', 40), 
	('Ana Torres', 'ana@email.com', 28),
	('Lucía Fernández', 'lucia@email.com', 22);

-- PRODUCTOS (5 registros) 

INSERT INTO productos (nombre, categoria, precio, stock) 
	VALUES 
	('Notebook Lenovo', 'Tecnología', 1200.00, 10), 
	('Mouse Logitech', 'Tecnología', 25.50, 50), 
	('Teclado Mecánico', 'Tecnología', 80.00, 30), 
	('Silla Ergonómica', 'Muebles', 250.00, 15), 
	('Escritorio', 'Muebles', 350.00, 8);

INSERT INTO ventas (cliente_id, producto_id, cantidad) 
	VALUES 
	(1, 1, 1), 
	(2, 2, 2), 
	(3, 3, 1), 
	(4, 4, 1), 
	(5, 5, 1);
	COMMIT;

SELECT * FROM productos 
WHERE categoria = 'Tecnología'

UPDATE productos 
SET precio = precio * 1.10 
WHERE categoria = 'Tecnología'

SELECT * FROM ventas 
WHERE venta_id = 5;

DELETE FROM ventas 
WHERE venta_id = 5;
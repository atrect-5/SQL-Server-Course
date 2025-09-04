-- Crear una base de datos
-- Crear las tablas dentro de la base de datos
-- Insertar registros dentro de las tablas
-- Leer datos de una tabla
	-- Leer datos usando condiciones (WHERE)
	-- Leer datos usando operadores logicos y aritmeticos
-- Eliminar registros de una tabla
-- Actualizar registros de una tabla

-- Como declarar una clave primaria y un contador automatico de registros en una tabla


/*
Este script verifica si la base de datos 'AzulSchoolSQLCourse' existe.
Si no existe, la crea.
*/
IF NOT EXISTS (
	SELECT name
	FROM sys.databases
	WHERE name = N'AzulSchoolSQLCourse'
)
BEGIN
	CREATE DATABASE AzulSchoolSQLCourse;
END


-- Este comando es para conectarse o "utilizar" la base de datos que acabamos de crear
USE AzulSchoolSQLCourse;


-- Creacion de tablas
/*
Este script verifica si existe la tabla, si no, la crea
*/
IF NOT EXISTS (
	SELECT * 
	FROM INFORMATION_SCHEMA.TABLES
	WHERE TABLE_NAME = 'Usuarios' AND TABLE_SCHEMA = 'dbo'
)
BEGIN
	CREATE TABLE dbo.Usuarios (
		id smallint IDENTITY(1000, 15) PRIMARY KEY, -- Esto indica que esta columna va a ser la clave primaria y que cuando se cree un registro, el id se asignara automaticamente iniciando en 1000 y aumentando en 15 cada registro
		nombre varchar(50) NOT NULL,
		apellido varchar(50) NOT NULL,
		rol varchar(10) NOT NULL,
		correo varchar(45) NOT NULL,
		contrasena varchar(50) NOT NULL
	);
END

CREATE TABLE dbo.Productos (
	id int IDENTITY PRIMARY KEY,
	nombre varchar(50) NOT NULL,
	precio_venta decimal(10, 2) NOT NULL,
	precio_compra decimal(10, 2) NOT NULL,
	stock decimal(10, 2) NOT NULL,
	stok_meta decimal(10, 2) NULL,
	unidad_de_medida varchar(10) NULL,
	descripcion varchar(70) NULL
);


-- Insertar datos
INSERT INTO Usuarios (nombre, apellido, rol, correo, contrasena) 
VALUES ('Alejandro', 'Gonzalez', 'admin', 'alex1123.nel@gmail.com', 'HashNeeded'); -- Ingresa datos a la tabla de Usuarios

INSERT INTO Productos (nombre, precio_venta, precio_compra, stock, stok_meta, unidad_de_medida, descripcion)
VALUES ('Tinte negro n40', 115.50, 85.67, 40, 40, 'caja', 'Descripcion del tinte que pinta mucho'),
('Tinte negro n35', 120, 85, 40, 40, 'caja', 'Descripcion del tinte que pinta mucho'),
('Tinte negro n30', 150, 100.85, 40, 40, 'caja', 'Descripcion del tinte que pinta mucho'),
('Tinte azul a15', 250, 150.2, 40, 40, 'caja', 'Descripcion del tinte que pinta mucho'); -- Ingresa datos a la tabla de Productos

INSERT INTO Productos (nombre, precio_venta, precio_compra, stock, stok_meta, unidad_de_medida)
VALUES ('Tinte rojo r40', 135.50, 95.67, 40, 40, 'caja'),
('Tinte rojo r15', 130.50, 95.82, 0, 30, 'caja'),
('Tinte rojo r25', 165.50, 100, 0, 40, 'caja'); -- Ingresa un producto con campo nulo

-- Recuperar/Leer datos de una tabla
SELECT id, nombre, apellido, rol, correo FROM Usuarios; -- Recupera todos los registros
SELECT id, nombre, apellido, rol, correo FROM Usuarios WHERE nombre = 'Alejandro'; -- Filtra y recupera los registros que cumplen la condicion
SELECT nombre + ' ' + apellido AS 'nombre completo' FROM Usuarios; -- Junta el nombre y apellido en una sola columna llamada nombre completo

SELECT id, nombre, precio_venta, precio_venta*1.2 AS aumento_venta, precio_compra, precio_compra+25 AS aumento_compra 
FROM Productos
WHERE precio_venta < 150; -- Obtiene los datos de productos, con una alteracion en 2 columnas que se mostraran tambien (el nombre de estas columnas se asigna con AS)

-- Operadores logicos para multiples condiciones
SELECT * FROM Productos
WHERE precio_venta >= 150 AND precio_compra > 150; -- Obtiene los productos en donde ambas condiciones se cumplen

SELECT * FROM Productos
WHERE precio_venta >= 150 OR precio_compra > 150; -- Obtiene los productos en donde una u otra condicione se cumple

SELECT * FROM Productos
WHERE precio_venta BETWEEN 120 AND 150; -- Obtiene los productos en donde el precio_venta esta dentro del rango

SELECT * FROM Productos
WHERE descripcion IS NULL; --Obtiene los productos donde la descripcion es null

-- Eliminar datos de una tabla
DELETE FROM Productos WHERE descripcion IS NULL AND stock = 0; -- Esto eliminara los registros de los productos donde se cumplan ambas condiciones

-- Actualizar datos de una tabla
UPDATE Productos SET descripcion = 'Nueva descripcion'
WHERE descripcion IS NULL; -- Esto le agrega una nueva descripcion a los productos que tienen la descripcion nula

-- Agrupar Registros
-- Seleccionar Grupos
-- Registros Duplicados
-- Clausula TOP

-- // Creamos la base de datos con la que trabajaremos en el modulo
CREATE DATABASE AzulSchoolSQLCourse3;

USE AzulSchoolSQLCourse3;

CREATE TABLE dbo.departamentos (
	id smallint IDENTITY PRIMARY KEY,
	nombre varchar(30)
);

INSERT INTO dbo.departamentos (nombre)
VALUES ('RRHH'), ('Ventas'), ('Contaduria'),
('Administracion'), ('Financiero'), ('Publicidad'),
('IT');

CREATE TABLE dbo.empleados (
	id smallint IDENTITY PRIMARY KEY,
	nombre varchar(30),
	apellido varchar(30),
	email varchar(50),
	salario money,
	id_departamento smallint, 
	FOREIGN KEY (id_departamento) REFERENCES dbo.departamentos(id) -- Declaramos una clave foranea para relacionar a los empleados con el departamento en el que trabajan
);

INSERT INTO dbo.empleados (nombre, apellido, email, salario, id_departamento)
VALUES
-- Departamento 1
('Luis', 'Gómez', 'luis.gomez1@empresa.com', 12500.00, 1),
('Ana', 'Martínez', 'ana.martinez1@empresa.com', 13200.50, 1),
('Carlos', 'Ramírez', 'carlos.ramirez1@empresa.com', 11800.75, 1),

-- Departamento 2
('María', 'López', 'maria.lopez2@empresa.com', 14000.00, 2),
('Jorge', 'Hernández', 'jorge.hernandez2@empresa.com', 12750.25, 2),
('Lucía', 'Torres', 'lucia.torres2@empresa.com', 13500.00, 2),

-- Departamento 3
('Pedro', 'Sánchez', 'pedro.sanchez3@empresa.com', 15000.00, 3),
('Elena', 'Vargas', 'elena.vargas3@empresa.com', 14500.00, 3),
('Raúl', 'Castro', 'raul.castro3@empresa.com', 13800.00, 3),

-- Departamento 4
('Sofía', 'Mendoza', 'sofia.mendoza4@empresa.com', 12000.00, 4),
('Diego', 'Reyes', 'diego.reyes4@empresa.com', 12500.00, 4),
('Valeria', 'Morales', 'valeria.morales4@empresa.com', 13000.00, 4),

-- Departamento 5
('Andrés', 'Cruz', 'andres.cruz5@empresa.com', 11000.00, 5),
('Camila', 'Navarro', 'camila.navarro5@empresa.com', 11500.00, 5),
('Héctor', 'Silva', 'hector.silva5@empresa.com', 11900.00, 5),

-- Departamento 6
('Fernanda', 'Ortega', 'fernanda.ortega6@empresa.com', 16000.00, 6),
('Iván', 'Delgado', 'ivan.delgado6@empresa.com', 15500.00, 6),
('Daniela', 'Ríos', 'daniela.rios6@empresa.com', 15800.00, 6),

-- Departamento 7
('Alejandro', 'Pérez', 'alejandro.perez7@empresa.com', 17000.00, 7),
('Paola', 'Aguilar', 'paola.aguilar7@empresa.com', 16500.00, 7),
('Esteban', 'Flores', 'esteban.flores7@empresa.com', 16800.00, 7);


CREATE TABLE dbo.ventas (
	Pais varchar(50),
	Region varchar(50),
	Ventas int
);

INSERT INTO dbo.ventas
VALUES ('Estados Unidos', 'Atlanta', 100),
('Canada', 'Alberta', 100),
('Canada', 'British Columbia', 200),
('Canada', 'British Columbia', 300),
('Mexico', 'Jalisco', 400);

-- **Agrupar Registros** (GROUP BY)
SELECT em.id_departamento, max(em.salario) AS 'Salario maximo', dpto.nombre -- Se obtiene el id y nombre de departamento y el maximo salario de los empleados de cada uno (max() requiere GROUP BY)
FROM dbo.empleados em
JOIN departamentos dpto -- Se hara un JOIN con departamentos, para obtener el nombre de cada uno
ON dpto.id = em.id_departamento -- Se obtendra el nombre del departamento usando como referencia el id_departamento de cada empleado (clave foranea)
GROUP BY em.id_departamento, dpto.nombre -- Se indica que se aguparan por el id y nombre del departamento (se requieren los 2, ya que son diferentes tablas)
ORDER BY [Salario maximo] -- Se ordena de menor a mayor segun el salario
-- Esta consulta obtiene el valor maximo del salario de cada empleado por departamento y lo ordena de menor a mayor

-- **Seleccionar grupos**
SELECT Pais, Region, SUM(Ventas) AS 'Ventas Totales'
FROM dbo.ventas
GROUP BY Pais, Region
-- Esto agrupa el pais y region iguales y suma las ventas de cada lugar

-- **Registros Duplicados**
SELECT Region FROM dbo.ventas
GROUP BY Region
HAVING COUNT(*) > 1;
-- Esto recupera las regiones que aparezcan mas de 1 vez en ventas

-- **Clausula TOP**
SELECT TOP 5 * FROM dbo.empleados
-- Esto recupera solo los primeros 5 empleados de la tabla (cumpliendo con la condicion y/o ordenamiento)

SELECT TOP 5 * FROM dbo.empleados
ORDER BY id_departamento DESC
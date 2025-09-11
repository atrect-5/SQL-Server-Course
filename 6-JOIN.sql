
-- Usamos la base de datos con empleados y departamentos creada en '4-Funciones de Agrupamiento.sql'
USE AzulSchoolSQLCourse3;

-- Insertamos unos empleados sin departamento
INSERT INTO dbo.empleados (nombre, apellido, email, salario)
VALUES ('Alejandro', 'Gonzalez', 'alejandro.gonzalez1@empresa.com', 12500.00),
('Miguel', 'Alatorre', 'miguel.alatorre1@empresa.com', 13200.50),
('Bruce', 'Calderon', 'bruce.calderon1@empresa.com', 11800.75);

-- Insertamos un nuevo departamento que no tiene empleados registrados
INSERT INTO dbo.departamentos (nombre)
VALUES ('Inventario');

-- **CROSS JOIN**
SELECT emp.nombre + ' ' + emp.apellido AS 'Nombre', emp.email, dep.nombre AS 'Departamento'
FROM dbo.empleados AS emp
CROSS JOIN dbo.departamentos AS dep -- Combina todos los registros de ambas tablas
ORDER BY Nombre 

-- **INNER JOIN**
SELECT emp.nombre + ' ' + emp.apellido AS 'Nombre', emp.email, dep.nombre AS 'Departamento'
FROM dbo.empleados AS emp
INNER JOIN dbo.departamentos AS dep -- Trae los registros que se relacionan entre si
ON emp.id_departamento = dep.id	-- Usa la relacion de clave foranea entre empleado y departamento
ORDER BY Nombre 

-- **LEFT & RIGHT JOIN**
SELECT emp.nombre + ' ' + emp.apellido AS 'Nombre', emp.email, dep.nombre AS 'Departamento'
FROM dbo.empleados AS emp
LEFT JOIN dbo.departamentos AS dep -- Trae los registros que se relacionan entre si y agrega los empleados sin departamento con 'Departamento' nulo
ON emp.id_departamento = dep.id	-- Usa la relacion de clave foranea entre empleado y departamento
ORDER BY Nombre 

SELECT emp.nombre + ' ' + emp.apellido AS 'Nombre', emp.email, dep.nombre AS 'Departamento'
FROM dbo.empleados AS emp
RIGHT JOIN dbo.departamentos AS dep -- Trae los registros que se relacionan entre si y agrega los departamentos sin empleado con 'Nombre' e 'email' nulos
ON emp.id_departamento = dep.id	
ORDER BY Nombre 

-- **FULL JOIN**
SELECT emp.nombre + ' ' + emp.apellido AS 'Nombre', emp.email, dep.nombre AS 'Departamento'
FROM dbo.empleados AS emp
FULL JOIN dbo.departamentos AS dep -- Trae los registros que se relacionan entre si y agrega los demas registros aun con campos nulos
ON emp.id_departamento = dep.id

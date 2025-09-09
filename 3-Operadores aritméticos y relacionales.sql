-- Truncate table
-- Columnas calculadas
-- Ordenar registros
-- Operador Between
-- Operador In
-- Busqueda de patrones
-- Contar registros
/*
Este script verifica si la base de datos 'AzulSchoolSQLCourse' existe.
Si no existe, la crea.
*/
IF NOT EXISTS (
	SELECT name
	FROM sys.databases
	WHERE name = N'AzulSchoolSQLCourse2'
)
BEGIN
	CREATE DATABASE AzulSchoolSQLCourse2;
END
USE AzulSchoolSQLCourse2;

CREATE TABLE dbo.Animales (
	id smallint IDENTITY PRIMARY KEY,
	nombre varchar(50) NOT NULL
);

INSERT INTO dbo.Animales(nombre)
VALUES ('Perro'), ('Gato'), ('Lobo'), ('Ardilla'), ('Jirafa'), ('Otro Gato');

SELECT * FROM Animales;

-- ***TRUNCATE*** (Elimina todos los registros de una tabla y restaura el IDENTITY)
TRUNCATE TABLE dbo.Animales


-- ***Campos calculados***
CREATE TABLE dbo.LineasFacturas (
	id smallint IDENTITY PRIMARY KEY,
	cantidad smallint NOT NULL,
	precio money,
	fecha date,
	total AS cantidad * precio -- Esto genera una columna que se calcula segun los datos de las otras columnas
);

INSERT INTO dbo.LineasFacturas (cantidad, fecha, precio) 
VALUES (7, '2025-09-01', 25),(30, '2025-09-02', 200),(54, '2025-09-03', 25.4),
(1,'2025-09-04', 150),(5, '2025-09-06', 1000),(10, '2025-09-07', 15.5); -- Ingresamos unicamente los campos que no son calculados

SELECT * FROM dbo.LineasFacturas; -- Al ver la informacion de la tabla, aparece el total calculado aun cuando no se inserto


-- ***Ordenar Registros***
SELECT * FROM dbo.Animales 
ORDER BY nombre; -- Esto recupera y ordena ascendentemente los animales tomando como referencia el nombre (alfabeticamente)

SELECT * FROM dbo.Animales 
ORDER BY nombre DESC, id DESC; -- Tambien recupera, pero ordena descendentemente a los animales segunn su id


-- ***Operador BETWEEN***
SELECT * FROM dbo.LineasFacturas
WHERE total BETWEEN 170 AND 5000; -- Trae todas las facturas donde el total (campo calculado) esta entre 2 limites (incluyendolos)

SELECT * FROM dbo.LineasFacturas
WHERE fecha BETWEEN '2025-09-02' AND '2025-09-06'; -- Trae todas las facturas que estan entre 2 fechas (puede ser solo el año o la fecha completa)

SELECT * FROM dbo.Animales 
WHERE nombre BETWEEN 'H' AND 'OZ'; -- Trae los registros de nombre de animales que alfabeticamente esten entre los 2 limites


-- **Operador IN**
SELECT * FROM dbo.Animales 
WHERE nombre IN ('Perro', 'Lobo'); -- Trae los animales donde nombre sea Perro o Lobo (es como encadenar 'OR's)


-- **Busqueda de patrones**
-- nombre que inicie con 'a'
SELECT * FROM dbo.Animales 
WHERE nombre LIKE 'a%';

-- nombre que termine con 'a'
SELECT * FROM dbo.Animales 
WHERE nombre LIKE '%a';

-- nombre que inicie y termine con 'a'
SELECT * FROM dbo.Animales 
WHERE nombre LIKE 'a%a';

-- nombre que tenga 'a' en cualquier posicion
SELECT * FROM dbo.Animales 
WHERE nombre LIKE '%a%';

-- nombre que inicie con 'a' y sea mayor de 3 caracteres
SELECT * FROM dbo.Animales 
WHERE nombre LIKE 'a__%';

-- nombre que inicie con 'a' y sea exactamente de 4 caracteres
SELECT * FROM dbo.Animales 
WHERE nombre LIKE 'a___';


-- **Contar, promedio y sumar**
-- Contar
SELECT COUNT(nombre) AS 'Cantidad de animales' FROM dbo.Animales; -- Indica el numero de animales registrados

SELECT COUNT(id) AS 'Cantidad de facturas en determinada fecha' FROM dbo.LineasFacturas
WHERE fecha BETWEEN '2025-09-02' AND '2025-09-06'; -- Indica la cantidad de facturas en ciertas fechas

-- Promedio
SELECT AVG(total) AS 'Promedio de facturas generadas en determinada fecha' FROM dbo.LineasFacturas
WHERE fecha BETWEEN '2025-09-02' AND '2025-09-06'; -- Obtiene el promedio de una columna

-- Suma
SELECT SUM(total) AS 'Suma de facturas generadas en determinada fecha' FROM dbo.LineasFacturas
WHERE fecha BETWEEN '2025-09-02' AND '2025-09-06'; -- Obtiene la suma de una columna
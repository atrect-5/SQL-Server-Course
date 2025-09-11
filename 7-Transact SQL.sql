-- Usamos la base de datos con empleados y departamentos creada en '4-Funciones de Agrupamiento.sql'
USE AzulSchoolSQLCourse3;

-- **Declaracion y asignacion de variables**
DECLARE @departamento smallint; -- Se declara la variable
SET @departamento = 5; -- Se asigna un valor a la variable
SELECT * FROM departamentos WHERE id = @departamento

DECLARE @cantidadEmpleados smallint;
SET @cantidadEmpleados = (SELECT COUNT(*) FROM empleados);

-- ** IF-ELSE **
IF @cantidadEmpleados < 10
	PRINT 'No son tantos empleados, son menos de 10'
ELSE IF @cantidadEmpleados < 100
	PRINT 'Son un monton de empleados, son mas de 10, aunque no mas de 100'
ELSE
	PRINT 'Si son demasiados empleados, son mas de 100'
-- Depende de la cantidad de empleados, es el mensaje que se imprime en consola

DECLARE @idDepartamento smallint, @nombre varchar(50), @apellido varchar(50)

SET @nombre = 'Luis'
SET @apellido = 'Gómez'
SET @idDepartamento = (SELECT id_departamento FROM empleados WHERE nombre = @nombre AND apellido = @apellido)

IF @idDepartamento IS NOT NULL -- Se verifica que sea distinto de NULL
	SELECT * FROM empleados WHERE id_departamento = @idDepartamento -- Buscamos los compañeros de departamento de un empleado
ELSE
	PRINT 'El usuario no tiene departamento'


-- ** CASE **
SELECT 
	CASE id_departamento
		WHEN 1 THEN 'RRHH'
		WHEN 2 THEN 'Ventas'
		WHEN 3 THEN 'Contaduria'
		ELSE 'Otro departamento' -- Evalua el departamento y asigna un nombre segun el numero que tenga, si no coincide en ningun CASE, el default es el ELSE
	END AS departamento,
	nombre + ' ' + apellido AS nombre,
	email
FROM empleados

-- ** WHILE **
DECLARE @contador smallint = 10

WHILE @contador > 0
BEGIN
	PRINT (@contador) 
	SET @contador = @contador - 1 
END -- Imprime el valor de descontandole de 1 en 1 hasta 1


-- ** GOTO **
GOTO etiqueta;
PRINT 'Esto no se ejecuta'
etiqueta:
PRINT 'Esto si'

DECLARE @contador2 smallint = 10
WHILE @contador2 > 0
BEGIN
	IF @contador2 = 5
		GOTO etiqueta2;

	PRINT (@contador2) 
	SET @contador2 = @contador2 - 1 
END 

etiqueta2:
	PRINT 'Se termino el ciclo'


-- ** TRY-CATCH **
BEGIN TRY
	--PRINT (99999999999999999999999999999999999999*99999999999999999999999999999999999999);
	--PRINT (0/0)
	INSERT INTO dbo.empleados (salario, id_departamento) VALUES ('a', 'a')
END TRY
BEGIN CATCH -- Con la division entre 0, multiplicacion enorme o intentar guardar cadenas en lugar de numeros, entra al CATCH
SELECT
	ERROR_LINE() AS 'Error en linea',		
	ERROR_MESSAGE() AS Mensaje,	
	ERROR_PROCEDURE() AS Procedimiento,		
	ERROR_NUMBER() AS 'Error ocurrido',
	ERROR_SEVERITY() AS Severidad,
	ERROR_STATE() AS Estatus	
END CATCH
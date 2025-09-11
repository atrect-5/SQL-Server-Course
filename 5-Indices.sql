-- **Borrar cache y planes de ejecucion**
DBCC FREEPROCCACHE WITH NO_INFOMSGS; -- Libera la cach� de planes de ejecuci�n.
DBCC DROPCLEANBUFFERS WITH NO_INFOMSGS; -- Limpia los buffers de datos en memoria.

/*La base de datos que se usa, esta dividida en 3 archivos dentro de la carpeta '/Ciudadano'*/
USE Ciudadano;

SELECT COUNT(*) FROM dbo.Ciudadano;

SELECT * FROM dbo.Ciudadano;

-- **INDICES**

-- Sintaxis para indices agrupados
CREATE CLUSTERED INDEX idx_nombres ON Ciudadano (NOM1, NOM2); -- Se crea un index agrupado basandose en el nombre
GO

-- Sintaxis para indices desagrupados
CREATE NONCLUSTERED INDEX idx_apellido ON Ciudadano (APE1); -- Se crea un indice desagrupado basandose en el apellido
GO

sp_helpindex Ciudadano; -- Este comando nos ayuda a ver cuales son los indices creados en una tabla y nos muestra su informacion

-- **Eliminar indices**
DROP INDEX idx_nombres ON Ciudadano;

DROP INDEX idx_apellido ON Ciudadano;

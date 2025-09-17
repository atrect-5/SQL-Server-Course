-- **Borrar cache y planes de ejecucion**
DBCC FREEPROCCACHE WITH NO_INFOMSGS; -- Libera la cach� de planes de ejecuci�n.
DBCC DROPCLEANBUFFERS WITH NO_INFOMSGS; -- Limpia los buffers de datos en memoria.

/*Los datos de la base de datos que se usa, esta dividida en 3 archivos dentro de la carpeta '/Ciudadano'*/
Create database [Ciudadano]

USE [Ciudadano] 

/****** Object:  Table [dbo].[Ciudadano] ******/
CREATE TABLE [dbo].[Ciudadano](
	[NOM1] [nvarchar](25) NULL,
	[NOM2] [nvarchar](25) NULL,
	[APE1] [nvarchar](25) NULL,
	[APE2] [nvarchar](25) NULL,
	[APE3] [nvarchar](25) NULL,
	[FECNACIMIE] [datetime2](7) NULL,
	[EDAD] [smallint] NULL,
	[GENERO] [smallint] NULL,
	[CODDEP] [smallint] NULL,
	[CODMUN] [smallint] NULL,
	[CODCOM] [float] NULL,
	[DIRECCION] [nvarchar](80) NULL,
	[NRO_CASA] [nvarchar](8) NULL,
	[NRO_ZONA] [smallint] NULL,
	[ORDEN_CED] [nvarchar](3) NULL,
	[NUMREG_CED] [float] NULL,
	[DPI] [float] NULL,
	[NROBOLETA] [float] NULL,
	[STATUS] [nvarchar](6) NULL,
	[COD_GEO] [nvarchar](20) NULL,
	[FECH_INSCR] [datetime2](7) NULL,
	[FECH_MODIF] [datetime2](7) NULL,
	[MUESTRA] [nvarchar](1) NULL,
	[FILTRO] [nvarchar](1) NULL
)
GO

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

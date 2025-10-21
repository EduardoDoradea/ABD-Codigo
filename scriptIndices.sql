

-- SCRIPT DE INDICES 

--ACTIVA ESTADISTICAS DE TIEMPO 
SET STATISTICS TIME ON;

/*CUANDO UTILIZAR UN INDEX CLUSTERED*/
-- Si la tabla NO tiene PRIMARY KEY, puedes crear uno manualmente:
CREATE CLUSTERED INDEX IX_[NombreTabla]_Clustered
ON [NombreTabla] ([ColumnaClustered] ASC);
GO

/*CUANDO UTILIZAR UN INDEX NONCLUSTERED*/
--     Crea una estructura aparte que apunta a las filas reales (como un índice de libro).
--     Se pueden crear varios en una tabla.
------------------------------------------------------------
CREATE NONCLUSTERED INDEX IX_[NombreTabla]_NonClustered
ON [NombreTabla] ([ColumnaNonClustered] ASC);
GO
/*CUANDO UTILIZAR UN INDEX UNIQUE*/
--     Impide valores duplicados en la columna, asegurando integridad.
--     También mejora búsquedas en esa columna.
------------------------------------------------------------
CREATE UNIQUE INDEX IX_[NombreTabla]_Unique
ON [NombreTabla] ([ColumnaUnica]);
GO
/*CUANDO UTILIZAR UN INDEX FILTERED*/
--     Almacena solo un subconjunto de filas que cumplan una condición (WHERE).
--     Ideal para tablas grandes donde solo se consulta un rango de valores.
------------------------------------------------------------
CREATE NONCLUSTERED INDEX IX_[NombreTabla]_Filtered
ON [NombreTabla] ([ColumnaFiltrada])
WHERE [ColumnaFiltrada] IS NOT NULL;  -- 🔸 Cambia la condición según el caso
GO

use BaseDeDatos --a consultar la fragmentacion de los indices

SELECT -- Consultar la fragmentación
OBJECT_NAME(ips.object_id) AS Tabla, i.name AS Indice,
ips.index_type_desc AS Tipo,
 ips.avg_fragmentation_in_percent AS Fragmentacion
FROM
 sys.dm_db_index_physical_stats(DB_ID(), NULL, NULL, NULL, 'LIMITED') AS ips
JOIN
sys.indexes AS i ON ips.object_id = i.object_id AND ips.index_id = i.index_id
WHERE
 ips.database_id = DB_ID();

--Consulta de creacion de indices 
SELECT * FROM sys.dm_db_missing_index_details;


-- SCRIPT DE AUDITORIAS

--AUDITORIAS nivel servidor
USE master

CREATE SERVER AUDIT NombreAuditoriaServidor --nombre de la auditoria
--Ruta física donde se guardan los logs
TO FILE(FILEPATH = 'C:\SQLAudit\CarpetaAuditoria', MAXSIZE = 10 MB, MAX_FILES = 5)
WITH (ON_FAILURE = CONTINUE);

--ACTIVANDO LA AUDITORIA
ALTER SERVER AUDIT NombreAuditoriaServidor WITH(STATE=ON);

--Base de Datos nivel base de datos
USE GameWorld

CREATE DATABASE AUDIT SPECIFICATION NombreAuditoriaBD --nombre de la auditoria
FOR SERVER AUDIT NombreAuditoriaServidor --Nombre de la auditoria en el servidor 
--Que tipo de audits quiero vigilar, que metodo DML o DDL a nivel base de datos o nivel de servidor quiero guardar almacenamiento 
ADD(SELECT ON dbo.authors BY PUBLIC), --Audita los SELECT en la tabla authors para todos los usuarios 
ADD(EXECUTE ON SCHEMA::dbo BY Ejecutor) -- Audita los EXECUTE de cada procedimiento almacenado para el usuario Ejecutor

-- Activar la auditoría a nivel base de datos
ALTER DATABASE AUDIT SPECIFICATION [NombreAuditoriaBD] 
WITH (STATE = ON);

-- Consultar los eventos registrados (leer archivo de auditoría)
SELECT *
FROM sys.fn_get_audit_file('C:\SQLAudit\[CarpetaAuditoria]\*.sqlaudit', DEFAULT, DEFAULT);

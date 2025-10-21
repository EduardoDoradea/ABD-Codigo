-- SCRIPT DE RESTAURACION DE BASE DE DATOS Y REALIZACION DE BACKUPS

RESTORE DATABASE GameWorld
FROM DISK = 'C:\backups\GameWorld.bak'
WITH REPLACE --Si la base de datos ya existe la sobreescribimos

--Para realizar un backup de cualquier base de datos
BACKUP DATABASE nombreBasedeDatos 
TO DISK = 'C:\backups\nombreBaseDatos.bak';​

-- Obtiene los nombres lógicos (LogicalName) necesarios para la cláusula MOVE
RESTORE FILELISTONLY
FROM DISK = 'C:\backups\GameWorld.bak';

-- Ejecuta la restauración, extracción y reubicación de archivos en un solo comando
RESTORE DATABASE GameWorld
FROM DISK = 'C:\backups\GameWorld.bak'
WITH 
    REPLACE, 
    MOVE 'LogicalName_Data' TO 'D:\SQL_DATA\GameWorld.mdf', 
    MOVE 'LogicalName_Log' TO 'E:\SQL_LOGS\GameWorld_log.ldf';
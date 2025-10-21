

-- SCRIPT DE GESTION DE LOGINS - USUARIOS - ROLES

--CREACION DE LOGINS (Estos se crean a nivel de servidor es decir globalmente)
USE master

CREATE LOGIN L_00086224_consultor
WITH PASSWORD = '123456',
CHECK_POLICY = ON,
CHECK_EXPIRATION = OFF;

CREATE LOGIN L_00086224_ejecutor
WITH PASSWORD = '123456',
CHECK_POLICY = ON,
CHECK_EXPIRATION = OFF;

CREATE LOGIN L_00086224_operador
WITH PASSWORD = '123456',
CHECK_POLICY = ON,
CHECK_EXPIRATION = OFF;

--CREACION DE USUARIOS EN BASE DE DATOS (Los usuarios se crean en la base de datos que se utilizara)
USE GameWorld

CREATE USER U_00086224_consultor FOR LOGIN L_00086224_consultor;
CREATE USER U_00086224_ejecutor FOR LOGIN L_00086224_ejecutor;
CREATE USER U_00086224_operador FOR LOGIN L_00086224_operador;

/*Rol	Permisos
Consultor	Puede realizar únicamente consultas SELECT sobre las tablas.
Operador	Puede realizar SELECT, INSERT, UPDATE y DELETE.
Ejecutor	Puede ejecutar procedimientos almacenados (por ejemplo, sp_top_games o sp_sales_report).*/

--CREACION DE ROLES
CREATE ROLE R_00086224_consultor;
CREATE ROLE R_00086224_ejecutor;
CREATE ROLE R_00086224_operador;

--LE ASIGNAMOS QUE PRIVILEGIOS PUEDE REALIZAR EN QUE TABLAS AL ROLE CREADO ANTERIORMENTE

-- CONSULTOR: Puede realizar únicamente consultas SELECT sobre las tablas.
GRANT SELECT ON SCHEMA::dbo TO R_00086224_consultor;

-- OPERADOR: Puede realizar SELECT, INSERT, UPDATE y DELETE (DML completo).
GRANT SELECT, INSERT, UPDATE, DELETE ON SCHEMA::dbo TO R_00086224_operador;

-- EJECUTOR: Puede ejecutar procedimientos almacenados.
GRANT EXECUTE ON dbo.sp_player_purchases TO R_00086224_ejecutor;
GRANT EXECUTE ON dbo.sp_top_games TO R_00086224_ejecutor;

--AGREGAMOS MIEMBROS A ESE ROL CREADO
--EXEC sp_addrolemember 'rol', 'usuario'; otra forma de asignarle al usuario los roles
ALTER ROLE R_00086224_consultor ADD MEMBER U_00086224_consultor;
ALTER ROLE R_00086224_ejecutor ADD MEMBER U_00086224_ejecutor;
ALTER ROLE R_00086224_operador ADD MEMBER U_00086224_operador;

--UTILIZAMOS EL USUARIO QUE CREAMOS
EXECUTE AS USER = 'U_00086224_consultor';

--PARA VOLVER AL USUARIO PRINCIPAL 
REVERT;


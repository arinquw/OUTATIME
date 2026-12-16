-- Запуск на новом сервере или экземпляре SQL Server
IF DB_ID(N'OUTATIME') IS NULL
    CREATE DATABASE OUTATIME;
GO

USE OUTATIME;
GO
SELECT DB_NAME() AS [Назад в будущее | Временные линии];

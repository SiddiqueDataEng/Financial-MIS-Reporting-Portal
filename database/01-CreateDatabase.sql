/*
 * Financial MIS Reporting Portal
 * Project #92 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: SSRS, C#
 * Created: 2012
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'FinanceReports')
BEGIN
    ALTER DATABASE FinanceReports SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE FinanceReports;
END
GO

CREATE DATABASE FinanceReports
ON PRIMARY
(
    NAME = 'FinanceReports_Data',
    FILENAME = 'C:\SQLData\FinanceReports_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'FinanceReports_Log',
    FILENAME = 'C:\SQLData\FinanceReports_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE FinanceReports SET RECOVERY SIMPLE;
ALTER DATABASE FinanceReports SET AUTO_UPDATE_STATISTICS ON;
GO

USE FinanceReports;
GO

PRINT 'Database FinanceReports created successfully';
PRINT 'Project: Financial MIS Reporting Portal';
PRINT 'Description: Secure financial reporting portal';
GO

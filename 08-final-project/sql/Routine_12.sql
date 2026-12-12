--routine 12 - Dominic Maisano
--purpose: Terminate a lab connection

USE EquipmentRentalDB;
GO
SELECT @@SPID AS TestSessionID,DB_NAME() AS DatabaseName,SUSER_SNAME() AS LoginName;
GO
DECLARE @Target INT=NULL;
IF @Target IS NULL THROW 50001,'Set the verified test session ID first.',1;
SELECT session_id,login_name,DB_NAME(database_id) AS DatabaseName FROM sys.dm_exec_sessions WHERE session_id=@Target;
IF @@SPID<>@Target AND EXISTS(SELECT 1 FROM sys.dm_exec_sessions WHERE session_id=@Target AND login_name=SUSER_SNAME() AND database_id=DB_ID('EquipmentRentalDB') AND is_user_process=1)
BEGIN
 DECLARE @Command NVARCHAR(100)=CONCAT('KILL ',@Target);
 EXEC(@Command);
END;
SELECT COUNT(*) AS RemainingTestSessions FROM sys.dm_exec_sessions WHERE session_id=@Target;


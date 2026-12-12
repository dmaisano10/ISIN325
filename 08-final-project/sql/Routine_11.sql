--routine 11 - Dominic Maisano
--purpose: Display active user sessions

USE EquipmentRentalDB;
GO
SELECT session_id AS SessionID,login_name AS LoginName,DB_NAME(database_id) AS DatabaseName,login_time AS ConnectionTime,status AS SessionStatus FROM sys.dm_exec_sessions WHERE is_user_process=1 ORDER BY session_id;

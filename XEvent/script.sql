
CREATE EVENT SESSION [track_table_updates] ON SERVER
ADD EVENT sqlserver.sql_statement_completed (
    ACTION (sqlserver.server_principal_name, sqlserver.client_app_name,
            sqlserver.client_hostname, sqlserver.database_name,
            sqlserver.session_id, sqlserver.sql_text, sqlserver.tsql_stack)
    WHERE sqlserver.database_name = N'YourDb'
      AND [statement] LIKE N'%YourTable%'
      AND ([statement] LIKE N'%UPDATE%' OR [statement] LIKE N'%MERGE%')
),
ADD EVENT sqlserver.rpc_completed (
    ACTION (sqlserver.server_principal_name, sqlserver.client_app_name,
            sqlserver.client_hostname, sqlserver.database_name,
            sqlserver.session_id, sqlserver.sql_text)
    WHERE sqlserver.database_name = N'YourDb'
      AND [statement] LIKE N'%YourTable%'
)
ADD TARGET package0.event_file (
    SET filename = N'track_table_updates.xel', max_file_size = 50, max_rollover_files = 4
)
WITH (MAX_DISPATCH_LATENCY = 5 SECONDS, STARTUP_STATE = OFF);

ALTER EVENT SESSION [track_table_updates] ON SERVER STATE = START;

*******************************************/
USE YourDb;
SELECT OBJECT_ID(N'dbo.YourTable') AS obj_id, DB_ID() AS db_id;

CREATE EVENT SESSION [track_table_locks] ON SERVER
ADD EVENT sqlserver.lock_acquired (
    ACTION (sqlserver.server_principal_name, sqlserver.client_app_name,
            sqlserver.client_hostname, sqlserver.session_id,
            sqlserver.sql_text, sqlserver.tsql_stack)
    WHERE database_id = 5            -- your db_id
      AND resource_type = 5          -- OBJECT
      AND object_id = 123456789      -- your obj_id
      AND mode = 8                   -- IX (intent exclusive)
      AND sqlserver.is_system = 0
)
ADD TARGET package0.event_file (SET filename = N'track_table_locks.xel')
WITH (STARTUP_STATE = OFF);

ALTER EVENT SESSION [track_table_locks] ON SERVER STATE = START;

/*******************************************/
--Read the results
SELECT
    x.value('(@timestamp)[1]', 'datetime2')                                   AS event_time,
    x.value('(action[@name="server_principal_name"]/value)[1]', 'nvarchar(128)') AS login_name,
    x.value('(action[@name="client_app_name"]/value)[1]', 'nvarchar(256)')       AS app_name,
    x.value('(action[@name="client_hostname"]/value)[1]', 'nvarchar(128)')       AS host_name,
    x.value('(action[@name="sql_text"]/value)[1]', 'nvarchar(max)')              AS sql_text
FROM (
    SELECT CAST(event_data AS xml) AS ed
    FROM sys.fn_xe_file_target_read_file(N'track_table_updates*.xel', NULL, NULL, NULL)
) t
CROSS APPLY ed.nodes('/event') e(x)
ORDER BY event_time DESC;

--Stop and clean up
ALTER EVENT SESSION [track_table_updates] ON SERVER STATE = STOP;
DROP EVENT SESSION [track_table_updates] ON SERVER;

*******************************************/
USE YourDb;   -- the database that contains dbo.style
GO

DECLARE @db_id int = DB_ID();
DECLARE @obj_id int = OBJECT_ID(N'dbo.style');

IF @obj_id IS NULL THROW 50000, 'dbo.style not found in this database', 1;

IF EXISTS (SELECT 1 FROM sys.server_event_sessions WHERE name = N'track_style_writes')
    DROP EVENT SESSION [track_style_writes] ON SERVER;

DECLARE @sql nvarchar(max) = N'
CREATE EVENT SESSION [track_style_writes] ON SERVER
ADD EVENT sqlserver.lock_acquired (
    ACTION (sqlserver.server_principal_name, sqlserver.client_app_name,
            sqlserver.client_hostname, sqlserver.session_id,
            sqlserver.sql_text, sqlserver.tsql_stack)
    WHERE database_id = ' + CAST(@db_id AS nvarchar(10)) + N'
      AND resource_type = 5
      AND object_id = ' + CAST(@obj_id AS nvarchar(20)) + N'
      AND (mode = 8 OR mode = 5 OR mode = 2)   -- IX, X, SCH_M
      AND sqlserver.is_system = 0
)
ADD TARGET package0.event_file (
    SET filename = N''track_style_writes.xel'', max_file_size = 50, max_rollover_files = 4
)
WITH (MAX_DISPATCH_LATENCY = 5 SECONDS);';

EXEC (@sql);
ALTER EVENT SESSION [track_style_writes] ON SERVER STATE = START;

*******************************************/

CREATE EVENT SESSION [track_style_value] ON SERVER
ADD EVENT sqlserver.sql_statement_completed (
    ACTION (sqlserver.server_principal_name, sqlserver.client_app_name,
            sqlserver.client_hostname, sqlserver.session_id,
            sqlserver.sql_text, sqlserver.tsql_stack)
    WHERE sqlserver.database_name = N'YourDb'
      AND [statement] LIKE N'%style%'
      AND [statement] LIKE N'%ColumnName%'
      AND [statement] LIKE N'%NewValue%'
),
ADD EVENT sqlserver.rpc_completed (
    ACTION (sqlserver.server_principal_name, sqlserver.client_app_name,
            sqlserver.client_hostname, sqlserver.session_id, sqlserver.sql_text)
    WHERE sqlserver.database_name = N'YourDb'
      AND [statement] LIKE N'%style%'
      AND [statement] LIKE N'%NewValue%'
)
ADD TARGET package0.event_file (SET filename = N'track_style_value.xel')
WITH (MAX_DISPATCH_LATENCY = 5 SECONDS);

ALTER EVENT SESSION [track_style_value] ON SERVER STATE = START;


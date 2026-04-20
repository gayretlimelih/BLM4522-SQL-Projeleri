USE msdb;
GO

EXEC sp_add_job  
    @job_name = 'AutoBackupJob';
GO

EXEC sp_add_jobstep  
    @job_name = 'AutoBackupJob',
    @step_name = 'Backup Step',
    @subsystem = 'TSQL',
    @command = '
    BACKUP DATABASE MelihBackupLab
    TO DISK = ''C:\Backup\AutoBackup.bak''
    WITH INIT;';
GO

EXEC sp_add_schedule  
    @schedule_name = 'DailyBackup',
    @freq_type = 4,
    @freq_interval = 1,
    @active_start_time = 010000;
GO

EXEC sp_attach_schedule  
    @job_name = 'AutoBackupJob',
    @schedule_name = 'DailyBackup';
GO

EXEC sp_add_jobserver  
    @job_name = 'AutoBackupJob';
GO
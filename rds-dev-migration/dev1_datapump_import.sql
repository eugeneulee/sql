//Step 1: move data to RDS folder, the script returns a task_id
select rdsadmin.rdsadmin_s3_tasks.download_from_s3(p_bucket_name=>'portal-dev-db',p_s3_prefix=>'datapump/fulldev1.dmp',p_directory_name=>'DATA_PUMP_DIR') AS TASK_ID FROM DUAL;


// Step 2: verify data file downloaded 
SELECT text FROM table(rdsadmin.rds_file_util.read_text_file('BDUMP','dbtask-1716593804250-8158.log'));

-- 1716593804250-8158

SELECT filename,type,filesize/1024/1024 size_megs,to_char(mtime,'DD-MON-YY HH24:MI:SS') timestamp
FROM TABLE(rdsadmin.rds_file_util.listdir(p_directory => upper('DATA_PUMP_DIR'))) order by 4;

//Stpe 3: execute the data import job. It's an asynchronous job. You will see statement executed successfully message but the job is actually running in the back
DECLARE
hdnl NUMBER;
BEGIN

hdnl := DBMS_DATAPUMP.OPEN( operation => 'IMPORT', job_mode => 'SCHEMA', job_name=>null);
DBMS_DATAPUMP.ADD_FILE( handle => hdnl, filename => 'fulldev1.dmp', directory => 'DATA_PUMP_DIR', filetype => dbms_datapump.ku$_file_type_dump_file);
DBMS_DATAPUMP.ADD_FILE( handle => hdnl, filename=>'import.log', directory => 'DATA_PUMP_DIR', filetype => dbms_datapump.ku$_file_type_log_file);

DBMS_DATAPUMP.METADATA_FILTER(hdnl,'SCHEMA_EXPR','NOT IN (''APEX_PUBLIC_USER'',''APPQOSSYS'',''AUDSYS'',''CTXSYS'',''DBSFWUSER'',''DBSNMP'',''GGSYS'',''GSMADMIN_INTERNAL'',''LBACSYS'',''MDSYS'',''ORACLE_OCM'',''OUTLN'',''REMOTE_SCHEDULER_AGENT'',''SYS'',''SYSTEM'',''XDB'')');
DBMS_DATAPUMP.METADATA_FILTER(hdnl,'EXCLUDE_PATH_EXPR','like ''%STATISTICS%''');
DBMS_DATAPUMP.SET_PARAMETER(handle =>hdnl,name=>'TABLE_EXISTS_ACTION',value=>'REPLACE');
DBMS_DATAPUMP.START_JOB(hdnl);

END;


// Step 4: check the status of the job. It is done if you see similar message to below on at the bottom of the result. You will need to refresh the result if you do not see the message.
//    Job "ADMIN"."SYS_IMPORT_SCHEMA_01" completed with 302 error(s) at Thu May 9 16:47:51 2024 elapsed 0 01:26:47

select text from table(rdsadmin.rds_file_util.read_text_file('DATA_PUMP_DIR', 'import.log'));

//step 5: Gather statistics
EXEC DBMS_STATS.gather_dictionary_stats;
EXEC DBMS_STATS.gather_database_stats;
EXEC DBMS_STATS.gather_system_stats;
EXEC DBMS_STATS.gather_fixed_objects_stats;


//Step 6: clean up and remove all the files once result is confirmed 
-- List the files
SELECT filename,type,filesize/1024/1024 size_megs,to_char(mtime,'DD-MON-YY HH24:MI:SS') timestamp FROM TABLE(rdsadmin.rds_file_util.listdir(p_directory => upper('DATA_PUMP_DIR'))) order by 4;

-- Remove the files
EXEC UTL_FILE.FREMOVE('DATA_PUMP_DIR','fulldev1.dmp');
EXEC UTL_FILE.FREMOVE('DATA_PUMP_DIR','import.log');
// Data Pump: Create export



// Data Pump: s3 upload
SELECT rdsadmin.rdsadmin_s3_tasks.upload_to_s3(
    p_bucket_name    => 'portal-qe1-elee-test1-db-bucket-905418318418-us-east-1',
    p_directory_name => 'DATA_PUMP_DIR',
    p_s3_prefix      => 'auto_portal_20250307_031458/',
    p_prefix         => 'auto_portal_20250307_031458')
AS TASK_ID FROM DUAL;


SELECT job_name, state
        FROM dba_datapump_jobs
        WHERE job_name LIKE 'auto_portal_20250314_224011';

SELECT text FROM table(rdsadmin.rds_file_util.read_text_file('BDUMP', 'dbtask-1741992125528-35.log' ));

SELECT job_name, state
FROM dba_datapump_jobs;

        DECLARE
            v_hdnl NUMBER;
        BEGIN
            v_hdnl := DBMS_DATAPUMP.OPEN( 
                operation => 'IMPORT', 
                job_mode  => 'SCHEMA', 
                job_name  => '{dest_schema_name}_IMPORT');
            DBMS_DATAPUMP.ADD_FILE( 
                handle    => v_hdnl, 
                filename  => '{dump_file}', 
                directory => 'DATA_PUMP_DIR', 
                filetype  => DBMS_DATAPUMP.ku$_file_type_dump_file);
            DBMS_DATAPUMP.ADD_FILE( 
                handle    => v_hdnl, 
                filename  => 'import_{log_file}', 
                directory => 'DATA_PUMP_DIR', 
                filetype  => DBMS_DATAPUMP.ku$_file_type_log_file);
            DBMS_DATAPUMP.METADATA_FILTER(v_hdnl,'SCHEMA_EXPR','IN (''{source_schema_name}'')');
            DBMS_DATAPUMP.METADATA_REMAP(v_hdnl, 'REMAP_SCHEMA', '{source_schema_name}', '{dest_schema_name}');
            DBMS_DATAPUMP.START_JOB(v_hdnl);
        END
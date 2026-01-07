// Data Pump: Create export



// Data Pump: s3 upload
SELECT rdsadmin.rdsadmin_s3_tasks.upload_to_s3(
    p_bucket_name    => 'portal-qe1-elee-test1-db-bucket-905418318418-us-east-1', 
    p_directory_name => 'DATA_PUMP_DIR', 
    p_s3_prefix      => 'auto_portal_20250306_193828', 
    p_prefix         => 'auto_portal_20250306_193828') 
AS TASK_ID FROM DUAL;


SELECT job_name, state
        FROM dba_datapump_jobs
        WHERE job_name LIKE 'auto_portal_20250306_193828';

SELECT text FROM table(rdsadmin.rds_file_util.read_text_file('BDUMP', 'dbtask-1741297606446-23.log' ));

SELECT job_name, state
FROM dba_datapump_jobs;

SELECT * FROM dba_datapump_jobs;
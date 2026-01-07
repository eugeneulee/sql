SELECT job_name, state
        FROM dba_datapump_jobs
        WHERE job_name LIKE 'auto_portal_20250307_031458';

select auto_portal.icd_util.get_portal_schema auto_portal from dual;
SELECT job_name, state
        FROM dba_datapump_jobs
        WHERE job_name LIKE 'auto_portal_20250307_031458';

select auto_portal.icd_util.get_portal_schema auto_portal from dual;

SELECT max(id) FROM AUTO_PORTAL.USER_ACTION;


SELECT AUTO_PORTAL.user_action_seq.nextval FROM DUAL;
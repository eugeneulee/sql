SELECT filename,type,filesize/1024/1024 size_megs,to_char(mtime,'DD-MON-YY HH24:MI:SS') timestamp
FROM TABLE(rdsadmin.rds_file_util.listdir(p_directory => upper('DATA_PUMP_DIR'))) order by 4;

SELECT text FROM table(rdsadmin.rds_file_util.read_text_file('DATA_PUMP_DIR','import_auto_portal_20250318_005243.log'));

SELECT text FROM table(rdsadmin.rds_file_util.read_text_file('DATA_PUMP_DIR','import_auto_portal_20250317_212836.log'));
SELECT text FROM table(rdsadmin.rds_file_util.read_text_file('DATA_PUMP_DIR','import_auto_portal_20250318_002426.log'));

import_auto_portal_20250317_212836.log
import_auto_portal_20250318_002426.log

ALTER USER auto_appadm IDENTIFIED BY "IcDPass357$" replace 

ALTER PACKAGE AUTO_PORTAL.ICD_UTIL COMPILE BODY;

SELECT * FROM USER_ERRORS WHERE NAME = '%ICD_UTIL%';
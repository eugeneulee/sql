//Grant missing privileges

GRANT EXECUTE ON "DBMS_CRYPTO" TO "SYSTEM" WITH GRANT OPTION;
GRANT EXECUTE ON "DBMS_CRYPTO" TO "LM_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "REGRESSION04_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "DWS55_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "CREATEUSERSCHEMA_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "REGRESSION02P_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "REGRESSION04P_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "REGRESSION02_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "DSAUTO_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "UTSQL_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "DAS_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "ISOLATED01_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "DWS_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "SWC2_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "ISOLATED01P_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "SCARNEGIE_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "YARDIED_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "YARDIE_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "SWC_PORTAL";
GRANT EXECUTE ON "DBMS_CRYPTO" TO "UTPLSQL";

GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "EXECUTE_CATALOG_ROLE";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "RECOVERY_CATALOG_OWNER";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "RECOVERY_CATALOG_USER";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "RECOVERY_CATALOG_OWNER_VPD";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "AUDSYS";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "GSMADMIN_INTERNAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "SYSTEM" WITH GRANT OPTION;
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "DATAPATCH_ROLE";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "ISOLATED01_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "LM_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "REGRESSION04_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "DWS55_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "CREATEUSERSCHEMA_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "REGRESSION02P_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "REGRESSION04P_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "REGRESSION02_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "DSAUTO_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "UTSQL_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "DAS_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "DWS_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "SWC2_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "ISOLATED01P_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "SCARNEGIE_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "YARDIED_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "YARDIE_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "SWC_PORTAL";
  
/
  
//Create CONSTANTS_CONFIG table    
CREATE TABLE "ADMIN"."CONSTANTS_CONFIG" 
(	"ID" NUMBER(16,0) NOT NULL ENABLE, 
    "CONSTANTS_TYPE" VARCHAR2(32 CHAR) NOT NULL ENABLE, 
    "DB_HOST_NAME" VARCHAR2(64 CHAR), 
    "DB_INSTANCE" VARCHAR2(64 CHAR), 
    "DB_SCHEMA" VARCHAR2(64 CHAR), 
    "APP_HOST_NAME" VARCHAR2(64 CHAR), 
    CONSTRAINT "CONSTANTS_CONFIG_PK" PRIMARY KEY ("ID") DEFERRABLE
)  ;

COMMENT ON TABLE "ADMIN"."CONSTANTS_CONFIG"  IS 'This table will hold the static values of the CONSTANT package in order to minimize impact when values are modified.
The talbe will be created in the SYSTEM schema';

CREATE INDEX "ADMIN"."CONSTANTS_CONFIG_IDX1" ON "ADMIN"."CONSTANTS_CONFIG" ("CONSTANTS_TYPE", "DB_HOST_NAME", "DB_INSTANCE") 
PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
TABLESPACE "PORTAL_INDEX_ENC" ;


GRANT DELETE ON "ADMIN"."CONSTANTS_CONFIG" TO "PORTAL_ADMIN";
GRANT INSERT ON "ADMIN"."CONSTANTS_CONFIG" TO "PORTAL_ADMIN";
GRANT SELECT ON "ADMIN"."CONSTANTS_CONFIG" TO "PORTAL_ADMIN_RO";
GRANT SELECT ON "ADMIN"."CONSTANTS_CONFIG" TO "PORTAL_ADMIN";
GRANT UPDATE ON "ADMIN"."CONSTANTS_CONFIG" TO "PORTAL_ADMIN";
GRANT SELECT ON "ADMIN"."CONSTANTS_CONFIG" TO PUBLIC;

CREATE OR REPLACE NONEDITIONABLE PUBLIC SYNONYM "CONSTANTS_CONFIG" FOR "ADMIN"."CONSTANTS_CONFIG";

REM INSERTING into ADMIN.CONSTANTS_CONFIG
SET DEFINE OFF;
Insert into ADMIN.CONSTANTS_CONFIG (ID,CONSTANTS_TYPE,DB_HOST_NAME,DB_INSTANCE,DB_SCHEMA,APP_HOST_NAME) values (1,'SAML_AUTH_HOST','dev2-db1','dev2','ISOLATED01_PORTAL','isolated01.icdt.net');
Insert into ADMIN.CONSTANTS_CONFIG (ID,CONSTANTS_TYPE,DB_HOST_NAME,DB_INSTANCE,DB_SCHEMA,APP_HOST_NAME) values (2,'SAML_AUTH_HOST','dev2-db1','dev2','ISOLATED01P_PORTAL','isolated01p.icdt.net');
Insert into ADMIN.CONSTANTS_CONFIG (ID,CONSTANTS_TYPE,DB_HOST_NAME,DB_INSTANCE,DB_SCHEMA,APP_HOST_NAME) values (3,'SAML_AUTH_HOST','dev2-db1','dev2','REGRESSION02_PORTAL','regression02.icdt.net');
Insert into ADMIN.CONSTANTS_CONFIG (ID,CONSTANTS_TYPE,DB_HOST_NAME,DB_INSTANCE,DB_SCHEMA,APP_HOST_NAME) values (4,'SAML_AUTH_HOST','dev2-db1','dev2','REGRESSION02P_PORTAL','regression02p.icdt.net');
Insert into ADMIN.CONSTANTS_CONFIG (ID,CONSTANTS_TYPE,DB_HOST_NAME,DB_INSTANCE,DB_SCHEMA,APP_HOST_NAME) values (5,'SAML_AUTH_HOST','dev2-db1','dev2','REGRESSION04_PORTAL','regression04.icdt.net');
Insert into ADMIN.CONSTANTS_CONFIG (ID,CONSTANTS_TYPE,DB_HOST_NAME,DB_INSTANCE,DB_SCHEMA,APP_HOST_NAME) values (6,'SAML_AUTH_HOST','dev2-db1','dev2','REGRESSION04P_PORTAL','regression04p.icdt.net');

/


//Reset user_action_seq
declare new_seq number;
begin
    select max(id)+ 100 into new_seq from regression02_portal.user_action;
    execute immediate 'alter sequence REGRESSION02_PORTAL.USER_ACTION_SEQ restart start with ' || new_seq;
end;
/


--Fixed the missing proxies. Neece to run the below scripts multiple times for all the portal accounts. Some accounts don't have the DFSERVICE_PROXY_USER and TRADECREATOR_PROXY_USER set

/*
RDS-DEV2                
CREATEUSERSCHEMA_PORTAL UA
DAS_PORTAL              UA
DSAUTO_PORTAL           UA
DWS55_PORTAL            UA
DWS_PORTAL              UDA
ISOLATED01P_PORTAL      UDTA
ISOLATED01_PORTAL       UDTA
LM_PORTAL               UA
PORTAL                  UDTA
REGRESSION02P_PORTAL    UDTA
REGRESSION02_PORTAL     UDTA
REGRESSION04P_PORTAL    UDTA
REGRESSION04_PORTAL     UDTA
SCARNEGIE_PORTAL        UDTA
SWC2_PORTAL             UA
SWC_PORTAL              UDTA
UTSQL_PORTAL            UDTA
YARDIED_PORTAL          UDTA
YARDIE_PORTAL           UDTA
*/

set serveroutput on size unlimited;

--CREATEUSERSCHEMA_PORTAL UA
DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'CREATEUSERSCHEMA_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/

--DAS_PORTAL              UA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'DAS_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


--DSAUTO_PORTAL           UA
DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'DSAUTO_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


--DWS55_PORTAL            UA
DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'DWS55_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


--DWS_PORTAL              UDA
DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'DWS_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- DFService Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.DFSERVICE_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


--ISOLATED01P_PORTAL      UDTA
DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'ISOLATED01P_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- DFService Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.DFSERVICE_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- TradeCreator Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.TRADECREATOR_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


--ISOLATED01_PORTAL       UDTA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'ISOLATED01_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- DFService Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.DFSERVICE_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- TradeCreator Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.TRADECREATOR_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


--LM_PORTAL               UA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'LM_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


--PORTAL                  UDTA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- DFService Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.DFSERVICE_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- TradeCreator Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.TRADECREATOR_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


--REGRESSION02P_PORTAL    UDTA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'REGRESSION02P_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- DFService Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.DFSERVICE_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- TradeCreator Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.TRADECREATOR_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


--REGRESSION02_PORTAL     UDTA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'REGRESSION02_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- DFService Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.DFSERVICE_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- TradeCreator Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.TRADECREATOR_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


--REGRESSION04P_PORTAL    UDTA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'REGRESSION04P_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- DFService Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.DFSERVICE_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- TradeCreator Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.TRADECREATOR_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


--REGRESSION04_PORTAL     UDTA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'REGRESSION04_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- DFService Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.DFSERVICE_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- TradeCreator Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.TRADECREATOR_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


--SCARNEGIE_PORTAL        UDTA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'SCARNEGIE_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- DFService Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.DFSERVICE_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- TradeCreator Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.TRADECREATOR_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


--SWC2_PORTAL             UA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'SWC2_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


--SWC_PORTAL              UDTA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'SWC_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- DFService Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.DFSERVICE_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- TradeCreator Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.TRADECREATOR_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


--UTSQL_PORTAL            UDTA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'UTSQL_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- DFService Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.DFSERVICE_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- TradeCreator Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.TRADECREATOR_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


--YARDIED_PORTAL          UDTA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'YARDIED_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- DFService Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.DFSERVICE_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- TradeCreator Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.TRADECREATOR_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


--YARDIE_PORTAL           UDTA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'YARDIE_PORTAL';
    l_change_session := 'alter session set current_schema = ' || l_portal_user;
    execute immediate l_change_session;
    dbms_output.put_line('l_change_session = '||l_change_session);
END;
/

DECLARE
    l_statement VARCHAR2(512);

BEGIN       
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (103)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    Loop

        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.PORTAL_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- DFService Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.DFSERVICE_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
        -- TradeCreator Proxy User
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.TRADECREATOR_PROXY_USER||'" authentication required';
        --dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
    END LOOP;
    
    --
    -- Additional grant for portal admins to connect through admin proxy user
    --
    For user in (select pr.user_name 
                 from   portal_user pr, dba_users du
                 where  pr.portal_role_id IN (101, 100)
                    and pr.status = 'Active'
                    and pr.user_name = du.username)
    LOOP
        l_statement := ' ALTER USER '||'"'||user.user_name||'"'||' GRANT connect through '||'"'||constants.ADMIN_PROXY_USER||'" authentication required';
        dbms_output.put_line('l_statement = '||l_statement);
        execute immediate l_statement;
        
    END LOOP;
END;
/


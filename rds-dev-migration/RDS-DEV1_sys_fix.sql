//Grant missing privileges

GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "SYSTEM" WITH GRANT OPTION;
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "CREATEUSERSCHEMA_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "DWS_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "JNT_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "LM_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "REGRESSION01P_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "REGRESSION01_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "REGRESSION03P_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "REGRESSION03_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "SRH_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "LM_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "JNT_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "CREATEUSERSCHEMA_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "REGRESSION01P_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "REGRESSION03P_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "REGRESSION01_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "DWS_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "REGRESSION03_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "SRH_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "PT_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "UTPLSQL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "YARDIE_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "SCARNEGIE_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "SWC_PORTAL";


GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "EXECUTE_CATALOG_ROLE";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "RECOVERY_CATALOG_OWNER";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "RECOVERY_CATALOG_USER";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "RECOVERY_CATALOG_OWNER_VPD";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "AUDSYS";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "GSMADMIN_INTERNAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "SYSTEM" WITH GRANT OPTION;
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "CREATEUSERSCHEMA_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "DWS_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "JNT_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "LM_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "REGRESSION01P_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "REGRESSION01_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "REGRESSION03P_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "REGRESSION03_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "SRH_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "LM_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "JNT_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "CREATEUSERSCHEMA_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "REGRESSION01P_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "REGRESSION03P_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "REGRESSION01_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "DWS_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "REGRESSION03_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "SRH_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "DATAPATCH_ROLE";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "PT_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "YARDIE_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "SCARNEGIE_PORTAL";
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

COMMENT ON TABLE "ADMIN"."CONSTANTS_CONFIG"  IS 'This table will hold the static values of the CONSTANT package in order to minimize impact when values are modified. The talbe will be created in the SYSTEM schema';

CREATE INDEX "ADMIN"."CONSTANTS_CONFIG_IDX1" ON "ADMIN"."CONSTANTS_CONFIG" ("CONSTANTS_TYPE", "DB_HOST_NAME", "DB_INSTANCE") 
PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
TABLESPACE "PORTAL_INDEX_ENC" ;


GRANT SELECT ON "ADMIN"."CONSTANTS_CONFIG" TO "PORTAL_ADMIN_RO";
GRANT DELETE ON "ADMIN"."CONSTANTS_CONFIG" TO "PORTAL_ADMIN";
GRANT INSERT ON "ADMIN"."CONSTANTS_CONFIG" TO "PORTAL_ADMIN";
GRANT SELECT ON "ADMIN"."CONSTANTS_CONFIG" TO "PORTAL_ADMIN";
GRANT UPDATE ON "ADMIN"."CONSTANTS_CONFIG" TO "PORTAL_ADMIN";
GRANT SELECT ON "ADMIN"."CONSTANTS_CONFIG" TO PUBLIC;
  
CREATE OR REPLACE NONEDITIONABLE PUBLIC SYNONYM "CONSTANTS_CONFIG" FOR "ADMIN"."CONSTANTS_CONFIG";

REM INSERTING into SYSTEM.CONSTANTS_CONFIG
SET DEFINE OFF;
Insert into ADMIN.CONSTANTS_CONFIG (ID,CONSTANTS_TYPE,DB_HOST_NAME,DB_INSTANCE,DB_SCHEMA,APP_HOST_NAME) values (1,'SAML_AUTH_HOST','dev1-db1','dev1','PT_PORTAL','pt-app.icdt.net');
Insert into ADMIN.CONSTANTS_CONFIG (ID,CONSTANTS_TYPE,DB_HOST_NAME,DB_INSTANCE,DB_SCHEMA,APP_HOST_NAME) values (2,'SAML_AUTH_HOST','dev1-db1','dev1','REGRESSION01_PORTAL','regression01.icdt.net');
Insert into ADMIN.CONSTANTS_CONFIG (ID,CONSTANTS_TYPE,DB_HOST_NAME,DB_INSTANCE,DB_SCHEMA,APP_HOST_NAME) values (3,'SAML_AUTH_HOST','dev1-db1','dev1','REGRESSION01P_PORTAL','regression01p.icdt.net');
Insert into ADMIN.CONSTANTS_CONFIG (ID,CONSTANTS_TYPE,DB_HOST_NAME,DB_INSTANCE,DB_SCHEMA,APP_HOST_NAME) values (4,'SAML_AUTH_HOST','dev1-db1','dev1','REGRESSION03_PORTAL','regression03.icdt.net');
Insert into ADMIN.CONSTANTS_CONFIG (ID,CONSTANTS_TYPE,DB_HOST_NAME,DB_INSTANCE,DB_SCHEMA,APP_HOST_NAME) values (5,'SAML_AUTH_HOST','dev1-db1','dev1','REGRESSION03P_PORTAL','regression03p.icdt.net');

/


//Reset user_action_seq
declare new_seq number;
begin
    select max(id)+ 100 into new_seq from regression01_portal.user_action;
    execute immediate 'alter sequence REGRESSION01_PORTAL.USER_ACTION_SEQ restart start with ' || new_seq;
end;
/


--Fixed the missing proxies. Neece to run the below scripts multiple times for all the portal accounts. Some accounts don't have the DFSERVICE_PROXY_USER and TRADECREATOR_PROXY_USER set

/*
RDS-DEV1
CREATEUSERSCHEMA_PORTAL UA
DWS_PORTAL              UA
JNT_PORTAL              UDTA
LM_PORTAL               UA
PORTAL                  UDTA
PT_PORTAL               UDTA
REGRESSION01P_PORTAL    UDTA
REGRESSION01_PORTAL     UDTA
REGRESSION03P_PORTAL    UDTA
REGRESSION03_PORTAL     UDTA
SCARNEGIE_PORTAL        UDTA
SRH_PORTAL              UA
SWC_PORTAL              UDTA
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


--DWS_PORTAL              UA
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

--JNT_PORTAL              UDTA
DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'JNT_PORTAL';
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


--PT_PORTAL               UDTA
DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'PT_PORTAL';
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


--REGRESSION01P_PORTAL    UDTA
DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'REGRESSION01P_PORTAL';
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


--REGRESSION01_PORTAL     UDTA
DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'REGRESSION01_PORTAL';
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


--REGRESSION03P_PORTAL    UDTA
DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'REGRESSION03P_PORTAL';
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


--REGRESSION03_PORTAL     UDTA
DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'REGRESSION03_PORTAL';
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


--SRH_PORTAL              UA
DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'SRH_PORTAL';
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


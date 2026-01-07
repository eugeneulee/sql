//Grant missing privileges

GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "ISOLATED02_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "GOOFY_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "INTEGRATION01P_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "CREATEUSERSCHEMA_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "INTEGRATION02_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "INTEGRATION02P_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "INTEGRATION01_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "ISOLATED02P_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "UTPLSQL";
GRANT EXECUTE ON "SYS"."DBMS_CRYPTO" TO "PORTAL";

GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "EXECUTE_CATALOG_ROLE";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "RECOVERY_CATALOG_OWNER";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "RECOVERY_CATALOG_USER";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "RECOVERY_CATALOG_OWNER_VPD";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "AUDSYS";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "GSMADMIN_INTERNAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "ISOLATED02_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "GOOFY_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "INTEGRATION01P_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "CREATEUSERSCHEMA_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "INTEGRATION02_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "INTEGRATION02P_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "INTEGRATION01_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "ISOLATED02P_PORTAL";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "DATAPATCH_ROLE";
GRANT EXECUTE ON "SYS"."DBMS_LOCK" TO "PORTAL";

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

/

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
Insert into ADMIN.CONSTANTS_CONFIG (ID,CONSTANTS_TYPE,DB_HOST_NAME,DB_INSTANCE,DB_SCHEMA,APP_HOST_NAME) values (1,'SAML_AUTH_HOST','dev3-db1','dev3','INTEGRATION01_PORTAL','integration01.icdt.net');
Insert into ADMIN.CONSTANTS_CONFIG (ID,CONSTANTS_TYPE,DB_HOST_NAME,DB_INSTANCE,DB_SCHEMA,APP_HOST_NAME) values (2,'SAML_AUTH_HOST','dev3-db1','dev3','INTEGRATION01P_PORTAL','integration01p.icdt.net');
Insert into ADMIN.CONSTANTS_CONFIG (ID,CONSTANTS_TYPE,DB_HOST_NAME,DB_INSTANCE,DB_SCHEMA,APP_HOST_NAME) values (3,'SAML_AUTH_HOST','dev3-db1','dev3','INTEGRATION02_PORTAL','integration02.icdt.net');
Insert into ADMIN.CONSTANTS_CONFIG (ID,CONSTANTS_TYPE,DB_HOST_NAME,DB_INSTANCE,DB_SCHEMA,APP_HOST_NAME) values (4,'SAML_AUTH_HOST','dev3-db1','dev3','INTEGRATION02P_PORTAL','integration02p.icdt.net');
Insert into ADMIN.CONSTANTS_CONFIG (ID,CONSTANTS_TYPE,DB_HOST_NAME,DB_INSTANCE,DB_SCHEMA,APP_HOST_NAME) values (5,'SAML_AUTH_HOST','dev3-db1','dev3','ISOLATED02_PORTAL','isolated02.icdt.net');
Insert into ADMIN.CONSTANTS_CONFIG (ID,CONSTANTS_TYPE,DB_HOST_NAME,DB_INSTANCE,DB_SCHEMA,APP_HOST_NAME) values (6,'SAML_AUTH_HOST','dev3-db1','dev3','ISOLATED02P_PORTAL','isolated02p.icdt.net');

/


--Fixed the missing proxies. Neece to run the below scripts multiple times for all the portal accounts. Some accounts don't have the DFSERVICE_PROXY_USER and TRADECREATOR_PROXY_USER set

/*
CREATEUSERSCHEMA_PORTAL UA
GOOFY_PORTAL            UA
INTEGRATION01P_PORTAL   UDTA
INTEGRATION01_PORTAL    UDTA
INTEGRATION02P_PORTAL   UDTA
INTEGRATION02_PORTAL    UDTA
ISOLATED02P_PORTAL      UDTA
ISOLATED02_PORTAL       UDTA
PORTAL                  UDA
SCARNEGIE_PORTAL        UDTA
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


--GOOFY_PORTAL            UA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'GOOFY_PORTAL';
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

--INTEGRATION01P_PORTAL   UDTA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'INTEGRATION01P_PORTAL';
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

--INTEGRATION01_PORTAL    UDTA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'INTEGRATION01_PORTAL';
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

--INTEGRATION02P_PORTAL   UDTA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'INTEGRATION02P_PORTAL';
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

--INTEGRATION02_PORTAL    UDTA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'INTEGRATION02_PORTAL';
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

--ISOLATED02P_PORTAL      UDTA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'ISOLATED02P_PORTAL';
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

--ISOLATED02_PORTAL       UDTA

DECLARE
    l_change_session VARCHAR2(512);
    l_portal_user varchar(512);
    
BEGIN 
    l_portal_user := 'ISOLATED02_PORTAL';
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

--PORTAL                  UDA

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

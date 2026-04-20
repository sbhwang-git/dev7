--------------------------------------------------------
--ORACLE JAVA PLUGIN 접근제어용
--LIBRURY 참조 : pCrypto.class, 
--Create계정 : SYS /  USERID : PDB_ACCT    PASSWORD : PDB_ACCT
---------------------------------------------------------

DECLARE 
  v_cursor INTEGER;
  v_seq    INTEGER;
  rows     INTEGER;
  v_cnt    INTEGER;
BEGIN
    
    -- USER 생성 및 권한부여
    v_cursor := DBMS_SQL.OPEN_CURSOR;
    SELECT COUNT(*) INTO v_cnt FROM DBA_USERS WHERE USERNAME = 'PDB_ACCT';
    IF (v_cnt = 0 ) THEN
        DBMS_SQL.PARSE(v_cursor,'CREATE USER PDB_ACCT IDENTIFIED BY PDB_ACCT' ,DBMS_SQL.NATIVE);
        rows := DBMS_SQL.EXECUTE(v_cursor);
    END IF;
    
    DBMS_SQL.PARSE(v_cursor,'GRANT DBA TO PDB_ACCT' ,DBMS_SQL.NATIVE);
    rows := DBMS_SQL.EXECUTE(v_cursor);
    
    DBMS_SQL.PARSE(v_cursor,'GRANT SELECT ON SYS.V_$SESSION TO PDB_ACCT WITH GRANT OPTION' ,DBMS_SQL.NATIVE);
    rows := DBMS_SQL.EXECUTE(v_cursor);
    
    DBMS_SQL.PARSE(v_cursor,'GRANT SELECT ON SYS.V_$SESSION TO PUBLIC' ,DBMS_SQL.NATIVE);
    rows := DBMS_SQL.EXECUTE(v_cursor);


    EXECUTE IMMEDIATE 'GRANT SELECT ON SYS.V_$DATABASE TO  PDB_ACCT';
    EXECUTE IMMEDIATE 'GRANT EXECUTE ON DBMS_FGA TO  PDB_ACCT';
    EXECUTE IMMEDIATE 'GRANT EXECUTE ON DBMS_APPLICATION_INFO TO  PDB_ACCT';
    EXECUTE IMMEDIATE 'GRANT SELECT ON SYS.DBA_FGA_AUDIT_TRAIL TO  PDB_ACCT';
    EXECUTE IMMEDIATE 'GRANT DELETE ON SYS.FGA_LOG$ TO  PDB_ACCT';
    EXECUTE IMMEDIATE 'GRANT UPDATE ON SYS.FGA$ TO  PDB_ACCT';    
    EXECUTE IMMEDIATE 'GRANT EXECUTE ON DBMS_APPLICATION_INFO TO PUBLIC';


    
    -- BLOB 처리를 위한 세션테이블 생성 (추후 관리자가 지우면 않됨)
    SELECT COUNT(*) INTO v_cnt FROM DBA_TABLES WHERE OWNER = 'PDB_ACCT' AND TABLE_NAME = 'PDBBLOB_TMP';
    IF (v_cnt = 0 ) THEN
        DBMS_SQL.PARSE(v_cursor,'CREATE GLOBAL TEMPORARY TABLE PDB_ACCT.PDBBLOB_TMP(DATA BLOB) ON COMMIT PRESERVE ROWS' ,DBMS_SQL.NATIVE);
        rows := DBMS_SQL.EXECUTE(v_cursor);
    END IF;

    DBMS_SQL.CLOSE_CURSOR(v_cursor);

    /*---------------------------------------------------------
      [ {0} jcrypto For loadLibrary ] 
      1. RuntimePermission 자동 조회
      2. disable_permission(RuntimePermission) 
      3. grant_permission
      4. enable_permission(RuntimePermission) 
    --------------------------------------------------------*/ 
    SELECT SEQ INTO V_SEQ FROM DBA_JAVA_POLICY 
    WHERE NAME LIKE '%java.lang.RuntimePermission%' AND KIND = 'RESTRICT'; 
    
    dbms_java.disable_permission(v_seq);
    dbms_java.grant_permission('PDB_ACCT', 'SYS:java.lang.RuntimePermission','loadLibrary.pdbJava', '');
    dbms_java.enable_permission(v_seq);
END;
/

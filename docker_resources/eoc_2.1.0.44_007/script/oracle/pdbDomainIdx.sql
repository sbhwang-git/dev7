
CREATE OR REPLACE FUNCTION CRYPTO_DXF(sPolicy IN VARCHAR2, sCipher IN VARCHAR2)
RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
IS
BEGIN
	RETURN CRYPTO.ENC('+', CRYPTO.DEC(sPolicy, sCipher, '', 0), '');
END;
/

CREATE OR REPLACE TYPE pIndexInternalType AUTHID CURRENT_USER AS OBJECT
(
	nCursor			NUMBER,
	nFetched		NUMBER,

	STATIC FUNCTION ODCIGETINTERFACES(ifclist OUT SYS.ODCIOBJECTLIST) RETURN NUMBER,

	STATIC FUNCTION ODCIINDEXCREATE(ia SYS.ODCIINDEXINFO, parms VARCHAR2, env SYS.ODCIEnv) RETURN NUMBER,
	STATIC FUNCTION ODCIINDEXTRUNCATE (ia SYS.ODCIINDEXINFO, env SYS.ODCIEnv) RETURN NUMBER,
	STATIC FUNCTION ODCIINDEXDROP (ia SYS.ODCIINDEXINFO, env SYS.ODCIEnv) RETURN NUMBER,
	STATIC FUNCTION ODCIINDEXALTER(ia SYS.ODCIIndexInfo,  parms IN OUT VARCHAR2, alter_option NUMBER, env SYS.ODCIEnv) RETURN NUMBER,

	STATIC FUNCTION ODCIINDEXINSERT (ia SYS.ODCIINDEXINFO, rid ROWID, newval VARCHAR2, env SYS.ODCIEnv) RETURN NUMBER,
	STATIC FUNCTION ODCIINDEXDELETE (ia SYS.ODCIINDEXINFO, rid ROWID, oldval VARCHAR2, env SYS.ODCIEnv) RETURN NUMBER,
	STATIC FUNCTION ODCIINDEXUPDATE (ia SYS.ODCIINDEXINFO, rid ROWID, oldval VARCHAR2, newval VARCHAR2, env SYS.ODCIEnv) RETURN NUMBER,

	STATIC FUNCTION ODCIINDEXSTART (tContext IN OUT pIndexInternalType, ia SYS.ODCIINDEXINFO,
                                    op SYS.ODCIPREDINFO, qi SYS.ODCIQUERYINFO,
                                    sVal1 VARCHAR2, sVal2 VARCHAR2, sParam1 VARCHAR2, env SYS.ODCIEnv) RETURN NUMBER,
	MEMBER FUNCTION ODCIINDEXFETCH (self IN OUT pIndexInternalType, nrows NUMBER, rids OUT SYS.ODCIRIDLIST, env SYS.ODCIEnv)	RETURN NUMBER,
	MEMBER FUNCTION ODCIINDEXCLOSE (env SYS.ODCIEnv) RETURN NUMBER
);
/

CREATE OR REPLACE TYPE BODY pIndexInternalType
IS
	STATIC FUNCTION ODCIGETINTERFACES(ifclist OUT SYS.ODCIOBJECTLIST)
		RETURN NUMBER 
	IS
	BEGIN
		ifclist := SYS.ODCIOBJECTLIST(SYS.ODCIOBJECT('SYS','ODCIINDEX2'));
		RETURN ODCICONST.SUCCESS;
	END ODCIGETINTERFACES;

	STATIC FUNCTION ODCIINDEXCREATE(ia SYS.ODCIINDEXINFO, parms VARCHAR2, env SYS.ODCIEnv)
		RETURN NUMBER
	IS
		stmt  VARCHAR2(2000);
		sPolicyChar VARCHAR2(1);
		sPolicy VARCHAR2(30);
	BEGIN	
		sPolicyChar := SUBSTR(ia.INDEXNAME, -2, 1);
		IF sPolicyChar = 'D' THEN
			sPolicy := 'normal';
		ELSE
			sPolicy := 'pattern' || TO_CHAR(ASCII(sPolicyChar) - ASCII('D'));
		END IF;
		
		stmt := 'CREATE INDEX ' || ia.INDEXSCHEMA || '.' || ia.INDEXNAME|| 'F ON ' || ia.INDEXCOLS(1).TABLESCHEMA || '.' || ia.INDEXCOLS(1).TABLENAME
			|| '(CRYPTO_DXF(''' || sPolicy || ''',' || ia.INDEXCOLS(1).COLNAME || ')) PARALLEL 8 NOLOGGING';
		EXECUTE IMMEDIATE stmt;

		RETURN ODCICONST.SUCCESS;
	END;

	STATIC FUNCTION ODCIINDEXDROP(ia SYS.ODCIINDEXINFO, env SYS.ODCIEnv)
		RETURN NUMBER
	IS
		stmt VARCHAR2(2000);
	BEGIN
		stmt := 'DROP INDEX ' || ia.INDEXSCHEMA || '.' || ia.INDEXNAME || 'F';

		EXECUTE IMMEDIATE stmt;

		RETURN ODCICONST.SUCCESS;
	EXCEPTION
		WHEN OTHERS THEN
			RETURN ODCICONST.SUCCESS;
	END;

	STATIC FUNCTION ODCIINDEXTRUNCATE (ia SYS.ODCIINDEXINFO, env SYS.ODCIEnv)
		RETURN NUMBER
	IS
	BEGIN
		RETURN ODCICONST.SUCCESS;
	END;
	
	STATIC FUNCTION ODCIINDEXALTER(ia SYS.ODCIIndexInfo,  parms IN OUT VARCHAR2, alter_option NUMBER, env SYS.ODCIEnv) 
		RETURN NUMBER
	IS
	BEGIN
		RETURN ODCICONST.SUCCESS;
	END;

	STATIC FUNCTION ODCIINDEXINSERT (ia SYS.ODCIINDEXINFO, rid ROWID, newval VARCHAR2, env SYS.ODCIEnv)
		RETURN NUMBER
	IS
	BEGIN
		RETURN ODCICONST.SUCCESS;
	END;

	STATIC FUNCTION ODCIINDEXDELETE (ia SYS.ODCIINDEXINFO, rid ROWID, oldval VARCHAR2, env SYS.ODCIEnv)
		RETURN NUMBER
	IS
	BEGIN
		RETURN ODCICONST.SUCCESS;
	END;

	STATIC FUNCTION ODCIINDEXUPDATE (ia SYS.ODCIINDEXINFO, rid ROWID, oldval VARCHAR2, newval VARCHAR2, env SYS.ODCIEnv) 
		RETURN NUMBER 
	IS
	BEGIN
		RETURN ODCICONST.SUCCESS;
	END;
	
	STATIC FUNCTION ODCIINDEXSTART (tContext IN OUT pIndexInternalType, ia SYS.ODCIINDEXINFO,
                                    op SYS.ODCIPREDINFO, qi SYS.ODCIQUERYINFO,
                                    sVal1 VARCHAR2, sVal2 VARCHAR2, sParam1 VARCHAR2, env SYS.ODCIEnv)
	RETURN NUMBER
	IS
		storage_tab_name	VARCHAR2(65);
		sSql							VARCHAR2(2000);
		nCursor						INTEGER;
		nLastChar					VARCHAR2(1);
		sPolicyChar VARCHAR2(1);
		sPolicy VARCHAR2(30);
	BEGIN
		sPolicyChar := SUBSTR(ia.INDEXNAME, -2, 1);
		IF sPolicyChar = 'D' THEN
			sPolicy := 'normal';
		ELSE
			sPolicy := 'pattern' || TO_CHAR(ASCII(sPolicyChar) - ASCII('D'));
		END IF;
		
		storage_tab_name := ia.INDEXCOLS(1).TABLESCHEMA || '.' || ia.INDEXCOLS(1).TABLENAME;
		sSql := 'SELECT ROWID rid FROM ' || storage_tab_name || ' WHERE CRYPTO_DXF(''' || sPolicy || ''',' || ia.INDEXCOLS(1).COLNAME || ') ';

		IF BITAND(op.Flags, ODCICONST.PredPrefixMatch) = ODCICONST.PredPrefixMatch THEN				-- LIKE
			-- In this case, the start key contains the value <val> and the stop key value is irrelevant.
			--	sSql	:= sSql || 'LIKE ''' || CRYPTO.ENC(sParam1, sVal1) || '%''';
			nLastChar := SUBSTR(sVal1, -1, 1);
			IF (nLastChar = '%' OR nLastChar = '_') THEN
				sSql	:= sSql || 'LIKE ''' 
						|| CRYPTO.ENC('+', SUBSTR(sVal1, 1, LENGTH(sVal1) - 1), '') || nLastChar || '''';
			ELSE
				sSql	:= sSql || 'LIKE ''' || CRYPTO.ENC('+', sVal1, '') || '''';
			END IF;
		ELSIF BITAND(op.Flags, ODCICONST.PredExactMatch) = ODCICONST.PredExactMatch THEN			-- =
			-- In this case, the start key contains the value <val> and the stop key value is irrelevant.
			sSql	:= sSql || '= ''' || CRYPTO.ENC('+', sVal1, '') || '''';
		ELSE
			IF sVal1 IS NOT NULL AND sVal2 IS NULL THEN											-- >
				IF BITAND(op.Flags, ODCICONST.PredIncludeStart) = ODCICONST.PredIncludeStart THEN		-- >=
					sSql	:= sSql || '>= ''';
				ELSE
					sSql	:= sSql || '> ''';
				END IF;
				sSql	:= sSql || CRYPTO.ENC('+', sVal1, '') || '''';
			ELSIF sVal1 IS NULL AND sVal2 IS NOT NULL THEN									-- <
				IF BITAND(op.Flags, ODCICONST.PredIncludeStop) = ODCICONST.PredIncludeStop THEN		-- <=
					sSql	:= sSql || '<= ''';
				ELSE
					sSql	:= sSql || '< ''';
				END IF;
				sSql		:= sSql || CRYPTO.ENC('+', sVal2, '') || '''';
			ELSIF sVal1 IS NOT NULL AND sVal2 IS NOT NULL THEN
				IF BITAND(op.Flags, ODCICONST.PredIncludeStart) = ODCICONST.PredIncludeStart
					AND BITAND(op.Flags, ODCICONST.PredIncludeStop) = ODCICONST.PredIncludeStop THEN
					sSql	:= sSql || 'BETWEEN ''' || CRYPTO.ENC('+', sVal1, '') || ''' AND ''' || CRYPTO.ENC('+', sVal2, '') || '''';
				END IF;
			END IF;
		END IF;
		
		nCursor := DBMS_SQL.OPEN_CURSOR;
		DBMS_SQL.PARSE(nCursor, sSql, DBMS_SQL.NATIVE);
		tContext := pIndexInternalType(nCursor, 0);

		RETURN ODCICONST.SUCCESS;
	END;

	MEMBER FUNCTION ODCIINDEXFETCH (self IN OUT pIndexInternalType, nrows NUMBER, rids OUT SYS.ODCIRIDLIST, env SYS.ODCIEnv)
		RETURN NUMBER
	IS
		nCursor	INTEGER;
		rid_tab	DBMS_SQL.Varchar2_table;
		rlist	SYS.ODCIRIDLIST := SYS.ODCIRIDLIST();
		i	INTEGER;
		d	INTEGER;
	BEGIN
		nCursor := self.nCursor;
		IF self.nFetched = 0 THEN
			dbms_sql.define_array(nCursor, 1, rid_tab, nrows, 1);
			d := DBMS_SQL.EXECUTE(nCursor);
		END IF;

		d := DBMS_SQL.FETCH_ROWS(nCursor);
		--IF d = nCursor THEN
		IF d = nrows THEN
			rlist.extend(d);
		ELSE
			rlist.extend(d+1);
		END IF;

		DBMS_SQL.COLUMN_VALUE(nCursor, 1, rid_tab);

		FOR i IN 1..d LOOP
          			rlist(i) := rid_tab(i + self.nFetched);
		END LOOP;

		self.nFetched := self.nFetched + d;
		rids := rlist;

		RETURN ODCICONST.SUCCESS;
	END;

	MEMBER FUNCTION ODCIINDEXCLOSE (env SYS.ODCIEnv)
		RETURN NUMBER
	IS
		nCursor INTEGER;
	BEGIN
		nCursor := SELF.nCursor;
		DBMS_SQL.CLOSE_CURSOR(nCursor);

		RETURN ODCICONST.SUCCESS;
	END;
END;
/
CREATE OR REPLACE FUNCTION pInternalFunc(sColumn VARCHAR2, sPolicy VARCHAR2,
	indexctx IN SYS.ODCIIndexCtx, tContext IN OUT pIndexInternalType, scanflg  IN NUMBER)
	RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
AS
BEGIN
	--IF (indexctx.IndexInfo IS NOT NULL) THEN
		--RETURN sColumn;
		RETURN CRYPTO.DEC(sPolicy, sColumn, '', 0);
  --ELSE
  --	RAISE_APPLICATION_ERROR(-20101, 'User defined error: A column that has a domain index of' || 'position indextype must be the first argument');
	--END IF;
END;
/

CREATE OR REPLACE FUNCTION PDB_ENC(sColumn VARCHAR2, sPolicy VARCHAR2)
	RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
AS
BEGIN
		RETURN CRYPTO.ENC(sPolicy, sColumn, '');
END;
/

-- To create an operator in your own schema, you must have the CREATE OPERATOR system privilege. 
-- To create an operator in another schema, you must have the CREATE ANY OPERATOR system privilege. 
-- In either case, you must also have the EXECUTE object privilege on the functions and operators referenced.

CREATE OR REPLACE OPERATOR PDB_DEC
	BINDING (VARCHAR2, VARCHAR2) RETURN VARCHAR2 
	WITH INDEX CONTEXT, SCAN CONTEXT pIndexInternalType
	USING pInternalFunc
/
CREATE OR REPLACE INDEXTYPE pIndexType
	FOR PDB_DEC(VARCHAR2, VARCHAR2)
	USING pIndexInternalType
/
GRANT ALL ON pInternalFunc TO PUBLIC
/
GRANT ALL ON pIndexInternalType TO PUBLIC
/
CREATE OR REPLACE PUBLIC SYNONYM CRYPTO_DXF FOR CRYPTO_DXF
/
GRANT EXECUTE ON CRYPTO_DXF TO PUBLIC
/
CREATE OR REPLACE PUBLIC SYNONYM PDB_ENC FOR PDB_ENC
/
GRANT EXECUTE ON PDB_ENC TO PUBLIC
/
CREATE OR REPLACE PUBLIC SYNONYM PDB_DEC FOR PDB_DEC
/
GRANT EXECUTE ON PDB_DEC TO PUBLIC
/
CREATE OR REPLACE PUBLIC SYNONYM pIndexType FOR pIndexType
/
GRANT ALL ON pIndexType TO PUBLIC
/

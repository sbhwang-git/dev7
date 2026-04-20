SET VERIFY OFF

CREATE OR REPLACE DIRECTORY pcrypto_dir AS '&Classpath';  

CREATE OR REPLACE JAVA CLASS USING BFILE (pcrypto_dir, 'pCrypto.class');
/

CREATE OR REPLACE PACKAGE CRYPTO
IS
	FUNCTION Init       RETURN NUMBER  DETERMINISTIC;
    PROCEDURE ClearPolicy;
    PROCEDURE LoadPolicy;
	FUNCTION Enc(sAlias IN VARCHAR2, sPlain IN VARCHAR2, sUserID IN VARCHAR2 DEFAULT '') RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE;
	FUNCTION Dec(sAlias IN VARCHAR2, sCipher IN VARCHAR2, sUserID IN VARCHAR2 DEFAULT '', nMaskSize IN NUMBER DEFAULT 0) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE;
	FUNCTION Hash(nAlgID IN NUMBER, sPlain IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE;

	FUNCTION EncNum(sAlias IN VARCHAR2, nPlain IN NUMBER, sUserID IN VARCHAR2 DEFAULT '') RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE;
	FUNCTION DecNum(sAlias IN VARCHAR2, sCipher IN VARCHAR2, sUserID IN VARCHAR2 DEFAULT '', nMaskSize IN NUMBER DEFAULT 0) RETURN NUMBER DETERMINISTIC PARALLEL_ENABLE;
	FUNCTION EncDate(sAlias IN VARCHAR2, nPlain IN DATE, sUserID IN VARCHAR2 DEFAULT '') RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE;
	FUNCTION DecDate(sAlias IN VARCHAR2, sCipher IN VARCHAR2, sUserID IN VARCHAR2 DEFAULT '', nMaskSize IN NUMBER DEFAULT 0) RETURN DATE DETERMINISTIC PARALLEL_ENABLE;
	
	FUNCTION EncBLOB(sAlias IN VARCHAR2, nPlain IN BLOB, sUserID IN VARCHAR2 /*DEFAULT ''*/) RETURN BLOB DETERMINISTIC PARALLEL_ENABLE;
	FUNCTION DecBLOB(sAlias IN VARCHAR2, nCipher IN BLOB, sUserID IN VARCHAR2 /*DEFAULT ''*/) RETURN BLOB DETERMINISTIC PARALLEL_ENABLE;
	FUNCTION EncCLOB(sAlias IN VARCHAR2, nPlain IN CLOB, sUserID IN VARCHAR2 /*DEFAULT ''*/) RETURN CLOB DETERMINISTIC PARALLEL_ENABLE;
	FUNCTION DecCLOB(sAlias IN VARCHAR2, nCipher IN CLOB, sUserID IN VARCHAR2 /*DEFAULT ''*/, nMaskSize IN NUMBER /*DEFAULT 0*/) RETURN CLOB DETERMINISTIC PARALLEL_ENABLE;
	
	FUNCTION EncRAW(sAlias IN VARCHAR2, nPlain IN RAW, sUserID IN VARCHAR2 /*DEFAULT ''*/) RETURN RAW DETERMINISTIC PARALLEL_ENABLE;
	FUNCTION DecRAW(sAlias IN VARCHAR2, nCipher IN RAW, sUserID IN VARCHAR2 /*DEFAULT ''*/) RETURN RAW DETERMINISTIC PARALLEL_ENABLE;
	
	PROCEDURE EncLONG(sAlias IN VARCHAR2, sPlain IN OUT LONG, sUserID IN VARCHAR2) DETERMINISTIC PARALLEL_ENABLE;
	PROCEDURE DecLONG(sAlias IN VARCHAR2, sCipher IN OUT LONG, sUserID IN VARCHAR2) DETERMINISTIC PARALLEL_ENABLE;

  FUNCTION LibError RETURN VARCHAR2 DETERMINISTIC;
  FUNCTION JavaTest RETURN VARCHAR2 DETERMINISTIC;
  FUNCTION LibTest RETURN VARCHAR2 DETERMINISTIC;
  FUNCTION LibTestArg(sTemp1 IN VARCHAR2, sTemp IN VARCHAR2, sTemp2 IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE;
  FUNCTION Error RETURN VARCHAR2 DETERMINISTIC;
END CRYPTO;
/

CREATE OR REPLACE PACKAGE BODY CRYPTO
IS
	nIsAccessable	NUMBER := 1;	-- -1: return NULL, -2: return source data, -3: raise exception
	sExceptionMsg	VARCHAR2(4000) := 'Insufficent PrivacyDB privilege';

     FUNCTION Init RETURN NUMBER DETERMINISTIC
    AS
        Language Java Name 'com.privacy.pCrypto.InitialCryptoEx() return java.lang.long';

     PROCEDURE ClearPolicy
    AS
        Language Java Name 'com.privacy.pCrypto.ClearPolicyEx()';

     PROCEDURE LoadPolicy
    AS
        Language Java Name 'com.privacy.pCrypto.LoadPolicyEx()';

    FUNCTION LibTest RETURN VARCHAR2 DETERMINISTIC
    AS
        Language Java Name 'com.privacy.pCrypto.TestEx() return java.lang.String';
                       
	FUNCTION ILibTestArg(sTemp1 IN VARCHAR2, sTemp IN VARCHAR2, sTemp2 IN VARCHAR2)
		RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	AS
    Language Java Name 'com.privacy.pCrypto.TestArg(java.lang.String, java.lang.String, java.lang.String) return java.lang.String';

	FUNCTION IEnc(sAlias VARCHAR2, sPlain VARCHAR2, sUserID VARCHAR2)
		RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	AS
    Language Java Name 'com.privacy.pCrypto.Encrypt(java.lang.String, java.lang.String, java.lang.String) return java.lang.String';
			
	FUNCTION IDec(sAlias VARCHAR2, sCipher VARCHAR2, sUserID VARCHAR2, nMaskSize NUMBER)
		RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	AS
		Language Java Name 'com.privacy.pCrypto.Decrypt(java.lang.String, java.lang.String, java.lang.String, int) return java.lang.String';

	FUNCTION IEncNum(sAlias VARCHAR2, sPlain VARCHAR2, sUserID VARCHAR2) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
  AS
		Language Java Name 'com.privacy.pCrypto.EncryptNum(java.lang.String, java.lang.String, java.lang.String) return java.lang.String';

  FUNCTION IDecNum(sAlias VARCHAR2, sCipher VARCHAR2, sUserID VARCHAR2, nMaskSize NUMBER) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
  AS
		Language Java Name 'com.privacy.pCrypto.DecryptNum(java.lang.String, java.lang.String, java.lang.String, int) return java.lang.String';
		
  FUNCTION EncBLOB(sAlias VARCHAR2, nPlain BLOB, sUserID IN VARCHAR2 /*DEFAULT ''*/) RETURN BLOB DETERMINISTIC PARALLEL_ENABLE
  AS
		Language Java Name 'com.privacy.pCrypto.Plugin_BlobEnc(java.lang.String, oracle.sql.BLOB, java.lang.String) return oracle.sql.BLOB'; 

  FUNCTION DecBLOB(sAlias VARCHAR2, nCipher BLOB, sUserID IN VARCHAR2 /*DEFAULT ''*/) RETURN BLOB DETERMINISTIC PARALLEL_ENABLE
  AS
		Language Java Name 'com.privacy.pCrypto.Plugin_BlobDec(java.lang.String, oracle.sql.BLOB, java.lang.String) return oracle.sql.BLOB';

  FUNCTION EncCLOB(sAlias VARCHAR2, nPlain CLOB, sUserID IN VARCHAR2 /*DEFAULT ''*/) RETURN CLOB DETERMINISTIC PARALLEL_ENABLE
  AS
		Language Java Name 'com.privacy.pCrypto.Plugin_ClobEnc(java.lang.String, oracle.sql.CLOB, java.lang.String) return oracle.sql.CLOB';

  FUNCTION DecCLOB(sAlias VARCHAR2, nCipher CLOB, sUserID IN VARCHAR2 /*DEFAULT ''*/, nMaskSize IN NUMBER /*DEFAULT 0*/) RETURN CLOB DETERMINISTIC PARALLEL_ENABLE
  AS
		Language Java Name 'com.privacy.pCrypto.Plugin_ClobDec(java.lang.String, oracle.sql.CLOB, java.lang.String, int) return oracle.sql.CLOB';

  FUNCTION EncRAW(sAlias IN VARCHAR2, nPlain IN RAW, sUserID IN VARCHAR2 /*DEFAULT ''*/) RETURN RAW DETERMINISTIC PARALLEL_ENABLE
  AS
		Language Java Name 'com.privacy.pCrypto.EncryptBin(java.lang.String, oracle.sql.RAW, java.lang.String) return oracle.sql.RAW';
		
  FUNCTION DecRAW(sAlias IN VARCHAR2, nCipher IN RAW, sUserID IN VARCHAR2 /*DEFAULT ''*/) RETURN RAW DETERMINISTIC PARALLEL_ENABLE
  AS
		Language Java Name 'com.privacy.pCrypto.DecryptBin(java.lang.String, oracle.sql.RAW, java.lang.String) return oracle.sql.RAW';
		
  PROCEDURE EncLONG(sAlias IN VARCHAR2, sPlain IN OUT LONG, sUserID IN VARCHAR2)
  AS
		V_LONG VARCHAR2(32767);
  BEGIN
		V_LONG := sPlain;
		V_LONG := CRYPTO.ENC(sAlias, V_LONG, sUserID);
		sPlain := V_LONG;
  END EncLONG;
  
  PROCEDURE DecLONG(sAlias IN VARCHAR2, sCipher IN OUT LONG, sUserID IN VARCHAR2)
  AS
		V_LONG VARCHAR2(32767);
  BEGIN
		V_LONG := sCipher;
		V_LONG :=  CRYPTO.DEC(sAlias, V_LONG, sUserID, 0);
		sCipher := V_LONG;
  END DecLONG;

  FUNCTION LibError RETURN VARCHAR2 DETERMINISTIC
  AS
  	Language Java Name 'com.privacy.pCrypto.LibError() return java.lang.String';

  FUNCTION JavaTest RETURN VARCHAR2 DETERMINISTIC
  AS
  	Language Java Name 'com.privacy.pCrypto.JavaTest() return java.lang.String';

  FUNCTION Error RETURN VARCHAR2 DETERMINISTIC
  AS
  	Language Java Name 'com.privacy.pCrypto.Error() return java.lang.String';

	FUNCTION LibTestArg(sTemp1 IN VARCHAR2, sTemp IN VARCHAR2, sTemp2 IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	IS
	BEGIN
		RETURN ILibTestArg(sTemp1, sTemp, sTemp2);
	END LibTestArg;

	FUNCTION Enc(sAlias IN VARCHAR2, sPlain IN VARCHAR2, sUserID IN VARCHAR2 DEFAULT '') RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	IS
                 sSalt	VARCHAR2(32);
                 sInit	NUMBER;
	BEGIN
                        sInit := Init();
/*
                  IF sAlias = 'hash' THEN
                      sSalt := '64salt@@';
                      RETURN IEnc(sAlias, sSalt||sPlain||sSalt, sUserID);
                     ELSIF sAlias = 'hash.5' THEN
                       sSalt := '64salt@@';
                      RETURN IEnc(sAlias, sSalt||sPlain||sSalt, sUserID);
          	         END IF;
*/
		IF nIsAccessable= 1 THEN
			RETURN IEnc(sAlias, sPlain, sUserID);
		END IF;
		
		IF nIsAccessable  = -1 THEN
			RETURN NULL;
		ELSIF nIsAccessable  = -2 THEN
			RETURN sPlain;
		ELSE
			RAISE_APPLICATION_ERROR(-20017, sExceptionMsg);
		END IF;
		
		RETURN NULL;
	END Enc;
	
	FUNCTION Dec(sAlias IN VARCHAR2, sCipher IN VARCHAR2, sUserID IN VARCHAR2 DEFAULT '', nMaskSize IN NUMBER DEFAULT 0) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	IS
                 sInit	NUMBER;
	BEGIN
                        sInit := Init();
		IF nIsAccessable = 1 THEN
			RETURN IDec(sAlias, sCipher, sUserID, nMaskSize);
		END IF;
		
		IF nIsAccessable  = -1 THEN
			RETURN NULL;
		ELSIF nIsAccessable  = -2 THEN
			RETURN sCipher;
		ELSE
			RAISE_APPLICATION_ERROR(-20017, sExceptionMsg);
		END IF;
		
		RETURN NULL;
	END Dec;
	
	FUNCTION Hash(nAlgID IN NUMBER, sPlain IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	IS
		sAlgID	VARCHAR2(32);
		sPolicy	VARCHAR2(32);
	BEGIN
                        IF nAlgID = 3 THEN
                                    sPolicy := 'hash3';
			RETURN REPLACE(REPLACE(IEnc(sPolicy, sPlain, ''),'[','+'),']','/');
		ELSIF nAlgID = 6 THEN
                                    sPolicy := 'hash';
			RETURN REPLACE(REPLACE(IEnc(sPolicy, sPlain, ''),'[','+'),']','/');
		ELSIF nAlgID = 7 THEN
			sPolicy := 'hash38';
			RETURN REPLACE(REPLACE(IEnc(sPolicy, sPlain, ''),'[','+'),']','/');
		ELSIF nAlgID = 8 THEN
                                    sPolicy := 'hash.5';
			RETURN IEnc(sPolicy, sPlain, '');
		END IF;
		
		IF nIsAccessable  = -1 THEN
			RETURN NULL;
		ELSIF nIsAccessable  = -2 THEN
			RETURN sPlain;
		ELSE
			RAISE_APPLICATION_ERROR(-20017, sExceptionMsg);
		END IF;
		
		RETURN NULL;
	END Hash;
	
	FUNCTION EncNum(sAlias IN VARCHAR2, nPlain IN NUMBER, sUserID IN VARCHAR2 DEFAULT '') RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
  	IS
	BEGIN   
		RETURN Enc(sAlias, TO_CHAR(nPlain), sUserID);
		/*IF nIsAccessable= 1 THEN
			--RETURN IEncNum(sAlias, sPlain, sUserID);
		END IF;
		
		IF nIsAccessable  = -1 THEN
			RETURN NULL;
		ELSIF nIsAccessable  = -2 THEN
			RETURN sPlain;
		ELSE
			RAISE_APPLICATION_ERROR(-20017, sExceptionMsg);
		END IF;
		
		RETURN NULL;*/
	END EncNum;

	FUNCTION DecNum(sAlias IN VARCHAR2, sCipher IN VARCHAR2, sUserID IN VARCHAR2 DEFAULT '', nMaskSize IN NUMBER DEFAULT 0) RETURN NUMBER DETERMINISTIC PARALLEL_ENABLE
	IS
	BEGIN
		RETURN TO_NUMBER(Dec(sAlias, sCipher, sUserID, nMaskSize));
		/*IF nIsAccessable = 1 THEN
			RETURN IDecNum(sAlias, sCipher, sUserID, nMaskSize);
		END IF;
		
		IF nIsAccessable  = -1 THEN
			RETURN NULL;
		ELSIF nIsAccessable  = -2 THEN
			RETURN sCipher;
		ELSE
			RAISE_APPLICATION_ERROR(-20017, sExceptionMsg);
		END IF;
		
		RETURN NULL;*/
	END DecNum;
    
	FUNCTION EncDate(sAlias IN VARCHAR2, nPlain IN DATE, sUserID IN VARCHAR2 DEFAULT '') RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	IS
	BEGIN 
		RETURN Enc(sAlias, TO_CHAR(nPlain, 'YYYYMMDDHH24MISS'), sUserID);
		--RETURN IEncNum(sAlias, TO_CHAR(nPlain, 'YYYYMMDDHH24MISS'), sUserID);
	END EncDate;

	FUNCTION DecDate(sAlias IN VARCHAR2, sCipher IN VARCHAR2, sUserID IN VARCHAR2 DEFAULT '', nMaskSize IN NUMBER DEFAULT 0) RETURN DATE DETERMINISTIC PARALLEL_ENABLE
	IS
	BEGIN
		RETURN TO_DATE(Dec(sAlias, sCipher, sUserID, nMaskSize), 'YYYYMMDDHH24MISS');
		--RETURN TO_DATE(IDecNum(sAlias, sCipher, sUserID, nMaskSize), 'YYYYMMDDHH24MISS');
	END DecDate;

--BEGIN
END CRYPTO;
/

CREATE OR REPLACE PUBLIC SYNONYM CRYPTO FOR CRYPTO;
GRANT EXECUTE ON CRYPTO TO PUBLIC;

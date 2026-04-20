--DROP LIBRARY libpdbTibero;
--CREATE LIBRARY libpdbTibero IS '/home/PrivacyDB_2.0.2.9/64/Eoc/lib/libpdbTibero.so';
--/

CREATE OR REPLACE PACKAGE CRYPTO
IS
FUNCTION Init       RETURN NUMBER  DETERMINISTIC;
PROCEDURE ClearPolicy;
PROCEDURE LoadPolicy;
FUNCTION Enc(sAlias IN VARCHAR2, sPlain IN VARCHAR2, sUserID IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE;
FUNCTION Dec(sAlias IN VARCHAR2, sCipher IN VARCHAR2, sUserID IN VARCHAR2, nMaskSize IN NUMBER) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE;
FUNCTION EncNum(sAlias IN VARCHAR2, sPlain IN NUMBER, sUserID IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE;
FUNCTION DecNum(sAlias IN VARCHAR2, sCipher IN VARCHAR2, sUserID IN VARCHAR2, nMaskSize IN NUMBER) RETURN NUMBER DETERMINISTIC PARALLEL_ENABLE;
FUNCTION EncDate(sAlias IN VARCHAR2, nPlain IN DATE, sUserID IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE;
FUNCTION DecDate(sAlias IN VARCHAR2, sCipher IN VARCHAR2, sUserID IN VARCHAR2, nMaskSize IN NUMBER) RETURN DATE DETERMINISTIC PARALLEL_ENABLE;

FUNCTION EncBLOB(sAlias IN VARCHAR2, nPlain IN BLOB, sUserID IN VARCHAR2) RETURN BLOB DETERMINISTIC PARALLEL_ENABLE;
FUNCTION DecBLOB(sAlias IN VARCHAR2, nCipher IN BLOB, sUserID IN VARCHAR2) RETURN BLOB DETERMINISTIC PARALLEL_ENABLE;
FUNCTION EncCLOB(sAlias IN VARCHAR2, nPlain IN CLOB, sUserID IN VARCHAR2) RETURN CLOB DETERMINISTIC PARALLEL_ENABLE;
FUNCTION DecCLOB(sAlias IN VARCHAR2, nCipher IN CLOB, sUserID IN VARCHAR2, nMaskSize IN NUMBER /*DEFAULT 0*/) RETURN CLOB DETERMINISTIC PARALLEL_ENABLE;

FUNCTION EncRAW(sAlias IN VARCHAR2, nPlain IN RAW, sUserID IN VARCHAR2 /*DEFAULT ''*/) RETURN RAW DETERMINISTIC PARALLEL_ENABLE;
FUNCTION DecRAW(sAlias IN VARCHAR2, nCipher IN RAW, sUserID IN VARCHAR2 /*DEFAULT ''*/) RETURN RAW DETERMINISTIC PARALLEL_ENABLE;

PROCEDURE EncLONG(sAlias IN VARCHAR2, sPlain IN OUT LONG, sUserID IN VARCHAR2);
PROCEDURE DecLONG(sAlias IN VARCHAR2, sCipher IN OUT LONG, sUserID IN VARCHAR2);
	
  FUNCTION package_test RETURN VARCHAR2 DETERMINISTIC;
  FUNCTION LibError RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE;
  FUNCTION JavaTest RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE;
  FUNCTION LibTest RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE;
  FUNCTION LibTestArg(sTemp1 IN VARCHAR2, sTemp IN VARCHAR2, sTemp2 IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE;
  FUNCTION LastMsg RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE;
END CRYPTO;
/

CREATE OR REPLACE PACKAGE BODY CRYPTO
IS
	nIsAccessable	NUMBER := 1;	-- -1: return NULL, -2: return source data, -3: raise exception
	sExceptionMsg	VARCHAR2(4000) := 'Insufficent PrivacyDB privilege';

     FUNCTION Init RETURN NUMBER DETERMINISTIC
    AS
        Language Java Name 'com.privacy.pCrypto.InitialCryptoEx() return java.lang.String';

     PROCEDURE ClearPolicy
    AS
        Language Java Name 'com.privacy.pCrypto.ClearPolicyEx()';

     PROCEDURE LoadPolicy
    AS
        Language Java Name 'com.privacy.pCrypto.LoadPolicyEx()';

    FUNCTION IJavaTest(sTemp1 IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
    AS
        Language Java Name 'com.privacy.pCrypto.JavaTest(java.lang.String) return java.lang.String';
        
     FUNCTION ILibTest RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
    AS
        Language Java Name 'com.privacy.pCrypto.LibTest() return java.lang.String';
                      
	FUNCTION ILibTestArg(sTemp1 IN VARCHAR2, sTemp IN VARCHAR2, sTemp2 IN VARCHAR2)
		RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	AS
    Language Java Name 'com.privacy.pCrypto.TestArg(java.lang.String, java.lang.String, java.lang.String) return java.lang.String';

    FUNCTION ILastMsg(sTemp1 IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
    AS
        Language Java Name 'com.privacy.pCrypto.Error(java.lang.String) return java.lang.String';

	FUNCTION ILibError(sTemp1 IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	AS
  	Language Java Name 'com.privacy.pCrypto.LibError(java.lang.String) return java.lang.String';

	FUNCTION IEnc(sAlias VARCHAR2, sPlain VARCHAR2, sUserID VARCHAR2)
		RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	AS
    Language Java Name 'com.privacy.pCrypto.Encrypt(java.lang.String, java.lang.String, java.lang.String) return java.lang.String';
			
	FUNCTION IDec(sAlias VARCHAR2, sCipher VARCHAR2, sUserID VARCHAR2, nMaskSize NUMBER)
		RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	AS
		Language Java Name 'com.privacy.pCrypto.Decrypt(java.lang.String, java.lang.String, java.lang.String, int) return java.lang.String';

	FUNCTION IEncNum(sAlias VARCHAR2, sPlain NUMBER, sUserID VARCHAR2) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
  AS
		Language Java Name 'com.privacy.pCrypto.EncryptNum(java.lang.String, java.lang.String, java.lang.String) return java.lang.String';

  FUNCTION IDecNum(sAlias VARCHAR2, sCipher VARCHAR2, sUserID VARCHAR2, nMaskSize NUMBER) RETURN NUMBER DETERMINISTIC PARALLEL_ENABLE
  AS
		Language Java Name 'com.privacy.pCrypto.DecryptNum(java.lang.String, java.lang.String, java.lang.String, int) return java.lang.String';
	

/*FUNCTION EncBLOB5(sAlias IN VARCHAR2, nPlain IN BLOB, sUserID IN VARCHAR2) RETURN BLOB DETERMINISTIC PARALLEL_ENABLE
AS LANGUAGE C
LIBRARY libpdbTibero
NAME "Tibero_Encrypt_Lob"
WITH CONTEXT
PARAMETERS(CONTEXT, sAlias STRING, sAlias INDICATOR, nPlain TBLOBLOCATOR, nPlain INDICATOR, sUserID STRING, sUserID INDICATOR, RETURN INDICATOR, RETURN TBLOBLOCATOR);*/
/*
FUNCTION EncBLOB5(sAlias IN VARCHAR2, nPlain IN BLOB, sUserID IN VARCHAR2) RETURN PLS_INTEGER DETERMINISTIC PARALLEL_ENABLE
AS LANGUAGE C
LIBRARY libpdbTibero
NAME "Tibero_Encrypt_Lob"
WITH CONTEXT
PARAMETERS(CONTEXT, sAlias STRING, sAlias INDICATOR, nPlain, nPlain INDICATOR, sUserID STRING, sUserID INDICATOR, RETURN INT);
*/

  FUNCTION EncBLOB(sAlias VARCHAR2, nPlain BLOB, sUserID IN VARCHAR2) RETURN BLOB DETERMINISTIC PARALLEL_ENABLE
  AS
		Language Java Name 'com.privacy.pCrypto.Plugin_BlobEnc(java.lang.String, blob, java.lang.String) return blob'; 

  FUNCTION DecBLOB(sAlias VARCHAR2, nCipher BLOB, sUserID IN VARCHAR2) RETURN BLOB DETERMINISTIC PARALLEL_ENABLE
  AS
		Language Java Name 'com.privacy.pCrypto.Plugin_BlobDec(java.lang.String, blob, java.lang.String) return blob';

  FUNCTION EncCLOB(sAlias VARCHAR2, nPlain CLOB, sUserID IN VARCHAR2) RETURN CLOB DETERMINISTIC PARALLEL_ENABLE
  AS
		Language Java Name 'com.privacy.pCrypto.Plugin_ClobEnc(java.lang.String, clob, java.lang.String) return clob';

  FUNCTION DecCLOB(sAlias VARCHAR2, nCipher CLOB, sUserID IN VARCHAR2, nMaskSize IN NUMBER /*DEFAULT 0*/) RETURN CLOB DETERMINISTIC PARALLEL_ENABLE
  AS
		Language Java Name 'com.privacy.pCrypto.Plugin_ClobDec(java.lang.String, clob, java.lang.String, int) return clob';


  FUNCTION EncRAW(sAlias IN VARCHAR2, nPlain IN RAW, sUserID IN VARCHAR2 /*DEFAULT ''*/) RETURN RAW DETERMINISTIC PARALLEL_ENABLE
  AS
		Language Java Name 'com.privacy.pCrypto.EncryptBin(java.lang.String, byte[], java.lang.String) return byte[]';
		
  FUNCTION DecRAW(sAlias IN VARCHAR2, nCipher IN RAW, sUserID IN VARCHAR2 /*DEFAULT ''*/) RETURN RAW DETERMINISTIC PARALLEL_ENABLE
  AS
		Language Java Name 'com.privacy.pCrypto.DecryptBin(java.lang.String, byte[], java.lang.String) return byte[]';
		
  PROCEDURE EncLONG(sAlias IN VARCHAR2, sPlain IN OUT LONG, sUserID IN VARCHAR2)
  AS
		V_LONG VARCHAR2(32767);
  BEGIN
		V_LONG := sPlain;
		V_LONG := CRYPTO.ENC(sAlias, V_LONG, '');
		sPlain := V_LONG;
  END EncLONG;
  
  PROCEDURE DecLONG(sAlias IN VARCHAR2, sCipher IN OUT LONG, sUserID IN VARCHAR2)
  AS
		V_LONG VARCHAR2(32767);
  BEGIN
		V_LONG := sCipher;
		V_LONG := CRYPTO.DEC(sAlias, V_LONG, '', 0);
		sCipher := V_LONG;
  END DecLONG;
  
	FUNCTION package_test RETURN VARCHAR2 DETERMINISTIC
	IS
	BEGIN
		RETURN 'package_test #20';
	END package_test;

	-- 2014-01-15 parkjc tibero에서는 class를 호출시 반드시 한개의 argument가 있어야 한다. 
	-- 따라서 실제로 사용은 하지 않지만  argument를 넣는다.
	Function JavaTest RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	IS
	BEGIN
		RETURN IJavaTest('');
	END JavaTest;

	FUNCTION LibTest RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	IS
	BEGIN
		RETURN ILibTest();
	END LibTest;

	FUNCTION LibTestArg(sTemp1 IN VARCHAR2, sTemp IN VARCHAR2, sTemp2 IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	IS
	BEGIN
		RETURN ILibTestArg(sTemp1, sTemp, sTemp2);
	END LibTestArg;

  	FUNCTION LastMsg RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
   	IS
   	BEGIN
   		RETURN ILastMsg('');
	END LastMsg;

	FUNCTION LibError RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
   	IS
   	BEGIN
   		RETURN ILibError('');
	END LibError;

	FUNCTION Enc(sAlias IN VARCHAR2, sPlain IN VARCHAR2, sUserID IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	IS
	BEGIN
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
	
	FUNCTION Dec(sAlias IN VARCHAR2, sCipher IN VARCHAR2, sUserID IN VARCHAR2, nMaskSize IN NUMBER) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	IS
	BEGIN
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
	
	FUNCTION EncNum(sAlias IN VARCHAR2, sPlain IN NUMBER, sUserID IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
  	IS
	BEGIN
		RETURN Enc(sAlias, TO_CHAR(sPlain), sUserID);
		/*IF nIsAccessable= 1 THEN
			RETURN IEncNum(sAlias, sPlain, sUserID);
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

	FUNCTION DecNum(sAlias IN VARCHAR2, sCipher IN VARCHAR2, sUserID IN VARCHAR2, nMaskSize IN NUMBER) RETURN NUMBER DETERMINISTIC PARALLEL_ENABLE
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
    
	FUNCTION EncDate(sAlias IN VARCHAR2, nPlain IN DATE, sUserID IN VARCHAR2) RETURN VARCHAR2 DETERMINISTIC PARALLEL_ENABLE
	IS
	BEGIN 
		RETURN Enc(sAlias, TO_CHAR(nPlain, 'YYYYMMDDHH24MISS'), sUserID);
		--RETURN IEncNum(sAlias, TO_CHAR(nPlain, 'YYYYMMDDHH24MISS'), sUserID);
	END EncDate;

	FUNCTION DecDate(sAlias IN VARCHAR2, sCipher IN VARCHAR2, sUserID IN VARCHAR2, nMaskSize IN NUMBER) RETURN DATE DETERMINISTIC PARALLEL_ENABLE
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

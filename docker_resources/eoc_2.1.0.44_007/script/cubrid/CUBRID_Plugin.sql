drop function Crypto_Enc
drop function Crypto_Dec
drop function  Crypto_Error
drop funcion Crypto_LibError

--암호화

CREATE FUNCTION Crypto_Enc(sAlias VARCHAR2, sPlain VARCHAR2, sUserID VARCHAR2)
		RETURN VARCHAR  
	AS
		Language Java Name 'com.privacy.pCrypto.Encrypt(java.lang.String, java.lang.String, java.lang.String) return java.lang.String';

--복호화
			
CREATE FUNCTION Crypto_Dec(sAlias VARCHAR2, sCipher VARCHAR2, sUserID VARCHAR2, nMaskSize NUMBER)
		RETURN VARCHAR  
	AS
		Language Java Name 'com.privacy.pCrypto.Decrypt(java.lang.String, java.lang.String, java.lang.String, int) return java.lang.String';
	
-- ERROR		

CREATE FUNCTION Crypto_Error() 
                RETURN VARCHAR 
        AS
               Language Java Name 'com.privacy.pCrypto.Error() return java.lang.String';
                               
--LIBERROR                 

 CREATE  FUNCTION Crypto_L
                RETURN VARCHAR 
        AS
                Language Java Name 'com.privacy.pCrypto.LibError() return java.lang.String';
                

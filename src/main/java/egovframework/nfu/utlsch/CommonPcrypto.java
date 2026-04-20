package egovframework.nfu.utlsch;

import java.io.UnsupportedEncodingException;

import com.privacy.pCrypto;
import com.privacy.pCryptoException;

public class CommonPcrypto {
	
	private static final pCrypto CRYPTO = new pCrypto();
	
	/**
     * 암호화
     * 
     * @param message
     * @return
     * @throws Exception
     */
    @SuppressWarnings("static-access")
	public static synchronized String encrypt(String message) {
    	if(message == null || message.equals("")) {
    		return message;
    	}
    	
    	String strEnc = "";
    	
    	try {

    		strEnc = pCrypto.Encrypt("normal" ,message, "");
    		
    		return strEnc;
    	} catch (UnsupportedEncodingException e) {
			CommonLog.debug(e, e.getClass(), "encrypt");
    	} catch (pCryptoException e) {
			CommonLog.debug(e, e.getClass(), "encrypt");
		}
		
		return message;
    }

    /**
     * 복호화
     * 
     * @param encryptedMessage
     * @return
     * @throws Exception
     */
    public static String decrypt(String encryptedMessage) {
    	if(encryptedMessage == null || encryptedMessage.equals("")) {
    		return encryptedMessage;
    	}

    	String strDec = "";
    	
		try {
			strDec = pCrypto.Decrypt("normal", encryptedMessage,"",0);
			
			return strDec;
			
		} catch (UnsupportedEncodingException e) {
			CommonLog.debug(e, e.getClass(), "decrypt");
    	} catch (pCryptoException e) {
			CommonLog.debug(e, e.getClass(), "decrypt");
		}

    	return encryptedMessage;
    }

}
import com.privacy.pCrypto;

public class pCryptoTest
{
	public static void main ( String[] args )
	{
	    String sOutput          = null;
	    String sDecoded         = null;
	    String sOutput7         = null;
	    String sDecoded7        = null;
	    String sOutput1         = null;
	    String sDecoded1        = null;
    	String sOutputh         = null;
    	String sDecodedh        = null;
    	String sString          = "test111!";
    
		long nStartTime    			= System.currentTimeMillis();

		try{
			
			sOutput    = pCrypto.Encrypt("normal", sString,"");
			sDecoded   = pCrypto.Decrypt("normal", sOutput,"",0);
			sOutput7    = pCrypto.Encrypt("pattern7", sString,"");
			sDecoded7   = pCrypto.Decrypt("pattern7", sOutput7,"",0);
			sOutput1    = pCrypto.Encrypt("hash.5", sString,"");
			sDecoded1   = pCrypto.Decrypt("hash.5", sOutput1,"",0);
			sOutputh    = pCrypto.Encrypt("hash", sString,"");
			sDecodedh   = pCrypto.Decrypt("hash", sOutputh,"",0);
			
		}catch(Exception ex){
			
			System.out.println("Exception : " + ex);
		}
		
		System.out.println("Normal:");
		System.out.println(sString + " -> " + sOutput);
		System.out.println(sOutput + " -> " + sDecoded);
		
		System.out.println("");
		
		System.out.println("pattern7:");
		System.out.println(sString + " -> " + sOutput7);
		System.out.println(sOutput7 + " -> " + sDecoded7);
		
		System.out.println("");
			
		System.out.println("hash.5:");
		System.out.println(sString + " -> " + sOutput1);
		System.out.println(sOutput1 + " -> " + sDecoded1);
		
		System.out.println("");
		
		System.out.println("hash:");
		System.out.println(sString + " -> " + sOutputh);
		System.out.println(sOutputh + " -> " + sDecodedh);
		
		System.out.println("");
			
		long nEndTime      = System.currentTimeMillis();
		long nDuration     = nEndTime - nStartTime;
		
		System.out.println("");
		
		System.out.println("Elasped: " + nDuration + " ms");
	}
}




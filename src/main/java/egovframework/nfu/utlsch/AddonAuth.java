package egovframework.nfu.utlsch;

import java.util.HashMap;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;

 
public class AddonAuth {
	
	// 권한코드정보 20 ~ 100 까지 지정해서 사용가능 ( 시스템아이디 = 숫자 )
	static String commonAuthCode1 = "20"; // 수상작갤러리 기능
	static String commonAuthCode2 = "21"; // 추가기능(아직미사용)
	
	// 코드관리
	public static String getTransCode(String code)
	{
		String transCode = "";
		// 수상작갤러리 기능
		if(code.equals("1")){
			transCode = commonAuthCode1; 
		}else if(code.equals("2")){
			transCode = commonAuthCode2;
		}
		return transCode;
		//return ""+(Integer.parseInt(code)+19);
	}
	
	// 권한입력
	public static Map putTransCode(String code)
	{
		String transCode = getTransCode(code);
		Map progrmNttMangeInfo = new HashMap();
		progrmNttMangeInfo.put("auth",transCode);
		return progrmNttMangeInfo;
	}
	
	// 권한유무
	public static String getAuthorAT(Map sysInfo, Map userInfo, String code,HttpServletRequest request)
	{
		String authorAT = "N";
		if(CommonAuth.hasBbsAuth(userInfo, putTransCode(code), sysInfo, "auth", "",request)){
			authorAT = "Y";
		}
		return authorAT;
	}
	
	// 권한유무 (본인글 유무 포함)
	public static String getPrivateIncludeAuthorAT(Map sysInfo, Map userInfo, String code, String realUsrID, String compareUsrID,HttpServletRequest request)
	{
		String authorAT = "N";
		if(CommonAuth.hasBbsAuth(userInfo, putTransCode(code), sysInfo, "auth", "",request)){
			authorAT = "Y";
		}
		if(getPrivateAuthorAT(realUsrID,compareUsrID).equals("Y")){
			authorAT = "Y";
		}
		return authorAT;
	}
	
	// 본인글 유무 확인
	public static String getPrivateAuthorAT(String realUsrID, String compareUsrID)
	{
		
		String authorAT = "N";
		if(realUsrID.equals(compareUsrID)){
			authorAT = "Y";
		}
		return authorAT;
	}
	
	// 권한유무
	public static boolean getBnAuthorAT(Map sysInfo, Map userInfo, String code,HttpServletRequest request)
	{
		boolean authorAT = false;
		if(CommonAuth.hasBbsAuth(userInfo, putTransCode(code), sysInfo, "auth", "",request)){
			authorAT = true;
		}
		return authorAT;
	}
	
	// 권한유무 (본인글 유무 포함)
	public static boolean getBnPrivateIncludeAuthorAT(Map sysInfo, Map userInfo, String code, String realUsrID, String compareUsrID,HttpServletRequest request)
	{
		boolean authorAT = false;
		if(CommonAuth.hasBbsAuth(userInfo, putTransCode(code), sysInfo, "auth", "",request)){
			authorAT = true;
		}
		if(getPrivateAuthorAT(realUsrID,compareUsrID).equals("Y")){
			authorAT = true;
		}
		return authorAT;
	}
	
	// 본인글 유무 확인
	public static boolean getBnPrivateAuthorAT(String realUsrID, String compareUsrID)
	{
		
		boolean authorAT = false;
		if(realUsrID.equals(compareUsrID)){
			authorAT = true;
		}
		return authorAT;
	}
	
}

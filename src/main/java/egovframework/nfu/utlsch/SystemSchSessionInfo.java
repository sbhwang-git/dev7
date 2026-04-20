package egovframework.nfu.utlsch;

import java.util.HashMap;
import java.util.Map;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;

import egovframework.nfu.co.lo.web.loLoginVO;



public class SystemSchSessionInfo {
	
	final static Logger log = Logger.getLogger(SystemSchSessionInfo.class);
	private static Map<String, Object> systemSysInfo = null;
	
	// 시스템 정보 저장
	public static void setSystemInfo(Map<String, Object> sysInfo){
		if(systemSysInfo == null){
			systemSysInfo = new HashMap<String, Object>();
		}
		if(sysInfo !=null){
			systemSysInfo.put(sysInfo.get("sysId").toString(), sysInfo);
		}
	}
	
	// 시스템 정보 호출
	@SuppressWarnings("unchecked")
	public static Map<String, Object> getSystemInfo(String sysId){
		if(sysId != null && systemSysInfo!= null ){
			return (Map<String, Object>) systemSysInfo.get(sysId);
		}
		return null;
	}
	
	// 세션에 저장
	public static Object setSessionInfo(HttpServletRequest request, String attrNm, Object attrValue){
		Object retObejct = null;
		try {
			HttpSession session = request.getSession();
			session.setAttribute(attrNm, attrValue);
			
		} catch (NullPointerException e) {
			log.debug("SystemSessionInfo [setSessionInfo] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return retObejct;
	}
	
	// 세션에서 호출
	public static Object getSessionInfo(HttpServletRequest request, String attrNm){
		Object retObejct = null;
		try {
			HttpSession session = request.getSession();	
			retObejct = (Object)session.getAttribute(attrNm);
			
		} catch (NullPointerException e) {
			log.debug("SystemSessionInfo [getSessionInfo] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return retObejct;
	}
	
	// 세션에서 시스템 정보 호출
	public static Map getSessionSysInfo(HttpServletRequest request, String sysId){
		Map retSysInfo = null;
		try {
			HttpSession session = request.getSession();
			//retSysInfo = (Map)session.getAttribute(session.getId()+"_SSsysInfo_"+sysId);
			retSysInfo = (Map)session.getAttribute(getSessionId(request)+"_SSsysInfo_"+sysId);
		} catch (NullPointerException e) {
			log.debug("SystemSessionInfo [getSessionSysInfo] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return retSysInfo;
	}

	// 세션에서 회원 정보 호출 (기본)
	public static Map<String, Object> getSessionUserInfo(HttpServletRequest request, String sysId){
		return getSessionUserInfo(request, sysId, "_SSmberInfo_");
	}
	// 세션에서 회원 정보 호출 (변형)
	public static Map<String, Object> getSessionUserInfo(HttpServletRequest request, String sysId, String sessionName){
		Map<String, Object> retUserInfo = null;
		try {
			loLoginVO loginVO = null;
			HttpSession session = request.getSession();
			
			if("apple".equals(sysId)) {
				loginVO = (loLoginVO)session.getAttribute(getSessionId(request)+sessionName+sysId+"_sch");
			}else {
				loginVO = (loLoginVO)session.getAttribute(getSessionId(request)+sessionName+sysId);
			}
			
			if(loginVO != null) {
				retUserInfo = loginVO.getRetUserInfo();
			}
		} catch (NullPointerException e) {
			log.debug("SystemSessionInfo [getSessionUserInfo] "+e.getClass().getName()+" : "+e.getMessage());
		}
		return retUserInfo;
	}
    
	/**
	 * 세션아이디정보 변환 (정책에 따라 보정)
	 *
	 * @param HttpServletRequest
	 * @return string
	 */
	public static String getSessionId(HttpServletRequest request) {
		//HttpSession session = request.getSession();
		//return session.getId();
		return "GNE";
	}
	
    
	/**
	 * 중복로그인방지 세션아이디정보 저장 (정책에 따라 보정)
	 *
	 * @param HttpServletRequest
	 * @return string
	 */
	public static void setDupMemberId(HttpServletRequest request,String mberId) {
		//중복로그인제거 2018.12.23
		//HttpSession session = request.getSession();
		//session.setAttribute("schl", mberId); // Jeus 중복로그인 방지
		//return "sid";
	}
}

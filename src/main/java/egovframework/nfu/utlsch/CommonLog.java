package egovframework.nfu.utlsch;

import org.apache.log4j.Logger;

/**
 *	Class Name	: CommonLog.java
 *	Description	: 공통로그처리
 *	Modification Information
 *
 *	수정일		수정자		수정내용
 *	-----------	----------	---------------------------
 *	2017.10.17.	jjs			최초 생성
 *
 *
 *	@author  jjs
 *	@created 2017.10.17.
 *	@version 1.0
 */
public class CommonLog {
	
	final static Logger log = Logger.getLogger(CommonUtil.class);
	
	/**
     * 디버그 처리
     *
     * @param e
     * @param c
     * @param methodNm
     * @return  
     */
	public static void debug(Exception e, @SuppressWarnings("rawtypes") Class c, String methodNm){
		log.debug("nforu_"+c.getName()+"["+methodNm+"] "+e.getClass().getName()+" : "+e.getMessage());
	}

	/**
     * 디버그 처리 (jsp에서 사용)
     *
     * @param e
     * @param c
     * @param methodNm
     * @return  
     */
	public static void debug(String methodNm, String errorMessage){
		log.debug("[" + methodNm + "] " + ": " +errorMessage);
	}
	
	
}

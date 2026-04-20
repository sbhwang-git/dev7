package egovframework.nfu.utlsch;

import org.apache.log4j.Logger;

public class AddonViewLog {

	/**
	 * 로그함수를 호출하여 해당 정보를 레벨에 맞춰 뿌려준다.
	 * @throws Exception 
	 */
	public static void getLog(Class intputClass,String actionName,Exception exception) throws Exception {
		try{
			String VIEW_GETLOG = CommonGlobals.getProperty("VIEW_GETLOG");
			String targetStr = " => ";
			Logger logger = Logger.getLogger(intputClass);
			if(VIEW_GETLOG.equals("FATAL")){
				logger.fatal(actionName+targetStr+exception.getMessage());
			}else if(VIEW_GETLOG.equals("ERROR")){
				logger.error(actionName+targetStr+exception.getMessage());
			}else if(VIEW_GETLOG.equals("WARN")){
				logger.warn(actionName+targetStr+exception.getMessage());
			}else if(VIEW_GETLOG.equals("INFO")){
				logger.info(actionName+targetStr+exception.getMessage());
			}else if(VIEW_GETLOG.equals("DEBUG")){
				logger.debug(actionName+targetStr+exception.getMessage());
			}
		}catch (NullPointerException e){
			throw new Exception("globals.properties 파일에서 VIEW_GETLOG값을 읽어들이지 못했습니다.");
		}catch (Exception e){
			throw new Exception("globals.properties 파일에서 VIEW_GETLOG값을 읽어들이지 못했습니다.");
		}
	}

	/**
	 * 로그함수를 호출하여 해당 정보를 레벨에 맞춰 뿌려준다.
	 * @throws Exception 
	 */
	public static void getLog(Class intputClass,Exception exception) throws Exception {
		try{
			String VIEW_GETLOG = CommonGlobals.getProperty("VIEW_GETLOG");
			Logger logger = Logger.getLogger(intputClass);
			if(VIEW_GETLOG.equals("FATAL")){
				logger.fatal(exception.getMessage());
			}else if(VIEW_GETLOG.equals("ERROR")){
				logger.error(exception.getMessage());
			}else if(VIEW_GETLOG.equals("WARN")){
				logger.warn(exception.getMessage());
			}else if(VIEW_GETLOG.equals("INFO")){
				logger.info(exception.getMessage());
			}else if(VIEW_GETLOG.equals("DEBUG")){
				logger.debug(exception.getMessage());
			}
		}catch (NullPointerException e){
			throw new Exception("globals.properties 파일에서 VIEW_GETLOG값을 읽어들이지 못했습니다.");
		}catch (Exception e){
			throw new Exception("globals.properties 파일에서 VIEW_GETLOG값을 읽어들이지 못했습니다.");
		}
	}
	
	/**
	 * 로그함수를 호출하여 해당 정보를 레벨에 맞춰 뿌려준다.
	 * @throws Exception 
	 */
	public static void getLog(Class intputClass, String actionName) throws Exception {
		try{
			String VIEW_GETLOG = CommonGlobals.getProperty("VIEW_GETLOG");
			Logger logger = Logger.getLogger(intputClass);
			if(VIEW_GETLOG.equals("FATAL")){
				logger.fatal(actionName);
			}else if(VIEW_GETLOG.equals("ERROR")){
				logger.error(actionName);
			}else if(VIEW_GETLOG.equals("WARN")){
				logger.warn(actionName);
			}else if(VIEW_GETLOG.equals("INFO")){
				logger.info(actionName);
			}else if(VIEW_GETLOG.equals("DEBUG")){
				logger.debug(actionName);
			}
		}catch (NullPointerException e){
			throw new Exception("globals.properties 파일에서 VIEW_GETLOG값을 읽어들이지 못했습니다.");
		}catch (Exception e){
			throw new Exception("globals.properties 파일에서 VIEW_GETLOG값을 읽어들이지 못했습니다.");
		}
	}
	
	
	/**
	 * 시스템함수를 호출하여 해당 정보를 레벨에 맞춰 뿌려준다.
	 * @throws Exception 
	 */
	public static void syso(String input) throws Exception {
		try{
			String VIEW_SYSO = AddonUtil.nvlEmpty(CommonGlobals.getProperty("VIEW_SYSO"));
			if(VIEW_SYSO.equals("Y")){
				System.out.println(input);
			}
		}catch (NullPointerException e){
			throw new Exception("globals.properties 파일에서 VIEW_SYSO값을 읽어들이지 못했습니다.");
		}catch (Exception e){
			throw new Exception("globals.properties 파일에서 VIEW_SYSO값을 읽어들이지 못했습니다.");
		}
	}

	/**
	 * 시스템함수를 호출하여 해당 정보를 레벨에 맞춰 뿌려준다.
	 * @throws Exception 
	 */
	public static void syse(String input) throws Exception {
		try{
			String VIEW_SYSE = AddonUtil.nvlEmpty(CommonGlobals.getProperty("VIEW_SYSE"));
			if(VIEW_SYSE.equals("Y")){
				System.err.println(input);
			}
		}catch (NullPointerException e){
			throw new Exception("globals.properties 파일에서 VIEW_SYSE값을 읽어들이지 못했습니다.");
		}catch (Exception e){
			throw new Exception("globals.properties 파일에서 VIEW_SYSE값을 읽어들이지 못했습니다.");
		}
	}
}

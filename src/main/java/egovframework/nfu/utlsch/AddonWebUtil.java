package egovframework.nfu.utlsch;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.io.OutputStreamWriter;
import java.util.Enumeration;
import java.util.Vector;

import javax.servlet.http.HttpServletRequest;

public class AddonWebUtil {

    /***************************
    * request에서 추출한 파라미터 정보를 조회하여 차단 (logPrint가 true일 경우 로그출력)
	  * 구분값 - false일 경우 스크립트존재
	  * 정상 : true
	  * 비정상 : false
    * @throws Exception 
	  ***************************/
    public static boolean RequestScriptChk (HttpServletRequest request, boolean logPrint) throws Exception{
  	  boolean RequestScriptChk = true;
  	  Enumeration enums = request.getParameterNames();
		  String name = "";
		  while(enums.hasMoreElements()) {
		    name = (String)enums.nextElement();
		    if(!ParameterChk(name,(String)request.getParameter(name),logPrint,request)){
		    	RequestScriptChk = false; 
		    }
		  }
  	  return RequestScriptChk;
    }
    
    
		/***************************
		* 구분값 - false일 경우 스크립트존재
		* 정상 : true
		* 비정상 : false
		***************************/
		public static boolean ParameterChk (String parameter, String value, boolean logPrint, HttpServletRequest request)
		throws Exception {
			// 값이 있는 경우
			//System.out.println("@@@@@@@@@@@@@@@@ParameterChk");
			//System.out.println("1value->"+value);
			value = AddonUtil.nvlEmpty(value);
			//System.out.println("2parameter->"+parameter);
			//System.out.println("2value->"+value);
			// 스크립트 찾기 정규식을 사용하여 체크 : 파라미터명(필수)
			if(UrlParameterInfoChk(parameter) && !ScriptValueChk("",parameter,"")){
				//System.out.println("UrlParameterInfoChk(parameter)->"+UrlParameterInfoChk(parameter));
				// 파라미터가 스크립트에 해당할 경우 차단
				if(logPrint){
					String errMsg = "[code:01] limit(post) => "+parameter;
		    		System.err.println(errMsg);
		    		autoBackupAndWriteFileTextFilter("/filter", "filterLog", "["+AddonUtil.getDateTime1()+" ("+getPublicIpByUser(request)+")] "+request.getRequestURL().toString()+" - "+errMsg);
		    	}
				return false;
			}  
			
			if(!value.equals("")){
				// 파라미터 인코딩 보정
				value = AddonUtil.nvlEmpty(URLDecoderChange.decode(value, "UTF-8"));
				// 스크립트 체크(정규식)
				if(UrlParameterInfoChk(parameter)){
					// 파라미터 예외형식이면서 기타공격패턴이 아닌경우 제외
					if(ExceptionValueChk(value)){
				    	//System.err.println("[post]name="+parameter);
				    	//System.err.println("[post]value="+value);
						// 스크립트 찾기 정규식을 사용하여 체크 : 파라미터명:파라미터값
						if(!ScriptValueChk(parameter,value,"")){
							// 파라미터가 스크립트에 해당할 경우 차단
							if(logPrint){
					    		String errMsg = "[code:02] limit(post) => "+parameter+" : "+value;
					    		System.err.println(errMsg);
					    		autoBackupAndWriteFileTextFilter("/filter", "filterLog", "["+AddonUtil.getDateTime1()+" ("+getPublicIpByUser(request)+")] "+request.getRequestURL().toString()+" - "+errMsg);
					    	}
							return false;
						}                
					}
				} else {
					// 스크립트 체크(비정규식)
					if (UrlParameterInfoException(parameter)){
						String criticalTag = (String)CommonGlobals.getProperty("PARAMETER_CRITICAL_INFO").toLowerCase(); 
						
						Vector vecCriticalTag = AddonUtil.GetEleFromString(criticalTag, ";");
						for(int j=0; j < vecCriticalTag.size(); j++){
							String vecCriticalTagStr = getExceptionInfoConverter(AddonUtil.nvlEmpty(""+vecCriticalTag.get(j)));
							// 파라미터 예외형식이면서 기타공격패턴이 아닌경우 제외
							if(ExceptionValueChk(value)){
								if(!vecCriticalTagStr.equals("")){
									String originalValue = value;
									value = getParameterCriticalInfoConverter(value);
							    	//System.err.println("[post]name="+parameter);
							    	//System.err.println("[post]value="+value);
									// value에 vecCriticalTagStr가 존재하는지 체크
									if(AddonUtil.find(value, vecCriticalTagStr)){
										if(logPrint){
								    		String errMsg = "[code:03] limit(post) => "+parameter+" : "+originalValue;
								    		System.err.println(errMsg);
								    		autoBackupAndWriteFileTextFilter("/filter", "filterLog", "["+AddonUtil.getDateTime1()+" ("+getPublicIpByUser(request)+")] "+request.getRequestURL().toString()+" - "+errMsg);
								    	}
										return false;
									}
								}
							}
						}
					}
				}
			}
			return true;
		}
		
		
	  /***************************
	  * 구분값 - false일 경우 스크립트존재
	  * 정상 : true
	  * 비정상 : false
	  ***************************/
	  public static boolean UrlChk (HttpServletRequest request, boolean logPrint)
	              throws Exception {
		  	 String parameterInfo = AddonUtil.nvlEmpty((String)request.getQueryString());
		  	 //System.out.println("parameterInfo==>"+parameterInfo);
	      	 // 파라미터정보가 있는 경우
	      	 if(!parameterInfo.equals("")){
	      		  // 파라미터를 &로 구분
	              Vector vecB = AddonUtil.GetEleFromString(parameterInfo,"&");
	              for(int i = 0; i<vecB.size() ; i++){
	  	             String c = ""+vecB.get(i);
	  	             Vector vecD = AddonUtil.GetEleFromString(c,"=");
	  	             // 파라미터정보가 존재하지 않을 경우 브레이크
	  	             if(vecD.size()<1){
	  	            	 break;
  	            	 }
					 // 스크립트 찾기 정규식을 사용하여 체크 : 파라미터명(필수)
                     if(UrlParameterInfoChk(""+vecD.get(0)) && !ScriptValueChk("",""+vecD.get(0),"1")){
                    	 // 파라미터가 스크립트에 해당할 경우 차단
                    	 if(logPrint){
    						String errMsg = "[code:04] limit(get) => "+vecD.get(0);
    			    		System.err.println(errMsg);
    			    		autoBackupAndWriteFileTextFilter("/filter", "filterLog", "["+AddonUtil.getDateTime1()+" ("+getPublicIpByUser(request)+")] "+request.getRequestURL().toString()+" - "+errMsg);
                    	 }
                    	 return false;
                     }   
                     
	  	             if(vecD.size()>1){
		  	             if(!AddonUtil.nvlEmpty(""+vecD.get(0)).equals("")){
		  	            	 // 스크립트 체크(정규식)
		  	                 if(UrlParameterInfoChk(""+vecD.get(0))){
		  	                     if(vecD.size()==2){
		  	                    	 // 파라미터 인코딩 보정
		  	                    	 String paramValue = AddonUtil.nvlEmpty(URLDecoderChange.decode(""+vecD.get(1), "UTF-8"));
		  							 // 파라미터 예외형식이면서 기타공격패턴이 아닌경우 제외
		  							 if(ExceptionValueChk(paramValue)){
			  	   						 //System.err.println("[get]name="+vecD.get(0));
			  	   						 //System.err.println("[get]value="+paramValue);
		  								 // 스크립트 찾기 정규식을 사용하여 체크 : 파라미터명:파라미터값
			  	                         if(!ScriptValueChk(""+vecD.get(0),paramValue,"1")){
			  	                        	 // 파라미터가 스크립트에 해당할 경우 차단
			  	                        	 if(logPrint){
			  	          						String errMsg = "[code:05] limit(get) => "+vecD.get(0)+" : "+paramValue;
					  	      		    		System.err.println(errMsg);
					  	      		    		autoBackupAndWriteFileTextFilter("/filter", "filterLog", "["+AddonUtil.getDateTime1()+" ("+getPublicIpByUser(request)+")] "+request.getRequestURL().toString()+" - "+errMsg);
			  	                        	 }
			  	                             return false;
			  	                         }                
			  	   					 }
		  	                     }
		  	                  } else {
		  	                	  if(vecD.size()==2){
			  	            		// 파라미터 인코딩 보정
		  	            			String compareStr = AddonUtil.nvlEmpty(URLDecoderChange.decode(""+vecD.get(1), "UTF-8"));
		  	            			// 스크립트 체크(비정규식)
			  	                	if (UrlParameterInfoException(""+vecD.get(0))){
			  	                		String criticalTag = (String)CommonGlobals.getProperty("PARAMETER_CRITICAL_INFO").toLowerCase(); 
			  	                		Vector vecCriticalTag = AddonUtil.GetEleFromString(criticalTag, ";");
			  	                		for(int j=0; j < vecCriticalTag.size(); j++){
			  	                			String vecCriticalTagStr = getExceptionInfoConverter(AddonUtil.nvlEmpty(""+vecCriticalTag.get(j)));
				  	            			// 파라미터 예외형식이면서 기타공격패턴이 아닌경우 제외
				  							if(ExceptionValueChk(compareStr)){
					  	            			if(!compareStr.equals("") && !vecCriticalTagStr.equals("")){
					  	            				String originalCompareStr = compareStr;
					  	            				compareStr = getParameterCriticalInfoConverter(compareStr);
					  	          					//System.err.println("[get]name="+vecD.get(0));
					  	          					//System.err.println("[get]value="+compareStr);
					  	            				// compareStr에 vecCriticalTagStr가 존재하는지 체크
					  	          					if(AddonUtil.find(compareStr, vecCriticalTagStr)){
						  	          					 if(logPrint){
						  	          						String errMsg = "[code:06] limit(get) => "+vecD.get(0)+" : "+originalCompareStr;
								  	      		    		System.err.println(errMsg);
								  	      		    		autoBackupAndWriteFileTextFilter("/filter", "filterLog", "["+AddonUtil.getDateTime1()+" ("+getPublicIpByUser(request)+")] "+request.getRequestURL().toString()+" - "+errMsg);
						  	                        	 }
					  	          						return false;
					  	          					}
					  	          				}
					  	   					}
				  	                	}
			  	          			}
		  	                	}
			  	             }
		  	             }else{
     						//System.err.println("[파라미터정보 이상으로 차단]limit(get) => "+vecD.get(0));
        					if(logPrint){
        						String errMsg = "[code:07] [파라미터정보 이상으로 차단]limit(get) => "+vecD.get(0);
        			    		System.err.println(errMsg);
        			    		autoBackupAndWriteFileTextFilter("/filter", "filterLog", "["+AddonUtil.getDateTime1()+" ("+getPublicIpByUser(request)+")] "+request.getRequestURL().toString()+" - "+errMsg);
        					}
		  	            	// 파라미터정보 이상으로 차단
		  	                return false;
	                	 }
	  	             }
	  	          }
	      	  }
	         return true;
	  }

	  /***************************
	  * 정규식 스크립트 처리에서 배제해야될 파라미터 패턴정보체크 - [*]
	  * 구분값 - true, false 
	  * 체크대상 : true
	  * 체크예외대상 : false
	  ***************************/
	  public static boolean PatternExceptionCheck (String input_parameter) throws Exception {
		  	// 파라미터 체크정보
		  	String parameterInfo = (String)CommonGlobals.getProperty("PARAMETER_INFO");
		  	// 파라미터 예외항목추가 설정
		    Vector vcParmeterInfo =  AddonUtil.GetEleFromString(parameterInfo, ";");
		    for(int i=0;i<vcParmeterInfo.size();i++){
		    	String thisParam = getExceptionInfoConverter(AddonUtil.nvlEmpty(""+vcParmeterInfo.get(i)));
		    	if(AddonUtil.basicFind(thisParam,"[*s]")){
		    		thisParam = thisParam.replace("[*s]","");
		    		if(input_parameter.startsWith(thisParam)){
		    			return false;
		    		}
		    	}else if(AddonUtil.basicFind(thisParam,"[*e]")){
		    		thisParam = thisParam.replace("[*e]","");
		    		if(input_parameter.endsWith(thisParam)){
		    			return false;
		    		}
		    	}else if(AddonUtil.basicFind(thisParam,"[*m]")){
		    		thisParam = thisParam.replace("[*m]","");
		    		if(input_parameter.matches(thisParam)){
		    			return false;
		    		}
		    	}
		    }
			return true;
	  } 
	  
	  
	  /***************************
	  * 정규식 스크립트 처리에서 배제해야될 파라미터 정보체크 
	  * 구분값 - true, false 
	  * 체크대상 : true
	  * 체크예외대상 : false
	  ***************************/
	  public static boolean UrlParameterInfoChk (String parameter) throws Exception {
	  	parameter = AddonUtil.nvlEmpty(parameter);
	  	// 파라미터 체크 활성유무체크
	  	String parameterAT = getExceptionInfoConverter((String)CommonGlobals.getProperty("PARAMETER_AT"));
	  	// 파라미터 체크정보
	  	String parameterInfo = getExceptionInfoConverter((String)CommonGlobals.getProperty("PARAMETER_INFO"));
	  	
	  	// 파라미터 체크가 활성화된 경우
		if(AddonUtil.basicFind(parameterAT, "Y")){
			// 정규식 스크립트 처리에서 배제해야될 파라미터 패턴정보체크 - [*] 최우선제외 - 체크예외대상
			if(!PatternExceptionCheck(parameter)){
				return false;
			}else if(AddonUtil.basicFind(";"+parameterInfo+";", ";"+parameter+";")){
				// 파라미터가 일치하는경우 - 체크예외대상
				return false;
			}else{
				if(parameter.startsWith("answerCn")) {
					// 댓글 수정시, 파라미터가 answerCn + 시퀀스로 구성되어 항상 return true 되어 분기처리
					return false;
				} else {
					// 파라미터가 불일치하는 경우 - 체크대상
					return true;
				}				
			}
		}
		// 파라미터 체크가 비활성화된 경우 - 체크예외대상
		return false;
	  }
	  

	  /***************************
	  * 예외적으로 스크립트 처리를 해야되는 파라미터 정보체크
	  * 구분값 - true, false 
	  * 체크대상 : true
	  * 체크예외대상 : false
	  ***************************/
	  public static boolean UrlParameterInfoException (String parameter) throws Exception {
	  	parameter = AddonUtil.nvlEmpty(parameter);
	  	// 파라미터 체크 활성유무체크
	  	String parameterAT = getExceptionInfoConverter((String)CommonGlobals.getProperty("PARAMETER_AT"));
	  	// 파라미터 체크정보
	  	String parameterInfo = getExceptionInfoConverter((String)CommonGlobals.getProperty("PARAMETER_INFO_CHECK_EXCEPTION"));
		// 파라미터 체크가 활성화된 경우
		if(AddonUtil.basicFind(parameterAT, "Y")){
			// 정규식 스크립트 처리에서 배제해야될 파라미터 패턴정보체크 - [*] 최우선제외 - 체크대상
			if(!PatternExceptionCheck(parameter)){
				return true;
			}else if(AddonUtil.find(";"+parameterInfo+";", ";"+parameter+";")){
				// 파라미터가 일치하는경우 - 체크대상
				return true;
			}else{
				// 파라미터가 불일치하는 경우 - 체크예외대상
				return false;
			}
		}
		// 파라미터 체크가 비활성화된 경우 - 체크예외대상
		return false;
	  }

	  
    /***************************
    * 파라미터 스크립트 체크
	  * 구분값 - false일 경우 스크립트 존재
	  * 없음 : true
	  * 있음 : false
	  * 타입(type) : 단계별구분
    * @throws Exception 
	  ***************************/
    public static boolean ScriptValueChk (String parameter, String value, String type) throws Exception{
	  // 파라미터값 예외처리
	  String paraemterValue = getExceptionInfoConverter((String)CommonGlobals.getProperty("PARAMETER_VALUE"));
	  if(AddonUtil.basicFind(";"+paraemterValue,";"+value+";")){
		  return true;
	  }
  	  // 특정파라미터는 기본체크만 하도록 예외처리한다.
  	  String paraemterTypeExceptionInfo = getExceptionInfoConverter((String)CommonGlobals.getProperty("PARAMETER_INFO_BASIC"));
  	  boolean paraemterTypeExceptionCheck = false;
  	  if(AddonUtil.basicFind(";"+paraemterTypeExceptionInfo,";"+parameter+";")){
  		  paraemterTypeExceptionCheck = true;
  	  }
  	  boolean ScriptValueChk = true;
	  if(type.equals("1") && !paraemterTypeExceptionCheck){
    	  if(!(value).matches("[0-9|a-z|A-Z|ㄱ-ㅎ|ㅏ-ㅣ|가-힝|_|]*")){
    		  ScriptValueChk = false;
		  }
  	  }else{
		  // default check
		  String mod_str = ScriptValueChkReturnString(value.toLowerCase(),"");
		  String ori_str = value.toLowerCase();
		  String ori_second_check_str = mod_str.replaceAll(" " , "");
		  String mod_second_check_str = ScriptValueChkReturnString(ori_second_check_str,"1");
		  if(!mod_str.equals(ori_str) || !mod_second_check_str.equals(ori_second_check_str)){
			  // 디렉토리 취약점관련 예외처리 추가
			  if(!AddonUtil.basicFind(ori_str,"./") && !AddonUtil.basicFind(ori_str,".\\")){
				  ScriptValueChk = false;  
			  }else{
				  // 공백으로 취급될수 있는 모든 문자열을 제거한 후 비교하여 최초비교값이 "./" , "../" ".\" "..\" 일 경우 차단
				  String check_str = clearSpaceConverter(ori_str);
				  if(check_str.length()>=3 
						  && (check_str.substring(0,2).equals("./") || check_str.substring(0,3).equals("../")
							  || check_str.substring(0,2).equals(".\\") || check_str.substring(0,3).equals("..\\"))){
					  ScriptValueChk = false;
				  }else if(check_str.length()>=2 && 
						  (check_str.substring(0,2).equals("./") || check_str.substring(0,2).equals(".\\"))){
					  ScriptValueChk = false;
				  }
			  }
		  }else if(EtcAttckValueChk(ori_str)){
			  ScriptValueChk = false;
		  }
  	  }
  	  return ScriptValueChk;
    }
    
    /***************************
     * 공백 제거 (의심문자열을 포함하여 제거)
     * @throws Exception 
	  ***************************/
     public static String clearSpaceConverter(String value) throws Exception{
    	 String transValue = AddonUtil.nvlEmpty(value);
    	 transValue = transValue.trim();
    	 transValue = transValue.replaceAll(" ", "");
		 transValue = transValue.replaceAll("%20", "");
		 transValue = transValue.replaceAll("%00", "");
		 transValue = transValue.replaceAll("%", "");
		 transValue = transValue.replaceAll("&nbsp;", "");
		 transValue = transValue.replaceAll("\\+", "");
    	 return transValue;
     }

    /***************************
     * 파라미터 스크립트 체크
	  * 구분값 - false일 경우 예외형식 존재
	  * 없음 : true
	  * 있음 : false
	  * 타입(type) : 단계별구분
     * @throws Exception 
	  ***************************/
     public static String ScriptValueChkReturnString (String value,String type) throws Exception{
  	  String mod_str = value;
  	  if(type.equals("1")){
   		  mod_str = mod_str.replaceAll("/\\*\\*/or/\\*\\*/" , "");
   		  mod_str = mod_str.replaceAll("/\\*\\*/and/\\*\\*/" , "");
   		  
   		  // add(1) - sql
   		  mod_str = mod_str.replaceAll("&apos;||", "");
   		  mod_str = mod_str.replaceAll("||&apos;", "");
   		  
   		  // add(2) - tag
		  mod_str = mod_str.replaceAll("&apos;/&gt;", "");
		  mod_str = mod_str.replaceAll("&apos;&gt;", "");
		  mod_str = mod_str.replaceAll("&quot;/&gt;", "");
		  mod_str = mod_str.replaceAll("&quot;&gt;", "");
		  mod_str = mod_str.replaceAll("\\&quot;", "");
		  mod_str = mod_str.replaceAll("\\&apos;", "");
		  
		  /* 필터가없는 경우 */
   		  // add(1) - sql
   		  mod_str = mod_str.replaceAll("'||", "");
   		  mod_str = mod_str.replaceAll("||'", "");
   		  
   		  // add(2) - tag
		  mod_str = mod_str.replaceAll("'/>", "");
		  mod_str = mod_str.replaceAll("'>", "");
		  mod_str = mod_str.replaceAll("\\'", "");
		  mod_str = mod_str.replaceAll("\"/>", "");
		  mod_str = mod_str.replaceAll("\">", "");
		  mod_str = mod_str.replaceAll("\\\"", "");

  	  }else{
		  mod_str = mod_str.replaceAll("%00", null);
		  mod_str = mod_str.replaceAll("%", "&#37;");
		
		  mod_str = mod_str.replaceAll("%2e", "&#46;");
		  mod_str = mod_str.replaceAll("%2f", "&#47;");
		  mod_str = mod_str.replaceAll("iframe", "&nbsp;");
		  mod_str = mod_str.replaceAll("input", "&nbsp;");
		  mod_str = mod_str.replaceAll("script", "&nbsp;");
		  mod_str = mod_str.replaceAll("alert", "&nbsp;");
		  
		  mod_str = mod_str.replaceAll("/>", "");
		  mod_str = mod_str.replaceAll("=/", "");
		  mod_str = mod_str.replaceAll("img src", "");
		  mod_str = mod_str.replaceAll("onerror", "");
		  mod_str = mod_str.replaceAll("document.cookie", "");
		  mod_str = mod_str.replaceAll("<script>(.*?)</script>", "");
		  mod_str = mod_str.replaceAll("src[\r\n]*=[\r\n]*\\\'(.*?)\\\'", "");
		  mod_str = mod_str.replaceAll("src[\r\n]*=[\r\n]*\\\"(.*?)\\\"", "");
		  mod_str = mod_str.replaceAll("</script>", "");
		  mod_str = mod_str.replaceAll("<script(.*?)>", "");
		  mod_str = mod_str.replaceAll("eval\\((.*?)\\)", "");
		  mod_str = mod_str.replaceAll("expression\\((.*?)\\)", "");
		  mod_str = mod_str.replaceAll("javascript:",  "");
		  mod_str = mod_str.replaceAll("vbscript:", "");
		  mod_str = mod_str.replaceAll("onload(.*?)=" , "");

		  // \\. => .
		  mod_str = mod_str.replaceAll("\\.\\./", ""); // ../
		  mod_str = mod_str.replaceAll("\\.\\.\\\\", ""); // ..\
		  mod_str = mod_str.replaceAll("\\./", ""); // ./
		  mod_str = mod_str.replaceAll("\\.\\\\", ""); // .\
		  mod_str = mod_str.replaceAll("%2f", "");
		  
		  // add(1)
		  mod_str = mod_str.replaceAll(" and " , "");
		  mod_str = mod_str.replaceAll(" or " , "");
		  
		  // add(2)
		  mod_str = mod_str.replaceAll("trim()" , "");
			  
  	  }
		  
   	  return mod_str;
     }
     
     
    /***************************
    * 파라미터 예외형식 체크
	  * 구분값 - false일 경우 예외형식 존재(기타공격형식은 제외)
	  * 없음 : true
	  * 있음 : false
    * @throws Exception 
	  ***************************/
    public static boolean ExceptionValueChk (String value) throws Exception{
      // 조회대상 널값보정
      value = AddonUtil.nvlEmpty(value);
  	  // true 검사대상
  	  boolean ExceptionValueChk = true;
  	  // 숫자유무체크
  	  boolean ExceptionNumberChk = true;    
  	  String originalValue = value;
  	  // 제외문자제거 및 치환(날짜,시간형식)
  	  value = value.replaceAll("/","");
  	  value = value.replaceAll("\\.",""); // .
  	  value = value.replaceAll("-","");
  	  value = value.replaceAll(":","");
  	  
  	  // 대전본청 예외문자열처리
  	  //value = value.replaceAll(" 1q2w3e4r-1q2q3q4q ","");
  	  
  	  // 모든 공백제거
  	  value = value.replaceAll(" ","");
  	  
  	  // 숫자체크
	  ExceptionNumberChk = AddonUtil.checkInputOnlyNumber(value);
	  
	  // 숫자로만 구성된 경우
	  if(ExceptionNumberChk){
		  // 해당 형식에 일치하는 경우
		  if(DayValueChk(originalValue,"/") || DayValueChk(originalValue,".")
				  || DayValueChk(originalValue,"-") || TimeValueChk(originalValue,":")
				  || SerialNumber1ValueChk(originalValue,"-") || SerialNumber2ValueChk(originalValue,"-")
				  || SerialNumber3ValueChk(originalValue,"-") || minusValueChk(originalValue,"-")
				  || decimalPointValueChk(originalValue,".") 
				  ){
			  // 예외형식으로 체크
			  ExceptionValueChk = false;
		  }
		  // - 소수점인 경우
		  else if(originalValue.startsWith("-")){
			  if(decimalPointValueChk(originalValue.substring(1,originalValue.length()),".")){
				// 예외형식으로 체크
				ExceptionValueChk = false;
			  }
		  }
	  }
  	  return ExceptionValueChk;
    }
    
    
    /***************************
    * 파라미터 예외형식 체크
	  * 구분값 - true일 경우 예외형식 존재(날짜)
	  * 없음 : false
	  * 있음 : true
    * @throws Exception 
	  ***************************/
    public static boolean DayValueChk (String value,String type) throws Exception{
  	  boolean DayValueChk = false;
  	  // 모든 공백제거
  	  value = value.replaceAll(" ","");
  	  // 제외문자제거 및 치환
  	  Vector InValue = AddonUtil.GetEleFromString(value,type);

  	  boolean year = false;
  	  boolean month = false;
  	  boolean day = false;
        for(int i=0;i<InValue.size();i++)
        {
      	  String inVlueInfo = "" + InValue.get(i);
      	  if(i == 0 && (inVlueInfo.length() == 2 || inVlueInfo.length() == 4)){
      		  year = true;
      	  }
      	  if(i == 1 && (inVlueInfo.length() == 2)){
      		  month = true;
      	  }
      	  if(i == 2 && (inVlueInfo.length() == 2)){
      		  day = true;
      	  }
        }
  	  if((year && month && InValue.size() == 2) || (year && month && day && InValue.size() == 3)){
      	  DayValueChk = true;
        }
  	  return DayValueChk;
    }
    
    
    /***************************
    * 파라미터 예외형식 체크
	  * 구분값 - true일 경우 예외형식 존재(시간)
	  * 없음 : false
	  * 있음 : true
    * @throws Exception 
	  ***************************/
    public static boolean TimeValueChk (String value,String type) throws Exception{
  	  boolean TimeValueChk = false;
  	  // 모든 공백제거
  	  value = value.replaceAll(" ","");
  	  // 제외문자제거 및 치환
  	  Vector InValue = AddonUtil.GetEleFromString(value,type);

  	  boolean hour = false;
  	  boolean minute = false;
  	  boolean second = false;
        for(int i=0;i<InValue.size();i++)
        {
      	  String inVlueInfo = "" + InValue.get(i);
      	  if(i == 0 && (inVlueInfo.length() == 2)){
      		  hour = true;
      	  }
      	  if(i == 1 && (inVlueInfo.length() == 2)){
      		  minute = true;
      	  }
      	  if(i == 2 && (inVlueInfo.length() == 2)){
      		  second = true;
      	  }
        }
        if((hour && minute && InValue.size() == 2) || (hour && minute && second && InValue.size() == 3)){
      	  TimeValueChk = true;
        }
  	  return TimeValueChk;
    }

    
    /***************************
    * 파라미터 예외형식 체크
	  * 구분값 - true일 경우 예외형식 존재(휴대폰)
	  * 없음 : false
	  * 있음 : true
    * @throws Exception 
	  ***************************/
    public static boolean SerialNumber1ValueChk (String value,String type) throws Exception{
  	  boolean SerialNumber1ValueChk = false;
  	  // 모든 공백제거
  	  value = value.replaceAll(" ","");
  	  // 제외문자제거 및 치환
  	  Vector InValue = AddonUtil.GetEleFromString(value,type);

  	  boolean number1 = false;
  	  boolean number2 = false;
  	  boolean number3 = false;
        for(int i=0;i<InValue.size();i++)
        {
      	  String inVlueInfo = "" + InValue.get(i);
      	  if(i == 0 && (inVlueInfo.length() == 4 ||inVlueInfo.length() == 3 || inVlueInfo.length() == 2)){
      		  number1 = true;
      	  }
      	  if(i == 1 && (inVlueInfo.length() == 4 || inVlueInfo.length() == 3)){
      		  number2 = true;
      	  }
      	  if(i == 2 && (inVlueInfo.length() == 4)){
      		  number3 = true;
      	  }
        }
        if((number1 && number2 && InValue.size() == 2) || (number1 && number2 && number3 && InValue.size() == 3)){
      	  SerialNumber1ValueChk = true;
        }
  	  return SerialNumber1ValueChk;
    }
    
    
    /***************************
    * 파라미터 예외형식 체크
	  * 구분값 - true일 경우 예외형식 존재(주민번호)
	  * 없음 : false
	  * 있음 : true
    * @throws Exception 
	  ***************************/
    public static boolean SerialNumber2ValueChk (String value,String type) throws Exception{
  	  boolean SerialNumber2ValueChk = false;
  	  // 모든 공백제거
  	  value = value.replaceAll(" ","");
  	  // 제외문자제거 및 치환
  	  Vector InValue = AddonUtil.GetEleFromString(value,type);

  	  boolean number1 = false;
  	  boolean number2 = false;
  	  boolean number3 = false;
        for(int i=0;i<InValue.size();i++)
        {
      	  String inVlueInfo = "" + InValue.get(i);
      	  if(i == 0 && (inVlueInfo.length() == 6)){
      		  number1 = true;
      	  }
      	  if(i == 1 && (inVlueInfo.length() == 7)){
      		  number2 = true;
      	  }
        }
        if(number1 && number2 && InValue.size() == 2){
      	  SerialNumber2ValueChk = true;
        }
  	  return SerialNumber2ValueChk;
    }
    
    /***************************
    * 파라미터 예외형식 체크
	  * 구분값 - true일 경우 예외형식 존재(사업자번호)
	  * 없음 : false
	  * 있음 : true
    * @throws Exception 
	  ***************************/
    public static boolean SerialNumber3ValueChk (String value,String type) throws Exception{
  	  boolean SerialNumber3ValueChk = false;
  	  // 모든 공백제거
  	  value = value.replaceAll(" ","");
  	  // 제외문자제거 및 치환
  	  Vector InValue = AddonUtil.GetEleFromString(value,type);

  	  boolean number1 = false;
  	  boolean number2 = false;
  	  boolean number3 = false;
	    for(int i=0;i<InValue.size();i++)
	    {
	  	  String inVlueInfo = "" + InValue.get(i);
	  	  if(i == 0 && (inVlueInfo.length() == 3)){
	  		  number1 = true;
	  	  }
	  	  if(i == 1 && (inVlueInfo.length() == 2)){
	  		  number2 = true;
	  	  }
	  	  if(i == 2 && (inVlueInfo.length() == 5)){
	  		  number3 = true;
	  	  }
	    }
	    if(number1 && number2 && number3 && InValue.size() == 3){
	    	SerialNumber3ValueChk = true;
	    }
  	  return SerialNumber3ValueChk;
    }
    
    /***************************
     * 파라미터 예외형식 체크
	  * 구분값 - true일 경우 예외형식 존재(-숫자)
	  * 없음 : false
	  * 있음 : true
     * @throws Exception 
 	  ***************************/
     public static boolean minusValueChk  (String value,String type) throws Exception{
   	  boolean minusValueChk = false;
   	  // 모든 공백제거
  	  value = value.replaceAll(" ","");
   	  // 제외문자제거 및 치환
   	  Vector InValue = AddonUtil.GetEleFromString(value,type);

   	  boolean number1 = false;
   	  boolean number2 = false;
         for(int i=0;i<InValue.size();i++)
         {
       	  String inVlueInfo = "" + InValue.get(i);
       	  if(i == 0 && (inVlueInfo.length() == 0)){
       		  number1 = true;
       	  }
       	  if(i == 1 && (inVlueInfo.length() > 0)){
      		  // 숫자체크
      	  	  if(AddonUtil.checkInputOnlyNumber(inVlueInfo)){
      	  		number2 = true;
      	  	  }
       	  }
         }
         if(number1 && number2 && InValue.size() == 2){
      	   minusValueChk = true;
         }
   	  return minusValueChk;
     }
     
     /***************************
      * 파라미터 예외형식 체크
 	  * 구분값 - true일 경우 예외형식 존재(숫자.숫자)
 	  * 없음 : false
 	  * 있음 : true
      * @throws Exception 
  	  ***************************/
     public static boolean decimalPointValueChk (String value,String type) throws Exception{
    	 
  	  boolean minusValueChk = false;
  	  // 모든 공백제거
 	  value = value.replaceAll(" ","");
  	  // 제외문자제거 및 치환
  	  Vector InValue = AddonUtil.GetEleFromString(value,type);

  	  boolean number1 = false;
  	  boolean number2 = false;
  	  
        for(int i=0;i<InValue.size();i++)
        {
      	  String inVlueInfo = "" + InValue.get(i);
      	  if(i == 0){
      		  // 숫자체크
      	  	  if(AddonUtil.checkInputOnlyNumber(inVlueInfo)){
      	  		  number1 = true;
      	  	  }
      	  }
      	  if(i == 1){
      		  // 숫자체크
      	  	  if(AddonUtil.checkInputOnlyNumber(inVlueInfo)){
      	  		number2 = true;
      	  	  }
      	  }
        }
        if(number1 && number2 && InValue.size() == 2){
     	   minusValueChk = true;
        }
  	  return minusValueChk;
    }
 
    /***************************
    * 파라미터 기타공격 체크
	  * 구분값 - true일 경우 기타공격형식 존재
	  * 없음 : false
	  * 있음 : true
    * @throws Exception 
	  ***************************/
    public static boolean EtcAttckValueChk (String value) throws Exception{
	  	  boolean EtcAttckValueChk = false;
	  	  boolean EtcAttckNumberChk = true;
	  	  
	  	  // 모든 공백제거
	  	  value = value.replaceAll(" ","");
	  	  
	  	  // 공백만 제외하여 기존값과 비교하기 위해 문자열 저장
	  	  String originalValue = value;
	  	  
	  	  // 제외문자제거 및 치환
	  	  value = value.replaceAll("\\+","");
	  	  value = value.replaceAll("-","");
	  	  value = value.replaceAll("/","");
	  	  value = value.replaceAll("\\*","");
	  	  
	  	  // 숫자체크
	  	  EtcAttckNumberChk = AddonUtil.checkInputOnlyNumber(value);
	  
		  // 치환(전!=후), 치환후 : 숫자
		  if(!originalValue.equals(value) && EtcAttckNumberChk){
			  EtcAttckValueChk = true;
		  }
		  return EtcAttckValueChk;
    }
    
    /***************************
    * request에서 추출한 정보중 지정된 파라미터 이외의 파라미터가 존재할 경우 (logPrint가 true일 경우 로그출력)
	* 구분값 - false일 경우 지정된 파라미터 이외의 파라미터가 존재
	* 정상 : true
	* 비정상 : false
    * @throws Exception 
	  ***************************/
    public static boolean RequestParamChk (HttpServletRequest request,String targetParam,boolean logPrint) throws Exception{
  	  boolean RequestParamChk = true;
  	  Enumeration enums = request.getParameterNames();
	  String name = "";
	  Vector vcTargetParam = AddonUtil.GetEleFromString(targetParam, ",");
	  while(enums.hasMoreElements()) {
	    name = (String)enums.nextElement();
	    if(vcTargetParam.size() > 0){
	    	RequestParamChk = false;
		    for(int i=0; i<vcTargetParam.size(); i++){
		    	String targetParamInfo = ""+vcTargetParam.get(i);
		    	//System.out.println("name->"+name+"|targetParamInfo->"+targetParamInfo);
		    	if(AddonUtil.basicFind(targetParamInfo,"[*s]")){
		    		targetParamInfo = targetParamInfo.replace("[*s]","");
		    		if(name.startsWith(targetParamInfo)){
		    			RequestParamChk = true;
		    		}
		    	}else if(AddonUtil.basicFind(targetParamInfo,"[*e]")){
		    		targetParamInfo = targetParamInfo.replace("[*e]","");
		    		if(name.endsWith(targetParamInfo)){
		    			RequestParamChk = true;
		    		}
		    	}else if(AddonUtil.basicFind(targetParamInfo,"[*m]")){
		    		targetParamInfo = targetParamInfo.replace("[*m]","");
		    		if(name.matches(targetParamInfo)){
		    			RequestParamChk = true;
		    		}
		    	}
			    if(targetParamInfo.equals(name)){
			    	RequestParamChk = true;
			    }
		    }
		    // 지정되지않은 파라미터일 경우 차단
			if(!RequestParamChk && logPrint){
	    		String errMsg = "[code:08] limit(requestParameter-targetParam) => "+name;
	    		System.err.println(errMsg);
	    		autoBackupAndWriteFileTextFilter("/filter", "filterLog", "["+AddonUtil.getDateTime1()+" ("+getPublicIpByUser(request)+")] "+request.getRequestURL().toString()+" - "+errMsg);
	    	}
	    }else{
			// 파라미터가 존재할 경우 차단
			if(logPrint){
	    		String errMsg = "[code:09] limit(requestParameter-noneTargetParam) => "+name;
	    		System.err.println(errMsg);
	    		autoBackupAndWriteFileTextFilter("/filter", "filterLog", "["+AddonUtil.getDateTime1()+" ("+getPublicIpByUser(request)+")] "+request.getRequestURL().toString()+" - "+errMsg);
	    		RequestParamChk = false;
	    		break;
	    	}
	    }
	    if(!RequestParamChk){
	    	break;
	    }
	  }
  	  return RequestParamChk;
    }
    
    /**
     * File Auto Backup&Write Filter
     * @param String filePath
     * @param String fileNm
     * @param String msg
     * @param String fileMaxSize 100MB
     * @return
     */
    public static void autoBackupAndWriteFileTextFilter(String filePath, String fileNm, String msg) throws InterruptedException{
    	autoBackupAndWriteFileText(filePath, fileNm, msg, 100);
    }
    
    /**
     * File Auto Backup&Write
     * @param String filePath
     * @param String fileNm
     * @param String msg
     * @param String fileMaxSize (단위:1MB)
     * @return
     */
    public static void autoBackupAndWriteFileText(String filePath, String fileNm, String msg, long fileMaxSize) throws InterruptedException{
    	writeFileText(filePath, fileNm, msg);
    	fileMaxSize = fileMaxSize*1024000;
    	if(fileMaxSize == 0){
    		// 100MB : 기본값설정
    		fileMaxSize = 102400000;
    	}else{
    		// 2000MB 초과시 2000MB로 보정
    		if(fileMaxSize > 2048000000){
    			fileMaxSize = 2048000000;
    		}
    	}
    	try {
	    	File nFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.WebRoot")+"/WEB-INF/nforuLog"+filePath+"/"+fileNm));
	        // 파일사이즈초과시 신규파일로 생성
	        if(nFile.length() > fileMaxSize){
		    	backupFileText(filePath, fileNm, fileMaxSize);
		    	deleteFileText(filePath, fileNm);
	        }
    	} catch (IOException e ) {
            CommonLog.debug(e, e.getClass(), "autoBackupAndWriteFileText()-IOException");
        }
    }
    
    /**
     * File Delete
     * @param String filePath
     * @param String fileNm
     * @return
     */
    public static void deleteFileText(String filePath, String fileNm){
    	try {
    		// 1. 기준 디렉토리
    		File baseDir = new File(
    				WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.WebRoot") + "/WEB-INF/nforuLog")
    		);

    		// 2. 대상 파일
    		File targetFile = new File(
    				WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.WebRoot")
    		        + "/WEB-INF/nforuLog" + filePath + "/" + fileNm)
    		);

    		// 3. 경로 검증
    		if (!targetFile.getPath().startsWith(baseDir.getPath())) {
    		    throw new SecurityException("Invalid file path");
    		}

    		// 4. 파일 존재 여부 확인 후 삭제
    		if (targetFile.exists() && targetFile.isFile()) {
    		    targetFile.delete();
    		}
    	} catch (IOException e ) {
            CommonLog.debug(e, e.getClass(), "deleteFileText()");
        }
    }
    
    /**
     * File Backup
     * @param String filePath
     * @param String msg
     * @param String fileMaxSize
     * @return
     * @throws InterruptedException 
     */
    public static void backupFileText(String filePath, String fileNm, long fileMaxSize) {
        FileReader fr = null;
        FileWriter fw = null;
        try {
			File copyFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.WebRoot")+"/WEB-INF/nforuLog"+filePath+"/"+fileNm+"_"+AddonUtil.getDateTime()));
			while(copyFile.exists()){
				Thread.sleep(1000);
				copyFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.WebRoot")+"/WEB-INF/nforuLog"+filePath+"/"+fileNm+"_"+AddonUtil.getDateTime()));
			}
			fw = new FileWriter(copyFile.toString());
			int c;
			fr = new FileReader(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.WebRoot")+"/WEB-INF/nforuLog"+filePath+"/"+fileNm));
			while((c = fr.read()) != -1){
				fw.write(c);
			}
    	} catch (IOException e ) {
            CommonLog.debug(e, e.getClass(), "backupFileText()-IOException");
        } catch (InterruptedException e) {
        	Thread.currentThread().interrupt(); // 인터럽트 상태 복구
			CommonLog.debug(e, e.getClass(), "backupFileText()-InterruptedException");
		} finally {
            try {
    	    	if (fr != null){
    	    		fr.close();
			    }
			    if (fw != null){
			    	fw.close();
			    }
            } catch (IOException e ) {
                CommonLog.debug(e, e.getClass(), "backupFileText() finally");
            }
        }
        
    }
    
    /**
     * File Write
     * @param String filePath
     * @param String msg
     * @return
     */
    public static void writeFileText(String filePath, String fileNm, String msg){

    	FileOutputStream output = null;
        OutputStreamWriter swriter = null;
        BufferedWriter writer = null;

        StringBuilder builder = new StringBuilder();
        File nFile;
        try {
            File mkFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.WebRoot")+"/WEB-INF/nforuLog"+filePath));
            mkFile.mkdirs();
            nFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.WebRoot")+"/WEB-INF/nforuLog"+filePath+"/"+fileNm));
            if(nFile.exists()){
            	output = new FileOutputStream(nFile,true);
            } else {
                output = new FileOutputStream(nFile,false);
            }
            swriter=new OutputStreamWriter(output,"UTF-8");
            writer = new BufferedWriter(swriter);

            builder.append(msg);

            writer.write(builder.toString());
            writer.newLine();
            
        } catch (IOException e ) {
            CommonLog.debug(e, e.getClass(), "writeFileText()");
        } finally {
            try {
                if(writer != null){
                    writer.close();
                }
                if(swriter != null){
                    swriter.close();
                }
                if(output != null){
                    output.close();
                }
            } catch (IOException e ) {
                CommonLog.debug(e, e.getClass(), "writeFileText() finally");
            }
        }
    }
    
    // 사용자 Public Ip 조회
    public static String getPublicIpByUser(HttpServletRequest request){
        String cmnuseIp = request.getHeader("X-Forwarded-For");
        if (cmnuseIp == null || cmnuseIp.length() == 0 || "unknown".equalsIgnoreCase(cmnuseIp)) {
            cmnuseIp = request.getHeader("Proxy-Client-IP");
        }
        if (cmnuseIp == null || cmnuseIp.length() == 0 || "unknown".equalsIgnoreCase(cmnuseIp)) {
            cmnuseIp = request.getHeader("WL-Proxy-Client-IP");
        }
        if (cmnuseIp == null || cmnuseIp.length() == 0 || "unknown".equalsIgnoreCase(cmnuseIp)) {
            cmnuseIp = request.getHeader("HTTP_CLIENT_IP");
        }
        if (cmnuseIp == null || cmnuseIp.length() == 0 || "unknown".equalsIgnoreCase(cmnuseIp)) {
            cmnuseIp = request.getHeader("HTTP_X_FORWARDED_FOR");
        }
        if (cmnuseIp == null || cmnuseIp.length() == 0 || "unknown".equalsIgnoreCase(cmnuseIp)) {
            cmnuseIp = request.getRemoteAddr();
        }
        return cmnuseIp;
    }

    // 비정규식 체크를 위한 데이터보정
    public static String getParameterCriticalInfoConverter(String value){
    	value = value.replaceAll("  "," ");
		value = value.replaceAll("< ","<");
		value = value.replaceAll("&lt; ","&lt;");
		value = value.toLowerCase();
    	return value;
    }
    
    // 예외처리 데이터보정
    public static String getExceptionInfoConverter(String value){
    	value = value.replaceAll("\\[\\*a\\]",";");
    	return value;
    }
    
    /**
     * 복원
     * @param  recoveryFilePath(복원파일경로), recoveryFileNm(복원파일명)
     * @return 요청파일복원
     * @throws InterruptedException 
     */
    public static void fileRecovery(String recoveryFilePath, String recoveryFileNm) {
        FileReader fr = null;
        FileWriter fw = null;
        try {
			File copyFile = new File(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.WebRoot")+recoveryFilePath+recoveryFileNm));
			fw = new FileWriter(copyFile.toString());
			int c;
			fr = new FileReader(WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.WebRoot")+"/WEB-INF/recovery"+recoveryFilePath+recoveryFileNm));
			while((c = fr.read()) != -1){
				fw.write(c);
			}
    	} catch (IOException e ) {
            CommonLog.debug(e, e.getClass(), "domnFileRecovery()-IOException");
        } finally {
            try {
    	    	if (fr != null){
    	    		fr.close();
			    }
			    if (fw != null){
			    	fw.close();
			    }
            } catch (IOException e ) {
                CommonLog.debug(e, e.getClass(), "domnFileRecovery() finally");
            }
        }
    }
}

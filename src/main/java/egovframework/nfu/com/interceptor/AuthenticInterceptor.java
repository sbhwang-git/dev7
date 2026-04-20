package egovframework.nfu.com.interceptor;

import java.io.IOException;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Properties;
import java.util.Vector;

import javax.annotation.Resource;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.log4j.Logger;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.ModelAndViewDefiningException;
import org.springframework.web.servlet.mvc.WebContentInterceptor;

import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.GetAccesAddrsInfo;
import egovframework.nfu.utlsch.SystemSchSessionInfo;

/**
 * 시스템 관리자 인증여부 체크 인터셉터
 * @author 솔루션사업부 장정섭
 * @since 2017.09.03
 * @version 1.0
 * @see
 */
@Component
public class AuthenticInterceptor extends WebContentInterceptor {
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
	CommonService commonService;
	
	@Resource(name = "globalsProperties")
	private Properties globalsProperties;
	
	/**
	 * 세션에 로그인정보 중 관리자 권한이 있는지 여부로 인증 여부를 체크한다.
	 * 관리자 권한이 없는 경우 호출된 관리자 홈페이지를 닫는다.
	 */
	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws ServletException {
		
		Map memInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
		//관리 홈페이지 시스템 정보 호출
		Map SSmanageSysInfo = (Map) SystemSchSessionInfo.getSessionInfo(request, "SSmanageSysInfo");
		String sysId = "";
		String insttCode = "";
		if (memInfo != null && !memInfo.isEmpty() && memInfo.get("mberId")!=null) {
			sysId = (String) memInfo.get("sysId");
			if(SSmanageSysInfo !=null){
				sysId = (String)SSmanageSysInfo.get("sysId");
				insttCode = (String) SSmanageSysInfo.get("insttCode");
			}
			// 접근제어
			if (globalsProperties.getProperty("Globals.acsUse") != null) {
				String acsUse = globalsProperties.getProperty("Globals.acsUse");
				
				if (acsUse.equals("Y") && !(insttCode.contains("TEST")) && !(sysId.equals("gn-p"))) {
					Map<String, Object> accMap = new HashMap<String, Object>();
					int accResultCount = 0;
					List accResultList = null;
					
					HttpSession session = request.getSession();
					// 속도향상을 위해 세션에 저장한 아이피 체크정보를 획득
					String privateSaveIpInfo = AddonUtil.nvlEmpty(""+session.getAttribute("privateSaveIpInfo"));
					String privateSaveIp = "";
					String privateSaveIpSessionId = "";
					Map<String,String> paramMap = new HashMap<String,String>();
					String accesNo = "";
					
					if(!privateSaveIpInfo.equals("")){
						Vector vcPrivateSaveIpInfo = AddonUtil.GetEleFromString(privateSaveIpInfo, "#");
						for(int i=0; i<vcPrivateSaveIpInfo.size(); i++){
							String strPrivateSaveIpInfo = (String)vcPrivateSaveIpInfo.get(i);
							if(i==0){
								privateSaveIp = strPrivateSaveIpInfo;
							}else if(i==1){
								privateSaveIpSessionId = strPrivateSaveIpInfo;
							}
						}
					}
					String athriIp = CommonUtil.getPublicIpByUser(request);
					accMap.put("athriIp", athriIp);
					accMap.put("bandIpUseAt","N");
					try {
						
					    String ipChec1 = "";
					    String ipChec2 = "";
					    String ipChec3 = "";
					    String ipChec4 = "";
					    String usrIP= ""; // 단일아이피
					    String usrIPm1=""; // 대역아이피 1단계(MAX)
					    String usrIPm2=""; // 대역아이피 2단계(NORMAL)
					    String usrIPm3=""; // 대역아이피 3단계(MIN)
					    //String adminIPList = ";127.0.0;192.168;0:0:0:0:0:0:0:1;";
					    String adminIPList = ";127.0.0;0:0:0:0:0:0:0:1;";
					    boolean ipFalse = false;
						
					    Vector ipCheck = AddonUtil.GetEleFromString(athriIp, ".");
						    
					    for(int i =0; i < ipCheck.size();i++){
					    	if(i == 0){
					    		ipChec1 = ""+ipCheck.get(i);
					    	}else if(i == 1){
					    		ipChec2 = ""+ipCheck.get(i);
					    	}else if(i == 2){
					    		ipChec3 = ""+ipCheck.get(i);
					    	}else if(i == 3){
					    		ipChec4 = ""+ipCheck.get(i);
					    	}
					    }
					    if(ipCheck.size() == 1){
					    	usrIP = ipChec1;
					    }else if(ipCheck.size() == 4){
					    	usrIPm1 = ipChec1;
					    	usrIPm2 = ipChec1 + "." +ipChec2;
					    	usrIPm3 = ipChec1 + "." +ipChec2 + "." + ipChec3;
					    	usrIP = ipChec1 + "." +ipChec2 + "." + ipChec3 + "." + ipChec4;
					    }
				    	if(AddonUtil.basicFind(adminIPList,";"+usrIP+";") || AddonUtil.basicFind(adminIPList,";"+usrIPm1+";")
				    			 || AddonUtil.basicFind(adminIPList,";"+usrIPm2+";") || AddonUtil.basicFind(adminIPList,";"+usrIPm3+";")){
				    		ipFalse = true;
				    	}
				    	// 속도향상을 위해 세션에 저장한 아이피 체크정보로 통과유무 확인
				    	if(privateSaveIp.equals(usrIP) && privateSaveIpSessionId.equals(SystemSchSessionInfo.getSessionId(request))){
				    		return true;
				    	}
				    	
				    	// 통합운영자 이상 관리자 권한 체크
						String srchSysId = "";
						if ( CommonAuth.hasCombineAuth(memInfo) ) {
								srchSysId = "apple";
								
						} else {
							// 단일 홈페이지 관리자
//							srchSysId = (String) memInfo.get("sysId");
							srchSysId = sysId;
						}
						accMap.put("srchSysId", srchSysId);
				    	// 단일아이피 정보획득
				    	accResultCount = commonService.selectList("sch_ac_acs.selectAcsCheck", accMap).size();
						// 단일아이피에 해당IP정보가 존재하지 않는 경우 대역리스트를 가져와 비교한다.
						boolean bnAccResult = false;
						if(accResultCount == 0 && !ipChec1.equals("") && !ipChec2.equals("") && !ipChec3.equals("") && !ipChec4.equals("")
								&& !AddonUtil.basicFind(ipChec1,":") && !AddonUtil.basicFind(ipChec2,":") && !AddonUtil.basicFind(ipChec3,":") && !AddonUtil.basicFind(ipChec4,":")
								&& ipChec1.length() <= 3 && ipChec2.length() <= 3 && ipChec3.length() <= 3 && ipChec4.length() <= 3){
						    String convertIpChec1 = AddonUtil.keyStandTypeTrans("1","0",3,ipChec1);
						    String convertIpChec2 = AddonUtil.keyStandTypeTrans("1","0",3,ipChec2);
						    String convertIpChec3 = AddonUtil.keyStandTypeTrans("1","0",3,ipChec3);
						    String convertIpChec4 = AddonUtil.keyStandTypeTrans("1","0",3,ipChec4);
						    Long sumAthriIp = Long.parseLong(convertIpChec1+convertIpChec2+convertIpChec3+convertIpChec4);
						    
							// 대역아이피 목록획득
							accMap.put("athriIp",null);
							accMap.put("bandIpUseAt","Y");
							
							accResultList = (List)commonService.selectList("sch_ac_acs.selectAcsCheck", accMap);
							for(int j=0; j<accResultList.size(); j++){
								Map<String, Object> acsInfo = (Map<String, Object>) accResultList.get(j);
								String ipScope1 = "";
								String ipScope2 = "";
								String ipScope3 = "";
								String ipScope4 = "";
								String ipScope5 = "";
								String ipScope6 = "";
								String ipScope7 = "";
								String ipScope8 = "";
								String[] strArrIpScopeLine = AddonUtil.GetStringEleFromString(""+acsInfo.get("ipScope"), "~");
								String[] strArrIpScope = null;
								String[] strArrIpScope2 = null;
								for(int i=0; i<strArrIpScopeLine.length; i++){
									if(i==0){
										strArrIpScope = AddonUtil.GetStringEleFromString(strArrIpScopeLine[i], ".");
									}else if(i==1){
										strArrIpScope2 = AddonUtil.GetStringEleFromString(strArrIpScopeLine[i], ".");
									}
								}
								for(int i=0; i<strArrIpScope.length; i++){
									if(i==0){
										ipScope1 = strArrIpScope[i];
									}else if(i==1){
										ipScope2 = strArrIpScope[i];
									}else if(i==2){
										ipScope3 = strArrIpScope[i];
									}else if(i==3){
										ipScope4 = strArrIpScope[i];
									}
								}
								if(strArrIpScope2 != null){
									for(int i=0; i<strArrIpScope2.length; i++){
										if(i==0){
											ipScope5 = strArrIpScope2[i];
										}else if(i==1){
											ipScope6 = strArrIpScope2[i];
										}else if(i==2){
											ipScope7 = strArrIpScope2[i];
										}else if(i==3){
											ipScope8 = strArrIpScope2[i];
										}
									}
								}
								ipScope1 = AddonUtil.keyStandTypeTrans("1","0",3,ipScope1);
								ipScope2 = AddonUtil.keyStandTypeTrans("1","0",3,ipScope2);
								ipScope3 = AddonUtil.keyStandTypeTrans("1","0",3,ipScope3);
								ipScope4 = AddonUtil.keyStandTypeTrans("1","0",3,ipScope4);
								
								ipScope5 = AddonUtil.keyStandTypeTrans("1","0",3,ipScope5);
								ipScope6 = AddonUtil.keyStandTypeTrans("1","0",3,ipScope6);
								ipScope7 = AddonUtil.keyStandTypeTrans("1","0",3,ipScope7);
								ipScope8 = AddonUtil.keyStandTypeTrans("1","0",3,ipScope8);
								
								Long sumStartIp = Long.parseLong(ipScope1+ipScope2+ipScope3+ipScope4);
								Long sumEndIp = Long.parseLong(ipScope5+ipScope6+ipScope7+ipScope8);
								if(sumStartIp<=sumAthriIp && sumAthriIp<=sumEndIp){
									accesNo = acsInfo.get("accesNo")+"";
									bnAccResult = true;
									break;
								}else{
									if(!bnAccResult){
										if(!accesNo.equals("")){
											accesNo = accesNo+","+acsInfo.get("accesNo");
										}else{
											accesNo = acsInfo.get("accesNo")+"";
										}
									}
								}
							}
							// 통합시스템 아이피 대역에 해당 안될 경우, 시스템별 아이피 대역 체크
							if (!bnAccResult ){
								
								// 대역아이피 목록획득
								accMap.put("athriIp",null);
								accMap.put("bandIpUseAt","Y");
								
								// 통합시스템 아이피 대역 체크
//								accMap.put("srchSysId", memInfo.get("sysId"));
								accMap.put("srchSysId", sysId);
								accResultList = (List)commonService.selectList("sch_ac_acs.selectAcsCheck", accMap);
							}
							
						}
						//접근제어 이력등록
						paramMap.put("accesNo", accesNo);
						paramMap.put("accesMberId", (String)memInfo.get("mberId"));
						paramMap.put("accesMberNm", (String)memInfo.get("mberNm"));
						paramMap.put("accesMberIp", athriIp);
//						paramMap.put("sysId", (String)memInfo.get("sysId"));
						paramMap.put("sysId", sysId);
						
						if (!ipFalse && accResultCount == 0 && !bnAccResult) {
							//접근제어 이력등록(실패시)
							paramMap.put("accesTy","N");
							if(!accesNo.equals("")){
								commonService.insertQuery("sch_ac_acshist.insertMberAccesInfo", paramMap);
							}
							
							ModelAndView modelAndView = new ModelAndView("nfu/sch/ap/am/notAuth");
							throw new ModelAndViewDefiningException(modelAndView); 					
							
						}else{
							paramMap.put("accesTy","Y");
							//접근제어 이력등록(성공시)
							if(!accesNo.equals("")){
								commonService.insertQuery("sch_ac_acshist.insertMberAccesInfo", paramMap);
							}
							
							// 속도향상을 위한 아이피체크 정보저장
							privateSaveIpInfo = usrIP+"#"+SystemSchSessionInfo.getSessionId(request);
							session.setAttribute("privateSaveIpInfo",privateSaveIpInfo);
						}
					} catch (IOException | SQLException e1) {
						log.debug("AuthenticInterceptor[preHandle] " + e1.getClass().getName() + " " + e1.getMessage());
					}
				}
			}
			
			// 관리자 시스템 접근권한 체크
			if(CommonAuth.hasAppleAuth(memInfo)){
				
				// 해당 관리사이트 리스트 조회 ( 통합 운영 권한, 시스템 운영자 권한 체크 )
				if(!CommonAuth.hasCombineAuth(memInfo)){
					
					List manageSysList = (List)SystemSchSessionInfo.getSessionInfo(request, memInfo.get("mberId")+"_manageSysList");
					
					if(manageSysList == null || manageSysList.isEmpty()){
						
						Map<String,String> paramMap = new HashMap<String,String>();
						paramMap.put("mberId", (String)memInfo.get("mberId"));
						List sysList = null;
						
						try {
							sysList = commonService.selectList("sch_sm_sys.selectSysListForManage", paramMap);
						} catch (IOException e) {
							log.debug(" AuthenticInterceptor[preHandle] IOException : " + e.getMessage());
						} catch (SQLException e) {
							log.debug(" AuthenticInterceptor[preHandle] SQLException : " + e.getMessage());
						}
						paramMap = null;
						
						// 관리할 사이트가 없는 경우
						if(sysList == null || sysList.isEmpty()){
							
							log.debug(" AuthenticInterceptor[preHandle] NotManageSysList ");
							ModelAndView modelAndView = new ModelAndView("nfu/sch/ap/am/notAuth");
							throw new ModelAndViewDefiningException(modelAndView);
							
						} else {
							SystemSchSessionInfo.setSessionInfo(request, memInfo.get("mberId")+"_manageSysList", sysList);
						}
					}
					
				//통합사이트 관리자 이상 권한은 전체 리스트 조회	
				} else {
					
					List sysList = null;
					try {
						
						//마스터 권한 체크 : 전체 시스템 관리
						if( CommonAuth.hasMasterAuth(memInfo) ){
							
							Map<String,String> paramMap = new HashMap<String,String>();
							paramMap.put("author", "master");
							sysList = commonService.selectList("sch_sm_sys.selectSysList", paramMap);
							paramMap = null;
						
						//시스템 총관리자&운영자
						} else if ( CommonAuth.hasAdminAuth(memInfo)){
							Map<String,String> paramMap = new HashMap<String,String>();
							paramMap.put("author", "admin");
							sysList = commonService.selectList("sch_sm_sys.selectSysList", paramMap);
							paramMap = null;
						
						//시스템 통합운영자 권한( 여러 홈페이지 관리 )
						} else {
							
							//최상위 기관 코드 조회
							Map bestInstt = commonService.selectMap("sch_sm_sys.selectBestInstt", memInfo);
							
							//시스템 리스트 호출 : 해당 기관코드가 상위, 기초코드인 시스템 리스트 호출
							Map<String, Object> paramMap = new HashMap<String, Object>();
							paramMap.put("insttCode", bestInstt.get("insttCode"));
							paramMap.put("upperInsttCode", bestInstt.get("insttCode"));
							paramMap.put("bsisInsttCode", bestInstt.get("insttCode"));
							sysList = commonService.selectList("sch_sm_sys.selectInsttSmList", paramMap);
							paramMap = null;
						}
						
					} catch (IOException e) {
						log.debug(" AuthenticInterceptor[preHandle] IOException : " + e.getMessage());
					} catch (SQLException e) {
						log.debug(" AuthenticInterceptor[preHandle] SQLException : " + e.getMessage());
					}
					SystemSchSessionInfo.setSessionInfo(request, memInfo.get("mberId")+"_manageSysList", sysList);
					SystemSchSessionInfo.setSessionInfo(request, "appleAt", "Y");
				}
				
				// 관리자 시스템 접속시 메인으로 무조건 접속되도록 처리 ( 없을 경우 메인접속 유도 )
				String accessYn = (String)SystemSchSessionInfo.getSessionInfo(request, memInfo.get("mberId")+"_accessYn");
				if(accessYn != null && accessYn.equals("Y")){
					return true;
				} else {
					// 관리자 접속이력 등록
					try {
						Map<String,Object> paramMap = new HashMap<String,Object>();
						paramMap.put("cmnuseIp", CommonUtil.getPublicIpByUser(request));
						paramMap.put("pvtesblIp",GetAccesAddrsInfo.getPvtesblIp() );
						paramMap.put("macAdrs", GetAccesAddrsInfo.getMacAddrs());
						paramMap.put("insttCode", memInfo.get("insttCode"));
						paramMap.put("insttNm", memInfo.get("insttNm"));
						paramMap.put("mberId", memInfo.get("mberId"));
						paramMap.put("mberNm", memInfo.get("mberNm"));
						paramMap.put("accesTrmnl", CommonUtil.getTrmnl(request));
						paramMap.put("accesOs",CommonUtil.getOs(request));
						paramMap.put("accesOsVer",CommonUtil.getOsVer(request));
						paramMap.put("accesBrwsr", CommonUtil.getBrwsr(request));
						paramMap.put("accesBrwsrVer",CommonUtil.getBrwsrVer(request));
						paramMap.put("conectAt", "Y");
						HttpSession session = request.getSession();
						paramMap.put("sessionId", SystemSchSessionInfo.getSessionId(request));
						// 기관코드(필수)값 누락 리턴
						if(AddonUtil.nvlEmpty(""+memInfo.get("insttCode")).equals("")){
							ModelAndView modelAndView = new ModelAndView("forward:/nfu.do");
							throw new ModelAndViewDefiningException(modelAndView);
						}
						commonService.insertQuery("sch_st_mngracces.insertMngrAccesInfo", paramMap);
						
					} catch (IOException e) {
						log.debug(" AuthenticInterceptor[preHandle] IOException : " + e.getMessage());
					} catch (SQLException e) {
						log.debug(" AuthenticInterceptor[preHandle] SQLException : " + e.getMessage());
					}
					SystemSchSessionInfo.setSessionInfo(request, memInfo.get("mberId")+"_accessYn", "Y");
					ModelAndView modelAndView = new ModelAndView("forward:/apple/main.do");
					throw new ModelAndViewDefiningException(modelAndView);
				}
			}else{
				// 관리자 접속 불가 이력 등록
				try {
					Map<String,Object> paramMap = new HashMap<String,Object>();
					paramMap.put("cmnuseIp", CommonUtil.getPublicIpByUser(request));
					paramMap.put("pvtesblIp",GetAccesAddrsInfo.getPvtesblIp() );
					paramMap.put("macAdrs", GetAccesAddrsInfo.getMacAddrs());
					paramMap.put("insttCode", memInfo.get("insttCode"));
					paramMap.put("insttNm", memInfo.get("insttNm"));
					paramMap.put("mberId", memInfo.get("mberId"));
					paramMap.put("mberNm", memInfo.get("mberNm"));
					paramMap.put("accesTrmnl", CommonUtil.getTrmnl(request));
					paramMap.put("accesOs",CommonUtil.getOs(request));
					paramMap.put("accesOsVer",CommonUtil.getOsVer(request));
					paramMap.put("accesBrwsr", CommonUtil.getBrwsr(request));
					paramMap.put("accesBrwsrVer",CommonUtil.getBrwsrVer(request));
					paramMap.put("conectAt", "N");
					
					HttpSession session = request.getSession();
					paramMap.put("sessionId", SystemSchSessionInfo.getSessionId(request));
					// 기관코드(필수)값 누락 리턴
					if(AddonUtil.nvlEmpty(""+memInfo.get("insttCode")).equals("")){
						ModelAndView modelAndView = new ModelAndView("forward:/nfu.do");
						throw new ModelAndViewDefiningException(modelAndView);
					}
					commonService.insertQuery("sch_st_mngracces.insertMngrAccesInfo", paramMap);
					
				} catch (IOException e) {
					log.debug(" AuthenticInterceptor[preHandle] IOException : " + e.getMessage());
				} catch (SQLException e) {
					log.debug(" AuthenticInterceptor[preHandle] SQLException : " + e.getMessage());
				}
				ModelAndView modelAndView = new ModelAndView("nfu/sch/ap/am/notAuth");
				throw new ModelAndViewDefiningException(modelAndView);
			}
				
		} else {
			ModelAndView modelAndView = new ModelAndView("nfu/sch/ap/am/notAuth");
			throw new ModelAndViewDefiningException(modelAndView);
		}
	}

}



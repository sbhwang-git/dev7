package egovframework.nfu.com.interceptor;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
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
import org.springframework.web.servlet.handler.HandlerInterceptorAdapter;

import egovframework.com.cmm.service.Globals;
import egovframework.com.cmm.util.EgovStringUtil;
import egovframework.nfu.com.service.CommonService;
import egovframework.nfu.utlsch.AddonUtil;
import egovframework.nfu.utlsch.AddonWebUtil;
import egovframework.nfu.utlsch.CommonAuth;
import egovframework.nfu.utlsch.CommonBuilderClass;
import egovframework.nfu.utlsch.CommonLog;
import egovframework.nfu.utlsch.CommonMap;
import egovframework.nfu.utlsch.CommonUtil;
import egovframework.nfu.utlsch.SystemInfo;
import egovframework.nfu.utlsch.SystemSchSessionInfo;

@Component
public class SystemBaseInterceptor extends HandlerInterceptorAdapter{
	
	Logger log = Logger.getLogger(this.getClass());
	
	@Resource(name = "commonService")
	private CommonService commonService;
	
	@Resource(name = "globalsProperties")
	private Properties globalsProperties;
	
    // 웹 취약점 필터링 (검사)
    public boolean setLimitAccessCheck(HttpServletRequest request) throws Exception,ServletException
    {
    	boolean limitAccessCheck = true;
    	if(!AddonWebUtil.UrlChk(request,true) || !AddonWebUtil.RequestScriptChk(request,true)){
    		limitAccessCheck = false;
        } 
        return limitAccessCheck;
    }
    
	@Override
	public void postHandle(HttpServletRequest request, HttpServletResponse response, Object handler, ModelAndView modelAndView ) throws ServletException {
		String reqUri = request.getRequestURI();
		// 레이아웃 생성( 신규생성 및 갱신 )
		try {
			/*String[] mappingUrl = {"/apple/mn/menu/insertMenuInfo.do","/apple/mn/menu/deleteMenuInfo.do", "/apple/mm/menu/updateMenuSortOrdr.do", "/apple/mn/menu/updateMenuInfoAjax.do"};*/
			String[] mappingUrl = {"/apple/mn/menu/updateHmpgMenu.do"};
			boolean mappingYn = false;
			for(int idx=0;idx<mappingUrl.length;idx++){
				if(mappingYn) break;
				if(mappingUrl[idx].equals(reqUri))
					mappingYn = true;
			}
			if(mappingYn)
			{
				boolean buildYn = true;
				if(reqUri.equals("/apple/mn/menu/updateMenuInfoAjax.do")){
					String histInsertYn = request.getParameter("histInsertYn");
					if(histInsertYn != null && histInsertYn.equals("Y")){
						buildYn = true;
					} else {
						buildYn = false;
					}
				} 
				if(buildYn){
					CommonMap paramMap = new CommonMap();
					String sysId = request.getParameter("sysId");
					
					if (sysId == null || !sysId.matches("^[a-zA-Z0-9_-]{1,20}$")) {
					    log.debug("Invalid sysId parameter");
					    return;
					}
					
					/** 메뉴 생성 (PRELOADING) START */
					if(sysId !=null){
						// 시스템 아이디 설정
						SystemInfo.initMenuInfo();
						paramMap.put("sysId", sysId);
						// 레벨 4,5를 제외한 메뉴 리스트 조회 ( 헤더, LEFT 메뉴 생성 목적 : LEFT, HEADER 레벨 4,5 메뉴 불필요 )
						paramMap.put("postHandleAt", "Y");
						//List menuList = commonService.selectList("sch_fr_system.selectMenuList", paramMap.getMap());
						List menuListPc = getAutoMenuListPc(paramMap);
						List menuListMobile = getAutoMenuListMobile(paramMap);
						
						
						// 시스템 정보 조회
						Map map = commonService.selectMap("sch_sm_sys.selectSysInfo", paramMap.getMap());
						
						// 관리자 화면일 경우 관리자 메뉴 생성
						if(sysId.equals("apple")){
							CommonBuilderClass.createAppleHeader("apple", menuListPc);
							
						// 사용자 화면일 경우 메뉴 생성 ( 홈페이지 )
						} else {
							
							// 연결메뉴 리스트 조회 ( 연결 메뉴 URL 설정 목적 )
							List cnncMenuList = commonService.selectList("sch_fr_system.selectCnncMenuList", paramMap.getMap());
							
							String tmplatId = Objects.toString(map.get("tmplatMenuId"),"00000");
							if(!tmplatId.equals("00000")){
								// 템플릿 별 헤더 생성 ( 시스템아이디, 메뉴리스트, 템플릿아이디, 연결메뉴 리스트 )
								CommonBuilderClass.createWebHeaderTmplat(sysId, menuListPc, tmplatId, cnncMenuList);
								// 템플릿 별 LEFT 메뉴 생성 ( 시스템아이디, 메뉴리스트, 템플릿아이디, 연결메뉴 리스트 )
								CommonBuilderClass.createWebLeftTmplat(sysId, menuListPc, tmplatId, cnncMenuList);
								CommonBuilderClass.createMobileHeader(sysId, menuListMobile, tmplatId.toString(), cnncMenuList);
								//탭 메뉴 리스트 호출 
								List tabList = commonService.selectList("sch_mn_menu.selectMenuTabList", paramMap.getMap());
								if ( tabList != null ) {
										// 탭 생성 ( 시스템아이디, 탭리스트, 연결메뉴리스트 )
										CommonBuilderClass.createWebTab(sysId, tabList, cnncMenuList);
								}
 								
							} else {
								// 헤더 생성 ( 시스템아이디, 메뉴리스트, 템플릿아이디, 연결메뉴 리스트 )
								CommonBuilderClass.createWebHeader(sysId, menuListPc, cnncMenuList);
								// LEFT 메뉴 생성 ( 시스템아이디, 메뉴리스트, 템플릿아이디, 연결메뉴 리스트 )
								CommonBuilderClass.createWebLeft(sysId, menuListPc, cnncMenuList);
							}
						}
					}
					/**메뉴 생성 (PRELOADING) END */
				}
			}
		} catch (IOException e) {
			log.debug(" SystemBaseInterceptor[postHandle] IOException : "+e.getMessage());
		} catch (SQLException e) {
			log.debug(" SystemBaseInterceptor[postHandle] SQLException: "+e.getMessage());
		} 
		
		// 메뉴추가 이력등록
		if(reqUri!=null && ( reqUri.equals("/apple/mn/menu/insertMenuInfo.do") || reqUri.equals("/apple/mh/menuhist/deleteMenuRecovryInfo.do") )){
			Map memInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
			if(memInfo != null){
				Map<String,String> paramMap = new HashMap<String,String>();
				String menuId = (String)request.getAttribute("menuId");
				paramMap.put("histTy", "I");
				paramMap.put("histUserId", ""+memInfo.get("mberId"));
				paramMap.put("histUserNm", ""+memInfo.get("mberNm"));
				paramMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
				paramMap.put("menuId", menuId);
				if(menuId != null && !menuId.equals("")){
		  			try {
		  				String histGroupSeq = (String)commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
		  				paramMap.put("histGroupSeq", histGroupSeq);
						commonService.insertQuery("sch_fr_system.insertMenuHistInfo", paramMap);
		  			} catch (IOException e) {
						log.debug(" SystemBaseInterceptor[postHandle] IOException : "+e.getMessage());
					} catch (SQLException e) {
						log.debug(" SystemBaseInterceptor[postHandle] SQLException: "+e.getMessage());
					}
				}
	  			paramMap = null;
			}
		}
		
	}
	
	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception,ServletException {
		
		String reqUri = request.getRequestURI();
		
		String modUri = getConverterURI(request.getRequestURI());
		if(!reqUri.equals(modUri)){
			String queryString = request.getQueryString();
			String paramString = "";
			if(queryString != null && !queryString.equals("")){
				paramString = "?"+queryString;
			}
    		ModelAndView modelAndView = new ModelAndView("redirect:"+modUri+paramString);
    		throw new ModelAndViewDefiningException(modelAndView); 
		}
		
		String[] reqUriArr = reqUri.split("/");
		String checkSysId = "cne";
		
	    if(reqUriArr[1]!=null && !reqUriArr[1].equals("common") && !reqUriArr[1].equals("WEB-INF") && !reqUriArr[1].equals("sso")){
	          checkSysId = ""+reqUriArr[1];
	    }
	    
		
		String mappingUrl = "/minwon/cv/cvpl/list.do";
		boolean mappingYn = false;
		boolean ipCheck = false;
		if(mappingUrl.equals(modUri)){
			mappingYn = true;
	
			if(mappingYn){
				ipCheck = authinserceptor(request,"minwon");
			}
			if(!ipCheck){
				log.debug(" AuthenticInterceptor[preHandle] NotManageSysList ");
				ModelAndView modelAndView = new ModelAndView("nfu/sch/ap/am/minwonNotAuth");
				throw new ModelAndViewDefiningException(modelAndView);
			}
		}
		
		// 시스템정보체크 불필요 uri 체크
		if(getPassUri(reqUri)) {
			return true;
		}
	    
		// 웹 취약점 필터링 (검사)
		boolean bnlimitFilterCheck = false;
    	if(!setLimitAccessCheck(request)){
    		if(reqUri.indexOf("/"+checkSysId+"/builder") > -1 || reqUri.equals("/cv/cvplView/save.do")){
    			bnlimitFilterCheck = false;
			}else {
				bnlimitFilterCheck = true;
			}
    	}else{
    		// 웹 취약점 필터링 (URL별 추가검사) - 조건
    		String filterValue = "";
    		boolean bnFilterValue = true;
    		boolean bnFilterUseAt = false;
    		String filterActionUrlList = "@/"+checkSysId+"/lm/locationMap/view.do@/"+checkSysId+"/lm/location/view.do@/"+checkSysId+"/sitemap.do@";
    		if(AddonUtil.basicFind(filterActionUrlList,"@"+reqUri+"@")){
    			filterValue = "mi,cntntsId,bbsId,view";
    			bnFilterUseAt = true;
    		}else{
    			if(reqUri.equals("/"+checkSysId+"/sv/schdulView/schdulDetailView.do")){
    				filterValue = "mi,sysId,year,month,monthFirst,monthEnmt,schdul_seq,schdulSeq,view";
        			bnFilterUseAt = true;
    			}else if(reqUri.equals("/"+checkSysId+"/cm/cntnts/cntntsView.do")){
    				filterValue = "mi,cntntsId,naverapp_paddingtop,amp;cntntsId,amp;mi,napp,schdulSeq,bbsId,view";
    				bnFilterUseAt = true;
    			}else if(reqUri.equals("/"+checkSysId+"/sv/schdulView/newSchdulCalendarView.do")){
    				filterValue = "mi,cntntsId,sysId,year,month,view";
    			}else if(reqUri.equals("/"+checkSysId+"/dv/dietView/selectDietDetailView.do")){
    				filterValue = "mi,diet_seq,dietSeq,sysId,dietTy,year,month,monthFirst,monthEnmt,dietDate,view";
        			bnFilterUseAt = true;
    			}
    		}
    		
    		// 웹 취약점 필터링 (URL별 추가검사) - 수행
    		if(bnFilterUseAt){
		   		// 지정된 파라미터 이외의 값이 존재하는 경우 차단
				if(!AddonWebUtil.RequestParamChk(request,filterValue,bnFilterValue)){
					bnlimitFilterCheck = true;
				}
    		}
    		
    	}

    	String requestURL = request.getRequestURL().toString();
    	
    	
    	String[] excludeDomains = {
			"helpsc.cne.go.kr",
    	    Globals.SCH_POD_URL //내부 통신으로 오는 요청 예외 처리
    	};
    	
    	boolean domainCheck = true;
    	for (String domain : excludeDomains) {
    	    if (requestURL.contains(domain)) {
    	    	domainCheck = false;
    	    	
    	        break;
    	    }
    	}
    	
	    if(domainCheck) {
	    	// 시스템별 등록된 도메인이 아닐 경우 서비스 접속 허용하지 않음
			String tmpSysId = reqUriArr[1];
			String domainAccUseAt = globalsProperties.getProperty("Globals.domainAccUseAt", "N");
			if(domainAccUseAt.equals("Y")){
				SystemInfo.setDomainAccUseAt(true);
			} else {
				SystemInfo.setDomainAccUseAt(false);
			}
			
			if(tmpSysId != null && !tmpSysId.equals("apple") && !tmpSysId.equals("common") && !tmpSysId.equals("WEB-INF") && !tmpSysId.equals("help") && !tmpSysId.equals("school") 
					&& !tmpSysId.equals("sso") &&  SystemInfo.domainAccUseAt()){
				String domainSysId = SystemInfo.matchSysDomn(request, tmpSysId);
				// 등록된 정보가 없을 경우 재확인
				if(domainSysId.equals("")){
					try {
						List domnList = commonService.selectList("sch_fr_system.selectSysDomnList", null);
						SystemInfo.initDomnInfo(domnList);
					} catch (SQLException | IOException e) {
						CommonLog.debug(e, this.getClass(), "preHandle");
					} 
					domainSysId = SystemInfo.matchSysDomn(request);
					if(domainSysId.equals("") || !domainSysId.equals(tmpSysId)){
						ModelAndView modelAndView = new ModelAndView("nfu/sch/ap/sm/sysDomain");
						throw new ModelAndViewDefiningException(modelAndView);
					} 
				} else if(!domainSysId.equals(tmpSysId)) {
					ModelAndView modelAndView = new ModelAndView("nfu/sch/ap/sm/sysDomain");
					throw new ModelAndViewDefiningException(modelAndView);
				}
			}	
	    }
	    
    	String referer = request.getHeader("referer");
    	String host = request.getHeader("host");
    	String filterActionUrlList = "";
		String[] filterActionUrlListExcp = new String []{"search.cne.go.kr","helpsc.cne.go.kr","/lo/login/certiSuccess.do","//search.","naver","daum","login.cne.go.kr"};
//		String filterActionUrlListExcp = "@/search.busanedu.net/@";
		filterActionUrlList = "@/common/coming.do"
		+"@/"+checkSysId+"/common/comMenuAccessFail.do";
//		// 다른헤더중 예외처리된 부분이 있을경우 pass
		boolean filterActionUrlListExcpCheck = false;
		for(int i=0;i<filterActionUrlListExcp.length;i++ ){
			if(AddonUtil.basicFind(referer,filterActionUrlListExcp[i])){
				filterActionUrlListExcpCheck = true;
			}
			if(filterActionUrlListExcpCheck){
				break;
			}
		}
		
//		// 03.다른헤더로 변조 차단
		if(referer !=null && !filterActionUrlListExcpCheck ){
			if(AddonUtil.basicFind(filterActionUrlList,"@"+reqUri+"@")){
				if(!AddonUtil.basicFind(referer,host)){
					bnlimitFilterCheck = true;    			
				}
			}
		}
		
    	// 웹 취약점 필터링 (차단)
    	if(bnlimitFilterCheck){
    		//response.setStatus(404);
    		ModelAndView modelAndView = new ModelAndView("redirect:/"+checkSysId+"/limitAccess.do");
    		throw new ModelAndViewDefiningException(modelAndView); 
    	}
    	
		// 시스템 도메인 초기화 - 수동사용시 사용
		if(!SystemInfo.domnInitAt()){
			List domnList = null;
			try {
				domnList = commonService.selectList("sch_fr_system.selectSysDomnList", null);
				//SystemInfo.initDomnInfo(domnList);
				SystemInfo.initIndexCreateDomnInfo(domnList);
			} catch (IOException | SQLException e) {
				log.debug(" SystemBaseInterceptor[preHandle] "+e.getClass().getName()+" : "+e.getMessage());
			}
		}
		
		// index.do, nfu.do 제외 ( 메인페이지 포워딩 )
		if(reqUri != null && ( reqUri.contains("index.do") || reqUri.contains("nfu.do") || reqUri.contains("cms.do") ) ){
			return true;
		}
		
		// 동기화 수행 - 미사용
		//globalVariableVO.initRefresh();
		
		// 로그인정보
		Map mberInfo = SystemSchSessionInfo.getSessionUserInfo(request, checkSysId);
		if(mberInfo != null && !mberInfo.isEmpty()) {
			request.setAttribute("mberInfo", mberInfo);
		}
		
		HttpSession session = request.getSession();
		// 메뉴정보 초기화 URL목록
		String clearMenuIdActionUrlList = "@/"+checkSysId+"/iv/indvdlView/selectIndvdlView.do@/"+checkSysId+"/common/openInfoCprEm.do@/"+checkSysId+"/sitemap.do@"
	    		+ "@/"+checkSysId+"/common/combLogin.do@/"+checkSysId+"/common/openInfoCpr.do@"
	    		+ "@/"+checkSysId+"/iv/indvdlView/selectIndvdlView.do@"
	    		+ "@/"+checkSysId+"/common/certification.do@"
	    		+ "@/"+checkSysId+"/common/comAuthFail.do@"
	    		+ "@/"+checkSysId+"/gt/grt/selectGrtSaveView.do@";
		if(AddonUtil.basicFind(clearMenuIdActionUrlList,"@"+reqUri+"@")){
			//session.setAttribute(session.getId()+reqUriArr[1]+"mn",null);
			//session.setAttribute(session.getId()+reqUriArr[1]+"mi",null);
			//session.setAttribute(session.getId()+reqUriArr[1]+"null_menuInfo",null);
			if (session.getAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+"mn") != null) {
			    session.setAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+"mn", null);
			}

			if (session.getAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+"mi") != null) {
			    session.setAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+"mi", null);
			}

			if (session.getAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+"null_menuInfo") != null) {
			    session.setAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+"null_menuInfo", null);
			}

			if (session.getAttribute("baseMenuId") != null) {
			    session.setAttribute("baseMenuId", null);
			}

			if (request.getAttribute(reqUriArr[1]+"_"+null+"_menuLoc") != null) {
			    request.setAttribute(reqUriArr[1]+"_"+null+"_menuLoc", null);
			}
		}
		
		Map menuInfo = null;
		if(reqUriArr[1]!=null && !reqUriArr[1].equals("common") && !reqUriArr[1].equals("WEB-INF") && !reqUriArr[1].equals("sso")){
			
			// curl 또는 Bot 인지 체크
			String userAgent = request.getHeader("User-Agent");
			boolean isCurlOrBot = false;
			if(userAgent != null) {
				String userAgentLower = userAgent.toLowerCase();
				isCurlOrBot = userAgentLower.contains("bot") || userAgentLower.contains("crawler") || userAgentLower.contains("spider") || userAgentLower.contains("curl") || userAgentLower.contains("googlebot") || userAgentLower.contains("yeti") || userAgentLower.contains("daum") || userAgentLower.contains("daumoa");
			}
			
			// 로그인 정보 체크
			if(reqUriArr!=null && reqUriArr.length>1 && reqUriArr[1]!=null && !reqUri.equals("/cv/cvplView/save.do")){
				String tmpSysId = reqUriArr[1];
				// 최초 진입시 SSO Check 추가
				if(!Objects.toString(Globals.DEV_MODE,"").equals("local") && !tmpSysId.equals("common") && !tmpSysId.equals("WEB-INF") && !tmpSysId.equals("apple") && !tmpSysId.equals("api") && !isCurlOrBot){
					Map<String, Object> memberInfo = SystemSchSessionInfo.getSessionUserInfo(request, reqUriArr[1]);
					String checkSSO = (String)session.getAttribute(checkSysId+"_SSO_CHECK_YN");
					if(memberInfo==null && checkSSO == null) {
						String ssoCallUrl = request.getRequestURL().toString();
						String queryStr = request.getQueryString();
						
						/* 추후 SSO 체크 불필요한 항목이 있을 경우를 위해 남겨둠 */
						if(queryStr == null || !queryStr.contains("checkSSO=Y")) {
							if(queryStr != null) {
								ssoCallUrl = ssoCallUrl +"?"+queryStr;
							}
							
							session.setAttribute("REFERER_SYSID", tmpSysId); // sso 체크후 돌아갈 sysId
							session.setAttribute("CERTI_CALLURL", ssoCallUrl); // sso 체크후 돌아갈 페이지 설정
							session.setAttribute(checkSysId+"_SSO_CHECK_YN", "Y");
							response.sendRedirect("/sso/agentInitProc.jsp");
							return false;
						}
					}
				}
			}
			
			// 메인접속시 메뉴정보초기화
			if(reqUri.indexOf("/"+reqUriArr[1]+"/main.do") > -1){
				//session.setAttribute(session.getId()+reqUriArr[1]+"mn", null);
				//session.setAttribute(session.getId()+reqUriArr[1]+"mi", null);
				//String tmpMenuId = (String)session.getAttribute(session.getId()+reqUriArr[1]+"mi");
				if (session.getAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+"mn") != null) {
				    session.setAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+"mn", null);
				}

				if (session.getAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+"mi") != null) {
				    session.setAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+"mi", null);
				}

				String tmpMenuId = (String)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+"mi");
				if (tmpMenuId != null) {
				    if (session.getAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+tmpMenuId+"_menuInfo") != null) {
				        session.setAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+tmpMenuId+"_menuInfo", null);
				    }
				}
			} else {
				String menuNm = "메뉴명없음";
				String menuId = request.getParameter("mi");
				if(AddonUtil.nvlEmpty(menuId).equals("")){
					//menuNm = (String)session.getAttribute(session.getId()+reqUriArr[1]+"mn");
					//menuId = (String)session.getAttribute(session.getId()+reqUriArr[1]+"mi");
					//menuInfo = (Map)session.getAttribute(session.getId()+reqUriArr[1]+menuId+"_menuInfo");
					menuNm = (String)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+"mn");
					menuId = (String)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+"mi");
					menuInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+menuId+"_menuInfo");
					request.setAttribute("menuTitle", menuNm);
					request.setAttribute("currMenuId", menuId);
				}else{
					request.setAttribute("currMenuId", menuId);
					CommonMap paramMap = new CommonMap();
					paramMap.put("menuId", menuId);
					
					try {
						// 메뉴정보조회
						menuInfo = commonService.selectMap("sch_mn_menu.selectMenuInfo", paramMap.getMap());
						// 자료관리자 정보조회
						List dtaList = commonService.selectList("sch_dt_dta.selectDtaListBySite", paramMap.getMap());
						request.setAttribute("siteMenuDtaList", dtaList);
						// 메뉴접속이력
						//String menuStatsInsLog = (String)session.getAttribute(session.getId()+"_menuStatsInsLog_"+reqUriArr[1]+"_"+menuId);
						//String menuStatsInsLog = (String)session.getAttribute(session.getId()+"_menuStatsInsLog_"+reqUriArr[1]+"_"+menuId);
						String menuStatsInsLog = (String)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_menuStatsInsLog_"+reqUriArr[1]+"_"+menuId);
						if(menuStatsInsLog==null || !menuStatsInsLog.equals("excuted")){
							paramMap.put("sysId", reqUriArr[1]);
							commonService.insertQuery("sch_st_menu.insertMenuStatInfo", paramMap.getMap());
							//session.setAttribute(session.getId()+"_menuStatsInsLog_"+menuId, "excuted");
							//session.setAttribute(session.getId()+"_menuStatsInsLog_"+reqUriArr[1]+"_"+menuId, "excuted");
							session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_menuStatsInsLog_"+reqUriArr[1]+"_"+menuId, "excuted");
						}
					} catch (IOException e) {
						log.debug(" SystemBaseInterceptor[postHandle] IOException : "+e.getMessage());
					} catch (SQLException e) {
						log.debug(" SystemBaseInterceptor[postHandle] SQLException: "+e.getMessage());
					}
					
					// 메뉴접근권한체크
					if(menuInfo !=null){
						menuNm = (String)menuInfo.get("menuNm");
						String upperMenuNm = (String)menuInfo.get("upperMenuNm");
						
						// 메뉴접근권한 체크
						if(menuInfo !=null && menuInfo.get("conectAuthor")!=null){
							
							List<Map<String, Object>> menuAuthGroupList = commonService.selectList("sch_mn_menu.selectMenuAuthGroupList", paramMap.getMap());
							String menuAccAuthor = menuInfo.get("conectAuthor")+",";
							String returnUrl = "";
							
							for(int i=0; i<menuAuthGroupList.size(); i++){
								Map authorNo = menuAuthGroupList.get(i);
								menuAccAuthor += authorNo.get("authorNo")+",";
							}
							
							if(menuAccAuthor.indexOf("common=0") < 0){
								Map userInfo = (Map)SystemSchSessionInfo.getSessionUserInfo(request, checkSysId);
								Map SSsysInfo = SystemSchSessionInfo.getSystemInfo(checkSysId);
								if(SSsysInfo == null){
									SSsysInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSsysInfo_"+checkSysId);
								}
								
								String bbsId = AddonUtil.nvlEmpty(""+request.getParameter("bbsId"));
								if(!bbsId.equals("")){
									/*
									Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap.getMap());
									String manageAuthor = AddonUtil.nvlEmpty(bbsAuth.get("manageAuthor")+"");
									if(!manageAuthor.equals("")){
										menuAccAuthor += manageAuthor + ",";
									}
									*/
									menuAccAuthor += checkSysId+"="+bbsId + ",common=4,"; 
								}

								if(userInfo == null){
									//통합로그인 안내페이지
									returnUrl = "/"+checkSysId+"/common/combLogin.do";
									
									if(!EgovStringUtil.isEmpty(menuAccAuthor)) {
										String[] menuAccAuthorArr = menuAccAuthor.split(",");
										
										// 기존 indexOf("common=1") 방식 오탐되는 문제로 로직 수정 ex)common19 
										for(String tmpStr : menuAccAuthorArr) {
											if("common=1".equals(tmpStr.trim())) {
												//본인인증 안내페이지
												returnUrl = "/"+checkSysId+"/common/certification.do";
												break;
											}
										}
									}
								}else{
									if(!CommonAuth.hasAuthForBbs(userInfo, menuAccAuthor, SSsysInfo)){
										returnUrl = "/"+checkSysId+"/common/comAuthFail.do";
									}	
								}
								if(!returnUrl.equals("") && !checkSysId.equals("cne")){
									// 권한체크페이지에서 로그인 이동 후에 로그인 성공할 경우 리턴할 페이지정보저장
									String authReturnMenuUrl = "";
									String menuUrl = "";
									String menuTy = "";
									String cntntsId = "";
									String cnncMenuId = String.valueOf(menuInfo.get("cnncMenuId"));
									if (cnncMenuId != null && !cnncMenuId.equals("") && !cnncMenuId.equals("null")) {					
										paramMap.put("menuId", cnncMenuId);
										// 연결 메뉴 정보
										Map<String, Object> cnncMenuInfo = commonService.selectMap("sch_mn_menu.selectMenuInfo", paramMap.getMap());
										
										if (cnncMenuInfo != null && cnncMenuInfo.get("conectAuthor") != null) {
											menuTy = (String) cnncMenuInfo.get("menuTy");
											menuUrl = (String) cnncMenuInfo.get("menuUrl") + "?mi=" + cnncMenuInfo.get("menuId");
											cntntsId = String.valueOf(cnncMenuInfo.get("cntntsId"));
										}
									} else {
										menuTy = (String) menuInfo.get("menuTy");
										menuUrl = (String) menuInfo.get("menuUrl") + "?mi=" + menuInfo.get("menuId");
										cntntsId = String.valueOf(menuInfo.get("cntntsId"));
									}
									authReturnMenuUrl = menuUrl;
									if ("SUB".equals(menuTy)) {
										authReturnMenuUrl += "&cntntsId=" + CommonUtil.nvl(cntntsId);
									} else if ("BBS".equals(menuTy)) {
										authReturnMenuUrl += "&bbsId=" + CommonUtil.nvl(cntntsId);
									}
									// 권한체크페이지에서 로그인 이동 후에 로그인 성공할 경우 리턴할 페이지정보저장
									if (session.getAttribute("authReturnUrl") == null || !java.util.Objects.equals(authReturnMenuUrl, session.getAttribute("authReturnUrl"))) {
									    session.setAttribute("authReturnUrl", authReturnMenuUrl);
									}
									ModelAndView modelAndView = new ModelAndView("redirect:"+returnUrl);
									throw new ModelAndViewDefiningException(modelAndView);
								}
							}
						}
						paramMap.put("sysId",checkSysId);					
						Map SSsysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", paramMap.getMap());
						if(SSsysInfo != null){
							String inVidoperMenuId = AddonUtil.nvlEmpty(""+SSsysInfo.get("inVidoperMenuId"));
							String inIndvdlMenuId = AddonUtil.nvlEmpty(""+SSsysInfo.get("inIndvdlMenuId"));
							String now_menuId = AddonUtil.nvlEmpty(""+menuInfo.get("menuId"));
							// 메뉴 미사용시 리턴
							if(menuInfo.get("useAt").equals("N") && !checkSysId.equals("apple")){
								if (!now_menuId.equals(inVidoperMenuId) && !now_menuId.equals(inIndvdlMenuId)){
									ModelAndView modelAndView = new ModelAndView("redirect:/"+checkSysId+"/common/comMenuAccessFail.do");
									throw new ModelAndViewDefiningException(modelAndView);
								}
							}
						}
						
						//session.setAttribute(session.getId()+reqUriArr[1]+"mn", null);
						//session.setAttribute(session.getId()+reqUriArr[1]+"mn", menuNm);
						//session.setAttribute(session.getId()+reqUriArr[1]+"mi", null);
						//session.setAttribute(session.getId()+reqUriArr[1]+"mi", menuId);
						//session.setAttribute(session.getId()+reqUriArr[1]+menuId+"_menuInfo", null);
						//session.setAttribute(session.getId()+reqUriArr[1]+menuId+"_menuInfo", menuInfo);
						session.setAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+"mn", menuNm);
						session.setAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+"mi", menuId);
						session.setAttribute(SystemSchSessionInfo.getSessionId(request)+reqUriArr[1]+menuId+"_menuInfo", menuInfo);
						request.setAttribute("menuTitle", menuNm);
						request.setAttribute("menuTranslateAt", menuInfo.get("translateAt"));
						
						/** 탭 상위 메뉴 아이디 설정 ( TAB 메뉴 매칭 목적 ) */
						//탭 메뉴 여부 체크
						String tabAt = "";
						if ( menuInfo.get("tabAt") != null ) {
								tabAt = (String) menuInfo.get("tabAt");
						} else {
							tabAt = "N";
						}
						
						// 상위 탭 메뉴 : 상위 아이디 설정
						String tabBaseId  = null;
						String tabUpperId  = null;
						if ( tabAt.equals("Y") ) {
								String upperMenuId = "";
								if ( menuInfo.get("upperMenuId") != null ) {
									 upperMenuId = ""+menuInfo.get("upperMenuId");
									 
									 try {
										 // 탭 메뉴의 상위 메뉴 정보 조회
										 paramMap.put("menuId", upperMenuId);
										 Map tabUpperInfo = commonService.selectMap("sch_mn_menu.selectMenuInfo", paramMap.getMap());
										 
										 // 상위 메뉴 탭 여부 설정
										 String tabUpperAt = "";
										 if ( tabUpperInfo.get("tabAt") != null ) {
											 	tabUpperAt = (String) tabUpperInfo.get("tabAt");
											 	
										 } else {
											 tabUpperAt = "N";
										 }
										 
										 // 탭메뉴의 상위 메뉴 : 탭 ( 해당 탭메뉴 = 하위 탭 )
										 if ( tabUpperAt.equals("Y") ) {
											 	// 상위 탭 메뉴: 상위 메뉴 아이디 설정
											 	tabBaseId = ""+tabUpperInfo.get("upperMenuId");
											 	// 하위 탭 메뉴: 상위 메뉴 아이디 설정
											 	tabUpperId = ""+upperMenuId;
											 
										 // 탭메뉴의 상위 메뉴 : 일반메뉴 ( 해당 탭메뉴 = 상위 탭 )
										 } else {
											 // 상위 탭 메뉴: 상위 메뉴 아이디 설정
											 tabBaseId = ""+upperMenuId;
											 // 하위 탭 메뉴: 상위 메뉴 아이디 설정
											 tabUpperId = ""+menuInfo.get("menuId");
										 }
										 
									 } catch (SQLException | IOException e) {
						  				CommonLog.debug(e, this.getClass(), "preHandle");
						  			 } 
									 
								} else {
									upperMenuId = "";
								}
						// 상위 탭 메뉴 : 상위 아이디 세션 설정        
                        if (session.getAttribute("tabBaseId") == null || !java.util.Objects.equals(tabBaseId, session.getAttribute("tabBaseId"))) {
                            session.setAttribute("tabBaseId", tabBaseId);
                        }
                        // 하위 탭 메뉴 : 상위 아이디 세션 설정
                        if (session.getAttribute("tabUpperId") == null || !java.util.Objects.equals(tabUpperId, session.getAttribute("tabUpperId"))) {
                            session.setAttribute("tabUpperId", tabUpperId);
                        }
                        // 현재 메뉴 아이디
                        if (session.getAttribute("currMenuId") == null || !java.util.Objects.equals(menuId, session.getAttribute("currMenuId"))) {
                            session.setAttribute("currMenuId", menuId);
                        }		
						
						} else {
                            // 상위 탭 메뉴 : 상위 아이디 세션 설정
                            if (session.getAttribute("tabBaseId") == null || !java.util.Objects.equals(menuInfo.get("menuId"), session.getAttribute("tabBaseId"))) {
                                session.setAttribute("tabBaseId", menuInfo.get("menuId"));
                            }
                            // 하위 탭 메뉴 : 상위 아이디 세션 설정
                            if (session.getAttribute("tabUpperId") != null) {
                                session.setAttribute("tabUpperId", null);
                            }
                            // 현재 메뉴 아이디
                            if (session.getAttribute("currMenuId") == null || !java.util.Objects.equals(menuId, session.getAttribute("currMenuId"))) {
                                session.setAttribute("currMenuId", menuId);
                            }
							/** 탭 상위 메뉴 아이디 설정 ( TAB 메뉴 매칭 목적 ) 종료 */
						}
						
						/** 최상위 메뉴 아이디 설정 : baseMenuId ( LEFT, HEADER 매칭 ) */
						String baseMenuId = null;
						
						// 최상위 메뉴조회
						if(menuInfo.get("menuLevel").equals("1")){
							baseMenuId = ""+menuInfo.get("menuId");
						// 2차메뉴
						} else if(menuInfo.get("menuLevel").equals("2")) {
							baseMenuId = ""+menuInfo.get("upperMenuId");
						// 3차메뉴
						} else if (menuInfo.get("menuLevel").equals("3")) {
							paramMap.put("menuId", menuInfo.get("upperMenuId"));
							try {
								menuInfo = commonService.selectMap("sch_mn_menu.selectMenuInfo", paramMap.getMap());
							} catch (SQLException | IOException e) {
				  				CommonLog.debug(e, this.getClass(), "preHandle");
				  			}
							if(menuInfo!=null){
								baseMenuId = ""+menuInfo.get("upperMenuId");
								upperMenuNm = (String)menuInfo.get("upperMenuNm")+"-"+upperMenuNm;
							}
						// 4차메뉴
						} else if (menuInfo.get("menuLevel").equals("4")) {
							paramMap.put("menuId", menuInfo.get("menuId"));
							try {
								menuInfo = commonService.selectMap("sch_mn_menu.selectFourthBaseMenuId", paramMap.getMap());
							} catch (SQLException | IOException e) {
				  				CommonLog.debug(e, this.getClass(), "preHandle");
				  			}
							if(menuInfo!=null){
								baseMenuId = ""+menuInfo.get("upperMenuId");
							}
							
						// 5차메뉴	
						} else {
							paramMap.put("menuId", menuInfo.get("menuId"));
							try {
								menuInfo = commonService.selectMap("sch_mn_menu.selectFifithBaseMenuId", paramMap.getMap());
							} catch (SQLException | IOException e) {
				  				CommonLog.debug(e, this.getClass(), "preHandle");
				  			}
							if(menuInfo!=null){
								baseMenuId = ""+menuInfo.get("upperMenuId");
							}
						}if (session.getAttribute("tabBaseId") == null || !java.util.Objects.equals(tabBaseId, session.getAttribute("tabBaseId"))) {
                            session.setAttribute("tabBaseId", tabBaseId);
                        }
						if (session.getAttribute("baseMenuId") == null || !java.util.Objects.equals(baseMenuId, session.getAttribute("baseMenuId"))) {
                            session.setAttribute("baseMenuId", baseMenuId);
                        }
                        /** 최상위 메뉴 아이디 설정 : baseMenuId 종료 */
                        if (request.getAttribute("upperMenuNm") == null || !java.util.Objects.equals(upperMenuNm, request.getAttribute("upperMenuNm"))) {
                            request.setAttribute("upperMenuNm", upperMenuNm);
                        }
					}else{
						if (request.getAttribute("menuTitle") == null || !java.util.Objects.equals(menuNm, request.getAttribute("menuTitle"))) {
                            request.setAttribute("menuTitle", menuNm);
                        }
					}
				}
				
				// 메뉴 경로 확인 및 갱신
				String menuLoc = "";
				
				CommonMap paramMap = new CommonMap();
				paramMap.put("paramUseAt", "Y");
				paramMap.put("sysId", reqUriArr[1]);
				
				if(!SystemInfo.menuInitAt()){
					SystemInfo.initMenuInfo();
					try {
						List menuList = commonService.selectList("sch_mn_menu.selectMenuList", paramMap.getMap());
						SystemInfo.addMenuInfo(menuList, menuId);
						menuLoc = SystemInfo.getMenuInfo(reqUriArr[1],menuId);
						request.setAttribute(reqUriArr[1]+"_"+menuId+"_menuLoc", menuLoc);
					} catch (IOException e) {
						log.debug(" SystemBaseInterceptor[postHandle] IOException : "+e.getMessage());
					} catch (SQLException e) {
						log.debug(" SystemBaseInterceptor[postHandle] SQLException: "+e.getMessage());
					}
				} else {
					menuLoc = SystemInfo.getMenuInfo(reqUriArr[1],menuId);
					if(menuLoc.equals("!reset") || menuLoc.equals("!empty") ){
						if(menuLoc.equals("!reset") ){
							SystemInfo.initMenuInfo();
						}
						
						try {
							List menuList = commonService.selectList("sch_mn_menu.selectMenuList", paramMap.getMap());
							SystemInfo.addMenuInfo(menuList, menuId);
							menuLoc = SystemInfo.getMenuInfo(reqUriArr[1],menuId);
							request.setAttribute(reqUriArr[1]+"_"+menuId+"_menuLoc", menuLoc);
						} catch (IOException e) {
							log.debug(" SystemBaseInterceptor[postHandle] IOException : "+e.getMessage());
						} catch (SQLException e) {
							log.debug(" SystemBaseInterceptor[postHandle] SQLException: "+e.getMessage());
						}
					} else {
						request.setAttribute(reqUriArr[1]+"_"+menuId+"_menuLoc", menuLoc);
					}
				}
			}
		}
		
		// 시스템 정보 설정 
		try {
			// 시스템 로그 등록 시 사용불가 절대 주석풀지 마시오.2018-12-24
			//AddonWebUtil.autoBackupAndWriteFileText("/sys", "sysLog", "["+AddonUtil.getDateTime1()+" ("+AddonWebUtil.getPublicIpByUser(request)+")] "+request.getRequestURL().toString(),500);

			// 로그인 정보 체크
			if(reqUriArr!=null && reqUriArr.length>1 && reqUriArr[1]!=null && !reqUri.equals("/cv/cvplView/save.do")){
				String tmpSysId = reqUriArr[1];
				// 최초 진입시 SSO Check 추가
				/*if(!Objects.toString(Globals.DEV_MODE,"").equals("local") && !tmpSysId.equals("common") && !tmpSysId.equals("WEB-INF") && !tmpSysId.equals("apple") && !tmpSysId.equals("api")){
					Map<String, Object> memberInfo = SystemSchSessionInfo.getSessionUserInfo(request, reqUriArr[1]);
					String checkSSO = (String)session.getAttribute(checkSysId+"_SSO_CHECK_YN");
					if(memberInfo==null && checkSSO == null) {
						String ssoCallUrl = request.getRequestURL().toString();
						String queryStr = request.getQueryString();
						
						// 추후 SSO 체크 불필요한 항목이 있을 경우를 위해 남겨둠
						if(queryStr == null || !queryStr.contains("checkSSO=Y")) {
							if(queryStr != null) {
								ssoCallUrl = ssoCallUrl +"?"+queryStr;
							}
							
							session.setAttribute("REFERER_SYSID", tmpSysId); // sso 체크후 돌아갈 sysId
							session.setAttribute("CERTI_CALLURL", ssoCallUrl); // sso 체크후 돌아갈 페이지 설정
							session.setAttribute(checkSysId+"_SSO_CHECK_YN", "Y");
							response.sendRedirect("/sso/agentInitProc.jsp");
							return false;
						}
					}
				}*/
				
				if(!tmpSysId.equals("common") && !tmpSysId.equals("WEB-INF") && !tmpSysId.equals("sso")){
					// 방문통계
					//String visitStatInsLog = (String)session.getAttribute(session.getId()+"_visitStatInsLog_"+tmpSysId);
					String visitStatInsLog = (String)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_visitStatInsLog_"+tmpSysId);
					if(visitStatInsLog==null || !visitStatInsLog.equals("excuted")){
						Map<String,String> visitMap = new HashMap<String,String>();
						visitMap.put("sysId", tmpSysId);
						visitMap.put("visitIp", CommonUtil.getPublicIpByUser(request));
						visitMap.put("visitBrwsr", CommonUtil.getBrwsr(request));
						visitMap.put("visitBrwsrVer", CommonUtil.getBrwsrVer(request));
						visitMap.put("visitOs", CommonUtil.getOs(request));
						visitMap.put("visitOsVer", CommonUtil.getOsVer(request));
						visitMap.put("visitTrmnl", CommonUtil.getTrmnl(request));
						visitMap.put("visitConectUrl", Objects.toString(request.getRequestURL(), ""));
						visitMap.put("visitReferUrl", CommonUtil.getRefer(request));
						visitMap.put("sessionId", session.getId());
						
						commonService.insertQuery("sch_st_visit.insertVisitInfo", visitMap);
						//session.setAttribute(session.getId()+"_visitStatInsLog_"+tmpSysId, "excuted");
						if (session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_visitStatInsLog_"+tmpSysId) == null
						        || !java.util.Objects.equals("excuted", session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_visitStatInsLog_"+tmpSysId))) {
						    session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_visitStatInsLog_"+tmpSysId, "excuted");
						}
					}
					
					Map SSsysInfo = SystemSchSessionInfo.getSystemInfo(tmpSysId);
					if(SSsysInfo == null){
						//SSsysInfo = (Map)session.getAttribute(session.getId()+"_SSsysInfo_"+tmpSysId);
						SSsysInfo = (Map)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSsysInfo_"+tmpSysId);
					} else {
						session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSsysInfo_"+tmpSysId, SSsysInfo);
					}
					
					// 세션에 시스템 정보가 없거나 다른 시스템정보일때
					if(SSsysInfo == null || (SSsysInfo != null && SSsysInfo.get("sysId")!= null && !SSsysInfo.get("sysId").equals(tmpSysId))){
						// 시스템 정보 저장
						Map<String,String> paramMap = new HashMap<String,String>();
						paramMap.put("sysId", tmpSysId);
						SSsysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", paramMap);
						
						if(SSsysInfo!=null && !SSsysInfo.isEmpty()){
							//session.setAttribute(session.getId()+"_SSsysInfo_"+tmpSysId, SSsysInfo);
							session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSsysInfo_"+tmpSysId, SSsysInfo);
							request.setAttribute("htmlTitle", SSsysInfo.get("sysNm")); // 사이트 명칭 저장
							
						}
						// 컨텍스트 저장
						if (session.getAttribute("ctx") == null || !tmpSysId.equals(session.getAttribute("ctx"))) {
						    session.setAttribute("ctx", tmpSysId);
						}
					} else if((SSsysInfo != null) && (SSsysInfo.get("sysNm")!= null) && !java.util.Objects.equals(SSsysInfo.get("sysNm"), request.getAttribute("htmlTitle"))) {
						request.setAttribute("htmlTitle", SSsysInfo.get("sysNm")); // 사이트 명칭 저장	
					
						
					}
					
					//웹빌더 관련 정보
					if(SSsysInfo != null && Objects.toString(SSsysInfo.get("webUseAt"),"").equals("Y")) {
						if(session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_wbTemplatInfo_"+tmpSysId) == null) {
							Map<String,String> paramMap = new HashMap<String,String>();
							paramMap.put("sysId", (String) SSsysInfo.getOrDefault("sysId", tmpSysId));
							SSsysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", paramMap);
							
							Map<String, Object> wbTemplatInfo = commonService.selectMap("sch_web_builder.selectTmplatInfo", paramMap);
							session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_wbTemplatInfo_"+tmpSysId, wbTemplatInfo);
							
						}
					}
					
					// 시스템 운영상태 확인
					if(SSsysInfo.get("sysSttus")!=null){
						String sysSttus = Objects.toString(SSsysInfo.get("sysSttus"), "");
						if(sysSttus.equals("S")){
							// 재확인
							Map<String,String> paramMap = new HashMap<String,String>();
							paramMap.put("sysId", tmpSysId);
							Map newSysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", paramMap);
							if(newSysInfo!=null && newSysInfo.get("sysSttus") !=null ){
								if(newSysInfo.get("sysSttus").equals("S")){
									ModelAndView modelAndView = new ModelAndView("nfu/sch/ap/sm/sysStop");
									throw new ModelAndViewDefiningException(modelAndView);
								} else if(newSysInfo.get("sysSttus").equals("D")){
									ModelAndView modelAndView = new ModelAndView("nfu/sch/ap/sm/sysDelete");
									throw new ModelAndViewDefiningException(modelAndView);
								}
							} else {
								ModelAndView modelAndView = new ModelAndView("nfu/sch/ap/sm/sysStop");
								throw new ModelAndViewDefiningException(modelAndView);
							}
						} else if(sysSttus.equals("D")){
							// 재확인
							Map<String,String> paramMap = new HashMap<String,String>();
							paramMap.put("sysId", tmpSysId);
							Map newSysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", paramMap);
							if(newSysInfo!=null && newSysInfo.get("sysSttus") !=null ){
								if(newSysInfo.get("sysSttus").equals("S")){
									ModelAndView modelAndView = new ModelAndView("nfu/sch/ap/sm/sysStop");
									throw new ModelAndViewDefiningException(modelAndView);
								} else if(newSysInfo.get("sysSttus").equals("D")){
									ModelAndView modelAndView = new ModelAndView("nfu/sch/ap/sm/sysDelete");
									throw new ModelAndViewDefiningException(modelAndView);
								}
							} else {
								ModelAndView modelAndView = new ModelAndView("nfu/sch/ap/sm/sysDelete");
								throw new ModelAndViewDefiningException(modelAndView);
							}
						}
					}
					
					// 추가된 학교에 대한 추가 파라메터 예외처리 2019-06-11 - 20190804오픈으로 주석
					/*if(tmpSysId !=null && (tmpSysId.equals("gnubs-h") || tmpSysId.equals("gnubs-m") || tmpSysId.equals("jinjubs-p"))){
						boolean sessionValueCheck = true; 
						String ntl = "";
						String SSsysNtl = "";
						if(SSsysInfo !=null){
							ntl = AddonUtil.nvlEmpty(request.getParameter("ntl")+"") ;
							if(ntl.equals("")){
								SSsysNtl = (String) session.getAttribute("SSsysNtl_"+tmpSysId);
								ntl = AddonUtil.nvlEmpty(SSsysNtl);
								sessionValueCheck = false;
							}
						}
						if(ntl.equals("aditSchool")){
							if(sessionValueCheck){
								session.setAttribute("SSsysNtl_"+tmpSysId, ntl);
							}
						}else{
							ModelAndView modelAndView = new ModelAndView("nfu/sch/ap/sm/sysStop");
							throw new ModelAndViewDefiningException(modelAndView);
						}
					}
					*/
				}
			}
			
		} catch (IOException e) {
			log.debug(" SystemBaseInterceptor[postHandle] IOException : "+e.getMessage());
		} catch (SQLException e) {
			log.debug(" SystemBaseInterceptor[postHandle] SQLException: "+e.getMessage());
		} 
		
		

		// 메뉴수정 이력등록
		if(reqUri!=null && reqUri.equals("/apple/mn/menu/updateMenuInfoAjax.do")){
			Map memInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
			//String sqlId = request.getParameter("sqlId");
			//if(sqlId !=null && sqlId.equals("sch_mn_menu.updateMenuInfo") && memInfo != null){
			if(memInfo != null){
				Map<String,String> paramMap = new HashMap<String,String>();
				String menuId = request.getParameter("menuId");
				paramMap.put("histTy", "U");
				paramMap.put("histUserId", ""+memInfo.get("mberId"));
				paramMap.put("histUserNm", ""+memInfo.get("mberNm"));
				paramMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
				paramMap.put("menuId", menuId);
				if(menuId != null && !menuId.equals("")){
		  			try {
		  				String histGroupSeq = (String)commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
		  				paramMap.put("histGroupSeq", histGroupSeq);
						commonService.insertQuery("sch_fr_system.insertMenuHistInfo", paramMap);
					} catch (IOException e) {
						log.debug(" SystemBaseInterceptor[postHandle] IOException : "+e.getMessage());
					} catch (SQLException e) {
						log.debug(" SystemBaseInterceptor[postHandle] SQLException: "+e.getMessage());
					}
				}
	  			paramMap = null;
			}
		}
		
		// 메뉴삭제 이력등록
		if(reqUri!=null && reqUri.equals("/apple/mn/menu/deleteMenuInfo.do")){
			Map memInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
			if(memInfo != null){
				Map<String,String> paramMap = new HashMap<String,String>();
				String menuId = request.getParameter("menuId");
				paramMap.put("histTy", "D");
				paramMap.put("histUserId", ""+memInfo.get("mberId"));
				paramMap.put("histUserNm", ""+memInfo.get("mberNm"));
				paramMap.put("histUserIp", CommonUtil.getPublicIpByUser(request));
				paramMap.put("menuId", menuId);
				
				if(menuId != null && !menuId.equals("")){
					try {
						String histGroupSeq = (String)commonService.selectObject("sch_fr_system.selectSeqHistGroupSeq", null);
						paramMap.put("histGroupSeq", histGroupSeq);
						commonService.insertQuery("sch_fr_system.insertMenuHistInfo", paramMap);
		  			} catch (IOException e) {
						log.debug(" SystemBaseInterceptor[postHandle] IOException : "+e.getMessage());
					} catch (SQLException e) {
						log.debug(" SystemBaseInterceptor[postHandle] SQLException: "+e.getMessage());
					}
				}
	  			paramMap = null;
			}
		}

		//홈페이지 정보( FOOTER 정보 ) 설정 
		String hmpgSysId = reqUriArr[1];
		//if(session.getAttribute(session.getId()+"_SShmpgInfo_"+hmpgSysId) == null){
		if(session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SShmpgInfo_"+hmpgSysId) == null){
			Map<String,String> paramMap = new HashMap<String,String>();
			paramMap.put("sysId", hmpgSysId);
			try {
				Map hmpgInfo = commonService.selectMap("sch_hi_hmpgInfo.selectHmpgInfo", paramMap);
				if (hmpgInfo != null){
					//session.setAttribute(session.getId()+"_SShmpgInfo_"+paramMap.get("sysId"), hmpgInfo);
					session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SShmpgInfo_"+paramMap.get("sysId"), hmpgInfo);
				}
			} catch (IOException e) {
				log.debug(" SystemBaseInterceptor[postHandle] IOException : "+e.getMessage());
			} catch (SQLException e) {
				log.debug(" SystemBaseInterceptor[postHandle] SQLException: "+e.getMessage());
			}
		}
		
		Map<String,String> paramMap = new HashMap<String,String>();
	
		
		if(reqUriArr!=null && reqUriArr.length>1 && reqUriArr[1]!=null ){
			String tmpSysId = reqUriArr[1];
			if(!tmpSysId.equals("common") && !tmpSysId.equals("WEB-INF") && !tmpSysId.equals("sso")){
				paramMap.put("sysId", tmpSysId);
				String strTodayCount = AddonUtil.nvlEmpty(""+session.getAttribute("todayCount"));
				String strTotalCount = AddonUtil.nvlEmpty(""+session.getAttribute("totalCount"));
				
				// 방문자 수 쿼리
				if(strTodayCount.equals("")) {
					//금일 방문자 통계
					Object result = commonService.selectObject("sch_st_visit.getTodayVisit", paramMap);
					
					if(result != null) {
						strTodayCount = result.toString();
					}

					session.setAttribute("todayCount",strTodayCount);
				}
				
				if(strTotalCount.equals("")) {
					// 전체 방문자 통계
					 Object result = commonService.selectObject("sch_st_visit.getTotalVisit", paramMap);
					 
					 if(result != null) {
						 strTotalCount = result.toString();
					 }
					 
					 session.setAttribute("totalCount",strTotalCount);
				}
			}
		}
	   
		
	    //학년코드 조회
//				paramMap.put("cmmnCode", "clasGradeCode");
	    //List clasList = commonService.selectList("sch_cd_cmmncode.selectGradeCode", paramMap);
	    //request.setAttribute("clasList", clasList);
	    
		//session.setAttribute("ssId", session.getId());
		if (session.getAttribute("ssId") == null) {
		    session.setAttribute("ssId", SystemSchSessionInfo.getSessionId(request));
		}
		
		paramMap.clear();
		
		if(AddonUtil.nvlEmpty(hmpgSysId).equals("help")){
			paramMap.put("sysId", hmpgSysId);
			//특정게시판에 대한  조건에 대한 메뉴 리스트 표시
			paramMap.put("bbsId", "5035642");
			
			Map userInfo = (Map)SystemSchSessionInfo.getSessionUserInfo(request, hmpgSysId);
			Map sysInfo = commonService.selectMap("sch_sm_sys.selectSysInfo", paramMap);
			if(userInfo !=null && sysInfo !=null){
	     	    // 게시판 정보 조회
	            Map bbsInfo = commonService.selectMap("sch_bm_bbs.selectBbsInfo", paramMap);
	            Map bbsAuth = commonService.selectMap("sch_bm_bbs.selectBbsAuthor", paramMap);
	            if(bbsInfo != null && bbsAuth != null){
		            // 게시판 용도 조회
		            String bbsPrpos = AddonUtil.nvlEmpty(""+bbsInfo.get("bbsPrpos"));
		            // 사용자 정보 조회
		            if(CommonAuth.hasBbsAuth(userInfo, bbsAuth, sysInfo, "listAuthor", bbsPrpos,request)){
		            	request.setAttribute("exclBbsListAuth", "Y");
		            }
	            }
			}
		}
		
		return true;
	}
	
	private boolean authinserceptor(HttpServletRequest request,String sysID) {
		Map memInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
		//관리 홈페이지 시스템 정보 호출
		Map SSmanageSysInfo = (Map) SystemSchSessionInfo.getSessionInfo(request, "SSmanageSysInfo");
		String sysId = "";
		String insttCode = "";
		boolean returnValue = false;
				if (memInfo != null && !memInfo.isEmpty() && memInfo.get("mberId")!=null) {
			sysId = (String) memInfo.get("sysId");
			if(SSmanageSysInfo !=null){
				sysId = (String)SSmanageSysInfo.get("sysId");
				insttCode = (String) SSmanageSysInfo.get("insttCode");
			}
			// 접근제어
			if (globalsProperties.getProperty("Globals.acsUse") != null) {
				String acsUse = globalsProperties.getProperty("Globals.acsMinwonUse");
				
				if (acsUse != null && acsUse.equals("Y") && !(insttCode.contains("TEST"))) {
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
//				    	 속도향상을 위해 세션에 저장한 아이피 체크정보로 통과유무 확인
				    	if(privateSaveIp.equals(usrIP) && privateSaveIpSessionId.equals(SystemSchSessionInfo.getSessionId(request))){
				    		return true;
			    	}
	    	
						
						accMap.put("srchSysId", sysID);
				    	// 단일아이피 정보획득
				    	accResultCount = commonService.selectList("sch_ac_acs.selectAcsCheck", accMap).size();
				    	System.out.println("* accResultCount = " + Objects.toString(accResultCount, "empty"));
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
						paramMap.put("sysId", sysID);
						if (!ipFalse && accResultCount == 0 && !bnAccResult) {
							//접근제어 이력등록(실패시)
							paramMap.put("accesTy","N");
							if(!accesNo.equals("")){
								commonService.insertQuery("sch_ac_acshist.insertMberAccesInfo", paramMap);
							}
							
							returnValue = false;				
							
						}else{
							paramMap.put("accesTy","Y");
							returnValue = true;	
							
							// 속도향상을 위한 아이피체크 정보저장
							privateSaveIpInfo = usrIP+"#"+SystemSchSessionInfo.getSessionId(request);
							session.setAttribute("privateSaveIpInfo",privateSaveIpInfo);
						}
					} catch (IOException | SQLException e1) {
						log.debug("AuthenticInterceptor[preHandle] " + e1.getClass().getName() + " " + e1.getMessage());
					}
				}
			}
		}
		return returnValue;
		// TODO Auto-generated method stub
		
	}

	// 메뉴리스트 자동보정
	public List getAutoMenuListPc(CommonMap paramMap) throws IOException, SQLException
	{
		ArrayList<Map> getAutoMenuList = new ArrayList();
		List select1LevelMenuList = commonService.selectList("sch_fr_system.select1LevelMenuList", paramMap.getMap());
		for(int i=0; i<select1LevelMenuList.size(); i++){
			Map<String,String> select1LevelMenuInfo = (Map)select1LevelMenuList.get(i);
			paramMap.put("menuId", select1LevelMenuInfo.get("menuId"));        //
			List select1LevelSlaveMenuList = commonService.selectList("sch_fr_system.select1LevelSlaveMenuListPc", paramMap.getMap());
			for(int j=0; j<select1LevelSlaveMenuList.size(); j++){
				Map<String,String> select1LevelSlaveMenuInfo = (Map)select1LevelSlaveMenuList.get(j);
				getAutoMenuList.add(select1LevelSlaveMenuInfo);
			}
		}
		return getAutoMenuList;
	}
	public List getAutoMenuListMobile(CommonMap paramMap) throws IOException, SQLException
	{
		ArrayList<Map> getAutoMenuList = new ArrayList();
		List select1LevelMenuList = commonService.selectList("sch_fr_system.select1LevelMenuList", paramMap.getMap());
		for(int i=0; i<select1LevelMenuList.size(); i++){
			Map<String,String> select1LevelMenuInfo = (Map)select1LevelMenuList.get(i);
			paramMap.put("menuId", select1LevelMenuInfo.get("menuId"));        //
			List select1LevelSlaveMenuList = commonService.selectList("sch_fr_system.select1LevelSlaveMenuList", paramMap.getMap());
			for(int j=0; j<select1LevelSlaveMenuList.size(); j++){
				Map<String,String> select1LevelSlaveMenuInfo = (Map)select1LevelSlaveMenuList.get(j);
				getAutoMenuList.add(select1LevelSlaveMenuInfo);
			}
		}
		return getAutoMenuList;
	}
	
	// URI정보 보정
	public String getConverterURI(String reqUri){
		String modUri = reqUri;
		boolean modUriCheck = true;
		if(modUri.length()>2){
			while(modUriCheck && modUri.substring(1,2).equals("/")){
				modUri = "/"+modUri.substring(2,modUri.length());
				if(modUri.length()<2){
					modUriCheck = false;
				}
			}
		}
		return modUri;
	}
	
	// 시스템정보체크 불필요 uri 체크
	public boolean getPassUri(String reqUri){
		if(reqUri == null) {
			return false;
		}

		// uri 비교하여 처리
		if( reqUri.contains("index.do") 
				|| reqUri.contains("nfu.do") 
				|| reqUri.contains("builderTemplates.do") 
				|| reqUri.contains("/builder/")
				|| reqUri.contains("receiveDideoNET.do")
				|| reqUri.contains("/api/zipcode.do")
				|| reqUri.contains("/ntt/api/")
				|| reqUri.contains("/common/api/fileDownload.do")
				|| reqUri.contains("/common/nttFileUpload.do")
				|| reqUri.contains("/common/nttFileCheckForSynap.do")
				|| reqUri.contains("/common/nttFileDownloadForSynap.do")
				|| reqUri.contains("/common/nttFileDownload.do")
				|| reqUri.contains("/common/nttImgFileDownload.do")
				|| reqUri.contains("/common/nttImgThumbFileDownload.do")
				|| reqUri.contains("/common/nttVODFileDownload.do")
				|| reqUri.contains("/lo/login/loginProc.do")
				|| reqUri.contains("/atchfileSynap.do")
				|| reqUri.contains("/link/selectLinkList.do")
				|| reqUri.contains("/common/cvCvplFileCheckForSynap.do")
				|| reqUri.contains("/common/cvCvplFileDownloadForSynap.do")
			) {
			return true;
		}

		return false;
	}
}

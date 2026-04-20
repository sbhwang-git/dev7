<%@page import="java.io.File"%>
<%@page import="egovframework.nfu.utlsch.CommonGlobals"%>
<%@page import="java.text.DecimalFormat"%>
<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@page	import="egovframework.nfu.utlsch.SystemInfo"%>
<%@page	import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page	import="egovframework.nfu.utlsch.CommonAuth"%>
<%@page	import="egovframework.nfu.utlsch.SystemSchSessionInfo"%>
<%@page	import="java.util.Map"%>
<%@page	import="egovframework.nfu.utlsch.AddonWebUtil"%>
<%@page	import="egovframework.nfu.co.lo.web.loLoginVO"%>
<%@page import = "java.net.InetAddress"%>

<%
	// 문서 수집에 관한 설정
	String getherCheck = "5";
	String getherType = "";
	// 전체허용
	if(getherCheck.equals("1")){
		getherType = "<meta name=\"Robots\" content=\"ALL\"/>";
	}
	// 현재 문서 수집 O 현재문서 내의 링크된 문서 수집 O
	else if(getherCheck.equals("2")){
		getherType = "<meta name=\"Robots\" content=\"index,follow\"/>";
	}
	// 현재 문서 수집 X 현재문서 내의 링크된 문서 수집 O
	else if(getherCheck.equals("3")){
		getherType = "<meta name=\"Robots\" content=\"noindex,follow\"/>";
	}
	// 현재 문서 수집 O 현재문서 내의 링크된 문서 수집 X(기본값)
	else if(getherCheck.equals("4")){
		getherType = "<meta name=\"Robots\" content=\"index,nofollow\"/>";
	}
	// 현재 문서 수집 X 현재문서 내의 링크된 문서 수집 X 
	else if(getherCheck.equals("5")){
		getherType = "<meta name=\"Robots\" content=\"noindex,nofollow\"/>";
	}
	
	// 시스템정보획득
	String urlStatus = AddonUtil.nvlEmpty(""+request.getAttribute("javax.servlet.forward.request_uri"));
	String[] reqUrlStatus = AddonUtil.GetStringEleFromString(urlStatus, "/");
	String reqSysId = AddonUtil.nvlEmpty(""+reqUrlStatus[1],"");
	String urlParam = AddonUtil.nvlEmpty(""+request.getQueryString());
	 
	if(reqSysId.equals("kbh2003-h") || reqSysId.equals("dreameon")){
		getherType = "<meta name=\"robots\" content=\"index,follow\"/>";
	}
	// 이전페이지URL정보조회
	String beforeURL = AddonUtil.nvlEmpty((String)request.getHeader("referer"));
	// 이전페이지정보가 존재할경우
	if(!beforeURL.equals("")){
		// 이전페이지정보가 로그인페이지이외일 경우 세션에 저장하여 이전페이지정보를 상실하거나 재호출시 로그인페이지일 경우 재사용
		if(!AddonUtil.find(beforeURL, "/"+reqSysId+"/lo/login/loginProc.do") && !AddonUtil.find(beforeURL, "/"+reqSysId+"/lo/login/login.do")
				&& !AddonUtil.find(beforeURL, "/"+reqSysId+"/common/certification.do")
				&& !AddonUtil.find(beforeURL, "/"+reqSysId+"/lo/login/certiSuccess.do")
				&& !AddonUtil.find(beforeURL, "/"+reqSysId+"/sb/sbscrb/selectSbscrbInfo.do")
			){
			session.setAttribute(reqSysId+"retrnURL",beforeURL);
		}
		// 이전페이지 정보가 로그인페이지일 경우 세션에 저장해둔 이전페이지정보로 대체하거나 세션에도 값이 없는 경우에는 해당시스템의 메인페이지 이동URL을 획득한다.
		else{
			beforeURL = AddonUtil.nvlEmpty((String)session.getAttribute(reqSysId+"retrnURL"),"/"+reqSysId+"/main.do");
		}
	}else{
		// 이전페이지정보획득에 실패한경우 세션에 저장해둔 이전페이지정보로 이동하거나 세션에도 값이 없는 경우에는 해당시스템의 메인페이지 이동URL을 획득한다.
		beforeURL = AddonUtil.nvlEmpty((String)session.getAttribute(reqSysId+"retrnURL"),"/"+reqSysId+"/main.do");
	}
	String[] beforeUrlStatus = AddonUtil.GetStringEleFromString(beforeURL, "/");
	String beforeSysId = (String)AddonUtil.nvlEmpty(beforeUrlStatus[1],"");

	Map memInfo_apple = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
	Map memInfo = SystemSchSessionInfo.getSessionUserInfo(request, reqSysId);
	String mberId = "";
	// 학교홈페이지 회원가입정보
	String joinInfo = "N";
	String certiInfo = "N";
	if(memInfo != null && !memInfo.isEmpty()){
		mberId = AddonUtil.nvlEmpty(""+memInfo.get("mberId"));
		joinInfo = AddonUtil.nvlEmpty(""+memInfo.get("joinInfo"),"N");
		certiInfo = AddonUtil.nvlEmpty(""+memInfo.get("result"),"N");
	}
	
	Map SSsysInfo = null;
	// 주소정보
	String hiHmpginfoAdres = "";
	String hiHmpginfoTelno = "";
	String hiHmpginfoFxnum = "";
	String hiHmpginfoEmail = "";
	String tmplatId = "";
	String reqSysNm = "";
	String inVidoperBbsId = "";
	String inVidoperMenuId = "";
	String inIndvdlMenuId = "";
	String inIndvdlBbsId = "";
	// 기관코드(나이스코드동일)
	String insttCode = "";
	String transUseAt = "";
	if(!reqSysId.equals("")){
		SSsysInfo = (Map)SystemSchSessionInfo.getSystemInfo(reqSysId);
		String ssId = AddonUtil.nvlEmpty((String)session.getAttribute("ssId"));
		if(SSsysInfo == null){
			if(!ssId.equals("")){
				SSsysInfo = (Map)session.getAttribute(ssId+"_SSsysInfo_"+reqSysId);
			}
		}
		if(SSsysInfo != null){
			Map hiHmpgInfo = (Map)session.getAttribute(ssId+"_SShmpgInfo_"+reqSysId);
			if(hiHmpgInfo !=null){
				hiHmpginfoAdres = AddonUtil.nvlEmpty(""+hiHmpgInfo.get("hiHmpginfoAdres"));
				hiHmpginfoTelno = AddonUtil.nvlEmpty(""+hiHmpgInfo.get("hiHmpginfoTelno"));
				hiHmpginfoFxnum = AddonUtil.nvlEmpty(""+hiHmpgInfo.get("hiHmpginfoFxnum"));
				hiHmpginfoEmail = AddonUtil.nvlEmpty(""+hiHmpgInfo.get("hiHmpginfoEmail"));
			}
			reqSysNm = AddonUtil.nvlEmpty(""+SSsysInfo.get("sysNm"));
			transUseAt = AddonUtil.nvlEmpty(""+SSsysInfo.get("transUseAt"));
			tmplatId = AddonUtil.nvlEmpty(""+SSsysInfo.get("tmplatId"));
			insttCode = AddonUtil.nvlEmpty(""+SSsysInfo.get("insttCode"));
			inVidoperMenuId = AddonUtil.nvlEmpty(""+SSsysInfo.get("inVidoperMenuId"));
			inVidoperBbsId = AddonUtil.nvlEmpty(""+SSsysInfo.get("inVidoperBbsId"));
			inIndvdlMenuId = AddonUtil.nvlEmpty(""+SSsysInfo.get("inIndvdlMenuId"));
			inIndvdlBbsId = AddonUtil.nvlEmpty(""+SSsysInfo.get("inIndvdlBbsId"));
		}
		// 관리시스템
		if(reqSysId.equals("apple")){
			//관리 시스템 정보 호출
			Map SSmanageSysInfo = (Map) SystemSchSessionInfo.getSessionInfo(request, "SSmanageSysInfo");
			if(SSmanageSysInfo != null){
				String adminSystemSysId = ""+SSmanageSysInfo.get("sysId");
				String adminSystemSysNm = ""+SSmanageSysInfo.get("sysNm");
				String sysInsttGrad = ""+SSmanageSysInfo.get("insttGrad");
				request.setAttribute("sysInsttGrad", sysInsttGrad);
				if(!adminSystemSysNm.equals("")){
					reqSysNm = adminSystemSysNm;
				}
			}
		}
		if(reqSysNm.indexOf("_")>0){
			reqSysNm = reqSysNm.substring(reqSysNm.indexOf("_")+1,reqSysNm.length());
		}
	}
	 
	// 스킴(http,https)
	String scheme = AddonUtil.nvlEmpty(request.getScheme()); 
	// 서버정보
	String serverName = AddonUtil.nvlEmpty((String)request.getServerName());
	// 포트
	int serverPort = request.getServerPort();
	// 도메인정보(scheme제외)
	String serverNames = serverName;
	// 도메인정보
	String domainName = scheme+"://"+serverName;
	// 도메인정보 (http)
	String domainNameHttp = "http://"+serverName;
	// 도메인정보 (https)
	String domainNameHttps = "https://"+serverName;
	if(serverPort>80 && serverPort != 443){
		serverNames += ":"+serverPort;
		domainName += ":"+serverPort;
		domainNameHttp += ":"+serverPort;
		domainNameHttps += ":"+serverPort;
	}
	
	// 실서버/테스트서버 체크
	String realServerAt = "Y";
	if(serverName.startsWith("localhost") || serverName.startsWith("192.") || serverName.startsWith("1.222.57.68")){
		realServerAt = "N";
	}
	// 로그인링크정보
	String loginLinkUrl = "/sso/business.jsp";
//  String loginLinkUrl = "javascript:alert('통합로그인 서비스가 중지되오니 양해해주시기 바랍니다.\\n중단일시 : 2021. 8. 13 19:00 ~ 8.14 07:00 \\n경상남도교육청 연구정보원입니다.\\n문의전화 055-269-0774')";
// 	String 	loginLinkUrl = "/sso/business.do";
// 	String loginLinkUrl = "/"+reqSysId+"/sso/business.do";
	// 로그아웃링크정보
	String logoutLinkUrl = "/"+reqSysId+"/lo/login/logout.do";
	//String logoutLinkUrl = "/sso/logout.jsp";
	//String logoutLinkUrl = "/"+reqSysId+"/sso/logout.do";
	// 마이페이지링크정보
	String mypageLinkUrl = "";
	// 회원가입페이지링크정보
	String joinLinkUrl = "";
	// 학급홈페이지 오픈유무
	String schlHomepageServiceAt = "Y";
	// 실서버에서 해당시스템이 변경된경우 sso에서도 로그아웃처리)
	String sessionSysId = AddonUtil.nvlEmpty((String)session.getAttribute("ctx"));
	if(realServerAt.equals("Y") && !sessionSysId.equals(reqSysId) 
			&& !reqSysId.equals("apple") && !sessionSysId.equals("apple") && !beforeSysId.equals("apple")){
		// 잦은세션삭제로인한 로그아웃으로 작업지연됨 일단 주석처리함
		//session.setAttribute("ctx",reqSysId);
 		//out.println("<script>location.href='"+logoutLinkUrl+"'</script>");
	}

	// 테스트서버용 체크
	if(realServerAt.equals("N")){
		loginLinkUrl = "/"+reqSysId+"/lo/login/loginPageCl.do";
		logoutLinkUrl = "/"+reqSysId+"/lo/login/logout.do";
		domainNameHttps = domainNameHttp;
	}
	/* 통합로그인 도메인세션유지기능 미사용으로 주석 
	// 실서버용
	else{
		// 로그아웃정보체크
		// 이전도메인정보 획득
		String sso_logoutRealReturnDomnInfo = AddonUtil.nvlEmpty((String)session.getAttribute("sso_logoutRealReturnDomnInfo"));
		// 이전시스템정보 획득
		String sso_logoutRealReqSysId = AddonUtil.nvlEmpty((String)session.getAttribute("sso_logoutRealReqSysId"));
		// 로그아웃 정보가 존재할 경우 이전 시스템으로 이동
		if(!sso_logoutRealReturnDomnInfo.equals("") && !sso_logoutRealReqSysId.equals("")){
			session.setAttribute("sso_logoutRealReturnDomnInfo",null);
			session.setAttribute("sso_logoutRealReqSysId",null);
			//out.println("<script>location.href = '"+sso_logoutRealReturnDomnInfo+"/"+sso_logoutRealReqSysId+"/main.do';</script>");
			request.setAttribute("sso_logout_info","location.href = '"+sso_logoutRealReturnDomnInfo+"/"+sso_logoutRealReqSysId+"/main.do';");
		}
		// 로그인시도정보체크
		// 이전도메인정보 획득
		String sso_realReturnDomnInfo = AddonUtil.nvlEmpty((String)session.getAttribute("sso_realReturnDomnInfo"));
		// 이전시스템정보 획득
		String sso_realReqSysId = AddonUtil.nvlEmpty((String)session.getAttribute("sso_realReqSysId"));
		// 로그인 정보가 존재할 경우 이전 시스템으로 이동
		if(!sso_realReturnDomnInfo.equals("") && !sso_realReqSysId.equals("")){
			session.setAttribute("sso_realReturnDomnInfo",null);
			session.setAttribute("sso_realReqSysId",null);
			//out.println("<script>location.href = '"+sso_realReturnDomnInfo+"/"+sso_realReqSysId+"/main.do';</script>");
			request.setAttribute("sso_login_info","location.href = '"+sso_realReturnDomnInfo+"/"+sso_realReqSysId+"/main.do';");
		}
	}
	*/
	
	// 회원가입정보 보정
	if(memInfo != null && !memInfo.isEmpty()){
		// 회원승인대기중인 경우 회원타입을 임의로 보정하여 접근권한을 사용하지 못하도록 제한 
		if(!mberId.equals("") && joinInfo.equals("H")){
			String mberTy = AddonUtil.nvlEmpty(""+memInfo.get("mberTy"));
			if(!mberTy.equals("99")){
				loLoginVO loginVO = (loLoginVO)session.getAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+reqSysId);
				Map<String, Object> userInfo = loginVO.getRetUserInfo();
				userInfo.put("mberTy","99");
				loginVO.setRetUserInfo(userInfo);
				session.setAttribute(SystemSchSessionInfo.getSessionId(request)+"_SSmberInfo_"+reqSysId,loginVO);
			}
		}
		// 회원가입정보가 없는 경우 회원가입버튼 생성
		// 본인인증,회원승인대기중 제외
		if(certiInfo.equals("CERTI/IPIN") || certiInfo.equals("CERTI/PHONE") || joinInfo.equals("H")){
			joinLinkUrl = "";
			mypageLinkUrl = "";
		}else if(joinInfo.equals("N")){
			joinLinkUrl = domainNameHttps+"/"+reqSysId+"/sb/sbscrb/insertSbscrbInfo02.do";
// 			joinLinkUrl = domainNameHttp+"/"+reqSysId+"/sb/sbscrb/insertSbscrbInfo02.do";
		}
		// 회원가입정보가 있는 경우 마이페이지버튼 생성
		else{
			mypageLinkUrl = domainNameHttps+"/"+reqSysId+"/sb/sbscrb/selectSbscrbInfo.do";
// 			mypageLinkUrl = domainNameHttp+"/"+reqSysId+"/sb/sbscrb/selectSbscrbInfo.do";
		}
	}else{
		// 비로그인시에도 회원가입버튼 생성
		joinLinkUrl = domainNameHttps+"/"+reqSysId+"/sb/sbscrb/insertSbscrbInfo02.do";
// 		joinLinkUrl = domainNameHttp+"/"+reqSysId+"/sb/sbscrb/insertSbscrbInfo02.do";
	}
	
	// 실서버만 구동되도록 설정 - 미사용

    
	// URL 정보
	// 홈페이지 명 ALT
	String commonHomepageNameAlt = reqSysNm+"";
	// 홈페이지 명 TITLE
	String commonHomepageNameTitle = reqSysNm+"";
	// 경상남도 학교통합홈페이지
	String commonReqCneUrl = "/cne/main.do";
	// 국가상징 알아보기
	String commonReqTaegeukgiUrl = "http://www.mois.go.kr/frt/sub/sch/popup/p_taegugki_banner/screen.do";
	// 사이트맵
	String commonReqSitemapUrl = "/"+reqSysId+"/sitemap.do";
	
	// 검색액션주소
	String searchUrl = "https://search.cne.go.kr/sch/front/Search.jsp";
	//searchUrl = "javascript:alert('서비스 점검중입니다.');";
	String searchTarget = "_blank";
	//searchTarget = "_self";
	
	// 메인홈페이지 액션정보
	String mainAction = "/"+reqSysId+"/main.do";
	String mngUrl = CommonGlobals.getProperty("Globals.mngUrl");
	
	//String adminLinkUrl = mngUrl+ "/apple/main.do";
	//관리자 체크 페이지 변경
	String adminLinkUrl = mngUrl+ "/" + reqSysId + "/lo/login/mngLogin.do";
	// 해더상단라인로그인상태관리자추가정보
	String headerTopLineLoginAdminAddInfo = "<li id='mngLogin'><a href=\""+adminLinkUrl+"\" target=\"_blank\" title=\"관리자(새창)\">관리자</a></li>\n";
	// 샘플홈페이지 이외에는 관리자바로가기 보이지 않도록 조치
	// 추후 help, apple 이외에는 오픈하도록 변경
    // 20181205 요청으로 인한 주석 처리(모든홈페이지 보여지도록 수정요청)
    // apple,help 제외
	if(reqSysId.equals("apple")){
		headerTopLineLoginAdminAddInfo = "";
	}

	// 해더상단라인로그인상태추가정보
  	String headerTopLineLoginAddInfo = "<li><a href="+logoutLinkUrl+" title=\"로그아웃\">로그아웃</a></li>\n";
	String NetFunnel = "onclick=\"NetFunnel_Action({action_id:'schhome'}, \'"+loginLinkUrl+"\');return false;\"";
	
	if(reqSysId.equals("school")){
		NetFunnel="";
	}
  	// 해더상단라인비로그인상태추가정보
 	String headerTopLineLogoutAddInfo = "<li><a href=\""+loginLinkUrl+"\" "+NetFunnel+" title=\"로그인\">로그인</a></li>\n";
//  	String headerTopLineLogoutAddInfo = "<li><a href='' "+NetFunnel+"> title=\"로그인\">로그인</a></li>\n";
 	
 	//통폐합학교 관련 처리
	boolean closeSystemCheck = true;
	if(reqSysId.equals("mado-b") || reqSysId.equals("joodong-p") || reqSysId.equals("gohyeon-m") 
	   || reqSysId.equals("namsu-m") || reqSysId.equals("mulgeon-m") || reqSysId.equals("gasan-p") 
 	   || reqSysId.equals("sungsan-p") || reqSysId.equals("haein-p") || reqSysId.equals("hakrim-p") || reqSysId.equals("beopsu-m") || reqSysId.equals("sinwon-m") || reqSysId.equals("gonam-p")) {
		closeSystemCheck = false;
		joinLinkUrl = "javascript:closeSystemCheck();";
	}else if (reqSysId.equals("gtshs-h") || reqSysId.equals("eoulrim-m") || reqSysId.equals("samcheonpo-p-s") || reqSysId.equals("yangbo-p") ){
		closeSystemCheck = false;
		joinLinkUrl = "javascript:closeSystemCheck2();";
	}else{
		closeSystemCheck = true;
	}
 	
 	// 회원가입 링크정보
 	if(!joinLinkUrl.equals("")){
 		//headerTopLineLogoutAddInfo += "<li><a href="+joinLinkUrl+" title='학교 회원가입'>학교 회원가입</a></li>\n";
 		headerTopLineLoginAddInfo += "<li><a href="+joinLinkUrl+" title='학교 회원가입'>학교 회원가입</a></li>\n";
 	}
 	
 	// 마이페이지 링크정보
  	if(!mypageLinkUrl.equals("")){
  		headerTopLineLoginAddInfo += "<li><a href="+mypageLinkUrl+" title='마이페이지'>마이페이지</a></li>\n";
  	}
 	
 	// 25.08.06
  	String reqUri = request.getRequestURI();
  	// 메인페이지 제외 상단에 메뉴 스크랩 버튼 추가
  	// 25.09.22 메뉴 스크랩 제외
  	/* if(reqUri.indexOf("/mainLayout.jsp") < 0){
  		headerTopLineLoginAddInfo += "<li><a href=\"javascript:menuScrpIns()\" title='메뉴 스크랩'>메뉴 스크랩</a></li>\n";
  	} */
  	
  	String webUseAt = "N";
	
	if(SSsysInfo != null){
		webUseAt = (String)SSsysInfo.get("webUseAt");
	}
  	
	// 이미지경로	
	String logoGifImgSrc = "/images/sch/web/"+reqSysId+"/common/logo.gif";
	String logoPngImgSrc = "/images/sch/schl/"+reqSysId+"/common/logo.png";
	
	//기존 로그가 흰색 글자로 되어 있는 것들이 존재하여 웹빌더 전용 로그를 새로 추가됨(160개 학교)
	if("Y".equals(webUseAt)){
		final String schFileRoot = CommonGlobals.getProperty("Globals.schFileRoot");
		final String imgFile4BuilderSrc = schFileRoot+"/webapp/images/sch/schl/"+reqSysId+"/common/build_logo.png";
		File imgFile4Builder = new File(imgFile4BuilderSrc);
		
		//웹빌더 전용 로그를 가진 누리집이 있고 없는 누리집이 존재한다.
		//웹빌더 전용 로그가 필요한 누리집에만 build_logo라는 이름으로 이미지를 넣어 두었다.
		if(imgFile4Builder.exists()){
			logoPngImgSrc= "/images/sch/schl/"+reqSysId+"/common/build_logo.png";
		}
	}
	
	String btnMenuTGifImgSrc = "/images/sch/web/"+reqSysId+"/common/btn_menu_t.png";
	String btnSearchTGifImgSrc = "/images/sch/web/"+reqSysId+"/common/btn_search_t.png";
	String searchConfirmGifImgSrc = "/images/sch/web/cne/common/search_confirm.gif";
	String headerSnsLink01Src = "/images/sch/web/"+reqSysId+"/common/sns_f.gif";
	String headerSnsLink02Src = "/images/sch/web/"+reqSysId+"/common/sns_t.gif";
	String headerSnsLink03Src = "/images/sch/web/"+reqSysId+"/common/sns_n.gif";
	String headerSnsLink04Src = "/images/sch/web/"+reqSysId+"/common/sns_y.gif";
	String headerSitemapSrc = "/images/sch/web/"+reqSysId+"/common/sitemap.gif";
	String subVisualPngImgSrc = "/images/sch/schl/"+reqSysId+"/sub/S_visual.png";
	
	// 해더상단라인웹로고정보
	String headerTopLineWebLogoInfo = "<h1>\n<a href='"+mainAction+"' target='_self'><img src='"+logoPngImgSrc+"' alt='"+reqSysNm+"' /></a>\n</h1>";
	
	if("apple".equals(reqSysId)){
		headerTopLineWebLogoInfo = "";
	}else if("gnubs-m".equals(reqSysId)){
		if("Y".equals(webUseAt)){
			headerTopLineWebLogoInfo = "<h1 class='header-top-logo'>\n<a href='"+mainAction+"' target='_self'><img src='"+logoPngImgSrc+"' alt='"+reqSysNm+"' style='width: 225px; height:auto;'/></a>\n</h1>";
		}else{
			headerTopLineWebLogoInfo = "<h1>\n<a href='"+mainAction+"' target='_self'><img src='"+logoPngImgSrc+"' alt='"+reqSysNm+"' style='width: 225px; height:auto;'/></a>\n</h1>";
		}
	}else{
		if("Y".equals(webUseAt)){
			headerTopLineWebLogoInfo = "<h1 class='header-top-logo'>\n<a href='"+mainAction+"' target='_self'><img src='"+logoPngImgSrc+"' alt='"+reqSysNm+"' /></a>\n</h1>";		
		}else{
			headerTopLineWebLogoInfo =  "<h1>\n<a href='"+mainAction+"' target='_self'><img src='"+logoPngImgSrc+"' alt='"+reqSysNm+"' /></a>\n</h1>";
		}
	}

	//해더상단라인웹로고정보 Responsive(웹빌더 전용) 
	String headerTopLineWebLogoInfoForResp = "<h1 class='header-logo'>\n<a href='"+mainAction+"' target='_self'><img src='"+logoPngImgSrc+"' alt='"+reqSysNm+"' /></a>\n</h1>";
	String headerTopLineWebLogoInfoForMobileMenu = "<h1 class='header-logo'>\n<a href='"+mainAction+"' target='_self'><img src='"+logoPngImgSrc+"' alt='"+reqSysNm+"' /></a>\n</h1>";
	        
	
	// 해더상단라인모바일로고정보
	String headerTopLineMobileLogoInfo = "<div id='tabletHeader'>\n<div id='tabletLogo'><a href='"+mainAction+"' target='_self'><img src='"+logoPngImgSrc+"' alt='"+reqSysNm+"' /></a>\n</div>\n</div>"
									   + "<div id=\"tabletGnb\">"
										+"<div id=\"menuOpen\"><a href=\"#menuOpen\" title=\"메뉴열기\"><img src=\""+btnMenuTGifImgSrc+"\" alt=\"메뉴열기\"></a></div>"
										+"</div>";
	// 해더상단라인시작추가정보
	String headerTopLineStartAddInfo = "<li><a title=\"홈\" href=\"/"+reqSysId+"/main.do\">홈</a></li>\n";
	
	if(joinInfo.equals("H")){
		headerTopLineStartAddInfo = "<li><a href ='javascript:void(0);' class='cursor_default common_text_line_None'> [가입승인 대기중]</a></li><li><a title=\"홈\" href=\"/"+reqSysId+"/main.do\">홈</a></li>\n";
// 		headerTopLineStartAddInfo = "<li><a  [가입승인 대기중]</a></li><li><a title=\"홈\" href=\"/"+reqSysId+"/main.do\">홈</a></li>\n";
	}
	if(!joinLinkUrl.equals("") && reqSysId.equals("school") && memInfo != null){
		headerTopLineStartAddInfo = "<li><a href ='javascript:void(0);' class='cursor_default common_text_line_None'> 비회원 로그인 중</a></li><li><a title=\"홈\" href=\"/"+reqSysId+"/main.do\">홈</a></li>\n";
	}
	
	// 사이트맵
	String sitemapActionUrl = "/"+reqSysId+"/sitemap.do";
	String schdulActionUrl = "/"+reqSysId+"/mainSchedul.do";
	// 해더상단라인종료추가정보
	String headerTopLineEndAddInfo ="";
	if (reqSysId.equals("school")){
		 headerTopLineEndAddInfo = "<li><a href=\""+sitemapActionUrl+"\" title=\"사이트맵\">사이트맵</a></li><li style='font-weight:bold; '><a style='font-size:20px;' href=\""+schdulActionUrl+"\" title=\"시간표\">시간표</a></li>\n";
	}else{
		if(!"Y".equals(webUseAt)){
			headerTopLineEndAddInfo = "<li><a href=\""+sitemapActionUrl+"\" title=\"사이트맵\">사이트맵</a></li>\n";
		}		
	}
	
	headerTopLineEndAddInfo = headerTopLineEndAddInfo + "<li><a href=\"https://dreameon.cne.go.kr/dreameon/main.do\" title=\"꿈e온 새 창으로 이동\" target=\"_blank\">꿈e온</a></li>\n";
	
	// 해더상단라인웹검색정보
	String headerTopLineWebSearchInfo = "";
	
	if("Y".equals(webUseAt)){
		if(reqSysId.equals("help")){
			headerTopLineWebSearchInfo =
					"<form class=\"header-top-search\" name=\"siteSearchForm\" method=\"POST\" action=\""+searchUrl+"\" target=\""+searchTarget+"\">\n"
					//+"<label for=\"qt\" class=\"hid\">검색</label>\n"
					//+"<input type=\"hidden\" id=\"reqSysId\" name=\"sysId\" value='"+reqSysId+"'/>\n"
					//+"<input type=\"hidden\" id=\"dNm_w\" class=\"dNm\" name=\"dNm\" value='"+serverName+"'/>\n"
					+"<div class='insert-group'>"
					/* +"<select name='category' id='searchCategory' aria-label='검색 분류 선택'>"
					+"<option value=''>전체</option>"
					+"<option value=''>제목</option>"
					+"<option value=''>내용</option>"
					+"<option value=''>작성자</option>"
					+"</select>" */
					+"<label for=\"qt\" class=\"hid\">검색어</label>"
					+"<input type=\"text\" placeholder=\"검색어를 입력해주세요\" id=\"qt\" name=\"qt\" aria-label=\"검색어 입력\" >\n"
					+"</div>"
					+"<button type=\"submit\" aria-label=\"검색(새 창으로 열림)\"><i class=\"xi-search\" aria-hidden=\"true\"></i></button>\n"
				+"</form>\n";
		}else{	
			headerTopLineWebSearchInfo =
					"<form class=\"header-top-search\" name=\"siteSearchForm\" method=\"POST\" action=\""+searchUrl+"\" target=\""+searchTarget+"\">\n"
						//+"<label for=\"qt\" class=\"hid\">검색</label>\n"
						+"<input type=\"hidden\" id=\"reqSysId\" name=\"sysId\" value='"+reqSysId+"'/>\n"
						+"<input type=\"hidden\" id=\"dNm_w\" class=\"dNm\" name=\"dNm\" value='"+serverName+"'/>\n"
						+"<div class='insert-group'>"
						/* +"<select name='category' id='searchCategory' aria-label='검색 분류 선택'>"
						+"<option value=''>전체</option>"
						+"<option value=''>제목</option>"
						+"<option value=''>내용</option>"
						+"<option value=''>작성자</option>"
						+"</select>" */
						+"<label for=\"qt\" class=\"hid\">검색어</label>"
						+"<input type=\"text\" placeholder=\"검색어를 입력해주세요\" id=\"qt\" name=\"qt\" style=\"background:none;\" aria-label=\"검색어 입력\" >\n"
						+"</div>"
						+"<button type=\"submit\" aria-label=\"검색(새 창으로 열림)\"><i class=\"xi-search\" aria-hidden=\"true\"></i></button>\n"
					+"</form>\n";
		}
	}else{
		if(reqSysId.equals("help")){
			headerTopLineWebSearchInfo =
					"<div class=\"box_search_0\">\n"
					+"<form name=\"siteSearchForm\" method=\"POST\" action=\""+searchUrl+"\" target=\""+searchTarget+"\">\n"
					+"<label for=\"qt\" class=\"hid\">검색</label>\n"
					+"<input type=\"text\" placeholder=\"검색어를 입력해주세요\" id=\"qt\" name=\"qt\" title=\"검색\">\n"
					+"<button><span>검색 새창 열림</span></button>\n"
					+"</form>\n"
					+"</div>\n";
		}else{
			headerTopLineWebSearchInfo =
					 "<div class=\"box_search_0\">\n"
						+"<form name=\"siteSearchForm\" method=\"POST\" action=\""+searchUrl+"\" target=\""+searchTarget+"\">\n"
							+"<label for=\"qt\" class=\"hid\">검색</label>\n"
							+"<input type=\"hidden\" id=\"reqSysId\" name=\"sysId\" value='"+reqSysId+"'/>\n"
							+"<input type=\"hidden\" id=\"dNm_w\" class=\"dNm\" name=\"dNm\" value='"+serverName+"'/>\n"
							+"<input type=\"text\" placeholder=\"검색어를 입력해주세요\" id=\"qt\" name=\"qt\" title=\"검색\">\n"
							+"<button><span>검색 새창 열림</span></button>\n"
						+"</form>\n"
					+"</div>\n";
		}
	}
	

	// 해더상단라인모바일검색정보
	String headerTopLineMobileSearchInfo = 		
			 "<div id=\"tabletSearch\">\n"
						+"<div id=\"searchOpen\"><a href=\"#searchOpen\" title=\"검색열기\"><img src=\""+btnSearchTGifImgSrc+"\" alt=\"검색열기\"></a></div>\n"
					+"</div>\n"
			+"<div id=\"mSearch\">\n"
				+"<form name=\"searchFrm\" id=\"searchFrm\" method=\"POST\" action=\""+searchUrl+"\" target=\""+searchTarget+"\">\n"
				+"<div class=\"con\">\n"
					+"<p>\n"
						+"<input type=\"hidden\" id=\"reqSysId_1\" name=\"sysId\" value='"+reqSysId+"'/>\n"
						+"<input type=\"hidden\" id=\"dNm_m\" class=\"dNm\" name=\"dNm\" value='"+serverName+"'/>\n"
						+"<label for=\"search_qt\" class=\"hid\">검색어</label>"
						+"<input type=\"text\" placeholder=\"검색어를 입력해주세요\" id=\"search_qt\" name=\"qt\" class=\"inputText\" title=\"통합 검색어\">\n"
						+"<button type=\"button\" class=\"btnSearch commonSearchBtnSearch\" id=\"searchTextBtn\"><span>검색</span></button>\n"
					+"</p>\n"
					+"<button type=\"button\" class=\"btnSearchClose\"><span>통합검색 닫기</span></button>\n"
				+"</div>\n"
				+"</form>\n"
			+"</div>\n";			
									
	
	if("Y".equals(webUseAt)){
		headerTopLineMobileSearchInfo = 
			"<form id=\"searchFrm\" class=\"header-top-search\" method=\"POST\" action=\"https://search.cne.go.kr/sch/front/Search.jsp\" target=\"_blank\" rel=\"noopener noreferrer\">\n" +
			"    <label for=\"m_qt\" class=\"hid\">검색어</label>"+
		    "    <input type=\"text\" id=\"m_qt\" name=\"qt\" aria-label=\"검색어 입력\" placeholder=\"검색어를 입력하세요.\">\n" +
		    "    <button type=\"submit\" aria-label=\"검색\" aria-label=\"검색(새 창으로 열림)\"><i class=\"ri-search-line\" aria-hidden=\"true\"></i></button>\n" +
		    "</form>";
	}
						
	
						
	//추가된 3개 학교 날짜 및 작성자 변경 기능 관련 체크 필요
	boolean addSchoolCheck = false;
	if(reqSysId.equals("gnubs-h") || reqSysId.equals("jinjubs-p") || reqSysId.equals("gnubs-m") || reqSysId.equals("sample2")){
		addSchoolCheck = true;
	}
	
	
    // 해더SNS링크정보
    /*
	String headerSnsLinkInfo = "";
	
 	headerSnsLinkInfo = 
			 "<ul class=\"sns_link\">\n"
			    +"<li><a href=\"https://www.facebook.com/globalGne\" target=\"_blank\" title=\"페이스북\"><img src=\""+headerSnsLink01Src+"\" alt=\"페이스북\"></a></li>\n"
			    +"<li><a href=\"http://www.twitter.com/globalGne\" target=\"_blank\" title=\"트위터\"><img src=\""+headerSnsLink02Src+"\" alt=\"트위터\"></a></li>\n"
			    +"<li><a href=\"http://blog.naver.com/k_maritime\" target=\"_blank\" title=\"네이버블로그\"><img src=\""+headerSnsLink03Src+"\" alt=\"네이버블로그\"></a></li>\n"
			    //+"<li><a href=\"#\" target=\"_blank\" title=\"유투브\"><img src=\""+headerSnsLink04Src+"\" alt=\"유투브\"></a></li>\n"
			    //+"<!-- https://www.instagram.com/cne_official/ 인스타링크 -->\n"
		    +"</ul>\n";
	*/
	String subVisualInfo="";
	if(reqSysId.equals("eungwang-s")){
	subVisualInfo = "<div class='S_visual'>\n"
	              + "<p>\n <img src='"+subVisualPngImgSrc+"' alt='내일을 열어가는 행복한 학교 의령은광학교'>\n"
	              + "</p>\n </div>\n";
	}else if(reqSysId.equals("gamcheon-p")){
	subVisualInfo = "<div class='S_visual'>\n"
			              + "<p>\n <img src='"+subVisualPngImgSrc+"' alt='키움·가꿈·채움으로 함께하는 행복한 학교 감천초등학교 홈페이지에 오신것을 환영합니다.'>\n"
			              + "</p>\n </div>\n";
	}else if(reqSysId.equals("ogya-m")){
		subVisualInfo = "<div class='S_visual'>\n"
	              + "<p>\n <img src='"+subVisualPngImgSrc+"' alt='꿈을 심는 즐거운 학교 창녕옥야중학교에 오신 것을 환영합니다.'>\n"
	              + "</p>\n </div>\n";
	}else if(reqSysId.equals("gngseumak-h")){
			subVisualInfo = "<div class='S_visual'>\n"
		              + "<p>\n <img src='"+subVisualPngImgSrc+"' alt='음악으로 꿈꾸고 예술로 성장하는 경남고성음악고등학교'>\n"
		              + "</p>\n </div>\n";
	}else if(reqSysId.equals("okjong-h")){ // 옥종고등학교 서브 비주얼 삭제(26.02.02)
		subVisualInfo = "<div class='S_visual'></div>\n";
	}else{
		subVisualInfo = "<div class='S_visual'>\n"
				              + "<p>\n <img src='"+subVisualPngImgSrc+"' alt=''>\n"
				              + "</p>\n </div>\n";
	}
		    
	// 하단사이트링크정보1
	String footerSiteLink1 = "/sub/sch/common/include/footerSiteLink1.jsp";
	// 하단사이트링크정보2
	String footerSiteLink2 = "/sub/sch/common/include/footerSiteLink2.jsp";
	// 하단사이트링크정보3
	String footerSiteLink3 = "/sub/sch/common/include/footerSiteLink3.jsp";
	// 하단사이트링크정보4
	String footerSiteLink4 = "/sub/sch/common/include/footerSiteLink4.jsp";
	// 하단사이트링크정보5
	String footerSiteLink5 = "/sub/sch/common/include/footerSiteLink5.jsp";
	// 하단사이트링크정보6
	String footerSiteLink6 = "/sub/sch/common/include/footerSiteLink6.jsp";
	// 하단사이트링크정보7
	String footerSiteLink7 = "/sub/sch/common/include/footerSiteLink7.jsp";
	
	// 방문통계 
	String visitant = "";
	// 방문통계 전체 방문자수
	int totalCount = Integer.parseInt(AddonUtil.nvlEmpty((String)session.getAttribute("totalCount"),"0"));
	// 오늘의 방문자수
	int todayCount = Integer.parseInt(AddonUtil.nvlEmpty((String)session.getAttribute("todayCount"),"0"));
	//footer 관련정보
	String footerLinkUrlInfo ="";
	
	// 개인정보처리방침 
	//String footerLinkUrl1 = "/"+reqSysId+"/iv/indvdlView/selectIndvdlView.do";
	// 개인정보처리방침 게시판 변경
	String footerLinkUrl1 = "/"+reqSysId+"/na/ntt/selectNttList.do?mi="+inIndvdlMenuId+"&bbsId="+inIndvdlBbsId;
	String footerLinkUrl1_target ="_self";
	
	if (reqSysId.equals("mado-b")) {
		//대방초등학교마도분교장
		footerLinkUrl1="http://daebang-p.cne.go.kr/daebang-p/na/ntt/selectNttList.do?mi=190566&bbsId=170109";
		footerLinkUrl1_target ="_blank";
	}
	if (reqSysId.equals("punghwa-p")) {
		//산양초등학교풍화분교장
		footerLinkUrl1="http://sanyang-p.cne.go.kr/sanyang-p/na/ntt/selectNttList.do?mi=190169&bbsId=169762";
		footerLinkUrl1_target ="_blank";
	}
	if (reqSysId.equals("samcheonpo-p-s")) {
		//삼천포초등학교신수도분교장
		footerLinkUrl1="http://samcheonpo-p.cne.go.kr/samcheonpo-p/na/ntt/selectNttList.do?mi=190527&bbsId=170078";
		footerLinkUrl1_target ="_blank";
	}
	if (reqSysId.equals("sindeung-m")) {
		//신등중학교 -미사용
		footerLinkUrl1 ="http://sindeung-mh.cne.go.kr/sindeung-mh/na/ntt/selectNttList.do?mi=223339&bbsId=202559";
		footerLinkUrl1_target ="_blank";
	}
	
	// 이메일주소무단수집거부
	String footerLinkUrl2 = "/"+reqSysId+"/common/openInfoCprEm.do";
	// 정보공개 저작권안내
	String footerLinkUrl3 = "/"+reqSysId+"/common/openInfoCpr.do";
	// 이메일주소무단수집거부
	String footerLinkUrl4 = "";
	// 영상정보처리기기운영방침
	String footerLinkUrl5 = "";
	if (!inVidoperMenuId.equals("")) { //inVidoperMenuId
		footerLinkUrl5 = "/"+reqSysId+"/na/ntt/selectNttList.do?mi="+inVidoperMenuId+"&bbsId="+inVidoperBbsId;
		footerLinkUrl5 = "<li class=\"point\"><a href=\""+footerLinkUrl5+"\" title=\"영상정보처리지침\">영상정보처리지침</a></li>\n";
	}
	
	if (reqSysId.equals("yaro-h")) {
		//영상정보처리기기운영방침
		footerLinkUrl5 = "http://yaro-h.cne.go.kr/yaro-h/cm/cntnts/cntntsView.do?mi=545550&cntntsId=19754";
		footerLinkUrl5 = "<li class=\"point\"><a href=\""+footerLinkUrl5+"\" title=\"영상정보처리지침\">영상정보처리지침</a></li>\n";
	}
	
	// 하단정보6
	String footerLinkUrl6 = "";
	// 하단정보7
	String footerLinkUrl7 = "";
	// 하단정보8
	String footerLinkUrl8 = "";
	
	
	footerLinkUrlInfo = 	
			"<li><a href=\""+footerLinkUrl1+"\" title=\"개인정보처리방침\" target=\""+footerLinkUrl1_target+"\"><strong>개인정보처리방침</strong></a></li>\n"
			//+"<li><a href=\""+footerLinkUrl3+"\" title=\"저작권안내\">저작권안내</a></li>\n"
			+footerLinkUrl5
		    +"<li class=\"point2\"><a href=\""+footerLinkUrl2+"\" title=\"이메일주소무단수집거부\">이메일주소무단수집거부</a></li>\n";
    DecimalFormat df = new DecimalFormat("#,###");
	if(reqSysId.equals("sinju-m")){
		footerLinkUrlInfo = 	
			"<li class=\"point1\"><a href=\""+footerLinkUrl1+"\" title=\"개인정보처리방침\" target=\""+footerLinkUrl1_target+"\"><strong>개인정보 처리방침</strong></a></li>\n"
			//+"<li><a href=\""+footerLinkUrl3+"\" title=\"저작권안내\">저작권안내</a></li>\n"
			+footerLinkUrl5
		    +"<li class=\"point2\"><a href=\""+footerLinkUrl2+"\" title=\"이메일주소무단수집거부\">이메일주소무단수집거부</a></li>\n";
	}
	
	//37번템플릿 미사용 (미사용 하는템플릿 조건 추가)
	String visitExceptionTmplatId
	    = "#apple#00125#00143#00126#00145#00147#00148#00149#00150#"
	      +"00104#00105#00152#00153#00154#00106#00107#00108#00109#"
	      +"00156#00110#00111#00112#00157#00158#00159#00114#00160#"
	      +"00115#00161#00116#00117#00101#00163#00164#00119#00165#"
	      +"00120#00166#00167#00168#00121#00169#00122#00123#00124#"
	      +"00127#00170#00171#00172#00173#00175#00128#00176#00177#"
	      +"00129#00131#00180#00134#00202#00181#00135#00182#00183#"
	      +"00185#00186#00187#00189#"
		  +"00125#"	;	//20181002추가
		
	if("Y".equals(webUseAt)) {
		if(AddonUtil.basicFind(visitExceptionTmplatId,"#"+tmplatId+"#")){
			visitant = ""; 
		}else{
			visitant = "<div class='footer-link-report'>\n"
					 + "<h2>방문통계</h2>\n"
					 + "<ul><li><strong style='margin-right: 5px;'>Today</strong>"+df.format(todayCount)+"명</li>\n</ul>\n</div>";
		}
	}else{
	    // 방문통계
	 	visitant = "<div class='visitant'>\n"
				 + "<h2>방문통계</h2>\n"
				 + "<ul><li class='today'><strong>Today</strong>"+df.format(todayCount)+"명</li>\n</ul>\n</div>";
				 
		// 템플릿별 보정
		if(tmplatId.equals("00011")){
			
		}else if(tmplatId.equals("00012")){
			
		}else if(tmplatId.equals("00013")){
			
		}else if(tmplatId.equals("00014")){
			
		}else if(tmplatId.equals("00015")){
			
		}else if(tmplatId.equals("00016")){
			
		}if(tmplatId.equals("00132")){
		 	visitant = "<div class='visitant'>\n"
					 + "<h2>방문통계</h2>\n"
					 + "<ul><li class='today'><img src='/images/sch/template/00132/main/055_today.png' alt='Today'><strong>Today</strong>"+df.format(todayCount)+"명</li>\n</ul>\n</div>";
		}
		
		if(AddonUtil.basicFind(visitExceptionTmplatId,"#"+tmplatId+"#")){
			visitant = ""; 
		}
		 if(reqSysId.equals("yongwon-h")){
	    	visitant = "<div class='visitant' style='float:right'>\n"
					 + "<h2>방문통계</h2>\n"
					 + "<ul><li style='float:left;' class='today'><img src='/images/sch/template/00132/main/055_today.png' alt='Today'><strong>Today</strong>"+df.format(todayCount)+"명</li>\n</ul>\n</div>";
	//				 + "<li style='float:left;' class='slide'><strong>/</strong></li>"
	//				 + "<li class='total' style='float:left;'><img src='/images/sch/template/00132/main/055_today.png' alt='Total'><strong>Total</strong>"+df.format(totalCount)+"명</li>\n</ul>\n</div>";
	    	
	    }else if(reqSysId.equals("seonjin-k")){
	    	visitant = "<div class='visitant'>\n"
	   			 + "<h2>방문통계</h2>\n"
	   			 + "<ul><li class='today'><strong>Today</strong>"+df.format(todayCount)+"명</li>\n"
	   			 + "<li class='total'><strong>Total</strong>"+df.format(totalCount)+"명</li>\n</ul>\n</div>"; 
	    }
		
	}
	
	
	// 주소정보
	String addressInfo = "";	    
	if(!hiHmpginfoAdres.equals("")){
		addressInfo = hiHmpginfoAdres;
	}
	// 전화번호
	if(!hiHmpginfoTelno.equals("")){
		addressInfo = addressInfo+" <span style='font-weight:bold'>"+hiHmpginfoTelno+"</span>";
	}
	// 팩스번호
	if(!hiHmpginfoFxnum.equals("")){
		addressInfo = addressInfo+" <span style='font-weight:bold'>"+hiHmpginfoFxnum+"</span>";
	}

	String copyrightInfo = "Copyright (C) "+reqSysNm+" all rights reserved."; 
	//"Copyright (C) Gyeongsangnamdo office of education all rights reserved.";
	
    
	 
	
	// URL 전달정보
	// 홈페이지 명 ALT
	request.setAttribute("commonHomepageNameAlt",commonHomepageNameAlt);
	// 홈페이지 명 TITLE
	request.setAttribute("commonHomepageNameTitle",commonHomepageNameTitle);
	// 경상남도 학교통합홈페이지
	request.setAttribute("commonReqCneUrl",commonReqCneUrl);
	// 국가상징 알아보기
	request.setAttribute("commonReqTaegeukgiUrl",commonReqTaegeukgiUrl);
	// 사이트맵
	request.setAttribute("commonReqSitemapUrl",commonReqSitemapUrl);
	
	
	//해더라인 웹로고
	request.setAttribute("headerTopLineWebLogoInfo", headerTopLineWebLogoInfo);
	
	if("Y".equals(webUseAt)){
		request.setAttribute("headerTopLineWebLogoInfoForResp", headerTopLineWebLogoInfoForResp);
		
		request.setAttribute("headerTopLineWebLogoInfoForMobileMenu", headerTopLineWebLogoInfoForMobileMenu);
	}
	
	//해더상단라인 모바일로고정보
	request.setAttribute("headerTopLineMobileLogoInfo", headerTopLineMobileLogoInfo);
	
	// 해더상단라인시작추가정보
	request.setAttribute("headerTopLineStartAddInfo",headerTopLineStartAddInfo);
	
	// 해더상단라인비로그인상태추가정보
	request.setAttribute("headerTopLineLogoutAddInfo",headerTopLineLogoutAddInfo);
	
	// 해더상단라인로그인상태추가정보
	request.setAttribute("headerTopLineLoginAddInfo",headerTopLineLoginAddInfo);
	
	// 해더상단라인로그인상태관리자추가정보
 	request.setAttribute("headerTopLineLoginAdminAddInfo",headerTopLineLoginAdminAddInfo);
	
	// 해더상단라인종료추가정보
	request.setAttribute("headerTopLineEndAddInfo",headerTopLineEndAddInfo);
	
	// 상단검색
	request.setAttribute("headerTopLineWebSearchInfo", headerTopLineWebSearchInfo);
	
	// 해더상단라인모바일검색정보
	request.setAttribute("headerTopLineMobileSearchInfo", headerTopLineMobileSearchInfo);
	
    // 해더SNS링크정보					
    //request.setAttribute("headerSnsLinkInfo",headerSnsLinkInfo);
	
    // subVisual 정보
	request.setAttribute("subVisualInfo", subVisualInfo);
	
	// 하단사이트링크정보1
	request.setAttribute("footerSiteLink1",footerSiteLink1);
	// 하단사이트링크정보2
	request.setAttribute("footerSiteLink2",footerSiteLink2);
	// 하단사이트링크정보3
	request.setAttribute("footerSiteLink3",footerSiteLink3);
	// 하단사이트링크정보4
	request.setAttribute("footerSiteLink4",footerSiteLink4);
	// 하단사이트링크정보5
	request.setAttribute("footerSiteLink5",footerSiteLink5);
	// 하단사이트링크정보6
	request.setAttribute("footerSiteLink6",footerSiteLink6);
	// 하단사이트링크정보7
	request.setAttribute("footerSiteLink7",footerSiteLink7);
	
	request.setAttribute("visitant", visitant);
	
	// 오늘의 방문자수
	request.setAttribute("TotalVisitant", df.format(totalCount));
	request.setAttribute("TodayVisitant", df.format(todayCount));
	
	// 로그인링크정보
	request.setAttribute("loginLinkUrl", loginLinkUrl);
	// 로그아웃링크정보
	request.setAttribute("logoutLinkUrl", logoutLinkUrl);

	//footer 관련정보
	request.setAttribute("footerLinkUrlInfo",footerLinkUrlInfo);
	
	// 주소정보
	request.setAttribute("addressInfo",addressInfo);
	
	// 학교주소
	request.setAttribute("hiHmpginfoAdres",hiHmpginfoAdres);
	// 전화번호
	request.setAttribute("hiHmpginfoTelno",hiHmpginfoTelno);
	// 팩스번호
	request.setAttribute("hiHmpginfoFxnum",hiHmpginfoFxnum);
	// 이메일주소
	request.setAttribute("hiHmpginfoEmail",hiHmpginfoEmail);
	// 도메인정보
	request.setAttribute("domainName",domainName);
	// 홈페이지명
	request.setAttribute("hiHmpginfoNm",reqSysNm);
	
	// 카피라이트정보
	request.setAttribute("copyrightInfo",copyrightInfo);
	
	// 기관코드(나이스코드동일)
	request.setAttribute("insttCode",insttCode);
	
	// 학급홈페이지 오픈유무
	request.setAttribute("schlHomepageServiceAt",schlHomepageServiceAt);
	
	// 실서버/테스트서버 체크 
	request.setAttribute("realServerAt",realServerAt);
	
	// 회원정보
	request.setAttribute("memInfo",memInfo);
	
	// 회원정보(관리)자
	request.setAttribute("memInfo_apple",memInfo_apple);
	
	// 템플릿아이디
	request.setAttribute("tmplatId",tmplatId);
	
	// 현재 URL주소
	request.setAttribute("actionURL",urlStatus);
	
	// URL기준 시스템정보
	request.setAttribute("paramSysId",reqSysId);
	
	// 현재 파라미터정보
	request.setAttribute("urlParam",urlParam);

	// 현재 메뉴정보
	request.setAttribute("mi",session.getAttribute(SystemSchSessionInfo.getSessionId(request)+reqSysId+"mi"));
	//번역사용여부
	request.setAttribute("transUseAt",transUseAt);
	
	request.setAttribute("addSchoolCheck", addSchoolCheck);
	
	//통혜합 학교 리스트 체크
	request.setAttribute("closeSystemCheck", closeSystemCheck);
	if(!closeSystemCheck){
		request.setAttribute("writButtonAt", "Y");
		request.setAttribute("pccWriteAuth", "N");
		request.setAttribute("updtYn", "N");
		request.setAttribute("deleteYn", "N");
		request.setAttribute("writAuthor", "N");
		request.setAttribute("manageAt", "N");
		request.setAttribute("sttusYn", "N");
	}
	
	/* 모바일유무 */
	String mobileAt = "N";
	String userAgent = AddonUtil.nvlEmpty((String)request.getHeader("User-Agent"));
	String getClientOS = AddonUtil.getClientOS(userAgent);
	if(getClientOS.equals("iphone") || getClientOS.equals("ipad") || getClientOS.equals("ipod") || getClientOS.equals("android")){
		mobileAt = "Y";
	}
	request.setAttribute("mobileAt",mobileAt);
	
	String getClientBrowser = AddonUtil.getClientBrowser(userAgent); 
	request.setAttribute("clientBrowserInfo",getClientBrowser);
	
/*	
  	if((!mberId.equals("schmaster1")  && !mberId.equals("schmaster2") && !mberId.equals("schmaster3") && !mberId.equals("SCHMASTER3")&& !mberId.equals("SCHMASTER3")&& !mberId.equals("SCHMASTER3") && !mberId.equals("ADMIN")) && (!reqSysId.equals("apple") && !reqSysId.equals("school") && !reqSysId.equals("help") && !reqSysId.equals("sample1"))){
 		// 글쓰기 버튼 미사용처리
 		request.setAttribute("writButtonAt", "Y");
		request.setAttribute("writAuthor", "N");
		
 		// 수정 미사용처리
 		request.setAttribute("updtYn", "N");
 		request.setAttribute("authorAt", "N");
		
		
		// 삭제 미사용처리
 		request.setAttribute("deleteYn", "N");
 		// 접수/완료 버튼표시
 		request.setAttribute("sttusYn", "N");
		
 		request.setAttribute("answerYn", "N");
 	}
*/
	
	// 본인증로그인시 이전 페이지 이동
	String certi_returnUrl = AddonUtil.nvlEmpty((String)session.getAttribute("certi_returnUrl"));
	// 본인인증메시지체크
	String CERTI_loginMsg = AddonUtil.nvlEmpty((String)session.getAttribute("CERTI_loginMsg"));
	String alert = "";
	if(!CERTI_loginMsg.equals("")){
		if(CERTI_loginMsg.equals("CERTI/PHONE")){
			alert = " alert('휴대폰인증에 성공하셨습니다.'); ";
		}else if(CERTI_loginMsg.equals("CERTI/IPIN")){
			alert = " alert('아이핀인증에 성공하셨습니다.'); ";
		}
	}
	if(certi_returnUrl.equals("")){
		certi_returnUrl = "/"+reqSysId+"/main.do"; 
	}
	if(!CERTI_loginMsg.equals("")){
		out.println("<script>"+alert+" parent.location.href='"+certi_returnUrl+"';</script><style>body {display:none;}<style>");
		session.setAttribute("CERTI_loginMsg",null);
	}

	// 도메인,액션,파라미터를 포함한 전체Url정보
	String fullUrlStatus = domainName+urlStatus;
	if(!urlParam.equals("")){
		fullUrlStatus += "?"+urlParam;
	}
	request.setAttribute("fullUrlStatus",fullUrlStatus);

	/*
	String s_systempDomnInfo = "";
	String s_mainSysId = "";
	String s_mainDomain = "";
	String s_mainSysIdList = "";
	boolean s_transDomainCheck = false;
	*/
	// 실서버적용 : SSL,도메인 자동변환
	if(realServerAt.equals("Y")) {
		
		String sslList = "@/"+reqSysId+"/sb/sbscrb/selectSbscrbInfo.do@/"+reqSysId+"/sb/sbscrb/insertSbscrbInfo02.do@"
				+"@/"+reqSysId+"/sb/sbscrb/insertSbscrbInfo03@/apple/mm/mber/selectMberList.do@"
				+"@/apple/mm/mber/selectAllMberList.do@/apple/mm/mber/selectMberBaseInfo.do@"
				+"@/apple/st/mberacces/selectMberAccesSmList.do@/apple/st/mberacces/selectMberAccesList.do@"
				+"@/apple/st/mngracces/selectMngrAccesSmList.do@/apple/st/mngracces/selectMngrAccesList.do@"
				+"@/apple/bh/bbshist/selectBbsHistSmList.do@/apple/bh/bbshist/selectBbsHist.do@"
				+"@/apple/mh/menuhist/selectMhSmList.do@/apple/mh/menuhist/selectMhList.do@"
				+"@/apple/nh/ntthist/selectNhSmList.do@/apple/nh/ntthist/selectNhList.do@"
			    +"@/apple/cm/cntnts/selectHistSmList.do@/apple/cm/cntnts/selectHistList.do@"
			    +"@/apple/ah/authorhist/selectAuthorHistSmList.do@/apple/ah/authorhist/selectAuthorHistList.do@"
			    +"@/apple/ag/agreHist/selectAgreHistSmList.do@/apple/ag/agreHist/selectAgreHistList.do@"
			    +"@/apple/mb/mberhist/selectMberHist.do@/apple/mm/mber/mberConfmInfo.do@"
				+"@/apple/mm/mber/selectMberInfo.do@/apple/mm/mber/selectMberSysList.do@"
				+"@/"+reqSysId+"/apple/main.do@/"+reqSysId+"/mg/mssage/mssageInsertPage.do@"
				;
		// https 자동변환리스트(관리자페이지 전체)
		String adminKeyUrl = "/apple/";
		String minwonKeyUrl = "/minwon";
		String accessKeyUrl = urlStatus;
		if(accessKeyUrl.length() >= 7){
			accessKeyUrl = accessKeyUrl.substring(0,7);
		}
		// SSL적용 - 자동변환리스트
		if(AddonUtil.basicFind(sslList,"@"+urlStatus+"@")){
			if(AddonUtil.basicFind(domainName,"http://")){
				fullUrlStatus = fullUrlStatus.replaceAll("http://","https://");
				// SSL변환
				out.println("<script>location.href='"+fullUrlStatus+"';</script>");
			}
		}
		// SSL적용2 - 자동변환리스트(관리자페이지 전체)
		else if(accessKeyUrl.equals(adminKeyUrl)){
			if(AddonUtil.basicFind(domainName,"http://")){
				fullUrlStatus = fullUrlStatus.replaceAll("http://","https://");
				// SSL변환
				out.println("<script>location.href='"+fullUrlStatus+"';</script>");
			}
				
		}else if(accessKeyUrl.equals(minwonKeyUrl)){
			if(AddonUtil.basicFind(domainName,"http://")){
				fullUrlStatus = fullUrlStatus.replaceAll("http://","https://");
				// SSL변환
				out.println("<script>location.href='"+fullUrlStatus+"';</script>");
			}
		}		
		else{
			if(AddonUtil.basicFind(domainName,"http://")){
				
				fullUrlStatus = fullUrlStatus.replaceAll("http://","https://");

				out.println("<script>location.href='"+fullUrlStatus+"';</script>");
			}
		}
	
	}
		// 도메인체크 - 미사용
		/*
		Map domnMap = SystemInfo.getDomn();
		String systempDomnInfo = AddonUtil.nvlEmpty(""+domnMap.get(serverNames));
		
		// 해당시스템에 해당하는 도메인정보가 있을 경우 도메인체크진행
		if(!systempDomnInfo.equals("")){
			String[] arraySystempDomnInfo =  AddonUtil.GetStringEleFromString(systempDomnInfo, "^");
			String mainSysId = "";
			String mainDomain = "";
			String mainSysIdList = "";
			boolean transDomainCheck = false;
			for(int i=0; i<arraySystempDomnInfo.length; i++){
				String arraySystempDomnInfoDetail = arraySystempDomnInfo[i];
				if(i == 0){
					mainSysId = arraySystempDomnInfoDetail;
				}else if(i == 1){
					mainDomain = arraySystempDomnInfoDetail;
				}else if(i== 2){
					mainSysIdList = arraySystempDomnInfoDetail;
				}
			}
			// 체크사항 : 메인도메인, 시스템리스트(apple,common은 예외추가)
			if(!mainDomain.equals("") && !mainSysIdList.equals("")){
				// 시스템리스트, 현재 접속시스템 비교 
				boolean bnCompareSysId = AddonUtil.basicFind(mainSysIdList+"apple,common,",","+reqSysId+",");
				
				// 메인도메인 보정
				// 도메인,액션,파라미터를 포함한 전체Url정보
				String redirectStatus = "http://"+mainDomain+urlStatus;
				if(urlStatus.equals("")){
					redirectStatus = "http://"+mainDomain+"/"+reqSysId+"/main.do";
				}
				if(!urlParam.equals("")){
					redirectStatus += "?"+urlParam;
				}
				
				// 메인도메인 != 현재 접속도메인, 시스템리스트 != 현재 접속시스템
				if(!serverNames.equals(mainDomain) && !bnCompareSysId){
					// 체크사항 : 도메인(사전보정), 메인시스템
					// 메인시스템으로 변경
					redirectStatus = redirectStatus.replaceAll("/"+reqSysId+"/","/"+mainSysId+"/");
					// URL변환
					out.println("<script>location.href='"+redirectStatus+"';</script>");
					transDomainCheck = true;
				}
				// 메인도메인 != 현재 접속도메인, 시스템리스트 == 현재 접속시스템
				else if(!serverNames.equals(mainDomain) && bnCompareSysId){
					// 체크사항 : 도메인(사전보정)
					// URL변환
					out.println("<script>location.href='"+redirectStatus+"';</script>");
					transDomainCheck = true;
				}
				// 메인도메인 == 현재 접속도메인, 시스템리스트 != 현재 접속시스템
				else if(serverNames.equals(mainDomain) && !bnCompareSysId){
					// 체크사항 : 메인시스템
					// 메인시스템으로 변경
					redirectStatus = redirectStatus.replaceAll("/"+reqSysId+"/","/"+mainSysId+"/");
					// URL변환
					out.println("<script>location.href='"+redirectStatus+"';</script>");
					transDomainCheck = true;
				}
				// 메인도메인 == 현재 접속도메인, 시스템리스트 == 현재 접속시스템
				else if(serverNames.equals(mainDomain) && bnCompareSysId){
					// 처리사항 없음
				}
				// 기타예외
				else{
					// 시스템 == 지원센터, 도메인 != 지원센터
					if(reqSysId.equals("help") && !serverNames.equals("helpsc.cne.go.kr")){
						// URL변환
						out.println("<script>location.href='"+redirectStatus+"';</script>");
						transDomainCheck = true;
					}
				}
			}
			*/
			/*
			s_mainSysId = mainSysId;
			s_mainDomain = mainDomain;
			s_mainSysIdList = mainSysIdList;
			s_transDomainCheck = transDomainCheck;
			s_systempDomnInfo = systempDomnInfo;
			*/
		//}
		
		/*
		// 도메인리다이렉트가 정상동작 하지않은 경우 저장
		String helpCheckSession = AddonUtil.nvlEmpty(""+session.getAttribute("helpCheckSession"));
		if(reqSysId.equals("help") && !helpCheckSession.equals("Y") && !serverNames.equals("helpsc.cne.go.kr") && !s_transDomainCheck){
			String s_systempDomnInfoLe = ""+s_systempDomnInfo.length();
			String checkerGroupInfo = "("+s_systempDomnInfoLe+")";
			checkerGroupInfo += s_systempDomnInfo;
			session.setAttribute("helpCheckSession","Y");
			InetAddress add = InetAddress.getLocalHost();
			//AddonWebUtil.autoBackupAndWriteFileText("/sys", "sysHelpLog", "[commonInc1:"+AddonUtil.getDateTime1()+" ("+AddonWebUtil.getPublicIpByUser(request)+")] serverNames:http://"+serverNames+"/help/main.do,add:"+add+",checkerGroupInfo:"+checkerGroupInfo+",s_mainSysId:"+s_mainSysId+",s_mainDomain:"+s_mainDomain+",s_mainSysIdList:"+s_mainSysIdList+",s_transDomainCheck:"+s_transDomainCheck,10);
			AddonWebUtil.autoBackupAndWriteFileText("/sys", "sysHelpLog", "[commonInc1:"+AddonUtil.getDateTime1()+" ("+AddonWebUtil.getPublicIpByUser(request)+")] serverNames:http://"+serverNames+"/help/main.do,add:"+add+",checkerGroupInfo:"+checkerGroupInfo+",s_mainSysId:"+s_mainSysId+",s_mainDomain:"+s_mainDomain+",s_mainSysIdList:"+s_mainSysIdList+",s_transDomainCheck:"+s_transDomainCheck+",domnMap->"+SystemInfo.getDomn(),10);
		}
		*/
// 	}
	
	// 기본권한처리
	// 개발모드시 사용
	request.setAttribute("developAuth","N");

	// 시스템 마스터 권한
	if(CommonAuth.hasMasterAuth(memInfo_apple)){
		//request.setAttribute("masterAuth","Y");
		request.setAttribute("masterAuth","Y");
	}else{
		request.setAttribute("masterAuth","N");
	}

	// 시스템 총관리자 권한	
	if(CommonAuth.hasSuperAuth(memInfo_apple)){
		request.setAttribute("superAuth","Y");
	}else{
		request.setAttribute("superAuth","N");
	}

	// 메인화면 관리자 권한
	if(CommonAuth.hasAuthOnlyCode(memInfo_apple, "1") || CommonAuth.hasSuperAuth(memInfo_apple)){
		request.setAttribute("homeSuperAuth","Y");
	}else{
		request.setAttribute("homeSuperAuth","N");
	}
	// 홈페이지 운영자 권한
	if(CommonAuth.hasAuthOnlyCode(memInfo_apple, "1") || CommonAuth.hasAuthOnlyCode(memInfo_apple, "2") || CommonAuth.hasSuperAuth(memInfo_apple)){
		request.setAttribute("homeAdminAuth","Y");
	}else{
		request.setAttribute("homeAdminAuth","N");
	}
	// 통합운영권한
	if(CommonAuth.hasCombineAuth(memInfo_apple)){
		request.setAttribute("CombineAuth", "Y");
	}else{
		request.setAttribute("CombineAuth", "N");
	}
%>
		<%=getherType%>
		<meta name="format-detection" content="telephone=no, address=no, email=no" />
		<meta property="og:type" content="website"/>
		<meta property="og:title" content="경상남도 학교통합홈페이지"/>
		<meta property="og:url" content="https://<%=reqSysId%>.cne.go.kr"/>
		<meta name="referrer" content="strict-origin-when-cross-origin">
		<%-- 
		<meta property="og:image" content="http://www.cne.go.kr/images/sch/web/common/ico/kakao.png"/> 
		--%>
		<meta property="og:description" content="<%=reqSysNm%> 홈페이지입니다."/>
		<link rel="icon" href="/favicon/<%=reqSysId%>.ico" type="image/x-icon">
		<link rel="shortcut icon" href="/favicon/<%=reqSysId%>.ico" type="image/x-icon">
		<%--
		<link rel="apple-touch-icon" sizes="57x57" href="/images/sch/web/common/ico/apple-icon-57x57.png">
		<link rel="apple-touch-icon" sizes="60x60" href="/images/sch/web/common/ico/apple-icon-60x60.png">
		<link rel="apple-touch-icon" sizes="72x72" href="/images/sch/web/common/ico/apple-icon-72x72.png">
		<link rel="apple-touch-icon" sizes="76x76" href="/images/sch/web/common/ico/apple-icon-76x76.png">
		<link rel="apple-touch-icon" sizes="114x114" href="/images/sch/web/common/ico/apple-icon-114x114.png">
		<link rel="apple-touch-icon" sizes="120x120" href="/images/sch/web/common/ico/apple-icon-120x120.png">
		<link rel="apple-touch-icon" sizes="144x144" href="/images/sch/web/common/ico/apple-icon-144x144.png">
		<link rel="apple-touch-icon" sizes="152x152" href="/images/sch/web/common/ico/apple-icon-152x152.png">
		<link rel="apple-touch-icon" sizes="180x180" href="/images/sch/web/common/ico/apple-icon-180x180.png">
		<link rel="icon" type="image/png" sizes="192x192" href="/images/sch/web/common/ico/android-icon-192x192.png">
		<link rel="icon" type="image/png" sizes="32x32" href="/images/sch/web/common/ico/favicon-32x32.png">
		<link rel="icon" type="image/png" sizes="96x96" href="/images/sch/web/common/ico/favicon-96x96.png">
		<link rel="icon" type="image/png" sizes="16x16" href="/images/sch/web/common/ico/favicon-16x16.png">
		<meta name="msapplication-TileColor" content="#ffffff">
		<meta name="msapplication-TileImage" content="/images/sch/web/common/ico/ms-icon-144x144.png">
		<meta name="theme-color" content="#ffffff">
		--%>
        <c:import url="/sub/sch/common/googleClassAuth/googleClassAuth.jsp"/>
		<c:if test="${!fn:endsWith(actionURL,'/main.do')}">
		<c:choose>
			<c:when test="${fn:startsWith(actionURL,'/cne/') && (bbsInfo.bbsId eq '10000183' || RQnttInfo.bbsId eq '10000183')}">
				<link href="/css/sch/web/common/print_ntt.css" rel="stylesheet" type="text/css" media="print"/>
			</c:when>
			<c:otherwise>
				<link href="/css/sch/web/common/print.css" rel="stylesheet" type="text/css" media="print"/>
			</c:otherwise>	
		</c:choose>
		</c:if>
		<c:choose>
			<%-- 로그인 --%>
			<c:when test="${!empty memInfo}">
				<c:if test="${tmplatId eq '00112'}">
					<c:choose>
						<c:when test="${!empty memInfo_apple}">
							<link href="/css/sch/web/common/template/00112/00112_login.css" rel="stylesheet"/>
						</c:when>
						<c:otherwise>
							<link href="/css/sch/web/common/template/00112/00112_login2.css" rel="stylesheet"/>
						</c:otherwise>
					</c:choose>
				</c:if>
			</c:when>
			<%-- 비로그인 --%>
			<c:otherwise>
				<c:if test="${tmplatId eq '00112'}">
					<link href="/css/sch/web/common/template/00112/00112_logout.css" rel="stylesheet"/>
				</c:if>
			</c:otherwise>
		</c:choose>
		
<script>
//메뉴 스크랩 등록
function menuScrpIns() {
	var mi = '${currMenuId}';
	var path = window.location.pathname;
	if(mi == "" || mi == null){
		alert("메뉴를 인식할 수 없습니다. \n올바른 메뉴인지 확인해주십시오.");
	} else {
		$.ajax({
			type : "POST",
			dataType : "json",
			data : {
				mi : mi,
				path : path,
			},
			url : "/${ctx}/mp/menu/insertMenuScrpInfo.do",
			success : function(result){
				if(result.resultAt == 'L'){
					alert("로그인 정보가 없습니다. \n다시 로그인한 후 이용해 주세요.");
				} else if(result.resultAt == 'D'){
					alert("해당 메뉴는 이미 스크랩이 되어 있습니다. \n스크랩된 메뉴는 마이페이지에서 확인하실 수 있습니다.");
				} else if(result.resultAt == 'N'){
					alert("오류가 발생하였습니다. \n관리자에게 문의하십시오.");
				} else if(result.resultAt == 'Y') {
					alert("스크랩 되었습니다. \n추가된 메뉴는 마이페이지에서 확인하실 수 있습니다.");
				}
			},
			error : function(result){
				alert("오류가 발생하였습니다. \n관리자에게 문의하십시오.");
			}
		});
	}
}
</script>

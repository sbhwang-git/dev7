<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page	import="egovframework.nfu.utlsch.AddonUtil"%>
<%
	/************************************************************
	 *	Web-Agent 환경 설정
	 ************************************************************/	
	String AUTH_URL = "login.cne.go.kr";				// ISign+ SSO URL
	session.setAttribute("AUTHORIZATION_URL", "http://" + AUTH_URL + "/");
	session.setAttribute("AUTHORIZATION_SSL_URL", "https://" + AUTH_URL + "/");
	session.setAttribute("SSID", "111");				// 업무 고유 시스템 번호
	
	String reqUri = AddonUtil.nvlEmpty(""+request.getHeader("REFERER"));
	if(reqUri.equals("")){
		String domainName = (String)request.getServerName();
		int serverPort = (int)request.getServerPort();
		if(serverPort != 80 && serverPort != 443){
			reqUri = "http://"+domainName+":"+serverPort+"/";
		}else{
			reqUri = "http://"+domainName+"/";
		}
	}
	String[] reqUriArr = reqUri.split("/");
	if(!reqUriArr[2].equals("login.cne.go.kr")) {
		if(reqUri.indexOf("/lo/login/loginProc.do") < 0 && reqUri.indexOf("/lo/login/login.do") < 0 
				&& reqUri.indexOf("/common/certification.do") < 0 
				&& reqUri.indexOf("/lo/login/certiSuccess.do") < 0 
				&& reqUri.indexOf("/sb/sbscrb/selectSbscrbInfo.do") < 0 
				&& reqUri.indexOf("/common/combLogin.do") < 0 
				&& reqUri.indexOf("/sso/") < 0 
		) {	
			session.setAttribute("authReturnUrl", reqUri);
		}
		session.setAttribute("REFERER_URL", reqUriArr[2]);
		if(reqUriArr.length>3){
			session.setAttribute("REFERER_SYSID", reqUriArr[3]);
		}
	}
	
	session.setAttribute("REQUEST_DATA", "ID,NAME_KOR,NAME_ENG,NAME_CHN,DEPARTCODE,CERTIFICATION_VALUE");
	// ID,NAME_KOR,NAME_ENG,NAME_CHN,DEPARTCODE
	// 아이디, 성명(부서), 기관/분원, 기관(분원일 경우), 부서코드,
	//session.setAttribute("REQUEST_DATA", "ID,NAME_KOR,NAME_ENG,EMPID,EMAIL,DEPARTCODE,TITLECODE,PKIDN,PKISN,EMPLOYMENT_STATUS,CERTIFICATION_VALUE,BIRTHDAY"); // 인증DB Column명
	// ID,NAME_KOR,NAME_ENG,EMPID,EMAIL,DEPARTCODE,TITLECODE,PKIDN,PKISN,EMPLOYMENT_STATUS,CERTIFICATION_VALUE,BIRTHDAY
	// 아이디, 성명, 성명(영어), 사번, 이메일, 부서코드, 직위코드, 인증서DN, 인증서SN, 재직상태, 본인인증값, 생년월일
	
	/**
	  * penta라는 context path가 존재한다면 path + "origin value"로 입력한다.
	  * ex) String path = "/penta";
	  * session.setAttribute("SERVICE_BUSINESS_PAGE", path + "/sso/business.jsp");
	  */
	String path = "";

	session.setAttribute("SERVICE_BUSINESS_PAGE", path + "/sso/business.jsp");	//ISign+ SSO 인증을 하기위해 불려야할 페이지
	session.setAttribute("SERVICE_LOGIN_PAGE", path + "/sso/login.jsp");		//ISign+ SSO 로그인을 하기위해 불려야할 페이지
	session.setAttribute("SERVICE_LOGOUT_PAGE", path + "/sso/logout.jsp");		//ISign+ SSO 로그아웃을 하기위해 불려야할 페이지
	session.setAttribute("SERVICE_ROLE_PAGE", path + "/sso/agentProc.jsp");		//ISign+ SSO 인증에는 성공했으나 권한이 없을 때 보여지는 페이지
	session.setAttribute("EXISTING_LOGIN_PAGE", path + "");			//ISign+ SSO 네트워크 실패 시 기존 업무로 로그인 페이지
	
	
	String method = request.getParameter("method") == null ? "" : request.getParameter("method");
	String reTry = request.getParameter("reTry") == null ? "" : request.getParameter("reTry");
	String isToken = request.getParameter("isToken") == null ? "" : request.getParameter("isToken");
	String secureToken = request.getParameter("secureToken") == null ? "" : request.getParameter("secureToken");
	String secureSessionId = request.getParameter("secureSessionId") == null ? "" : request.getParameter("secureSessionId");
	
	String SERVICE_LOGIN_PAGE = session.getAttribute("SERVICE_LOGIN_PAGE") == null ? "" : session.getAttribute("SERVICE_LOGIN_PAGE").toString();
%>

<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html lang="ko">
<title><c:out value="${htmlTitle }" /></title>  
	<head>
		<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
	</head>

<body>
	<form name="sendForm" method="post">
		<input type="hidden" name="isToken" value="<%=isToken%>" />
		<input type="hidden" name="secureToken" value="<%=secureToken%>" />
		<input type="hidden" name="secureSessionId" value="<%=secureSessionId%>" />
	</form>

	<script>
		var method = "<%=method%>";
		var isToken = "<%=isToken%>";
		var reTry = "<%=reTry%>";
		//인증 되지 않는 사용자일 경우 로그인 페이지로 send
		var sendUrl = "<%=SERVICE_LOGIN_PAGE%>";
		var sendForm = document.sendForm;
	
 	<%--	인증서버에서 전달하는 유일한 method는 checkToken이다. 해당 method는 /root/isignplus/send/sendSecureToken.jsp에서 전달한다.--%>
		if (method == "checkToken") {
			// reTry는 인증서버의 모든 코드에서 실패가 동작되면 Y, 정상동작되면 N를 전달한다.
			if(reTry == "N"){
				// isToken은 로그인 시도시 로그인 성공이나 로그인 된 상태일 때 Y, 로그인 실패 또는 로그인 된 상태가 아닐 때 N를 전달한다.
				if(isToken == "Y"){
					// 인증서버에 secureToken를 검증하기 위한 페이지로 send
					sendUrl = "<%=path%>" + "/sso/checkauth.jsp";//로그인 성공
				}
			}
		} else {
			// 파라미터가 존재하지 않는다면 인증서버에 Web-Agent의 정보를 요청하기 위한 페이지로 send
			sendUrl = "<%=path%>" + "/sso/checkserver.jsp";//인증서버 정보 요청
		}
		
		sendForm.action = sendUrl;
		sendForm.submit();
	</script>

</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page	import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page	import="egovframework.nfu.utlsch.SystemInfo"%>
<%@page	import="java.util.Map"%>
<%@ include file="/sso/agentInfo.jsp"%>
<%
	// 시스템정보획득
	String urlStatus = AddonUtil.nvlEmpty(""+request.getAttribute("javax.servlet.forward.request_uri"));
	String urlParam = AddonUtil.nvlEmpty(""+request.getQueryString());
	 
	// 스킴(http,https)
	String scheme = AddonUtil.nvlEmpty(request.getScheme()); 
	// 서버정보
	String serverName = AddonUtil.nvlEmpty((String)request.getServerName());
	// 포트
	int serverPort = request.getServerPort();
	// 도메인정보(scheme제외)
	String serverNames = serverName;
	if(serverPort>80 && serverPort != 443){
		serverNames += ":"+serverPort;
	}
	
	// 실서버/테스트서버 체크
	String realServerAt = "Y";
	if(serverName.startsWith("localhost") || serverName.startsWith("192.")){
		realServerAt = "N";
	}
	// 실서버적용 : 도메인 자동변환
	if(realServerAt.equals("Y")){
		// 도메인체크
		Map domnMap = SystemInfo.getDomn();
		if(domnMap != null){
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
					// 메인도메인 보정
					// 도메인,액션,파라미터를 포함한 전체Url정보
					String redirectStatus = "http://"+mainDomain+urlStatus;
					if(urlStatus.equals("")){
						redirectStatus = "http://"+mainDomain+"/"+mainSysId+"/main.do";
					}
					if(!urlParam.equals("")){
						redirectStatus += "?"+urlParam;
					}
					// URL변환
					out.println("<script>location.href='"+redirectStatus+"';</script>");
				}
				request.setAttribute("mainDomain",mainDomain);
			}
		}
	}
%>

<script type="text/javascript" src="/js/sch/jquery.min.js"></script>

<script>
function logout() {
	var ssoSessionId = getCookie('SSO_SESSION');
	
    var xhr = new XMLHttpRequest();
    xhr.open('POST', '<%= LOGOUT_URL %>', true);
    xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
    xhr.withCredentials = true;

    xhr.onload = function() {
        if (xhr.status === 200) {
            deleteCookie('SSO_SESSION');
            window.location.href = '/sso/logout.jsp';
        } else {
            alert('로그아웃 중 오류가 발생했습니다.');
        }
    };

    xhr.send('agentId=<%= agentId %>&ssoSessionId=' + encodeURIComponent(ssoSessionId));
}
	 
function deleteCookie(name) {
	document.cookie = name + "=; expires=Thu, 01 Jan 1970 00:00:00 UTC; path=/;";
	document.cookie = name + "=; expires=Thu, 01 Jan 1970 00:00:00 UTC; path=/; domain=cne.go.kr;";
}

function getCookie(name) {
	var value = '; ' + document.cookie;
	var parts = value.split('; ' + name + '=');
	if (parts.length === 2) {
		var result = parts[1].split(';')[0];
		if (result) {
			try {
				result = decodeURIComponent(result);
			} catch (e) {
				console.warn('쿠키 디코딩 실패:', name, e);
			}
		}
		return result || null;
	}
	return null;
}	 
	 


$(document).ready(function() {
    setTimeout(function() {
    	logout()
    }, 300);
});
</script>

<%-- <c:set var="returnSysId" value="help"/>
실서버는 무조건 지원센터로 이동하도록 차단
<c:if test="${not empty mainDomain && mainDomain ne ''}">
	<c:set var="returnSysId" value="${mainDomain}"/>
</c:if>
<script>
	location.href="/${returnSysId}/main.do";
</script> --%>

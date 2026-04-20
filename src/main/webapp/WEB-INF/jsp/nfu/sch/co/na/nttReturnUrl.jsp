<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@page	import="egovframework.nfu.utlsch.AddonUtil"%>
<%
	//서버정보
	String serverName = AddonUtil.nvlEmpty((String)request.getServerName());
	// 실서버/테스트서버 체크
	String realServerAt = "Y";
	if(serverName.startsWith("localhost") || serverName.startsWith("192.")){
		realServerAt = "N";
	}
	// 로그인링크정보
	String loginLinkUrl = "/sso/business.jsp";
	request.setAttribute("realServerAt", realServerAt);
	request.setAttribute("loginLinkUrl", loginLinkUrl);
%>
<c:if test="${realServerAt ne 'N' }">
	<c:if test="${fn:contains(nttReturnUrl,'/lo/login/loginPage.do')}">
		<c:set var="nttReturnUrl" value="${loginLinkUrl}"/>
	</c:if>
</c:if>
<script>
	location.href="<c:out value="${nttReturnUrl}"/>";	
</script>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@page	import="egovframework.nfu.utlsch.SystemSchSessionInfo"%>
<%@page	import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page	import="java.util.Map"%>
<c:set var="returnSysId" value="help"/>
<c:if test="${not empty ctx && ctx ne 'apple'}">
	<c:set var="returnSysId" value="${ctx}"/>
</c:if>
<%
	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "apple");
	String mberId = "";
	if (userInfo!=null) {
		request.setAttribute("mberCk","Y");
	}else{
		request.setAttribute("mberCk","N");
	}
%>
<script>
var mberCk= "${mberCk}";
if(mberCk == "Y"){
	alert('접근권한이 없습니다.\n 관리자에게 문의하세요');
	<%--	\n기존 학교홈페이지 관리용 PC에서 신규 PC의 IP 등록 후 이용하시기 바랍니다.\n(메뉴: 관리자시스템 접속 > 시스템관리 > 코드/권한관리 > 접근제어관리)');--%>
}else{
	alert('접근권한이 없습니다.');
}
	location.href="/${returnSysId}/main.do";
</script>

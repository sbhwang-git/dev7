<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/sso/agentInfo.jsp"%>
<%@ page import="java.util.*" %>
<%
    session.invalidate();

	String reqUri = request.getHeader("REFERER");
	
	if(reqUri == null ){
		response.sendRedirect("https://dreameon.cne.go.kr/");
	}else{
		String[] reqUriArr = reqUri.split("/");
		String returnUrl = "https://" + reqUriArr[2] + "/" + reqUriArr[3] + "/main.do";
		returnUrl = returnUrl.replaceAll("\r", "").replaceAll("\n", ""); // HTTP 응답분할 취약점 수정
		response.sendRedirect(returnUrl);
	}
%>
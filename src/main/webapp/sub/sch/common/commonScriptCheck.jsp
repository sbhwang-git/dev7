<%@page contentType="text/html; charset=UTF-8"%>
<%@ page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@ page import="egovframework.nfu.utlsch.AddonWebUtil"%>
<%
	//웹 취약점 필터링 (검사/차단)
	if(!AddonWebUtil.UrlChk(request,true) || !AddonWebUtil.RequestScriptChk(request,true)){
	  	out.println("<script type='text/javascript'>alert('올바른 접근이 아닙니다.');history.back();</script>");
	}
%>

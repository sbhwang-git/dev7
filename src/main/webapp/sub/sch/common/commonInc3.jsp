<%@page import="java.util.Map"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%-- 관리시스템의 경우 지원센터 로그인세션을 유지하도록 로그인더미페이지 숨김호출 --%>
<c:if test="${ctx eq 'apple' && realServerAt eq 'Y'}">
<iframe src="http://helpsc.cne.go.kr/dummy.jsp?ntx=<c:out value='${sso_sessionID}'/>&ntp=<c:out value='${sso_sessionNM}'/>&ntl=<c:out value='${sso_successCode}'/>" style="display:none;"></iframe>
</c:if>
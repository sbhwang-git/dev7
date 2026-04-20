<%@page import="java.text.DecimalFormat"%>
<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
		
		<ul>
			<li><a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId=<c:out value="${clubHmpgId}"/>">홈</a></li>
			<c:if test="${!empty clubMberClubAuthorTy || !empty SSmberInfo_apple}">
				<li><a href="javascript:" id="viewChManageBtn" data-id="<c:out value="${clubHmpgId}"/>" >동아리 관리</a></li>
			</c:if>
			<c:if test="${empty memInfo}">
				<li><a href="<c:out value='${loginLinkUrl}'/>">로그인</a></li>
			</c:if>
			<c:if test="${!empty memInfo}">
				<li><a href="<c:out value='${logoutLinkUrl}'/>">로그아웃</a></li>
			</c:if>
			<c:if test="${empty SSchMberInfo && certiInfo eq 'Y' && not empty memInfo}">
				<li><a href="javascript:" id="insertChMberBtn" data-id="<c:out value="${clubHmpgId}"/>" >동아리가입신청</a></li>
			</c:if>
			<li><a href="/<c:out value="${ctx}"/>/main.do" target="_blank">학교홈페이지</a></li>
			<%-- <li class="date">개설일 : <c:out value="${clubConfmDt}"/></li> --%>
		</ul>
		<p>
		<span class="tcher">동아리장 <em class="tcher_name"><c:out value="${clubMberNm}"/></em></span>
		</p>		
<%@page import="java.text.DecimalFormat"%>
<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<input type="hidden" value="<c:out value="${certiInfo}"/>">
		<ul>
			<li><a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&srchClasYear=<c:out value="${clasYear}"/>">홈</a></li>
			<c:if test="${!empty clasMberClasAuthorTy || !empty SSmberInfo_apple}">
				<li><a href="javascript:" id="viewChManageBtn" data-id="<c:out value="${clasHmpgId}"/>" >학급홈페이지 관리</a></li>
			</c:if>
			<c:if test="${empty memInfo}">
				<li><a href="<c:out value="${loginLinkUrl}"/>">로그인</a></li>
			</c:if>
			<c:if test="${!empty memInfo}">
				<li><a href="<c:out value="${logoutLinkUrl}"/>">로그아웃</a></li>
			</c:if>
<c:if test="${empty SSchMberInfo && certiInfo eq 'Y' && not empty memInfo && (memInfo.mberTy eq '8' || memInfo.mberTy eq '5')}">
				<li><a href="javascript:" id="insertChMberBtn" data-id="<c:out value="${clasHmpgId}"/>" >학급가입신청</a></li>
			</c:if>
			<li><a href="/<c:out value="${ctx}"/>/main.do" target="_blank" title="새창열림">학교홈페이지</a></li>
			<%-- <li class="date">개설일 : <c:out value="${clasConfmDt}"/></li> --%>
		</ul>
		<p>담임교사 <b><c:out value="${clasMberNm}"/></b>
		</p>
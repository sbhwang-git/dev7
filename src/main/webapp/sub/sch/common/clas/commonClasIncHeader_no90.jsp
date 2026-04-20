<%@page import="java.text.DecimalFormat"%>
<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

	<%--
	<div class="info">
		<c:if test="${clasMberMberNm ne ''}">
		<p class="login_user"><a href="#">
			<img src="/images/sch/co/cv/template/00090/main/090_icon_user.png" alt="" class="mgr5" /> 
			<span class="mgl5">접속자 : </span></a>
		</p>
		<p class="user_modi common_color_white"><c:out value="${clasMberMberNm}"/></p>
		</c:if>
	</div>
	--%>         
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
		<li><a href="/<c:out value="${ctx}"/>/main.do" target="_blank">학교홈페이지</a></li>
	</ul>
					
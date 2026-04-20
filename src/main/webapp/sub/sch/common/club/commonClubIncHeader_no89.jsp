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
			<c:if test="${clubMberMberNm ne ''}">
			<p class="login_user"><a href="#">
			<span>접속자 : <c:out value="${clubMberMberNm}"/></span></a>
			</p>
			<p class="open_date"><a href="#"></a></p>
			</c:if>
		</div>
        --%>   
        
		<ul>
			<li>
				<a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId=<c:out value="${clubHmpgId}"/>" >
				<img src="/images/sch/co/cb/template/<c:out value='${clubTmplatId}'/>/common/icon_topmenu02.png" alt="">홈</a>
			</li>
			<c:if test="${!empty clubMberClubAuthorTy || !empty SSmberInfo_apple}">
			<li>
				<a href="javascript:" id="viewChManageBtn" data-id="<c:out value="${clubHmpgId}"/>" >
				<img src="/images/sch/co/cb/template/<c:out value='${clubTmplatId}'/>/common/icon_topmenu01.png" alt="">동아리 관리</a>
			</li>
			</c:if>
			<c:if test="${empty memInfo}">
				<li><a href="/sso/business.jsp"><img src="/images/sch/co/cb/template/<c:out value='${clubTmplatId}'/>/common/icon_topmenu03.png">로그인</a></li>
			</c:if>
			<c:if test="${!empty memInfo}">
				<li><a href="/sso/logout.jsp"><img src="/images/sch/co/cb/template/<c:out value='${clubTmplatId}'/>/common/icon_topmenu03.png">로그아웃</a></li>
			</c:if>
			<c:if test="${empty SSchMberInfo && certiInfo eq 'Y' && not empty memInfo}">
			<li>
				<a href="javascript:" id="insertChMberBtn" data-id="<c:out value="${clubHmpgId}"/>" >
				<img src="/images/sch/co/cb/template/<c:out value='${clubTmplatId}'/>/common/icon_topmenu03.png" alt="">동아리가입신청</a>
			</li>
			</c:if>
			<li>
				<a href="/<c:out value="${ctx}"/>/main.do" >
				<img src="/images/sch/co/cb/template/<c:out value='${clubTmplatId}'/>/common/icon_topmenu01.png" alt="">학교홈페이지</a>
			</li>
		</ul>


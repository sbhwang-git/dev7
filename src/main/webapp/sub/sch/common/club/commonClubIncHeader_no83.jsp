<%@page import="java.text.DecimalFormat"%>
<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

		<ul>
			<li class="tm02 common_width_px_80"><a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId=<c:out value="${clubHmpgId}"/>" ><img src="/images/sch/co/cb/template/00083/common/icon_tmenu2.png"><span>홈</span></a></li>
			<c:if test="${!empty clubMberClubAuthorTy || !empty SSmberInfo_apple}">
				<li><a href="javascript:" id="viewChManageBtn" data-id="<c:out value="${clubHmpgId}"/>" ><img src="/images/sch/co/cb/template/00083/common/icon_tmenu1.png"><span>동아리관리</span></a></li>
			</c:if>
			<c:if test="${empty memInfo}">
				<li class="tm02 common_width_px_110"><a href="/sso/business.jsp"><img src="/images/sch/co/cv/template/00083/common/icon_tmenu3.png">로그인</a></li>
			</c:if>
			<c:if test="${!empty memInfo}">
				<li class="tm02 common_width_px_120"><a href="/sso/logout.jsp"><img src="/images/sch/co/cv/template/00083/common/icon_tmenu3.png">로그아웃</a></li>
			</c:if>
			<c:if test="${empty SSchMberInfo && certiInfo eq 'Y' && not empty memInfo}">
				<li class="tm03"><a href="javascript:" id="insertChMberBtn" data-id="<c:out value="${clubHmpgId}"/>" ><img src="/images/sch/co/cb/template/00083/common/icon_tmenu3.png"><span>동아리가입신청</span></a></li>
			</c:if>
			<%--
			<c:if test="${clubMberMberNm ne ''}">
			<li class="date">접속자 : <c:out value="${clubMberMberNm}"/></li>
			</c:if>
			--%>
			<li class="tm01"><a href="/<c:out value="${ctx}"/>/main.do" ><img src="/images/sch/co/cb/template/00083/common/icon_tmenu1.png"><span>학교홈페이지</span></a></li>
		</ul>
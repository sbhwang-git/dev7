<%@page import="java.text.DecimalFormat"%>
<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
	

		<ul>
			<li class="tm02 common_width_px_70"><a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&srchClasYear=<c:out value="${clasYear}"/>" ><img src="/images/sch/co/cv/template/00093/common/icon_tmenu2.png" alt="">홈</a></li>
			<c:if test="${!empty clasMberClasAuthorTy || !empty SSmberInfo_apple}">
			<li class="tm01 common_width_px_160"><a href="javascript:" id="viewChManageBtn" data-id="<c:out value="${clasHmpgId}"/>" ><img src="/images/sch/co/cv/template/00093/common/icon_tmenu1.png" alt="">학급홈페이지 관리</a></li>
			</c:if>
			<c:if test="${empty memInfo}">
				<li class="tm03 common_width_px_100"><img src="/images/sch/co/cv/template/00093/common/icon_tmenu3.png" alt=""><a href="<c:out value="${loginLinkUrl}"/>">로그인</a></li>
			</c:if>
			<c:if test="${!empty memInfo}">
				<li class="tm03 common_width_px_120"><img src="/images/sch/co/cv/template/00093/common/icon_tmenu3.png" alt=""><a href="<c:out value="${logoutLinkUrl}"/>">로그아웃</a></li>
			</c:if>
			<c:if test="${empty SSchMberInfo && certiInfo eq 'Y' && not empty memInfo && (memInfo.mberTy eq '8' || memInfo.mberTy eq '5')}">
			<li class="tm03 common_width_px_140"><a href="javascript:" id="insertChMberBtn" data-id="<c:out value="${clasHmpgId}"/>" ><img src="/images/sch/co/cv/template/00093/common/icon_tmenu3.png" alt="">학급가입신청</a></li>
			</c:if>
			<li class="tm01"><a href="/<c:out value="${ctx}"/>/main.do" ><img src="/images/sch/co/cv/template/00093/common/icon_tmenu1.png" alt="">학교홈페이지</a></li>
		</ul>


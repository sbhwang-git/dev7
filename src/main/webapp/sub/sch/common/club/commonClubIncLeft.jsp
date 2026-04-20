<%@page import="java.text.DecimalFormat"%>
<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@page	import="egovframework.nfu.utlsch.AddonUtil"%>
<%request.setAttribute("bbsId", AddonUtil.nvlEmpty(AddonUtil.nvlEmpty(""+request.getAttribute("sch_bbsId"),""+request.getParameter("bbsId"))));%>

	<c:set var="menuCheck" value=""/>
	<%-- 동아리메뉴1 : 동아리소개 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cb/clubHmpg/selectChIrView.do') > -1}">
	<c:set var="menuCheck" value="normal_menu1"/>
	</c:if>

	<%-- 관리메뉴1 : 기본정보 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cb/clubHmpg/selectCbHmpgManage.do') > -1
	            || fn:indexOf(urlStatus,'/cb/clubHmpg/selectChInfo.do') > -1}">
	<c:set var="menuCheck" value="admin_menu1"/>
	</c:if>
	<%-- 관리메뉴2 : 운영관리 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cb/clubHmpg/selectChOperPage.do') > -1}">
	<c:set var="menuCheck" value="admin_menu2"/>
	</c:if>
	<%-- 관리메뉴3 : 권한관리 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cb/clubHmpg/selectChAuthorInfo.do') > -1}">
	<c:set var="menuCheck" value="admin_menu3"/>
	</c:if>
	<%-- 관리메뉴4 : 화면관리 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cb/clubHmpg/selectChScrinInfo.do') > -1}">
	<c:set var="menuCheck" value="admin_menu4"/>
	</c:if>
	<%-- 관리메뉴5 : 동아리소개 관리 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cb/clubHmpg/selectChIrInfo.do') > -1}">
	<c:set var="menuCheck" value="admin_menu5"/>
	</c:if>
	<%-- 관리메뉴6 : 게시판 관리 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cb/clubHmpg/selectChBbsList.do') > -1
	            || fn:indexOf(urlStatus,'/cb/clubHmpg/selectChBbsInfo.do') > -1
	            || fn:indexOf(urlStatus,'/cb/clubHmpg/updateChBbsPage.do') > -1
	            || fn:indexOf(urlStatus,'/cb/clubHmpg/insertChBbsPage.do') > -1}">
	<c:set var="menuCheck" value="admin_menu6"/>
	</c:if>
	<%-- 관리메뉴9 : 회원관리 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cb/clubHmpg/selectChMberList.do') > -1 
	 			|| fn:indexOf(urlStatus,'/cb/clubHmpg/selectChMberInfo.do') > -1
	 			|| fn:indexOf(urlStatus,'/cb/clubHmpg/selectNoChMberList.do') > -1}">
	<c:set var="menuCheck" value="admin_menu9"/>
	</c:if>
	<%-- 관리메뉴10 : 회원관리 --%>
	<c:if test="${fn:indexOf(urlStatus,'/ms/sbscrb/list.do') > -1}">
	<c:set var="menuCheck" value="admin_menu10"/>
	</c:if>
	
	<%-- 선택시 활성화CSS정보 --%>
	<c:set var="selectCss" value=" class='common_font_weight_bold'"/>
	
	<!-- 왼쪽메뉴 시작 -->
	<section id="sideContent">
	<%-- <c:import url="/sub/sch/common/club/commonClubIncInputBasicInfo.jsp"/> --%>
	
	<c:choose>
	<c:when test="${clubAdminAt eq 'Y'}" >
		<!-- 동아리 관리  -->
		<nav class="sideNavi">
		<dl>
		<dt class="f">동아리관리</dt>
		<dd<c:if test="${menuCheck eq 'admin_menu1'}">${selectCss}</c:if>><a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectChInfo.do?clubHmpgId=${clubHmpgId}">기본정보</a></dd>
		<dd<c:if test="${menuCheck eq 'admin_menu2'}">${selectCss}</c:if>><a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectChOperPage.do?clubHmpgId=${clubHmpgId}">운영관리</a></dd>
		<dd<c:if test="${menuCheck eq 'admin_menu3'}">${selectCss}</c:if>><a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectChAuthorInfo.do?clubHmpgId=${clubHmpgId}">권한관리</a></dd>
		
		<dt class="f">메인화면관리</dt>
		<dd<c:if test="${menuCheck eq 'admin_menu4'}">${selectCss}</c:if>><a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectChScrinInfo.do?clubHmpgId=${clubHmpgId}">화면 관리</a></dd>
		
		<dt class="f">컨텐츠관리</dt>
		<dd<c:if test="${menuCheck eq 'admin_menu5'}">${selectCss}</c:if>><a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectChIrInfo.do?clubHmpgId=${clubHmpgId}">동아리소개 관리</a></dd>
		<dd<c:if test="${menuCheck eq 'admin_menu6'}">${selectCss}</c:if>><a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectChBbsList.do?clubHmpgId=${clubHmpgId}">게시판 관리</a></dd>
		
		<dt class="f">회원관리</dt>
		<dd<c:if test="${menuCheck eq 'admin_menu9'}">${selectCss}</c:if>><a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectChMberList.do?clubHmpgId=${clubHmpgId}">회원관리</a></dd>
		</dl>
		</nav>
		<!-- 동아리 관리  -->
	</c:when>
	<c:otherwise>
		<nav class="sideNavi sideNavi_normal">
		<dl>
		<dt>동아리메뉴</dt>
		<dd<c:if test="${menuCheck eq 'normal_menu1'}">${selectCss}</c:if>><a href="javascript:" onClick = "javascript:goChMenu('chIr',this)" title="동아리소개">동아리소개</a></dd>
		<c:forEach var="bbs" items="${chBbsList}" varStatus="status">
		<c:set var="lastCss" value=""/>
		<c:if test="${status.count == fn:length(chBbsList)}">
		<c:set var="lastCss" value=" class='f'"/>
		<c:set var="selectCss" value=" class='common_font_weight_bold f'"/>
		</c:if>
		<dd<c:choose>
			<c:when test="${bbsId eq bbs.bbsId}">${selectCss}</c:when>
			<c:otherwise>${lastCss}</c:otherwise>
			</c:choose>
		><a href="javascript:" onClick = "javascript:goChMenu('bbs',this)" data-id ="<c:out value="${bbs.bbsId}"/>" title="<c:out value="${bbs.bbsSj}"/>"><c:out value="${bbs.bbsSj}"/></a></dd>
		</c:forEach>
		</dl>
		</nav>
	</c:otherwise>
	</c:choose>
	    
	</section>
	<!-- //왼쪽메뉴 끝 --> 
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
	<%-- 학급메뉴1 : 급훈/학급소개 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cv/clashmpg/selectChIrView.do') > -1}">
	<c:set var="menuCheck" value="normal_menu1"/>
	</c:if>
	<%-- 학급메뉴2 : 시간표 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cv/clashmpg/selectChSchdulView.do') > -1}  ">
	<c:set var="menuCheck" value="normal_menu2"/>
	</c:if>

	<%-- 관리메뉴1 : 기본정보 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cv/clashmpg/selectCvHmpgManage.do') > -1
	            || fn:indexOf(urlStatus,'/cv/clashmpg/selectChInfo.do') > -1}">
	<c:set var="menuCheck" value="admin_menu1"/>
	</c:if>
	<%-- 관리메뉴2 : 운영관리 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cv/clashmpg/selectChOperPage.do') > -1}">
	<c:set var="menuCheck" value="admin_menu2"/>
	</c:if>
	<%-- 관리메뉴3 : 권한관리 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cv/clashmpg/selectChAuthorInfo.do') > -1}">
	<c:set var="menuCheck" value="admin_menu3"/>
	</c:if>
	<%-- 관리메뉴4 : 화면관리 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cv/clashmpg/selectChScrinInfo.do') > -1}">
	<c:set var="menuCheck" value="admin_menu4"/>
	</c:if>
	<%-- 관리메뉴5 : 급훈/학급소개 관리 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cv/clashmpg/selectChIrInfo.do') > -1}">
	<c:set var="menuCheck" value="admin_menu5"/>
	</c:if>
	<%-- 관리메뉴6 : 게시판 관리 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cv/clashmpg/selectChBbsList.do') > -1
	            || fn:indexOf(urlStatus,'/cv/clashmpg/selectChBbsInfo.do') > -1
	            || fn:indexOf(urlStatus,'/cv/clashmpg/updateChBbsPage.do') > -1
	            || fn:indexOf(urlStatus,'/cv/clashmpg/insertChBbsPage.do') > -1}">
	<c:set var="menuCheck" value="admin_menu6"/>
	</c:if>
	<%-- 관리메뉴7 : 시간표 관리 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cv/clashmpg/selectChSchdulInfo.do') > -1}">
	<c:set var="menuCheck" value="admin_menu7"/>
	</c:if>
	<%-- 관리메뉴8 : 투표 관리 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cv/clashmpg/selectChVoteInfo.do') > -1}">
	<c:set var="menuCheck" value="admin_menu8"/>
	</c:if>
	<%-- 관리메뉴9 : 회원관리 --%>
	<c:if test="${fn:indexOf(urlStatus,'/cv/clashmpg/selectChMberList.do') > -1 
	 			|| fn:indexOf(urlStatus,'/cv/clashmpg/selectChMberInfo.do') > -1
	 			|| fn:indexOf(urlStatus,'/cv/clashmpg/selectNoChMberList.do') > -1}">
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
	<%-- <c:import url="/sub/sch/common/clas/commonClasIncInputBasicInfo.jsp"/> --%>
	
	<c:choose>
	<c:when test="${clasAdminAt eq 'Y'}" >
		<!-- 학급홈페이지 관리  -->
		<nav class="sideNavi">
		<dl>
		<dt class="f">학급홈페이지관리</dt>
		<dd<c:if test="${menuCheck eq 'admin_menu1'}">${selectCss}</c:if>><a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectChInfo.do?clasHmpgId=${clasHmpgId}&srchClasYear=${clasYear}">기본정보</a></dd>
		<dd<c:if test="${menuCheck eq 'admin_menu2'}">${selectCss}</c:if>><a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectChOperPage.do?clasHmpgId=${clasHmpgId}&srchClasYear=${clasYear}">운영관리</a></dd>
		<dd<c:if test="${menuCheck eq 'admin_menu3'}">${selectCss}</c:if>><a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectChAuthorInfo.do?clasHmpgId=${clasHmpgId}&srchClasYear=${clasYear}">권한관리</a></dd>
		
		<dt class="f">메인화면관리</dt>
		<dd<c:if test="${menuCheck eq 'admin_menu4'}">${selectCss}</c:if>><a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectChScrinInfo.do?clasHmpgId=${clasHmpgId}&srchClasYear=${clasYear}">화면 관리</a></dd>
		
		<dt class="f">컨텐츠관리</dt>
		<dd<c:if test="${menuCheck eq 'admin_menu5'}">${selectCss}</c:if>><a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectChIrInfo.do?clasHmpgId=${clasHmpgId}&srchClasYear=${clasYear}">급훈/학급소개 관리</a></dd>
		<dd<c:if test="${menuCheck eq 'admin_menu6'}">${selectCss}</c:if>><a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectChBbsList.do?clasHmpgId=${clasHmpgId}&srchClasYear=${clasYear}">게시판 관리</a></dd>
		
		<dd<c:if test="${menuCheck eq 'admin_menu7'}">${selectCss}</c:if>><a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectChSchdulInfo.do?clasHmpgId=${clasHmpgId}&srchClasYear=${clasYear}">시간표 관리</a></dd>
		
		<c:if test="${survay ne 'N'}">
		<dd<c:if test="${menuCheck eq 'admin_menu8'}">${selectCss}</c:if>><a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectChVoteInfo.do?clasHmpgId=${clasHmpgId}&srchClasYear=${clasYear}">투표 관리</a></dd>
		</c:if>
		<dt class="f">회원관리</dt>
		<dd<c:if test="${menuCheck eq 'admin_menu9'}">${selectCss}</c:if>><a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectChMberList.do?clasHmpgId=${clasHmpgId}&srchClasYear=${clasYear}">회원관리</a></dd>
		<c:if test="${clasMberClasAuthorTy eq '0'}">
<%-- 			<dd<c:if test="${menuCheck eq 'admin_menu10'}">${selectCss}</c:if>><a href="/<c:out value="${ctx}"/>/ms/sbscrb/list.do?clasHmpgId=${clasHmpgId}&srchClasYear=${clasYear}">담임교사인증</a></dd> --%>
		</c:if>
		</dl>
		</nav>
		<!-- 학급홈페이지 관리  -->
	</c:when>
	<c:otherwise>
		<nav class="sideNavi sideNavi_normal">
		<dl>
		<dt>학급메뉴</dt>
		<dd<c:if test="${menuCheck eq 'normal_menu1'}">${selectCss}</c:if>><a href="javascript:" onClick = "javascript:goChMenu('chIr',this)" title="급훈/학급소개">급훈/학급소개</a></dd>
		<c:if test="${clasTmplatId ne '00131' &&  clasTmplatId ne '00132' && clasTmplatId ne '00133'}">
		<dd<c:if test="${menuCheck eq 'normal_menu2'}">${selectCss}</c:if>><a href="javascript:" onClick = "javascript:goChMenu('schdul',this)" title="시간표">시간표</a></dd>
		</c:if>
		
		<c:forEach var="bbs" items="${chBbsList}" varStatus="status">
		<c:set var="lastCss" value=""/>
		<c:if test="${status.count == fn:length(chBbsList)}">
		<c:set var="lastCss" value=""/>
		<c:set var="selectCss" value=" class='common_font_weight_bold f'"/>
		</c:if>
		<dd <c:choose>
			<c:when test="${bbsId eq bbs.bbsId}">${selectCss}</c:when>
			<c:otherwise>${lastCss}</c:otherwise>
			</c:choose>
		><a href="javascript:" onClick = "javascript:goChMenu('bbs',this)" data-id ="<c:out value="${bbs.bbsId}"/>" title="<c:out value="${bbs.bbsSj}"/>"><c:out value="${bbs.bbsSj}"/></a></dd>
		</c:forEach>
		<dd <c:if test="${menuCheck eq 'normal_menu4'}">${selectCss}</c:if>><a href="javascript:" onClick = "javascript:goChMenu('vote',this)"  title="투표">투표</a></dd>
		<c:if test="${eduNet ne 'N' }">
		<dd <c:if test="${menuCheck eq 'normal_menu3'}">${selectCss}</c:if>><a  href="http://cls.edunet.net/" target="_blank" title="경남e학습터(새창)">경남e학습터</a></dd>
		</c:if>
		
		</dl>
		</nav>
	</c:otherwise>
	</c:choose>
	    
	</section>
	<!-- //왼쪽메뉴 끝 --> 
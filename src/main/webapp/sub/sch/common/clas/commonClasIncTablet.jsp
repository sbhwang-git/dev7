<%@page import="java.text.DecimalFormat"%>
<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<style>
.snb .home{width:40px !important;}
#mNavi #mgnb .snb li{width:41%;}
</style>
	
		<div id="mNavi">
				<div id="mtitle"><a href="javascript:">메뉴닫기</a></div>
				<nav id="mgnb">
						<p>담임교사 <b><c:out value="${clasMberNm}"/></b></p>
						<div class="snb">
								<ul>
									<li class="home"><a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&srchClasYear=<c:out value="${clasYear}"/>"/>홈</a></li>
									<li><a href="/<c:out value="${ctx}"/>/main.do" target="_blank">학교홈페이지</a></li>
									<c:if test="${empty memInfo}">
										<li><a href="/sso/business.jsp">로그인</a></li>
									</c:if>
									<c:if test="${!empty memInfo}">
										<li><a href="/sso/logout.jsp">로그아웃</a></li>
									</c:if>
									<c:if test="${empty SSchMberInfo && certiInfo eq 'Y' && not empty memInfo}">
									<li class="common_width_percent_100"><a href="javascript:" id="insertChMberBtn" data-id="<c:out value="${clasHmpgId}"/>" >학급홈페이지 가입신청</a></li>
									</c:if>
									<%-- <li class="date">개설일 : <c:out value="${clasHmpgInfo.clasConfmDt}"/></li> --%>
								</ul>
						</div>
						<ul>
							<li><a href="javascript:" onClick = "javascript:goChMenu('chIr',this)" title="급훈/학급소개">학급소개</a></li>
							<c:if test="${clasTmplatId ne '00131' &&  clasTmplatId ne '00132' && clasTmplatId ne '00133'}">
							<li><a href="javascript:" onClick="javascript:goChMenu('schdul',this)" title="시간표">시간표</a></li>
							</c:if>
							<c:forEach var="bbs" items="${chBbsList}">
								 <li><a href="javascript:" onClick = "javascript:goChMenu('bbs',this)" data-id ="<c:out value="${bbs.bbsId}"/>" title="<c:out value="${bbs.bbsSj}"/>"><c:out value="${bbs.bbsSj}"/></a></li>
							</c:forEach>
							<li><a href="javascript:" onClick = "javascript:goChMenu('vote',this)"  title="투표">투표</a></li>
							<li><a href="http://cls.edunet.net/" target="_blank" title="경남e학습터(새창)">경남e학습터</a></li>
							
						</ul>
				</nav>
		</div>
		
		<div id="tabletHeader">
		<c:choose>
		<c:when test="${clasTmplatId eq '00133' || clasTmplatId eq '00134'  || clasTmplatId eq '00135' || clasTmplatId eq '00136' || clasTmplatId eq '00137' || clasTmplatId eq '00138' || clasTmplatId eq '00139' || clasTmplatId eq '00140'}">
		<div id="tabletLogo"><a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&srchClasYear=<c:out value="${clasYear}"/>">
							<c:choose>
								<c:when test="${clasTmplatId ne '00135' && clasTmplatId ne '00137' && clasTmplatId ne '00139'  && clasTmplatId ne '00140'  }">
									<span class="schl_name"><c:out value="${clasSysNm}"/>&nbsp;
									<c:if test="${clasHmpgInfo.clasGradeCode ne '0' || clasHmpgInfo.clasGradeCode ne '0'}">
										<c:out value="${clasGradeNm}"/>&nbsp;	
									</c:if>
									<c:out value="${clasHmpgNm}"/></span></a><br>
								</c:when>
								<c:otherwise>
								<c:out value="${clasSysNm}"/>&nbsp;
								<c:if test="${clasHmpgInfo.clasGradeCode ne '0' || clasHmpgInfo.clasGradeCode ne '0'}">
									<c:out value="${clasGradeNm}"/>&nbsp;	
								</c:if>
								<c:out value="${clasHmpgNm}"/></a><br>
								</c:otherwise>
							</c:choose>
		</div>
				<div id="tabletGnb">
					<c:set var="menuOpenFile" value="btn_menu_t.gif"/>
						<c:set var="menuOpenFile" value="btn_menu_t.png"/>
					<div id="menuOpen"><a href="#menuOpen" title="메뉴열기">
					<c:if test="${clasTmplatId ne '00134' && clasTmplatId ne '00138' }">
					<img src="/images/sch/co/cv/template/<c:out value="${clasTmplatId}"/>/common/<c:out value="${menuOpenFile}"/>" alt="메뉴열기">
					</c:if>
					</a></div>
					<c:if test="${empty SSchMberInfo && certiInfo eq 'Y' && not empty memInfo && (mberinfo.mberTy eq '8' || mberinfo.mberTy eq '5')}">
					<p class="join"><a href="#" id="insertChMberBtn" data-id="<c:out value="${clasHmpgId}"/>">가입</a></p>
					</c:if>
				</div>
			
		</c:when>
		<c:otherwise>
		<div id="tabletLogo"><a href="/<c:out value="${ctx}"/>/cv/clashmpg/selectCvHmpgInfo.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&srchClasYear=<c:out value="${clasYear}"/>"><c:out value="${clasSysNm}"/>&nbsp;
					<c:if test="${clasHmpgInfo.clasGradeCode ne '0' || clasHmpgInfo.clasGradeCode ne '0'}">
						<c:out value="${clasGradeNm}"/>&nbsp;	
					</c:if>
				<c:out value="${clasHmpgNm}"/></a><br>
				<div id="tabletGnb">
					<c:set var="menuOpenFile" value="btn_menu_t.gif"/>
					<c:if test="${clasTmplatId eq '00099' || clasTmplatId eq '00133'}">
						<c:set var="menuOpenFile" value="btn_menu_t.png"/>
					</c:if>
					<div id="menuOpen"><a href="#menuOpen" title="메뉴열기">
					<c:if test="${clasTmplatId ne '00131'  && clasTmplatId ne '00132' }">
					<img src="/images/sch/co/cv/template/<c:out value="${clasTmplatId}"/>/common/<c:out value="${menuOpenFile}"/>" alt="메뉴열기">
					</c:if></a></div>
					<%--
					<c:if test="${empty SSchMberInfo && certiInfo eq 'Y' && not empty memInfo}">
					<p class="join"><a href="javascript:" id="insertChMberBtn" data-id="<c:out value="${clasHmpgId}"/>" >학급홈페이지<br/>가입신청</a></p>
					</c:if>
					--%>
					<c:if test="${empty SSchMberInfo && certiInfo eq 'Y' && not empty memInfo && (mberinfo.mberTy eq '8' || mberinfo.mberTy eq '5')}">
					<c:if test="${clasTmplatId eq '00131' || clasTmplatId eq '00132'}">
					<p class="join"><a href="#" id="insertChMberBtn" data-id="<c:out value="${clasHmpgId}"/>">가입</a></p>
					</c:if>
					</c:if>
				</div>
			</div>
		</c:otherwise>
		</c:choose>
			
		</div>

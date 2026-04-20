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
						<p>동아리장 <b><c:out value="${clubMberNm}"/></b></p>
						<div class="snb">
								<ul>
									<li class="home"><a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId=<c:out value="${clubHmpgId}"/>"/>홈</a></li>
									<li><a href="/<c:out value="${ctx}"/>/main.do" target="_blank">학교홈페이지</a></li>
									<c:if test="${empty memInfo}">
										<li><a href="/sso/business.jsp">로그인</a></li>
									</c:if>
									<c:if test="${!empty memInfo}">
										<li><a href="/sso/logout.jsp">로그아웃</a></li>
									</c:if>
									<c:if test="${empty SSchMberInfo && certiInfo eq 'Y' && not empty memInfo}">
									<li class="common_width_percent_100"><a href="javascript:" id="insertChMberBtn" data-id="<c:out value="${clubHmpgId}"/>" >동아리 가입신청</a></li>
									</c:if>
									<%-- <li class="date">개설일 : <c:out value="${clubHmpgInfo.clubConfmDt}"/></li> --%>
								</ul>
						</div>
						<ul>
							<li><a href="javascript:" onClick = "javascript:goChMenu('chIr',this)" title="동아리소개">동아리소개</a></li>
							<c:forEach var="bbs" items="${chBbsList}">
								 <li><a href="javascript:" onClick = "javascript:goChMenu('bbs',this)" data-id ="<c:out value="${bbs.bbsId}"/>" title="<c:out value="${bbs.bbsSj}"/>"><c:out value="${bbs.bbsSj}"/></a></li>
							</c:forEach>
						</ul>
				</nav>
		</div>
		
		<div id="tabletHeader">
		<c:choose>
			<c:when test="${clubTmplatId eq '00133' || clubTmplatId eq '00134'  || clubTmplatId eq '00135' || clubTmplatId eq '00136' || clubTmplatId eq '00137' || clubTmplatId eq '00138' || clubTmplatId eq '00139' || clubTmplatId eq '00140'}">
			<div id="tabletLogo"><a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId=<c:out value="${clubHmpgId}"/>">
					<c:choose>	
					<c:when test="${clubTmplatId ne '00135' && clubTmplatId ne '00137' && clubTmplatId ne '00139'  && clubTmplatId ne '00140'  }">
					<span class="schl_name"><c:out value="${clubSysNm}"/>
					<c:if test="${clubHmpgInfo.clubGradeCode ne '0' || clubHmpgInfo.clubGradeCode ne '0'}">
						<c:out value="${clubGradeNm}"/>&nbsp;	
					</c:if>
				<c:out value="${clubHmpgNm}"/></span></a><br>
				</c:when>
				<c:otherwise>
				<c:if test="${clubHmpgInfo.clubGradeCode ne '0' || clubHmpgInfo.clubGradeCode ne '0'}">
						<c:out value="${clubGradeNm}"/>&nbsp;	
					</c:if>
				<c:out value="${clubHmpgNm}"/></a><br>
				</c:otherwise>
				</c:choose>
				</div>
				<div id="tabletGnb">
						<c:set var="menuOpenFile" value="btn_menu_t.png"/>
					
					<div id="menuOpen"><a href="#menuOpen" title="메뉴열기">
				<c:if test="${clubTmplatId ne '00134' && clubTmplatId ne '00138' }">
					<img src="/images/sch/co/cv/template/<c:out value="${clubTmplatId}"/>/common/<c:out value="${menuOpenFile}"/>" alt="메뉴열기">
					</c:if>
					</a></div>
					<%--
					<c:if test="${empty SSchMberInfo && certiInfo eq 'Y' && not empty memInfo}">
					<p class="join"><a href="javascript:" id="insertChMberBtn" data-id="<c:out value="${clubHmpgId}"/>" >동아리<br/>가입신청</a></p>
					</c:if>
					--%>
				</div>
			</c:when>
			<c:otherwise>
			<div id="tabletLogo"><a href="/<c:out value="${ctx}"/>/cb/clubHmpg/selectCbHmpgInfo.do?clubHmpgId=<c:out value="${clubHmpgId}"/>"><c:out value="${clubSysNm}"/>&nbsp;
					<c:if test="${clubHmpgInfo.clubGradeCode ne '0' || clubHmpgInfo.clubGradeCode ne '0'}">
						<c:out value="${clubGradeNm}"/>&nbsp;	
					</c:if>
				<c:out value="${clubHmpgNm}"/></a><br>
				<div id="tabletGnb">
					<c:set var="menuOpenFile" value="btn_menu_t.gif"/>
					<c:if test="${clubTmplatId eq '00099' || clubTmplatId eq '00133'}">
						<c:set var="menuOpenFile" value="btn_menu_t.png"/>
					</c:if>
					
					<div id="menuOpen"><a href="#menuOpen" title="메뉴열기">
					<c:if test="${clubTmplatId ne '00131'  && clubTmplatId ne '00132' }">
					<img src="/images/sch/co/cv/template/<c:out value='${clubTmplatId}'/>/common/<c:out value='${menuOpenFile}'/>" alt="메뉴열기">
					</c:if>
					</a></div>
					<%--
					<c:if test="${empty SSchMberInfo && certiInfo eq 'Y' && not empty memInfo}">
					<p class="join"><a href="javascript:" id="insertChMberBtn" data-id="<c:out value="${clubHmpgId}"/>" >동아리<br/>가입신청</a></p>
					</c:if>
					--%>
				</div>
			</div>
			</c:otherwise>
			</c:choose>
		</div>

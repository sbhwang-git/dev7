<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!-- 로그인체크 -->
<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
<c:set var="appleInfo" value="${ssId }_SSmberInfo_apple" />
<!-- //로그인체크 -->

<div class="area_header"> 
	<!-- 헤더 -->
	<header>
		<h1><a href="#"><img src="/images/sch/web/minwon/common/logo.png" alt=""></a></h1>
		<div class="top_menu">
			<ul>
				<li><a title="홈" href="/minwon/main.do">홈</a></li>

					<c:if test="${empty sessionScope[appleInfo]}">
                	<%-- <li><a href="http://helpsc.cne.go.kr/sso/business.jsp" title="로그인">로그인</a></li> --%>
                	<li><a href="http://helpsc.cne.go.kr/minwon/sso/business.do" title="로그인">로그인</a></li>
					</c:if>
					<c:if test="${!empty sessionScope[appleInfo]}">
					<%-- <li><a href="http://helpsc.cne.go.kr/sso/logout.jsp" title="로그아웃">로그아웃</a></li> --%>
					<li><a href="http://helpsc.cne.go.kr/minwon/sso/logout.do" title="로그아웃">로그아웃</a></li>
					</c:if>
			</ul>

		</div>
		<div id="web"> 
			<!--START-->
			<nav id="webNavi">
				<ul id="gnb">
					<li class="mNavi"><a href="/minwon/cv/cvpl/list.do">민원센터</a></li>
				</ul>
			</nav>
			<!--END-->
		</div>
	</header>
	<!-- 헤더--> 
</div>			
<!-- tablet, moblie -->
<div id="tablet">
	<div id="mNavi">
		<div id="mtitle">
			<a href="#">메뉴닫기</a>
		</div>
		<nav id="mgnb">
			<div class="snb">
				<ul>
				<li><a title="홈" href="/minwon/main.do">홈</a></li>

					<c:if test="${empty sessionScope[appleInfo]}">
                	<li><a href="/minwon/lo/login/loginPage.do" title="로그인">로그인</a></li>
					</c:if>
					<c:if test="${!empty sessionScope[appleInfo]}">
					<li><a href="/minwon/lo/login/logout.do" title="로그아웃">로그아웃</a></li>
					</c:if>
			</ul>
			</div>
		</nav>
	</div>
</div>

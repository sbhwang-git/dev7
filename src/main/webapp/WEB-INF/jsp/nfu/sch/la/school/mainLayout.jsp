<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="ko">
	<head>
		<meta charset="utf-8">
		<c:import url="/sub/sch/common/commonInc1.jsp"/>
		<meta http-equiv="X-UA-Compatible" content="IE=edge">
		<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">
        <title>충청남도초등학교</title>
        <meta name="keywords" content="충청남도초등학교">
		<meta name="description" content="충청남도초등학교 홈페이지에 오신 것을 환영합니다. ">
		<link rel="stylesheet" href="/css/sch/template/00_common/css/common_v1.css" media="all">
		<link rel="stylesheet" href="/css/sch/template/00_common/css/webfont.css" media="all">
		<link rel="stylesheet" href="/css/sch/web/school/layout.css" media="all">
		<link rel="stylesheet" href="/css/sch/web/school/main.css" media="all">
		<link rel="stylesheet" href="/css/sch/web/school/main_widget.css" media="all">
		<link rel="stylesheet" href="/css/sch/web/school/quickMenu.css" media="all">
        <link href="/css/sch/web/common/main.css" rel="stylesheet">
        <link href="/css/sch/com/jquery/jquery-ui.min.css" rel="stylesheet" />
        <script type="text/javascript" src="/js/sch/html5shiv.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
        <script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.easing.1.3.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.bpopup.min.js"></script>
		<script src="/js/sch/jquery.bxslider.js"></script><!-- 비주얼 롤링 -->
		<script src="/js/sch/common.js"></script>
	    <script src="/js/sch/slick.min.js"></script><!-- 추가 js / 비주얼 롤링 -->
		<script src="/js/sch/main.js"></script><!-- 1비주얼 롤링 & 팝업레이어 -->
		<script src="/js/sch/common-scroll.js"></script>
		<script src="/js/sch/template/00420/common.js"></script>
		<script src="/js/sch/template/00420/main.js"></script>
        <c:import url="/sub/sch/common/commonInc2.jsp"/>
        <c:import url="/sub/sch/common/commonBuild.jsp"/>
	</head>
    <body>
        <c:import url="/sub/sch/common/commonIncBody1.jsp"/>
    	<!-- 바로가기 -->
        <div id="skipArea">
            <a href="#gnb">메인메뉴 바로가기</a> 
            <a href="#container">본문으로 바로가기</a>
        </div>
        <!-- //바로가기 -->
        <div id="wrap">
        	<!-- header -->
        	<c:if test="${webUseAt eq 'Y'}">
           		<c:import url="build_header.jsp" />
           	</c:if>
           	<c:if test="${webUseAt ne 'Y'}">
				<c:import url="header.jsp" />
			</c:if>   
            <!-- //header  -->
            <div class="box_mot_1">  
	            <!-- container -->
	            <div id="container">
	            	<c:if test="${webUseAt eq 'Y'}">
	            		<%@ include file="/.builder" %>
	            	</c:if>
	            	<c:if test="${webUseAt ne 'Y'}">
						<c:import url="main.jsp" />
					</c:if>   
				</div>
	            <!-- //container -->
	            <!-- footer -->
	            <c:import url="footer.jsp" />   
	            <!-- // footer -->
            </div>
        </div>
        <c:import url="/sub/sch/common/commonIncBody2.jsp"/>
    </body>
</html>
<c:import url="/sub/sch/common/commonInc3.jsp"/>


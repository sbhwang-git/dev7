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
        <title><c:out value="${htmlTitle }" /></title>    
        <meta name="keywords" content="${htmlTitle }">
		<meta name="description" content="${htmlTitle } 홈페이지에 오신 것을 환영합니다. ">
	  	<link rel="stylesheet" href="/css/sch/template/00_common/css/webfont.css" media="all">
        <link href="/css/sch/template/00_common/common_v1.css" rel="stylesheet">
        <link href="/css/sch/template/00348/main.css" rel="stylesheet">
        <link href="/css/sch/template/00348/layout.css" rel="stylesheet">
        <link href="/css/sch/template/00348/main_widget.css" rel="stylesheet">
        <link href="/css/sch/template/00348/quickMenu.css" rel="stylesheet">
        <link href="/css/sch/web/common/main.css" rel="stylesheet">
        <link href="/css/sch/com/jquery/jquery-ui.min.css" rel="stylesheet" />
        <script type="text/javascript" src="/js/sch/html5shiv.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
        <script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.easing.1.3.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.bpopup.min.js"></script>
		<script type="text/javascript" src="/js/sch/template/00348/jquery.bxslider.js"></script>
        <c:import url="/sub/sch/common/commonInc2.jsp"/>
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
			<c:import url="header.jsp" />   
            <!-- //header  -->
            <div class="box_mot_1">  
	            <!-- container -->
	            <div id="container"> 
					<c:import url="main.jsp" />   
				</div>
	            <!-- //container -->
	            	<!-- 배너존 -->
	            <c:import url="/sub/sch/common/commonBannerZone2.jsp"/>
	               <!-- 배너존 -->
	            <!-- footer -->
	            <c:import url="footer.jsp" />   
	            <!-- // footer -->
            </div>
        </div>
        <script type="text/javascript" src="/js/sch/common-scroll.js"></script>
        <script type="text/javascript" src="/js/sch/common.js"></script>
        <script type="text/javascript" src="/js/sch/main.js"></script>
        <script type="text/javascript" src="/js/sch/template/00348/common.js"></script>
        <script type="text/javascript" src="/js/sch/template/00348/main.js"></script>
        <c:import url="/sub/sch/common/commonIncBody2.jsp"/>
    </body>
</html>
<c:import url="/sub/sch/common/commonInc3.jsp"/>

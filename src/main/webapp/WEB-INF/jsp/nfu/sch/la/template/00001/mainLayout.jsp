<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="ko">
	<head>
		<meta charset="utf-8">
		<meta http-equiv="X-UA-Compatible" content="IE=edge">
		<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">
        <title><c:out value="${htmlTitle }" /></title>    
        <link href="/css/sch/web/isptc/main.css" rel="stylesheet">
        <script type="text/javascript" src="/js/sch/html5shiv.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
        <script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.easing.1.3.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.bpopup.min.js"></script>
		<script type="text/javascript" src="/js/sch/main.js"></script>
        <script type="text/javascript" src="/js/sch/common.js"></script>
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
        	<!-- header  -->
            <header id="header">
                <div class="temp">
                	<c:import url="header.jsp" />   
                </div>
            </header>
            <!-- //header  --> 
            <!-- container -->
            <a href="#" name="container" title="메인콘텐츠 바로가기" class="hid"></a>
            
			<div id="container">
				<c:import url="main.jsp" />   
			</div>
            <!-- //container -->
            
            <!-- footer -->
            <c:import url="footer.jsp" />   
            <!-- // footer -->
        </div>
        <c:import url="/sub/sch/common/commonIncBody2.jsp"/>
    </body>
</html>
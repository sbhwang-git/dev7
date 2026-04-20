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
		<link href="/css/sch/web/minwon/common.css" rel="stylesheet">
        <link href="/css/sch/web/minwon/sub.css" rel="stylesheet">
        <link href="/css/sch/web/minwon/board.css" rel="stylesheet">
        <link href="/css/sch/com/jquery/jquery-ui.min.css" rel="stylesheet" />
        <script type="text/javascript" src="/js/sch/html5shiv.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
        <script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.easing.1.3.js"></script>
	</head>
    <body>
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
	            <div id="sub_container">
					<div class="sub_visual"> <img src="/images/sch/web/minwon/sub/S_visual.png" alt="민원안내 경상남도교육청 학교홈페이지 민원관리센터 입니다"> </div>
					<div class="sub_content">
						<section id="subContent">
							<h1 class="hid">
								<a href="#" name="subContent">민원관리</a>
							</h1>
						
							<!-- 서브 페이지 내용 -->
							<div class="subContent_body">
								<!-- 페이지뷰 -->
								<div> <c:import url="/WEB-INF/jsp/${content}" /></div> 
								<!-- //페이지뷰 --> 
							</div>
							<!-- //서브 페이지 내용 끝 --> 
						</section>					
						<!-- 페이지뷰 -->
					</div>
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
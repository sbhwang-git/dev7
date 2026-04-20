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
        <link href="/css/sch/template/00408/common.css" rel="stylesheet">
        <link href="/css/sch/template/00408/sub.css" rel="stylesheet">
        <link href="/css/sch/template/00408/layout.css" rel="stylesheet">
        <link href="/css/sch/template/00408/con_common.css" rel="stylesheet">
        <link rel="stylesheet" href="/css/sch/template/00_common/css/common_v1.css" media="all">
		<link rel="stylesheet" href="/css/sch/template/00_common/css/webfont.css" media="all">
        <link href="/css/sch/web/common/sub.css" rel="stylesheet">
        <link href="/css/sch/co/na/ntt.css" rel="stylesheet">
        <link href="/css/sch/com/jquery/jquery-ui.min.css" rel="stylesheet" />
        <script type="text/javascript" src="/js/sch/html5shiv.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
        <script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.easing.1.3.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.bpopup.min.js"></script>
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
        	<!-- header  -->
            <c:import url="header.jsp" />   
            <!-- //header  --> 
            <div class="box_mot_1"> 
	            <!-- container -->
	            <div id="sub_container">
	            	<!-- 서브 비주얼 -->
	            	${subVisualInfo}
                    <!-- //서브비주얼 -->
					<div class="sub_content">
						<!-- 왼쪽메뉴 시작 -->
		                <c:import url="left.jsp" />   
		                <!-- //왼쪽메뉴 끝 --> 
	                	<!-- sub Content -->
                		<section id="subContent">
                			<c:import url="navi.jsp" /> 
	                		<!-- 서브 페이지 내용 -->
	                		<div class="subContent_body"> 
	                			<c:import url="/sub/sch/common/commonSns.jsp" />
	                			<div>
                                	<!-- 서브콘텐츠 -->
                                	<c:import url="tab.jsp" />
									<c:import url="/WEB-INF/jsp/${content}" />
									<!-- //서브콘텐츠 -->
                                </div>
	                     	</div>			
		                    <!-- //서브 페이지 내용 끝 -->
		                   	<c:import url="/WEB-INF/jsp/nfu/sch/ap/dt/dtaView.jsp" />
	                 	</section>		
	                 	<!-- //sub Content 끝 -->		
					</div>
					<!-- footer -->
		            <c:import url="footer.jsp" />   
		            <!-- // footer -->
				</div>	
	            <!-- //container -->
	    	</div>
        </div>
		<!-- 퀵메뉴/학급반 바로가기(서브) -->
		<c:import url="/sub/sch/common/commonRightMenuSub.jsp"/>	
		<!--  퀵메뉴/학급반 바로가기 -->
        <script type="text/javascript" src="/js/sch/common-scroll.js"></script>
        <script type="text/javascript" src="/js/sch/common.js"></script>
        <script type="text/javascript" src="/js/sch/sub.js"></script>
        <script type="text/javascript" src="/js/sch/template/00408/common.js"></script>
        <c:import url="/sub/sch/common/commonIncBody2.jsp"/>
    </body>
</html>
<c:import url="/sub/sch/common/commonInc3.jsp"/>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
	<head>
		<meta charset="utf-8">
		<meta http-equiv="X-UA-Compatible" content="IE=edge">
        <link href="/css/sch/ad/qr/common.css" rel="stylesheet">
        <link href="/css/sch/ad/qr/style.css" rel="stylesheet">
        <link href="/css/sch/web/common/common_style.css" rel="stylesheet">
        <link href="/css/sch/web/common/common.css" rel="stylesheet">
        <link href="/css/sch/web/common/webfont.css" rel="stylesheet">
        <script type="text/javascript" src="/js/sch/jquery.min.js"></script>
        <%--뒤로가기 방지 --%>
        <script type="text/javascript">
        
 	        history.pushState(null, null, location.href);
	
	        window.onpopstate = function(event) {
	
	        	history.go(1);
	
	        };
        </script>
	</head>
	<body>
	<!-- sub Content -->
	<!-- 서브 페이지 내용 -->
		<div id="wrap" style="height:100%;">
			<div id="header">
		    	<h1><img src="/images/sch/ad/qr/logo.png3" alt="경상남도교육청 교육연구정보원" /></h1>
		    </div>
	    
	    	<h2 class="title2"><img src="/images/sch/ad/qr/title3.png"></h2>
	    
		    <div class="container">
		    	<p style="text-align: center;  font-size: 30px; margin-top: 50px; color: #000">설문조사에 참여해 주셔서 감사합니다.</p>
		        <p class="link_img"><img src="/images/sch/ad/qr/btn_link.jpg" alt="학교홈페이지 이용자 만족도 조사" usemap="#Map" border="0" />
		            <map name="Map" id="Map">
		                <area shape="rect" coords="385,213,512,245" href="#" alt="바로가기" />
		            </map>
		        </p>
		        
		    </div>
		</div>
	</body>
</html>
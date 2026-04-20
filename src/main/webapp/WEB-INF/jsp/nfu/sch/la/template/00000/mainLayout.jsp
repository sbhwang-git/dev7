<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="ko">
	<head>
		<meta charset="utf-8">
		<meta http-equiv="X-UA-Compatible" content="IE=edge">
		<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">
        <title>관리자 홈페이지</title>    
        <link href="/css/sch/admin.css" rel="stylesheet">
        <script src="/js/sch/jquery.min.js"></script>
        <script src="/js/sch/admin.js"></script>
	</head>
    <body class="nav-md">
        <div id="wrap">
            <div id="container">
                <!-- 왼쪽:콘텐츠 -->
                <c:import var="left" url="/WEB-INF/jsp/nfu/sch/la/apple/left.jsp" />   
                <!-- //왼쪽:콘텐츠 -->                  
                
                <!-- 메뉴버튼 -->
                <c:import var="left" url="/WEB-INF/jsp/nfu/sch/la/apple/subHeader.jsp" />
                <!-- /메뉴버튼 -->
                  
                <!-- 오른쪽 -->
                <div class="main_content">
                	<c:import var="left" url="/WEB-INF/jsp/nfu/sch/la/apple/navi.jsp" />
					
                    <!-- 콘텐츠 -->               
                    <div class="content_body">
                        <c:import var="left" url="/WEB-INF/jsp/nfu/sch/${content }" scope="request" />
                    </div> 
                    <!-- //콘텐츠 --> 

                    <!-- footer -->

                    <!-- //footer -->
                </div>
                <!-- //오른쪽 -->
            </div>
    
        </div>
    </body>
</html>
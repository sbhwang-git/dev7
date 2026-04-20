<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<% request.setCharacterEncoding("UTF-8"); %>
<!DOCTYPE html>
<html lang="ko">
	<head>
		<meta charset="utf-8">
		<meta http-equiv="X-UA-Compatible" content="IE=edge" />
		<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0" />
		<title>${param.schoolName }</title>
		<link rel=" shortcut icon" href="/favicon.ico">
		<link rel="icon" href="/favicon.ico">
	
		<!-- 레이아웃 CSS -->
		<link rel="stylesheet" href="/css/sch/template/portal/layout.css" media="all"> <!-- 레이아웃 css -->
		<link rel="stylesheet" href="/css/sch/template/portal/main.css" media="all"> <!-- 메인 css -->
		<link rel="stylesheet" href="/css/sch/template/portal/sub.css" media="all"> <!-- 서브 css -->
	
		<!--[if lt IE 9]>
		<script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
		<script src="https://oss.maxcdn.com/libs/respond.js/1.3.0/respond.min.js"></script>
		<![endif]-->
	
		<!-- 공통파일 js -->
		<script src="/js/sch/template/portal/jquery.min.js"></script>
		<script src="/js/sch/template/portal/jquery.rwdImageMaps.min.js"></script>
		<script src="/js/sch/template/portal/slick.min.js"></script> <!--하단 배너 슬라이드 -->
		<script src="/js/sch/template/portal/common.js"></script>
		<script src="/js/sch/template/portal/main.js"></script>
	</head>
	<body>
		<!-- 바로가기 -->
		<div id="skipArea">
			<a href="#container">본문으로 바로가기</a>
			<a href="#gnb">메인메뉴 바로가기</a>
		</div>
		<!-- //바로가기 -->
		<div id="wrap">
			<c:import url="header.jsp"></c:import>
			<c:import url="main.jsp"></c:import>
			<c:import url="footer.jsp"></c:import>
		</div>
	</body>
</html>
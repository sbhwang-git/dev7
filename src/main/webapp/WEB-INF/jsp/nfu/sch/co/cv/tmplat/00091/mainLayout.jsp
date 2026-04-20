<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="ko">
<head>
<c:import url="/sub/sch/common/clas/commonClasInc1.jsp" />
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">
<title>${clasTitle}</title>

<link rel="stylesheet" href="/css/sch/web/common/common.css" media="all">
<link rel="stylesheet" href="/css/sch/co/cv/template/00091/layout.css" media="all">
<link rel="stylesheet" href="/css/sch/co/cv/template/00091/main.css" media="all">
<link rel="stylesheet" href="/css/sch/co/cv/template/00091/main_widget.css" media="all">
<script type="text/javascript" src="/js/sch/co/cv/template/jquery.min.js"></script>
<script type="text/javascript" src="/js/sch/html5shiv.js"></script>
<script type="text/javascript" src="/js/sch/co/cv/template/common.js"></script>
<script type="text/javascript" src="/js/sch/co/cv/template/jquery.bxslider.js"></script><!-- 180713 비주얼 롤링 -->
<!-- <script type="text/javascript" src="/js/sch/main.js"></script>180713 비주얼 롤링 & 팝업레이어 -->
<script type="text/javascript" src="/js/sch/co/cv/template/00091/main.js"></script>
<script type="text/javascript" src="/js/sch/co/cv/com/clasHmpg.js"></script>
<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
<script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
<script type="text/javascript" src="/js/sch/common.js"></script>
<script type="text/javascript" src="/js/sch/jquery.bpopup.min.js"></script>
<c:import url="/sub/sch/common/clas/commonClasInc2.jsp" />
</head>
<body>
<c:import url="/sub/sch/common/clas/commonClasIncBody1.jsp" />
<!-- 바로가기 -->
<div id="skipArea"> <a href="#gnb">메인메뉴 바로가기</a> <a href="#container">본문으로 바로가기</a> </div>
<!-- //바로가기 -->
<div id="wrap"> 
		<!-- web -->
		
		<!-- 헤더 --> 
		<div class="area_header">
			<c:import url="header.jsp" /> 
		</div>
		<!-- 헤더-->
		
		<!-- tablet, moblie -->
		<div id="tablet">
			<c:import url="tablet.jsp" /> 
		</div>
		<!-- //tablet -->
		
		<div class="box_mot_1"> 
			<!-- 컨테이너 -->
			<div id="container">
					<div class="main_content">
						<c:import url="main.jsp" /> 
					</div>
			</div>
			<!-- //컨테이너 --> 
				
			<!-- footer -->
<!-- 			<footer> -->
<!-- 	            <div class="area_footer"> -->
<!-- 	                <div class="box_footer"> -->
<!-- 	                    <div class="footer_link clearfix"> -->
<!-- 	                        <button type="button">Footer Link</button> -->
<%-- 	                        <ul><c:out value="${footerLinkUrlInfo}"/></ul> --%>
<!-- 	                    </div> -->
<!-- 	                    <div class="box_info clearfix"> -->
<%-- 	                        <address><c:out value="${addressInfo}"/></address> --%>
<!-- 	                    </div> -->
<%-- 	                    <p class="copyright"><c:out value="${copyrightInfo}"/></p> --%>
<!-- 	                </div> -->
<!-- 	            </div> -->
<!-- 	        </footer> -->
			<c:import url="/sub/sch/common/clas/commonClasIncFooter.jsp" />   
			<!-- // footer --> 
		</div>
</div>
<c:import url="/sub/sch/common/clas/commonClasIncBody2.jsp" />
</body>
</html>
<c:import url="/sub/sch/common/clas/commonClasInc3.jsp" />
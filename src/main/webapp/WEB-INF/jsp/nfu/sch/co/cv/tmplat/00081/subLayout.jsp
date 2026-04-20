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
<link rel="stylesheet" href="/css/sch/co/cv/template/00081/layout.css" media="all">
<link rel="stylesheet" href="/css/sch/co/cv/template/00081/sub.css" media="all">
<link rel="stylesheet" href="/css/sch/co/cv/template/00081/main_widget.css" media="all">
<link href="/css/sch/com/jquery/jquery-ui.min.css" rel="stylesheet" />
<link href="/css/sch/co/cv/ntt.css" rel="stylesheet">
<link href="/css/sch/com/jquery/select2.css" rel="stylesheet" />
<script type="text/javascript" src="/js/sch/co/cv/template/jquery.min.js"></script>
<script type="text/javascript" src="/js/sch/html5shiv.js"></script>
<script type="text/javascript" src="/js/sch/co/cv/template/common.js"></script>
<script type="text/javascript" src="/js/sch/co/cv/template/jquery.bxslider.js"></script><!-- 180713 비주얼 롤링 -->
<script type="text/javascript" src="/js/sch/co/cv/template/00081/main.js"></script><!-- 180713 비주얼 롤링 & 팝업레이어 -->
<script src="/js/sch/calendar.js"></script>
<script src="/js/sch/jquery-ui.min.js"></script>
<script src="/js/sch/select2.js"></script> 
<script src="/js/sch/jquery.form.min.js"></script> 
<script src="/js/sch/jquery.bpopup.min.js"></script>
<script src="/js/sch/jquery.easing.1.3.js"></script>
<script src="/js/sch/calendar.js"></script>
<script src="/js/sch/common.js"></script> 
<script type="text/javascript" src="/js/sch/co/cv/com/clasHmpg.js"></script>
<c:import url="/sub/sch/common/clas/commonClasInc2.jsp" />
</head>

	<body>
	<c:import url="/sub/sch/common/clas/commonClasIncBody1.jsp" />
		<!-- 바로가기 -->
		<div id="skipArea"> <a href="#sub_container">본문으로 바로가기</a> <a href="#sideContent">메인메뉴 바로가기</a> </div>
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
				<div id="sub_container">
					<div class="sub_content"> 
						<!-- LEFT--> 
                    	<c:import url="left.jsp" />
                    	<!-- //LEFT -->  
                        
                        <!-- sub Content -->
                		<section id="subContent">
                    		<h1 class="hid"></h1>
                            <p id="location">
<!--                             <a href="#"> -->
<!-- 							<img src="/images/sch/co/cv/template/00081/sub/sch/icoHome.gif" alt="메인페이지"> -->
<!-- 							</a> -->
<!--                                 <strong></strong> -->
                            </p>
                            
                        	<hr>
                        	<!-- 서브 페이지 내용 -->
                        	<div class="subContent_body"> 
<!--                         		<h2 id="pageTitle"></h2>  -->
                        		
                        		<!-- commonClasSns  -->
                        		<c:import url="/sub/sch/common/clas/commonClasSns.jsp" />
                        		<!-- //commonClasSns  -->
                                
                            	<!-- 페이지뷰 -->
                            	<c:import url="/WEB-INF/jsp/${content}" />
                                <!-- //페이지뷰 -->
                                
                        	</div>
                        	<!-- //서브 페이지 내용 끝 -->           
                    	</section>
                    	<!-- //sub Content 끝 -->

					</div>
				</div>
				<!-- //컨테이너 --> 
				
				<!-- footer -->
				<c:import url="/sub/sch/common/clas/commonClasIncFooter.jsp" />   
				<!-- // footer -->
				 
			</div>
		</div>
	<c:import url="/sub/sch/common/clas/commonClasIncBody2.jsp" />
	</body>
</html>
<c:import url="/sub/sch/common/clas/commonClasInc3.jsp" />
<script>
$(function () {
	var sysId= "${ctx}"; 
	if(sysId == "eungwang-s"){
	var title=$("head title").text();
	title += "-"+$('#pageTitle').text();
	$("head title").text(title);
	}
});

</script>
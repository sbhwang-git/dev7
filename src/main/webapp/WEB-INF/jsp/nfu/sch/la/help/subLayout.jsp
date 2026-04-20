<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="ko">
	<head>
		<c:import url="/sub/sch/common/commonInc1.jsp"/>
		<meta charset="utf-8">
		<meta http-equiv="X-UA-Compatible" content="IE=edge">
		<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">
        <title><c:out value="${htmlTitle }"/></title> 
        <link href="/css/sch/web/help/sub.css" rel="stylesheet">
        <link href="/css/sch/co/na/ntt.css" rel="stylesheet">
        <link type="text/css" rel="stylesheet" href="/css/sch/web/help/common.css"/>
        <link href="/css/sch/com/jquery/jquery-ui.min.css" rel="stylesheet" />
		<link href="/css/sch/web/common/sub.css" rel="stylesheet">
		<script type="text/javascript" src="/js/sch/common-scroll.js"></script>
        <script type="text/javascript" src="/js/sch/web/help/jquery.min.1.11.0.js"></script>
		<script src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/web/help/common.js"></script>
<!-- 		<script type="text/javascript" src="/js/sch/web/help/sub.js"></script>    -->
<!-- 		<script type="text/javascript" src="/js/sch/sub.js"></script>    -->
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/web/help/jquery-ui.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.easing.1.3.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.bpopup.min.js"></script>
		<script type="text/javascript" src="/js/sch/web/help/main.js"></script>
		<script type="text/javascript" src="/js/sch/common.js"></script>
		<c:import url="/sub/sch/common/commonInc2.jsp"/>
	</head>
    <body>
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
						<!-- 비주얼 -->
	                	<div class="S_visual">
                			<div class="slogan">
                  				<p class="slogan1"><img src="/images/sch/web/help/main/m_slogan1.png" alt="학교 홈페이지 지원센터입니다."></p> <!-- 200226 -->
	    			<p class="slogan2"><img src="/images/sch/web/help/main/m_slogan3.png" alt="학교현장의 홈페이지 운영을 지원합니다."></p><!--200221 추가--><!-- 200226 -->
                   				
                			</div>
            			</div>
	                    <!-- //비주얼 -->
					<div class="sub_content">
	                    <div class="sub_content">
							<!-- 왼쪽메뉴 시작 -->
			                <c:import url="left.jsp" />   
			                <!-- //왼쪽메뉴 끝 --> 
		                	<!-- sub Content -->
	                		<section id="subContent">
	                			<c:import url="navi.jsp" /> 
	                			<hr>  
		                		<!-- 서브 페이지 내용 -->
		                		<div class="subContent_body"> 
		                			<c:import url="/sub/sch/common/commonSns.jsp" />
		                			<%-- <c:import url="/sub/sch/common/commonSns.jsp" /> --%>
		                			<div>
	                                	
										<div id="all-scroll">
											<div class="page">
	                                        	<!-- 서브콘텐츠 -->
                                				<c:import url="tab.jsp" />
												<c:import url="/WEB-INF/jsp/${content}" />
												<!-- //서브콘텐츠 -->
	                                        </div>
										</div>
	                                </div>
			                		
		                     	</div>			
		                     <!-- //서브 페이지 내용 끝 -->
		                     <c:import url="/WEB-INF/jsp/nfu/sch/ap/dt/dtaView.jsp" />
		                 	</section>		
		                 	<!-- //sub Content 끝 -->		
		             	</div>
					</div>
				</div>	
	            <!-- //container -->
	            <!-- footer -->
	            <c:import url="footer.jsp" />   
	            <!-- // footer -->
	    	</div>
        </div>
        <script type="text/javascript" src="/js/sch/common-scroll.js"></script>
        <script type="text/javascript" src="/js/sch/common.js"></script>
        <script type="text/javascript" src="/js/sch/sub.js"></script>
    </body>
</html>
<c:import url="/sub/sch/common/commonInc3.jsp"/>

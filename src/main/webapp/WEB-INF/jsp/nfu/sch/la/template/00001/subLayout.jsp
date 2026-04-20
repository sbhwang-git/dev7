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
        <link href="/css/sch/com/board/board.css" rel="stylesheet">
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
                		<!-- 서브콘텐츠 -->
                		<c:import url="tab.jsp" />
						<c:import url="/WEB-INF/jsp/${content}" />
						<!-- //서브콘텐츠 -->
                     </div>			
                     <!-- //서브 페이지 내용 끝 -->
                 </section>		
                 <!-- //sub Content 끝 -->		
                 <!-- 퀵메뉴 -->
				<div class="Quick_mn" style="display:none;">
					<div class="Qmn_scroll">
						<div class="Qmn1">
							<h2>주변관광지</h2>
							<ul>
								<li><a href="#">무의도</a></li>
								<li><a href="#">용유도</a></li>
								<li><a href="#">영종도</a></li>
								<li><a href="#">신도/시도</a></li>
							</ul>
						</div>
						<div class="Qmn2">
							<h2>교육청 및<br>직속기관 바로가기</h2>
							<ul>
								<li><a href="#" class="dep">교육청</a>
									<ul>
										<li><a href="http://www.ice.go.kr" target="_blank" title="새창으로 열립니다">인천광역시교육청</a></li>
										<li><a href="http://nambu.ice.go.kr" target="_blank" title="새창으로 열립니다">남부교육지원청</a></li>
										<li><a href="http://bukbu.ice.go.kr" target="_blank" title="새창으로 열립니다">북부교육지원청</a></li>
										<li><a href="http://dongbu.ice.go.kr" target="_blank" title="새창으로 열립니다">동부교육지원청</a></li>
										<li><a href="http://seobu.ice.go.kr" target="_blank" title="새창으로 열립니다">서부교육지원청</a></li>
										<li><a href="http://ganghwa.ice.go.kr" target="_blank" title="새창으로 열립니다">강화교육지원청</a></li>
									</ul>
								</li>
								<li><a href="#" class="dep">직속기관</a>
									<ul>
										<li><a href="http://www.ienet.re.kr" target="_blank" title="새창으로 열립니다">교육과학연구원</a></li>
										<li><a href="http://www.ieti.or.kr" target="_blank" title="새창으로 열립니다">인천교육연수원</a></li>
										<li><a href="http://www.iecs.go.kr" target="_blank" title="새창으로 열립니다">학생교육문화회관</a></li>
										<li><a href="http://www.istc.go.kr" target="_blank" title="새창으로 열립니다">인천학생교육원</a></li>
										<li><a href="http://isptc.ice.go.kr" target="_blank" title="새창으로 열립니다">인천교직원수련원</a></li>
										<li><a href="http://www.ilec.go.kr" target="_blank" title="새창으로 열립니다">평생학습관</a></li>
										<li><a href="http://www.ipl.go.kr" target="_blank" title="새창으로 열립니다">북구도서관</a></li>
										<li><a href="http://www.ijlib.or.kr" target="_blank" title="새창으로 열립니다">중앙도서관</a></li>
										<li><a href="http://www.bpl.go.kr" target="_blank" title="새창으로 열립니다">부평도서관</a></li>
										<li><a href="http://www.ijuanlib.or.kr" target="_blank" title="새창으로 열립니다">주안도서관</a></li>
										<li><a href="http://www.ihl.kr/" target="_blank" title="새창으로 열립니다">화도진도서관</a></li>
										<li><a href="http://sgl.go.kr" target="_blank" title="새창으로 열립니다">서구도서관</a></li>
										<li><a href="http://www.gyl.go.kr" target="_blank" title="새창으로 열립니다">계양도서관</a></li>
										<li><a href="http://www.yslib.go.kr" target="_blank" title="새창으로 열립니다">연수도서관</a></li>
									</ul>
								</li>
							</ul>
						</div>
						<a href="#" id="QuickOpen"><span>퀵메뉴 열기</span></a>
						<a href="#" id="QuickClose"><span>퀵메뉴 닫기</span></a>
					</div>
				</div>
				<!-- //퀵메뉴 -->	
			</div>
            <!-- //container -->
            
            <!-- footer -->
            <c:import url="footer.jsp" />   
            <!-- // footer -->
        </div>
        <c:import url="/sub/sch/common/commonIncBody2.jsp"/>
    </body>
</html>
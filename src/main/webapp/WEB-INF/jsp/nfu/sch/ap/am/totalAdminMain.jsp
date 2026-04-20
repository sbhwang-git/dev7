<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
        
<style>

/* .dropdown-menu li {width: 100%; padding: 12px 20px} */
.dropdown-menu li {width: 100%; padding: 12px 20px;border-top : 1px solid #e7eaec;}
</style>

<script>
$(function(){
	
	//bar 공통 사용
	 var backgroundColor = ['rgba(255, 99, 132, 0.2)', 'rgba(54, 162, 235, 0.2)', 'rgba(255, 206, 86, 0.2)',
		                'rgba(75, 192, 192, 0.2)', 'rgba(153, 102, 255, 0.2)', 'rgba(255, 159, 64, 0.2)',
		                'rgba(255, 99, 132, 0.2)', 'rgba(54, 162, 235, 0.2)', 'rgba(255, 206, 86, 0.2)',
		                'rgba(75, 192, 192, 0.2)'];
	var borderColor = ['rgba(255,99,132,1)', 'rgba(54, 162, 235, 1)', 'rgba(255, 206, 86, 1)',
		                'rgba(75, 192, 192, 1)', 'rgba(153, 102, 255, 1)', 'rgba(255, 159, 64, 1)',
		                'rgba(255,99,132,1)', 'rgba(54, 162, 235, 1)', 'rgba(255, 206, 86, 1)', 'rgba(75, 192, 192, 1)'];
	
	//금일 방문통계 시작
	var todayVisitLabels = [];
	var todayVisitData = [];

	$.ajax({
		type : "get",
		url : "/apple/am/selectVisitCnt.do",
		dataType : "json",
		success:function(data){
			$.each(data, function(i, item) { 
				todayVisitLabels.push(item.sysNm);
				todayVisitData.push(item.cnt);
				
				if (i == 9) {
					return false;
				}
			})
			visitChart();
		},
		error : function(error) {
// 			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}	
	});
	
	function visitChart(){
		var ctx = $("#todayVisit");
		var myChart = new Chart(ctx, {
		    type: 'bar',
		    data: {
		        labels: todayVisitLabels,
		        datasets: [{
		            data: todayVisitData,
		            backgroundColor: backgroundColor,
		            borderColor: borderColor,
		            borderWidth: 1
		        }]
		    },
		    options: {
		    	maintainAspectRatio: false,
				legend: {
					display : false
				},
		        scales: {
		            yAxes: [{
		                ticks: {
		                    beginAtZero:true
		                }
		            }]
		        }
		    }
		});
	}
	//금일 방문통계 끝
	
	//누적 방문통계 시작
	var totalVisitLabels = [];
	var totalVisitData = [];
	
	$.ajax({
		type : "get",
		url : "/apple/am/selectTotalVisitCnt.do",
		dataType : "json",
		success:function(data){
			$.each(data, function(i, item) { 
				totalVisitLabels.push(item.sysNm);
				totalVisitData.push(item.cnt);
				
				if (i == 9) {
					return false;
				}
			})
			totalVisitChart();
		},
		error : function(error) {
// 			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}	
	});
	
	function totalVisitChart(){
	
		var ctx = $("#totalVisit");
		var myChart = new Chart(ctx, {
		    type: 'bar',
		    data: {
		        labels: totalVisitLabels,
		        datasets: [{
				    label: '',
		            data: totalVisitData,
		            backgroundColor: backgroundColor,
		            borderColor: borderColor,
		            borderWidth: 1
		        }]
		    },
		    options: {
		    	maintainAspectRatio: false,
				legend: {
					display : false
				},
		        scales: {
		            yAxes: [{
		                ticks: {
		                    beginAtZero:true
		                }
		            }]
		        }
		    }
		});
	}
	//누적 방문통계 끝
	
	//서버현황 시작
	var ctx3 = $("#serverState");
	
	//소수점까지 다나옴
// 	Number($("#per").val());
// 	Number($("#restPer").val());
	var myChart3 = new Chart(ctx3, {
	    type: 'doughnut',
	    data: {
	        labels: ["사용량", "남은용량"],
	        datasets: [{
	            data: [Math.round($("#per").val()), Math.round($("#restPer").val())],
	            backgroundColor: [
	                'rgba(153, 102, 255, 0.2)',
	                'rgba(255, 159, 64, 0.2)'
	            ],
	            borderColor: [
	                'rgba(153, 102, 255, 1)',
	                'rgba(255, 159, 64, 1)'
	            ],
	            borderWidth: 1
	        }]
	    },
	    options: {
	    	maintainAspectRatio: false,
	    	legend: {
				position: 'right',
			},
	    },
	});
	//서버현황 끝
	
	//학교시간대별 접속 인원수 Top 10
	var timeLabels = [];
	var visitData = [];
	
	$.ajax({
		type : "get",
		url : "/apple/am/selectVisitList.do",
		dataType : "json",
		success:function(data){
			if (data != null) {
				$.each(data.timeList , function(i, item) { 
					timeLabels.push(item.time+"시");
				})
				
				if (data.visitCntList != null) {
					for (var i = 0; i < 10; i++) {
						if (data.visitCntList[i] != null) {
							idataSet = [];
							ilabel = "";
							
							$.each(data.visitCntList[i] , function(i, item) { 
								idataSet.push(item.cnt);//10번반복
								if (item.nm != null) ilabel = item.nm;
							})
							
							if (ilabel != null){
								bar = {
									data: idataSet, 
									label: ilabel, 
									borderColor: borderColor[i], 
									backgroundColor: backgroundColor[i],
									fill: false
								};
								
								visitData.push(bar);
							}
						}
					}
				}

				visitBarChart();
			} else {

			}
		},
		error : function(error) {
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}	
	});
	
	function visitBarChart(){
		var ctx4 = $("#conectCnt");
		var myChart4 = new Chart(ctx4, {
		    type: 'line',
		    data: {
		        labels: timeLabels,
		        datasets: visitData
		    },
		    options: {
		    	maintainAspectRatio: false,
		        scales: {
		            yAxes: [{
		                ticks: {
		                    beginAtZero:true
		                }
		            }]
		        }
		    }
		});
	}
	

})
</script> 

<body>
	<!-- 콘텐츠별 카운트 -->
					<div class="content_count">
						<ul>
							<li class="hom">
								<div class="inner hmCntViewDiv">
									<span><img src="/images/sch/ap/am/icon_count1.png" alt=""></span>
									<dl>
										<dd><c:out value="${hmTotalCnt.cnt }"/></dd>
										<dt>홈페이지 수</dt>
									</dl>
									<a href="javascript:;" class="btn_more uploadCntView dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><span>view</span></a>
									<ul class="dropdown-menu dropdown-usermenu fr" style="width: 100%;background: white;">
										<div id = 'hmCntView'></div>
									</ul>
								</div>
							</li>    
							<li class="user">
								<div class="inner mberCntViewDiv">
									<span><img src="/images/sch/ap/am/icon_count2.png" alt=""></span>
									<dl>
										<dd><c:out value="${mberTotalCnt.cnt }"/></dd>  
										<dt>회원 수</dt>
									</dl>
									<a href="javascript:;" class="btn_more uploadCntView dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><span>view</span></a>
									<ul class="dropdown-menu dropdown-usermenu fr" style="width: 100%;background: white;">
										<div id = 'mberCntView'></div>
									</ul>
								</div>
							</li>
							<li class="visit">
								<div class="inner visitCntViewDiv">
									<span><img src="/images/sch/ap/am/icon_count3.png" alt=""></span>
									<dl>
										<dd><c:out value="${visitTotalCnt.cnt }"/></dd>
										<dt>오늘 방문자 수</dt>
									</dl>
									<a href="javascript:;" class="btn_more uploadCntView dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><span>view</span></a>
									<ul class="dropdown-menu dropdown-usermenu fr" style="width: 100%;background: white;">
										<div id = 'visitCntView'></div>
									</ul>
								</div>
							</li>
							<li class="join">
								<div class="inner confmCntViewDiv">
									<span><img src="/images/sch/ap/am/icon_count4.png" alt=""></span>
									<dl>
										<dd><c:out value="${confmTotalCnt.cnt }"/></dd>
										<dt>가입 대기건 수</dt>
									</dl>
									<a href="javascript:;" class="btn_more uploadCntView dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><span>view</span></a>
									<ul class="dropdown-menu dropdown-usermenu fr" style="width: 100%;background: white;">
										<div id = 'confmCntView'></div>
									</ul>
								</div>
							</li>
						</ul>
					</div>
					<!-- //콘텐츠별 카운트 --> 
					<!-- 공지사항 -->
					<div class="board_notice">
						<div class="inner">
							<c:forEach var="bbs" items="${listData }" varStatus="status">
								<c:set var="bbsId" value="${bbs.bbsId}"/>
								<c:set var="menuId" value="${bbs.menuId}"/>
								<c:choose>
								<c:when test="${bbsId eq '904' && (empty menuId || menuId eq '')}">
									<c:set var="menuId" value="1837"/>
								</c:when>
								<c:when test="${bbsId eq '3000410' && (empty menuId || menuId eq '')}">
									<c:set var="menuId" value="1854"/>
								</c:when>
								<c:when test="${bbsId eq '942' && (empty menuId || menuId eq '')}">
									<c:set var="menuId" value="1867"/>
								</c:when>
								</c:choose>
								<c:set var="classOn" value="" />
	                			<c:set var="classCurrent" value="" />
								<c:if test="${status.index eq 0 }">
			                   		<c:set var="classOn" value=" on" />
			                   		<c:set var="classCurrent" value="current" />
	                   			</c:if>
			                   	<c:if test="${status.index > 0 }">
			                   		<c:set var="classOn" value="" />
			                   		<c:set var="classCurrent" value="" />
			                   	</c:if>
			                   	<h3  class="tit_<c:out value="${status.count}"/>" ><a href="javascript:" title="<c:out value="${bbs.bbsSj}"/>" class="<c:out value="${classCurrent}"/>"><c:out value="${bbs.bbsSj}"/> <c:if test="${bbs.bbsNewTag ne ''}"> <img src="/images/sch/co/na/new_01.gif" alt="new"/></c:if></a></h3>
			                   		<div class="list_box<c:out value="${classOn}"/>">
			                   			<ul>
			                   			<c:forEach var="ntt" items="${bbs.appleMainNttList}">
			                   				<li><a href="/help/na/ntt/selectNttInfo.do?nttSn=<c:out value="${ntt.nttSn}"/>&mi=<c:out value="${menuId}"/>&bbsId=<c:out value="${bbsId}"/>" target="_balnk"><c:out value="${ntt.nttSj}"/>&nbsp;&nbsp;<c:if test="${ntt.newTag ne ''}"><img src="/images/sch/co/na/new_01.gif" alt="new"/></c:if></a>
			                   				<span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="YYYY-MM-dd"/></span></li>
			                   			</c:forEach>
			                   			</ul>
			                   			<a href="/help/na/ntt/selectNttList.do?mi=<c:out value="${menuId}"/>&bbsId=<c:out value="${bbsId}"/>" class="btn_more" title="더보기" target="_balnk"><span><c:out value="${bbs.bbsSj}"/> 더보기</span></a>
			                   		</div>
							</c:forEach>
						</div>
					</div>
					<!-- //공지사항 --> 
					<!-- 팝업존 -->
<!-- 					<div class="popup_zone">
						<div class="inner">
							<h3 class="cnt_title">팝업존</h3>
							<div class="nss_pg"> <span><strong>3</strong>/6</span> <a title="이전페이지" class="pre" href="#">이전페이지</a> <a title="다음페이지" class="next" href="#">다음페이지</a> </div>
							<ul class="pop_img">
								<li class="current"><a title="새창" href="http://helpsc.cne.go.kr/help/main.do" target="_blank"><img src="/images/sch/ap/am/pop_img.jpg" alt=""></a></li>
								<li><a title="새창" href="http://helpsc.cne.go.kr/help/main.do" target="_blank"><img src="/images/sch/ap/am/pop_img.jpg" alt=""></a></li>
							</ul>
						</div>
					</div> -->
					<!-- //팝업존 --> 
					
					<!-- 팝업존 -->
					<div class="popup_zone">
						<div class="inner">
							<!--<h3 class="cnt_title">팝업존</h3> -->
							<!--<div class="nss_pg"> <span><strong>3</strong>/6</span> <a title="이전페이지" class="pre" href="#">이전페이지</a> <a title="다음페이지" class="next" href="#">다음페이지</a> </div>  주석  -->
							<ul class="pop_img">
								<li class="current"><a title="학교홈페이지 콜 센터(새창)" href="http://helpsc.cne.go.kr/help/main.do" target="_blank"><img src="/images/sch/ap/am/pop_img.jpg" alt="학교홈페이지 콜 센터 070-4018-1043~5 / 경상남도교육청 교육연구정보원 업무담당 055-269-0773,0774"></a></li>
							</ul>
						</div>
					</div>
					<!-- //팝업존 --> 
					<!-- 사이트별 방문통계 Top 10 -->
					<div class="stats_chart">
						<div class="inner">
							<h3 class="cnt_title">사이트별 금일 방문통계 Top 10</h3>
							<div class="graphBox" style="height: 85%"><canvas id="todayVisit"></canvas></div>
						</div>
					</div>
					<!-- //사이트별 방문통계 Top 10 --> 
					<!-- 사이트별 누적 방문통계 Top 10 -->
					<div class="stats_chart">
						<div class="inner">
							<h3 class="cnt_title">사이트별 누적 방문통계 Top 10</h3>
							<div class="graphBox" style="height: 85%"><canvas id="totalVisit"></canvas></div>
						</div>
					</div>
					<!-- //사이트별 누적 방문통계 Top 10 --> 
					<!-- 관리자 접속 리스트 -->
					<!-- 20181105요청에 의한 미사용 처리 -->
<%-- 					<div class="contact_list">
						<div class="inner">
							<h3 class="cnt_title">관리자 접속 리스트</h3>
							<div class="list_box">
								<ul>
									<c:forEach var="list" items="${mngrConectList }" begin="0" end="4" step="1"> 
										<li>
											<span class="ico_user_admin"></span> 
											<span class="user_id"><c:out value="${list.conectrNm }"/></span> 
											<span class="belong"><c:out value="${list.sysNm }"/></span>
											<span class="time"><c:out value="${list.conectDate }"/></span>
										</li>
									</c:forEach>
								</ul>
							</div>
						</div>
					</div>
					<!-- //관리자 접속 리스트 --> 
					<!-- 방문자 접속 리스트 -->
					<div class="contact_list">
						<div class="inner">
							<h3 class="cnt_title">방문자 접속 리스트</h3>
							<div class="list_box">
								<ul>
									<c:forEach var="list" items="${visitorConectList }" begin="0" end="4" step="1"> 
										<li>
											<span class="ico_user_visit"></span> 
											<span class="user_id"><c:out value="${list.conectrNm }"/></span> 
											<span class="belong"><c:out value="${list.sysNm }"/></span>
											<span class="time"><c:out value="${list.conectDate }"/></span>
										</li>
									</c:forEach>
								</ul>
							</div>
						</div>
					</div> 
					<!-- //방문자 접속 리스트 --> 
					<!-- 서버 현황 -->
					<div class="state_server">
						<div class="inner">
							<h3 class="cnt_title">서버현황</h3>
							<input type="hidden" value="${server.per }" id="per">
							<input type="hidden" value="${server.restPer }" id="restPer">
							<div class="graphBox" style="height: 85%"><canvas id="serverState"></canvas></div>
						</div>
					</div> --%>
					<!-- //서버 현황 --> 
					<!-- 학교시간대별 접속 인원수 Top 10 -->
					<div class="stats_chart">
						<div class="inner 403">
							<h3 class="cnt_title">시간대별 접속 인원수 Top 10</h3>
							<div class="graphBox" style="height: 85%"><canvas id="conectCnt"></canvas></div>
						</div>
					</div>
					<!-- //방문자 접속 리스트 --> 
					<!-- 바로가기 -->
					<!-- 20181105요청에 의한 미사용 처리 -->
<!-- 					<div class="mBanner">
						<ul>
							<li><a href="#"><span>바로가기 링크</span></a></li>
							<li><a href="#"><span>바로가기 링크</span></a></li>
							<li><a href="#"><span>바로가기 링크</span></a></li>
							<li><a href="#"><span>바로가기 링크</span></a></li>
							<li><a href="#"><span>바로가기 링크</span></a></li>
							<li><a href="#"><span>바로가기 링크</span></a></li>
						</ul>
					</div> -->
					<!-- //바로가기 --> 
</body>

<script>

$(function(){
	//홈페이지 수 상세보기
	$('.hmCntViewDiv').on('show.bs.dropdown', function(){
		$.ajax({
			type : "get",
			url : "/apple/am/selectHmCnt.do",
			dataType : "json",
			success:function(data){
				html ="";
				html += "<li>운영";
				html += "<span class='fr'>"+data.oCnt+"</span>";
				html += "</li>";
				html += "<li>중지";
				html += "<span class='fr'>"+data.sCnt+"</span>";
				html += "</li>";
				html += "<li>폐쇄";
				html += "<span class='fr'>"+data.dCnt+"</span>";
				html += "</li>";
				$("#hmCntView").html(html);
				
			},
			error : function(error) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}	
		});
   });

	//회원 수 상세보기
	$('.mberCntViewDiv').on('show.bs.dropdown', function(){
		$.ajax({
			type : "get",
			url : "/apple/am/selectMberCnt.do",
			dataType : "json",
			success:function(data){
				
				html ="";
				$.each(data, function(i, item) { 
					html += "<li>"+item.codeNm;
					html += "<span class='fr'>"+item.cnt+"</span>";
					html += "</li>";
				})
				$("#mberCntView").html(html);
				
			},
			error : function(error) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}	
		});
    });
	
	//오늘 방문자수 상세보기  
	$('.visitCntViewDiv').on('show.bs.dropdown', function(){
		$.ajax({
			type : "get",
			url : "/apple/am/selectVisitCnt.do",
			dataType : "json",
			success:function(data){
				
				html ="";
				$.each(data, function(i, item) { 
					html += "<li>"+item.sysNm;
					html += "<span class='fr'>"+item.cnt+"</span>";
					html += "</li>";
				})
				$("#visitCntView").html(html);
				
			},
			error : function(error) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}	
		});
		
    });
	
	//가입대기건수 상세보기
	$('.confmCntViewDiv').on('show.bs.dropdown', function(){
		$.ajax({
			type : "get",
			url : "/apple/am/selectConfmCnt.do",
			dataType : "json",
			success:function(data){
				
				html ="";
				$.each(data, function(i, item) { 
					html += "<li>"+item.sysNm;
					html += "<span class='fr'>"+item.cnt+"</span>";
					html += "</li>";
				})
				$("#confmCntView").html(html);
				
			},
			error : function(error) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}	
		});
    });
})
	$( function() {
		$(".board_notice .inner h3").on("click",function(){
			$(".board_notice .inner h3 a").removeClass("current");
			$(".board_notice .inner .list_box").removeClass("on");
			$(this).children("a").addClass("current");
			$(this).next(".list_box").addClass("on");
		});
	});

</script>
</html>
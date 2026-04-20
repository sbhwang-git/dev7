<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>

<link rel="stylesheet" type="text/css" href="/css/sch/ap/sc/fullcalendar/fullcalendar.css" />
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/lib/moment.min.js"></script>
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/fullcalendar.js"></script>
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/gcal.js"></script> 
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/locale-all.js"></script>

<style>

//Styles added to show Horizontal Scroll Bar
.fc-view-container .fc-view {
  overflow-x: scroll;
}

.dropdown-menu li {width: 100%; padding: 12px 20px;border-top : 1px solid #e7eaec;}
</style>

<script>
//달력세팅
function setCalendar(eventData){
	var that = this;
    if ( !this.todayDate ) {
        this.todayDate = new Date();
    }
    
	$("#calender").html("");
	var sysId = $('#sysId').val();
	var date = new Date();
	var d = date.getDate();
	var m = date.getMonth();
	var y = date.getFullYear();
	
	$('#calendar').fullCalendar({
		
	     	  header : {
	       	    left : 'today,prev,next',
	          center : 'title',
  	           right : 'schdulModfify,month'
   	           //right : 'listMonth,month,agendaWeek,agendaDay'
			         },
 	     defaultDate : that.todayDate,
         defaultView : "month",
     displayEventEnd : false,
	 	    editable : false,
	      allDaySlot : true,
		 	  locale : 'ko',
	      buttonText : {
			   today : "오늘",
			   month : "월별",
			    week : "주별",
		 	     day : "일별",
		   listMonth : "일정목록"
   					  },
	     buttonIcons : false, // show the prev/next text
	     weekNumbers : false,
	      timeFormat : "HH:mm",
	        editable : false,
	      eventLimit : true, // allow "more" link when too many events
		    weekends : true,
		      events : eventData,
	      eventClick : function(event, element) {
							if ( event.seq !='holiday'){
	    	  					$("#schdulSeq").val(event.seq);
	    	  					$("#schdulManageForm").attr('action','/apple/sc/schdul/selectSchudulInfo.do').submit();
							} 
			           },
			    });
	//달력세팅종료
};


$(function(){
	
	//일정 데이터 불러오기
	var sysId = $('#sysId').val();
	if ( sysId != '' ){
		
	 var eventData = [];
	 $.ajax({
		     url : "/apple/sc/schdul/selectSchduList.do", 
    	    type : 'post',
    	dataType : "json",
    		data : {
    					sysId : sysId
    	   },
        success : function(data) {
       	 		 //일정 날짜 설정
		        	 for ( i = 0 ;i < data.length ; i ++){
						
		        		var startArr = data[i].bgnde+" "+data[i].bgndeTime;
		         		var endArr   = data[i].endde+" "+data[i].enddeTime;
		        		var termArr  = data[i].bgnde+" "+data[i].enddeTime;
		        		
		        		var allDay   = false;
		        		
		              if ( data[i].alldayAt == "Y"){
		        		   startArr = data[i].bgnde+" 00:00:00";
		       			     endArr = data[i].endde+" 00:00:00";
		       			    termArr = data[i].bgnde+" 00:00:00";
			        		 allDay = true;
		        	  } 
		        		 
		        	  //1000 * 60 * 60 * 15 : 15시간, ISO 형식과 대한민국 표준시간이 15시간 차이
		    		  var startDt = new Date(Date.parse(startArr) - 1000 * 60 * 60 * 15 + 1 * 1000 * 60 * 60 * 24);
					    var endDt = new Date(Date.parse(endArr) - 1000 * 60 * 60 * 15 + 1 * 1000 * 60 * 60 * 24);		 
		        		    start = startDt.toISOString();
		        		      end = endDt.toISOString();
		        		
		        		if ( endDt-startDt > 0 ){
		        			
		        			 var startDtOri = Date.parse(startArr) - 1000 * 60 * 60 * 15 + 1 * 1000 * 60 * 60 * 24;
		        			 var endDtOri   = Date.parse(endArr) - 1000 * 60 * 60 * 15 + 1 * 1000 * 60 * 60 * 24;
		        			 var termArrOri = Date.parse(termArr) - 1000 * 60 * 60 * 15 + 1 * 1000 * 60 * 60 * 24;
		        			 var startVal   = startDtOri;
		        			 var termArrVal = termArrOri;
		        			 
		        			 while(termArrVal <= endDtOri){
		        				 eventData.push({
		              			 	allDay : allDay
		              			    ,color : data[i].color
		              			 	,title : data[i].schdulTitle
		      				        ,start : (new Date(startVal)).toISOString()
		      				          ,end : (new Date(termArrVal)).toISOString()
		      				          ,seq : data[i].schdulSeq
		              		 	});
		        				 
		        			     startVal += 1000 * 60 * 60 * 24;
		        			   termArrVal += 1000 * 60 * 60 * 24;
		        			   
		        			 }
		        		 } else {
		        			 eventData.push({
		         			 	allDay : allDay
		         			    ,color : data[i].color
		         			 	,title : data[i].schdulTitle
		 				        ,start : start
		 				          ,end : end
		 				          ,seq : data[i].schdulSeq
		         		 	});
		        		 }
		        	 }
		        	 //달력세팅
		        	 setCalendar(eventData);
		        	 
		        	//일정 날짜 설정 종료
		       	  },
       error : function() {
      			alert('오류가 발생했습니다\n관리자에게 문의해주세요.');
  			}
		});
	}
	//일정 데이터 불러오기 종료
	
	
	//bar 공통 사용
	 var backgroundColor = ['rgba(255, 99, 132, 0.2)', 'rgba(54, 162, 235, 0.2)', 'rgba(255, 206, 86, 0.2)',
		                'rgba(75, 192, 192, 0.2)', 'rgba(153, 102, 255, 0.2)', 'rgba(255, 159, 64, 0.2)',
		                'rgba(255, 99, 132, 0.2)', 'rgba(54, 162, 235, 0.2)', 'rgba(255, 206, 86, 0.2)',
		                'rgba(75, 192, 192, 0.2)'];
	var borderColor = ['rgba(255,99,132,1)', 'rgba(54, 162, 235, 1)', 'rgba(255, 206, 86, 1)',
		                'rgba(75, 192, 192, 1)', 'rgba(153, 102, 255, 1)', 'rgba(255, 159, 64, 1)',
		                'rgba(255,99,132,1)', 'rgba(54, 162, 235, 1)', 'rgba(255, 206, 86, 1)', 'rgba(75, 192, 192, 1)'];
	
	//월별 방문자 수 시작 
	var monthLabels = [];
	var monthData = [];
	
	
	//	200407 미사용처리
 	$.ajax({
		type : "get",
		url : "/apple/am/selectMonthList.do",
		dataType : "json",
		success:function(data){
			$.each(data, function(i, item) { 
				monthLabels.push(item.currMonth);
				monthData.push(item.cnt);
				
			})
			monthChart();
		},
		error : function(error) {
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}	
	}); 
	
	function monthChart(){
		var ctx1 = document.getElementById("monthVisitChart");
		var myChart1 = new Chart(ctx1, {
		    type: 'line',
		    data: {
		        labels: monthLabels,
		        datasets: [{
			            data: monthData,
			            label: "",
		            	borderColor: borderColor[3],
		            	backgroundColor: backgroundColor[1],
			            fill: true
			        }
		        ]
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
	//월별 방문자 수 끝

	
	//실시간 방문자 수 시작
	var visitLabels = [];
	var visitData = [];
	
 	//200408)
	$.ajax({
		type : "get",
		url : "/apple/am/selectVisitCnt.do",
		dataType : "json",
		success:function(data){
			cnt = 0;
			html ="";
			$.each(data, function(i, item) { 
				if (item.nm == "비회원") {
					visitLabels.push(item.nm);
					visitData.push(item.cnt);
				}else{
					cnt += item.cnt;
				}
			})
			visitLabels.push("회원");
			visitData.push(cnt);
			visitChart();
			
		}, 
		error : function(error) {
// 			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}	
	}); 
	
	function visitChart(){
		var ctx2 = document.getElementById("visitor");
		var myChart2 = new Chart(ctx2, {
		    type: 'pie',
		    data: {
		        labels: visitLabels,
		        datasets: [{
		            data: visitData,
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
				}
		    }
		});
		
	}
	//실시간 방문자 수 끝
	
	//자주찾는 메뉴 top10 시작
	var menuLabels = [];
	var menuData = [];
	
 	//200407 주석
	$.ajax({
		type : "get",
		url : "/apple/am/selectMenuList.do",
		dataType : "json",
		success:function(data){
			$.each(data, function(i, item) { 
				menuLabels.push(item.menuNm);
				menuData.push(item.cnt);
				
				if (item == 10) {
					return;
				}
			})
			menuChart();
		},
		error : function(error) {
// 			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}	
	});
	
	function menuChart(){
	
		var ctx = $("#menuChart");
		var myChart = new Chart(ctx, {
		    type: 'bar',
		    data: {
		        labels: menuLabels,
		        datasets: [{
				    label: '',
		            data: menuData,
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
	//자주찾는 메뉴 top10  끝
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

<body>
					<!-- 콘텐츠별 카운트 -->
					<div class="content_count">
						<ul>
							<li class="hom">
								<div class="inner uploadCntViewDiv">
									<span><img src="/images/sch/ap/am/icon_count1.png" alt=""></span>
									<dl>
										<dd><c:out value="${uploadTotalCnt.cnt }"/></dd>
										<dt>오늘 등록된 글 수</dt>
									</dl>
<!-- 									<a href="javascript:;" class="btn_more uploadCntView dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><span>view</span></a> -->
									<ul class="dropdown-menu dropdown-usermenu fr" style="width: 100%;background: white;">
										<div id = 'uploadCntView'></div>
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
									<a href="javascript:;" class="btn_more dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><span>view</span></a>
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
									<a href="javascript:;" class="btn_more dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><span>view</span></a>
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
									<a href="javascript:;" class="btn_more dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><span>view</span></a>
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
			                   	<h3 class="tit_<c:out value="${status.count}"/>"><a href="javascript:" title="<c:out value="${bbs.bbsSj}"/>" class="<c:out value="${classCurrent}"/>"><c:out value="${bbs.bbsSj}"/><c:if test="${bbs.bbsNewTag ne ''}"> <img src="/images/sch/co/na/new_01.gif" alt="new"/></c:if></a></h3>
			                   		<div class="list_box<c:out value="${classOn}"/>">
			                   			<ul>
			                   			<c:forEach var="ntt" items="${bbs.appleMainNttList}">
			                   				<li><a href="/help/na/ntt/selectNttInfo.do?nttSn=<c:out value="${ntt.nttSn}"/>&mi=<c:out value="${menuId}"/>&bbsId=<c:out value="${bbsId}"/>" target="_blank"><c:out value="${ntt.nttSj}"/></a><span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="YYYY-MM-dd"/></span></li>
			                   			</c:forEach>
			                   			</ul>
			                   			<a href="/help/na/ntt/selectNttList.do?mi=<c:out value="${menuId}"/>&bbsId=<c:out value="${bbsId}"/>" class="btn_more" title="더보기" target="_blank"><span><c:out value="${bbs.bbsSj}"/> 더보기</span></a>
			                   		</div>
							</c:forEach>
						</div>
					</div>
					<!-- //공지사항 --> 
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
					<!-- 월별 방문자 수 -->
					<div class="stats_chart">
						<div class="inner">
							<h3 class="cnt_title">월별 방문자 수</h3>
							<div class="graphBox" style="height: 85%"><canvas id="monthVisitChart"></canvas></div>
						</div>
					</div>
					<!-- //월별 방문자 수 --> 
					<!-- 실시간 방문자 수 -->
					<div class="stats_chart_type2">
						<div class="inner">
							<h3 class="cnt_title">실시간 방문자 수</h3>
							<div class="graphBox" style="height: 85%"><canvas id="visitor"></canvas></div>
							<div class="list_area">
								<div class="list">
									<h4>방문자 접속 리스트(회원)</h4>
									
									<ul>
										<c:forEach var="list" items="${visitorConectList }" begin="0" end="4" step="1"> 
											<li class="bg">
												<span class="ico_user"></span> 
												<span class="user_id"><c:out value="${list.conectrNm }"/></span> 
												<span class="user_type"><c:out value="${list.cmmnDetailCodeNm }"/></span>
												<span class="time"><c:out value="${list.conectDate }"/></span>
											</li>
										</c:forEach>
									</ul> 
								</div>
							</div>
						</div>
					</div>
					<!-- //실시간 방문자 수  -->
					<!-- 20181105 요청에 의한 미사용 -->
					<!-- // 캘린더 -->
<%-- 					<div class="schedule">
						<div class="inner">
							<h3 class="cnt_title">캘린더</h3>
							<form id="schdulManageForm" name="schdulManageForm">
								<input type="hidden" id="sysId" name="sysId" value="<c:out value="${sysId}"/>">
								<input type="hidden" id="schdulSeq" name="schdulSeq" value="">
							</form>
							<div class="calendar_area" id='calendar' ></div>	
						</div>
					</div> --%>
					<!-- // 캘린더 --> 
					<!-- 자주찾는 메뉴 Top 10 -->
					<div class="stats_chart">
						<div class="inner">
							<h3 class="cnt_title">자주찾는 메뉴 Top 10 (30일기준)</h3>
							<div class="graphBox" style="height: 85%"><canvas id="menuChart"></canvas></div>
						</div>
					</div>
					<!-- //자주찾는 메뉴 Top 10  -->
					<!-- 배너 리스트 -->
<%-- 					<div class="cnt_list ban">
						<div class="inner">
							<h3 class="cnt_title">배너 리스트</h3>
							<div class="list_box">
								<ul>
									<c:forEach var="list" items="${banList }" begin="0" end="4" step="1"> 
										<li>
											<img src="/images/sch/ap/am/ico_link.png" alt="">
											<span class="txt"><c:out value="${list.bannerTitle }"/></span>
										</li>
									</c:forEach>
								</ul>
							</div>
						</div>
					</div> --%>
					<!-- //배너 리스트 --> 
					<!-- 게시판 리스트 -->
<%-- 					<div class="cnt_list">
						<div class="inner">
							<h3 class="cnt_title">게시판 리스트</h3>
							<div class="list_box">
								<ul>
									<c:forEach var="list" items="${bbsList }" begin="0" end="4" step="1"> 
										<li>
											<img src="/images/sch/ap/am/ico_board.png" alt="">
											<span class="txt"><c:out value="${list.bbsSj }"/></span>
										</li>
									</c:forEach>
								</ul>
							</div>
						</div>
					</div> --%>
					<!-- //게시판 리스트 --> 
					
					<!-- 팝업 리스트 -->
<%-- 					<div class="cnt_list">
						<div class="inner">
							<h3 class="cnt_title">팝업 리스트</h3>
							<div class="list_box">
								<ul>
									<c:forEach var="list" items="${popList }" begin="0" end="4" step="1"> 
										<li>
											<img src="/images/sch/ap/am/ico_pop.png" alt="">
											<span class="txt"><c:out value="${list.popupTitle }"/></span>
										</li>
									</c:forEach>
								</ul>
							</div>
						</div>
					</div> --%>
					<!-- //팝업 리스트 -->
					<!-- 바로가기 -->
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
					html += "<li>"+item.nm;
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
					html += "<li>"+item.nm;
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
	
	//오늘 등록된 글 수 상세보기
// 	 $('.uploadCntViewDiv').on('show.bs.dropdown', function(){
// 		 $.ajax({
// 			type : "get",
// 			url : "/apple/am/selectUploadCnt.do",
// 			dataType : "json",
// 			success:function(data){
// 				html ="";
// 				var sysId= "${sysId}";
// 				$.each(data, function(i, item) { 
// 					html += "<li><a href='/"+sysId+"/na/ntt/selectNttList.do?mi="+item.mi+"&bbsId="+item.bbsid+"'>"+item.sj;
// 					html += "</a><span class='fr'>"+item.cnt+"</span>";
// 					html += "</li>";
// 				})
// 				$("#uploadCntView").html(html);
// 				$('.dropdown-toggle').dropdown();
// 			},
// 			error : function(error) {
// 				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
// 			}	
// 		});
//     });
	
})

</script>
</html>
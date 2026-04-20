<%@ page language="java" contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<link rel="stylesheet" type="text/css" href="/css/sch/ap/rf/fullcalendar/fullcalendar.css" />
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/lib/moment.min.js"></script>
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/fullcalendar.js"></script>
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/gcal.js"></script> 
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/locale-all.js"></script>
<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
	pageContext.setAttribute("sp", " ");
</jsp:scriptlet>
<style>
.fc-content{text-align:center; margin:10px;}
.fc-toolbar h2{font-size:26px !important;}
@media (max-width: 760px) {
.fc-content{margin:0px;}
}

.BD_table{font-family:"NotoR";}
</style>

<script type="text/javascript">
$(document).ready(function(){
	var monthFirst = $("#monthFirst").val();
	//일정 데이터 설정
	setSchdulList(monthFirst);
});
	
function setSchdulList( monthFirst ) {	
	//일정 데이터 불러오기
	var sys_id = $('#sys_id').val();
	var sch_month = $('#sch_month').val();
	var sch_date = $('#sch_date').val();
	eventData = [];
	 $.ajax({
		url : "/"+sys_id+"/rf/rentfclts/selectRentFcltsList.do", 
     	type: 'post',
     	dataType: "json",
     	data: {
     		sys_id : sys_id
			,sch_month  : sch_month     		
	     	,sch_date   : sch_date
	     	,fclts_seq   : $('#fclts_seq').val()
	     	,monthFirst : monthFirst
     	},
     	error: function() {
             alert('there was an error while fetching events!');
         },	
         success: function(data) {
        	 
        	 for ( i = 0 ;i < data.length ; i ++){

        		 var allDay = false;
        		 if (data[i].alldayAt == "Y"){
        			allDay = true;
        			data[i].bgndeTime = "00:00:00";
        			data[i].enddeTime = "24:00:00";
        		 }
        		 
        		var startArr = data[i].bgnde+"T"+data[i].bgndeTime+"Z";        		
 				var endArr = data[i].endde+"T"+data[i].enddeTime+"Z";
 				var startDt = new Date(startArr.replace(/[/]/gi, "-"));
 				var endDt = new Date(endArr.replace(/[/]/gi, "-"));		 
 				start = startDt.toISOString();
 				end = endDt.toISOString();

 				eventData.push({
 	        		allDay : allDay
        			,color :data[i].color
        			,title :data[i].rentTitle
				    ,start :start
				    ,end : end
				    ,seq : data[i].fcltsSeq
				    ,date : data[i].bgnde
         		}); 					

        	 }
        	 setCalendar(eventData,monthFirst);
       	  }
		});
}

		
	 

function setCalendar(eventData,monthFirst){
	var that = this;
	var homeAdminAuth = "${homeAdminAuth}";
    if(!this.todayDate) {
        this.todayDate = new Date();
    }
	$("#calender").html("");
	var showDate = parseDateFunc(monthFirst);
	 var sys_id = $('#sys_id').val();
	$('#calendar').fullCalendar({
		  contentHeight: "auto",
   		header: {
           left: 'today,prev,next',
           center: 'title',
// 			right: 'schdulAdd,schdulModfify,listMonth,month,agendaWeek,agendaDay'
			right: 'schdulAdd,schdulModfify'
        },
		defaultDate : showDate,
		defaultView: $("#sch_view").val(),
		displayEventEnd : false,
		editable: false,
		allDaySlot:true,
		locale: 'ko',
		buttonText: {
	   		today : "오늘",
	   		month : "월별",
	   		week : "주별",
	   		day : "일별",
	   		listMonth: "일정목록"
		}, 
		buttonIcons: false, // show the prev/next text
		weekNumbers: false,
		timeFormat:"HH:mm",
		minTime: "09:00:00",
		maxTime: "22:00:00",		
		editable: false,
		eventLimit: false, // allow "more" link when too many events
		weekends : true,
		events : eventData,	
		customButtons : {
			   
				/* schdulAdd : {
				  text : '일정추가',
				 click :  function() {
					$("#actionForm").attr('action','/${ctx}/sv/schdulView/schdulInsertPage.do').submit();
				 }							          	     
		    },  */
		    prev : {
				  text : '이전',
				 click :  function() {
					 //날짜 계산 후, 월별 데이터 재호출 
					 setMoveMonthEvnt('prev');
				 }							          	     
		    },
		    next : {
				  text : '다음',
				 click :  function() {
					 //날짜 계산 후, 월별 데이터 재호출 
					 setMoveMonthEvnt('next');
				 }							          	     
		    },
		    today : {
				  text : '오늘',
				 click :  function() {
					 //날짜 계산 후, 월별 데이터 재호출 
					 setMoveMonthEvnt('today');
				 }							          	     
		    }
  			},
  			eventClick: function(event, element) {
  				 var date = new Date(event.date);
  				 var clickDate = event.date;
  				var weekend = "N";
  				var today = getFormatDate(new Date());
  			    var today = new Date();
  			    var week = new Array('일', '월', '화', '수', '목', '금', '토');
  				var day = week[date.getDay() ];
  				$("#sch_date").val(clickDate);
  				var reqstDay = "${fcltsInfo.reqstDay}";
  				var reqstDayCk = false;
  				if(reqstDay.indexOf(day) == -1){
  					reqstDayCk = true;
  				}
  				$.ajax({
  					type : "POST",
  					url : "/${ctx}/rf/rentfclts/ajaxRentFcltsDateList.do",
  					data : $("#actionForm").serialize(),
  					success : function(data){
  						
  						var result = JSON.parse(data);
  						var list = result.list;
  						var schdul = result.schdul;
  						var holiCk = result.holiCk;
  						var addInsttList ="";
  						
  						$(".rentList").show();
  						$(".rentListTit").text("예약현황 확인 (선택날짜 :"+clickDate+" )");
  						$("#selectRentList").html("");
  						
  						if(schdul =="H" || (weekend == "Y" || holiCk == "Y") ){
  							addInsttList += "<tr><td colspan='3' class='ac'>휴무 예약불가</td></tr>"
  							$(".rentInsert").hide();
  						}else if (clickDate < today || reqstDayCk){
  							addInsttList += "<tr><td colspan='3' class='ac'>예약 가능한 날짜가 아닙니다.</td></tr>"
  								$(".rentInsert").hide();
  						}else{
  							$(".rentInsert").show();
  						
  							if(list.length>0){
  								for (var i=0;i<list.length; i++){
  									addInsttList += "<tr><td class='ac'>"+list[i].bgnde+"</td>";
  									addInsttList += "<td class='ac'>"+list[i].bgndeTime+"~"+list[i].enddeTime+"</td>"
  									addInsttList += "<td class='ac'>예약 불가</td></tr>"
  								}
  							}else{
  								addInsttList += "<tr><td colspan='3' class='ac'>예약 현황 없음</td></tr>"
  							}
  						}
  						$("#selectRentList").html(addInsttList);
  					
  					},
  					error : function(data){   
  						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
  					}				
  				});
  			},
		dayClick : function (date, jsEvent, view) {
			var clickDate = date.format("YYYY/MM/DD");
			var basicHldyAt = "${fcltsInfo.basicHldyAt}";
			var weekend = "N";
			var today = getFormatDate(new Date());
		    var week = new Array('일', '월', '화', '수', '목', '금', '토');
			var day = week[date.day() ];
			$("#sch_date").val(clickDate);
			var reqstDay = "${fcltsInfo.reqstDay}";
			var reqstDayCk = false;
			if(reqstDay.indexOf(day) == -1){
				reqstDayCk = true;
			}
			$.ajax({
				type : "POST",
				url : "/${ctx}/rf/rentfclts/ajaxRentFcltsDateList.do",
				data : $("#actionForm").serialize(),
				success : function(data){
					
					var result = JSON.parse(data);
					var list = result.list;
					var schdul = result.schdul;
					var holiCk = result.holiCk;
					var addInsttList ="";
					
					$(".rentList").show();
					$(".rentListTit").text("예약현황 확인 (선택날짜 :"+clickDate+" )");
					$("#selectRentList").html("");
					
					if(schdul =="H" || (weekend == "Y" || holiCk == "Y") ){
						addInsttList += "<tr><td colspan='3' class='ac'>휴무 예약불가</td></tr>"
						$(".rentInsert").hide();
					}else if (clickDate < today || reqstDayCk){
						addInsttList += "<tr><td colspan='3' class='ac'>예약 가능한 날짜가 아닙니다.</td></tr>"
							$(".rentInsert").hide();
					}else{
						$(".rentInsert").show();
					
						if(list.length>0){
							for (var i=0;i<list.length; i++){
								addInsttList += "<tr><td class='ac'>"+list[i].bgnde+"</td>";
								addInsttList += "<td class='ac'>"+list[i].bgndeTime+"~"+list[i].enddeTime+"</td>"
								addInsttList += "<td class='ac'>예약 불가</td></tr>"
							}
						}else{
							addInsttList += "<tr><td colspan='3' class='ac'>예약 현황 없음</td></tr>"
						}
					}
					$("#selectRentList").html(addInsttList);
				
				},
				error : function(data){   
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}				
			});
		}
	
		
	});
};
//String -> Date 변환
function parseDateFunc(paraViewDate) {
    var y = paraViewDate.substr(0, 4);
    var m = paraViewDate.substr(5, 2);
    var d = paraViewDate.substr(8, 2);
    return new Date(y,m-1,d);
};

function getFormatDate(date){
    var year = date.getFullYear();              //yyyy
    var month = (1 + date.getMonth());          //M
    month = month >= 10 ? month : '0' + month;  //month 두자리로 저장
    var day = date.getDate();                   //d
    day = day >= 10 ? day : '0' + day;          //day 두자리로 저장
    return  year + '/' + month + '/' + day;
}


//이전달, 다음달 클릭 시, 날짜 계산
function setMoveMonthEvnt( paraMove ) {
	
	//년도
	var year = parseInt($("#paraDate").attr('data-year'));
	//월
	var month = parseInt($("#paraDate").attr('data-month'));
	
	//이전달
	if ( paraMove == 'prev' ) {
		
			month--;
			if ( month == 0) { 
			     year--;
				 month = 12;
				 
		    } else {
			     month = month;
		    }
	
	//다음달 		
	} else if ( paraMove == 'next' ) {
		 month++;
		 if ( month == 13) {
			  year++;
			  month = 1;
		 } else {
			 month = month;
		 }
		 
	//오늘
	} else {
		var date = new Date();
		month = new String(date.getMonth()+1); 
	}
	
	if ( month < 10 ) {
		month = "0"+month;
	} else {
		month = month;
	}
	
	//월말 날짜 조회
	var lastDay = ( new Date( year, month, 0) ).getDate();
	//월초 날짜 설정
	var monthFirst =  year+"/"+month+"/"+"01";
	//월말 날짜 설정
	var monthEnmt =  year+"/"+month+"/"+lastDay;
	$("#monthFirst").val(monthFirst);
	
	$("#actionForm").attr("action","/<c:out value="${ctx}"/>/rf/rentfclts/rentFcltsInsertView.do").submit();
	
};

$(function () {
	
	$(".rentInsert").click(function () {
		$('#actionForm').attr('action',"/<c:out value="${ctx}"/>/rf/rentfclts/rentFcltsInsertPage.do").submit();
	});
	
});
</script>
	<form name="actionForm" id="actionForm" method="post">
	<input type="hidden" id = "sys_id" name = "sys_id" value = "<c:out value="${Map.sys_id}"/>">
	<input type="hidden" id = "sch_month" name = "sch_month" value = "<c:out value="${Map.sch_month}"/>">
	<input type="hidden" id = "sch_date" name = "sch_date" value = "<c:out value="${Map.sch_date}"/>">
	<input type="hidden" id = "sch_view" name = "sch_view" value = "<c:out value="${Map.sch_view}"/>">	
	<input type="hidden" id = "fclts_seq" name="fclts_seq" value = "<c:out value="${Map.fclts_seq}"/>">
	<input type="hidden" id = "fclts_nm" name="fclts_nm" value = "<c:out value="${fcltsInfo.fcltsNm}"/>">
	<input type="hidden" id = "monthFirst" name="monthFirst" value = "<c:out value="${monthFirst}"/>">
	<input type="hidden" id = "holidayCk" name="holidayCk" value = "">
	<input type="hidden" id="paraDate"  data-year="<c:out value="${ fn:substring(monthFirst,0,4) }"/>" data-month="<c:out value="${ fn:substring(monthFirst,5,7) }"/>" >
	</form>	
	<h4 class="tit1"></h4>
	
	<div class="box_st1">
	<div>
	<img src="<c:out value="${fcltsInfo.filePath}"/>" style="width:40%;float:left">
	<span class="mgl15" style="float:left;">
	<span class="tit2"> 시설명 : <c:out value="${fcltsInfo.fcltsNm}"/><br></span>
	<span class="tit2"> 운영시간 : <c:out value="${fcltsInfo.wkdyBgntm}"/> ~ <c:out value="${fcltsInfo.wkdyEndtm}"/><br></span>
	<span class="tit2"> 운영요일 : <c:out value="${fcltsInfo.reqstDay}"/><br></span>
	<span class="tit2"> 수용인원 : <c:out value="${fcltsInfo.aceptncNmpr}"/>명<br></span>
	<span class="tit2"> 신청대상 : <c:set var="reqstAuthor" value=",${fcltsInfo.reqstAuthor}," />
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">전체
	                  </c:if>
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=5,') > -1}">학생
	                  </c:if>
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=6,') > -1}">학부모
	                  </c:if>	                  
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=8,') > -1}">교사
	                  </c:if>	                  	
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=3,') > -1}">직원
	                  </c:if>
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=2,') > -1}">일반
	                  </c:if></span>
	</span>
	</div>
	</div>
	<br>
	<div id='calendar'></div>
	
	
	
    <br><br>
<div class="rentList" style="display:none;">
<h4 class="tit1 mgt20 rentListTit">예약현황 확인 </h4> 	
	<div class="BD_table mgt20">
		<table summary="시설물 사용 신청 내역">
		<caption></caption>
		<colgroup>
			<col style="width:10%;">
			<col style="width:25%;">
			<col style="width:35%;">
			
		</colgroup>
		    <thead>
				  <tr>
				    <th><a tabindex="0">사용일자</a></th>
				    <th><a tabindex="0">사용시간</a></th>
				    <th><a tabindex="0">예약여부</a></th>
				  </tr>
		    </thead>
		    <tbody id="selectRentList">
		    </tbody>
		</table>
	</div>
	
	 <div class="mgt20" style="text-align: right;">
	<button class="btn btn_blue common_float_right rentInsert" type="button">시설예약</button>
</div>
 </div>
 

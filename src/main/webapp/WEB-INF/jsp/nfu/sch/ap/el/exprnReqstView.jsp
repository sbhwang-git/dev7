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
div.fc-scroller.fc-day-grid-container {height:auto !important;}
.btn_S{font-size: 12px;}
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
	
	$(".goList").click(function () {
		$("#actionForm").attr("action","/<c:out value="${ctx}"/>/el/exprn/selectExprnReqstList.do").submit();
	})
	
	$("#exprnReqst").on('click',".insertBtn" ,function(){
		 $("#reqstDate").val($(this).attr("data-id"));
		 $("#actionForm").attr("action","/${ctx}/el/exprn/insertExprnReqstPage.do").submit();
	});
	
	$(".selectReqstList").click(function () {
		$("#actionForm").attr("action","/${ctx}/el/exprn/selectMberReqstList.do").submit();
	})
});

function setSchdulList( monthFirst ) {	
// 	//일정 데이터 불러오기
	var sysId = $('#sysId').val();
	var exprnSn = $("#exprnSn").val();
	var color = "";
	var eventData = [];
	 $.ajax({
		url : "/"+sysId+"/el/exprn/selectSchdulList.do", 
     	type: 'post',
     	dataType: "json",
     	data: {
     	sysId : sysId,
	    monthFirst : monthFirst,
	    exprnSn:exprnSn,
     	},
     	error: function() {
             alert('there was an error while fetching events!');
         },	
         success: function(data) {
        	 
        	 for ( i = 0 ;i < data.length ; i ++){
	
        			allDay = true;
        			data[i].bgndeTime = "00:00:00";
        			data[i].enddeTime = "24:00:00";
        			if(data[i].reqstTy  == "I" ){
        				color = "#F78181";
        			}else if(data[i].reqstTy == "N"){
        				color = "#90a4ae";
        			}else if(data[i].reqstTy == "C"){
        				color = "#90a4ae";
        			}else{
        				color = "#1a82c3";
        			}
        		var startArr = data[i].dates+"T"+data[i].bgndeTime+"Z";
 				var endArr = data[i].dates+"T"+data[i].enddeTime+"Z";
 				var startDt = new Date(startArr.replace(/[/]/gi, "-"));
 				var endDt = new Date(endArr.replace(/[/]/gi, "-"));
 				start = startDt.toISOString();
 				end = endDt.toISOString();
				var title= data[i].reqstTitle;
 				eventData.push({
 	        		allDay : 'N'
        			,color :color
        			,title :title
				    ,start :start
				    ,end : end
				    ,date : data[i].dates
				    ,seq : data[i].exprnSn
				    ,ty : data[i].reqstTy
				    ,nmprCnt : data[i].nmprCnt
				    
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
	 var date = new Date();
	 var d = date.getDate();
	 var m = date.getMonth();
	 var y = date.getFullYear();
	 var sysId = $('#sysId').val();
	 var showDate = parseDateFunc(monthFirst);
	$('#calendar').fullCalendar({
   		header: {
           left: 'today,prev,next',
           center: 'title',
// 			right: 'schdulAdd,schdulModfify,listMonth,month,agendaWeek,agendaDay'
			right: 'schdulAdd,schdulModfify'
        },
		defaultDate:showDate,
		defaultView: $("#schView").val(),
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
		customButtons : {
			   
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
		buttonIcons: false, // show the prev/next text
		weekNumbers: false,
		timeFormat:"HH:mm",
// 		minTime: "09:00:00",
// 		maxTime: "22:00:00",		
		editable: false,
		eventLimit: false , // allow "more" link when too many events
		weekends : true,
		events : eventData,	
        eventClick: function(event, element) {
        		$("#exprnReqst").empty();
           		 var addHtml="";
				 var clickDate = event.date;
				 var reqstTy = event.ty;
				 var nmprCnt = event.nmprCnt; 
					 addHtml +="<h3 class='tit1 mgt40'> 에약현황 확인</h3>";
					 addHtml +="<table><tr><th>선택날짜</th><th>체험학습명</th><th>현황</th><th>예약하기</th></tr>";
					 addHtml +="<tr><td>"+clickDate+"</td><td>${exprnInfo.exprnSj}</td>";
					 addHtml +="<td>신청 :("+nmprCnt+")명 / 접수 :(${exprnInfo.exprnNmpr})명</td>";
					 if(reqstTy == "Y"){
					 addHtml +="<td><button class='btn_S btn_sky insertBtn' data-id="+clickDate+">예약하기 </button></td></tr></table>";
					 }else{
						 addHtml += "<td>"+event.title+"</td>";
					 }
					 $("#exprnReqst").append(addHtml);
					 

// 				 }
		}
	});
}


//String -> Date 변환
function parseDateFunc(paraViewDate) {
    var y = paraViewDate.substr(0, 4);
    var m = paraViewDate.substr(5, 2);
    var d = paraViewDate.substr(8, 2);
    return new Date(y,m-1,d);
};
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
	
	$("#actionForm").attr("action","/<c:out value="${ctx}"/>/el/exprn/exprnReqstViewPage.do").submit();
	
};

</script>
	<div id='calendar'></div>
	<div id="exprnReqst" class="table_st">
		
	</div>
	 <div class="mgt20" style="text-align: right;">
	 	<c:if test="${memInfo ne null}">
	 		<button class="btn btn_green common_float_right selectReqstList" type="button">나의신청현황</button>
	 	</c:if>
		<button class="btn btn_blue common_float_right goList" type="button">체험목록</button>
	 </div>
	
    <br><br>
		
<form name="actionForm" id="actionForm" method="post">
	<input type="hidden" name="sysId" id="sysId" value="<c:out value="${ctx}"/>">
	<input type="hidden" name="exprnSn" id="exprnSn" value="<c:out value="${exprnInfo.exprnSn}"/>">
	<input type="hidden" id = "monthFirst" name="monthFirst" value = "<c:out value="${monthFirst}"/>">
	<input type="hidden" id="reqstDate" name="reqstDate" value="">
	<input type="hidden" id = "monthEnmt" name="monthEnmt" value = "<c:out value="${monthEnmt}"/>">
	<input type="hidden" id="paraDate"  data-year="<c:out value="${ fn:substring(monthFirst,0,4) }"/>" data-month="<c:out value="${ fn:substring(monthFirst,5,7) }"/>" >
</form>	



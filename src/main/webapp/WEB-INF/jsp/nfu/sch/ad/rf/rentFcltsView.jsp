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
});

function setSchdulList( monthFirst ) {	
	$('.fcltsList').hide();
	$('.fcltsBtn ').hide();
	//일정 데이터 불러오기
	var sys_id = $('#sys_id').val();
	var sch_month = $('#sch_month').val();
	var sch_date = $('#sch_date').val();
	var eventData = [];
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
	     	,listAll : "Y"
	     	,monthEnmt : $("#monthEnmt").val()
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
//  				end = endDt.toISOString();
				var title= data[i].fcltsNm +"\n"+ data[i].bgndeTime +"~" +data[i].enddeTime +" "+ data[i].confmAt;
 				eventData.push({
 	        		allDay : 'N'
        			,color :data[i].color
        			,title :title
				    ,start :start
// 				    ,end : end
				    ,seq : data[i].fcltsSeq
				    ,date : data[i].bgnde
				    ,seq : data[i].fcltsRentSeq
				    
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
	 var sys_id = $('#sys_id').val();
	 var showDate = parseDateFunc(monthFirst);
	$('#calendar').fullCalendar({
   		header: {
           left: 'today,prev,next',
           center: 'title',
// 			right: 'schdulAdd,schdulModfify,listMonth,month,agendaWeek,agendaDay'
			right: 'schdulAdd,schdulModfify'
        },
		defaultDate:showDate,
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
		minTime: "09:00:00",
		maxTime: "22:00:00",		
		editable: false,
		eventLimit: false , // allow "more" link when too many events
		weekends : true,
		events : eventData,	
        eventClick: function(event, element) {
        	
        var seq = event.seq;
        $("#fclts_rent_seq").val(seq);
        
   		 window.open("" ,"rentForm",
 	       "toolbar=no, width=800, height=500, directories=no, status=no,    scrollorbars=no, resizable=no");

 	      var frm =document.rentForm;
 	      frm.action = "/${ctx}/rf/rentfclts/rentFcltsInfo.do";
 	      frm.target ="rentForm";
 	      frm.method ="post";
 	      frm.submit();
 	  
        	
		}
	});
}



$(function () {
	
	$(".rentInsert").click(function () {
		$('#actionForm').attr('action',"/<c:out value="${ctx}"/>/rf/rentfclts/rentFcltsList.do").submit();
	});
	
	

	
});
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
		
		//연도 오류 수정
		year = date.getFullYear();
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
	
	$("#actionForm").attr("action","/<c:out value="${ctx}"/>/rf/rentfclts/rentFcltsView.do").submit();
	
};

</script>
	<div id='calendar'></div>
	
	<c:if test="${!empty memInfo }">
	 <div class="mgt20" style="text-align: right;">
	<button class="btn btn_blue common_float_right rentInsert" type="button">시설예약</button>
</div>
</c:if>
	
    <br><br>
<c:if test="${!empty rentPersonList || !empty selectRentHist}">
<h4 class="tit1 mgt20">나의 신청 내역</h4> 	
	<div class="BD_table mgt20">
		<table summary="시설물 사용 신청 내역">
		<caption></caption>
		<colgroup>
			<col style="width:10%;">
			<col style="width:25%;">
			<col style="width:10%;">
			<col style="width:20%;">
			
		</colgroup>
		    <thead>
				  <tr>
				   <th>시설명</th>
				   <th>예약일시</th>
				   <th>승인여부</th>
				   <th></th>
				    
				  </tr>
		    </thead>
		    <tbody>
		    <c:forEach var="list" items="${rentPersonList}">
				<tr>
					<td class="ac"><c:out value="${list.fcltsNm}"/></td>
					<td class="ac"><c:out value="${list.bgnde}"/> &nbsp;<c:out value="${list.bgndeTime}"/> ~ <c:out value="${list.enddeTime}"/></td>
					<td class="ac"><c:out value="${list.confmAt}"/></td>
					<td class="ac">
					<button class="btn_S btn_green rentInfo" data-id="<c:out value="${list.fcltsRentSeq}"/>">조회</button>
					<c:if test="${list.confmAt eq '미승인'}">
					<button class="btn_S btn_yellow updateRent"  data-id="<c:out value="${list.fcltsRentSeq}"/>">수정</button>
					</c:if>
					<button class="btn_S btn_red delRent"  data-id="<c:out value="${list.fcltsRentSeq}"/>">예약취소</button>
					</td>
				</tr>
			</c:forEach>   
			 <c:forEach var="list" items="${selectRentHist}">
				<tr>
					<td class="ac"><c:out value="${list.fcltsNm}"/></td>
					<td class="ac"><c:out value="${list.bgnde}"/> &nbsp;<c:out value="${list.bgndeTime}"/> ~ <c:out value="${list.enddeTime}"/></td>
					<td class="ac">거절</td>
					<td class="ac">
					</td>
				</tr>
			</c:forEach>   
			
		    </tbody>
		</table>
	</div>
</c:if>
		
<form name="rentForm" id="rentForm" method="post">
<input type="hidden" name="fclts_rent_seq" id="fclts_rent_seq" value="">
<input type="hidden" name="fclts_seq" id="fclts_seq" value="">
<input type="hidden" name="sys_id" id="sysId" value="<c:out value="${ctx}"/>">
</form>
<form name="actionForm" id="actionForm" method="post">
	<input type="hidden" name="sys_id" id="sys_id" value="<c:out value="${ctx}"/>">
	<input type="hidden" id = "monthFirst" name="monthFirst" value = "<c:out value="${monthFirst}"/>">
	<input type="hidden" id = "monthEnmt" name="monthEnmt" value = "<c:out value="${monthEnmt}"/>">
	<input type="hidden" id = "sch_month" name = "sch_month" value = "<c:out value="${Map.sch_month}"/>">
	<input type="hidden" id = "sch_date" name = "sch_date" value = "<c:out value="${Map.sch_date}"/>">
	<input type="hidden" id = "sch_view" name = "sch_view" value = "<c:out value="${Map.sch_view}"/>">
	<input type="hidden" id = "fclts_nm" name="fclts_nm" value = "<c:out value="${Map.fclts_nm}"/>">
	<input type="hidden" id="paraDate"  data-year="<c:out value="${ fn:substring(monthFirst,0,4) }"/>" data-month="<c:out value="${ fn:substring(monthFirst,5,7) }"/>" >
</form>	

<script>
$(function () {
// 나의 신청내역 삭제
	$(".delRent").click(function () {
		var seq = $(this).attr("data-id");
		$("#fclts_rent_seq").val(seq);
		var data = $("#rentForm").serialize();
		if(!confirm("예약을 취소하시겠습니까?"))return;
		//입력
		$.ajax({
			type: "POST",
			datatype:"json",
			data: data,
			url: "/<c:out value="${Map.sys_id}"/>/rf/rentfclts/deleteRentFcltsInfo.do",
			success:function(result){ 
				if(result == 1){
					alert("취소되었습니다.");
				   	$('#actionForm').attr('action',"/<c:out value="${Map.sys_id}"/>/rf/rentfclts/rentFcltsView.do").submit();	
				}else{
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
	   		},error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
			}		
		});
	});
	
	
// 나의 신청현황 조회
$(".rentInfo").click(function () {
	var seq = $(this).attr("data-id");
	$("#fclts_rent_seq").val(seq);

window.open("" ,"rentForm",
 "toolbar=no, width=800, height=500, directories=no, status=no,    scrollorbars=no, resizable=no");

var frm =document.rentForm;
frm.action = "/${ctx}/rf/rentfclts/rentFcltsInfo.do";
frm.target ="rentForm";
frm.method ="post";
frm.submit();
});


//나의 신청내역 수정 
$(".updateRent").click(function () {
	var seq = $(this).attr("data-id");
	$("#fclts_rent_seq").val(seq);

window.open("" ,"rentForm",
 "toolbar=no, width=800, height=550, directories=no, status=no,    scrollorbars=no, resizable=no");

var frm =document.rentForm;
frm.action = "/${ctx}/rf/rentfclts/rentFcltsUpdate.do";
frm.target ="rentForm";
frm.method ="post";
frm.submit();
});
});


</script>
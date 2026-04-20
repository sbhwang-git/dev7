<%@ page language="java" contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" type="text/css" href="/css/sch/ap/sc/fullcalendar/fullcalendar.css" />
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/lib/moment.min.js"></script>
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/fullcalendar.js"></script>
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/gcal.js"></script> 
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/locale-all.js"></script>
<script type="text/javascript">
$(document).ready(function(){
	
	//일정 데이터 불러오기
	var eventData = [];
	
	 $.ajax({
		url : "/<c:out value="${ctx}"/>/sc/dataSchdul/selectSvList.do", 
     	type : 'post',
		dataType : "json",
     	data : {
			sysId : $("#sysId").val(),
			dataId : $("#dataId").val()
     	},
      success : function(data) {
    	  //일정 날짜 설정
     	 for ( i = 0 ;i < data.length ; i ++){
				
     		var startArr = data[i].bgnde+" 00:00:00";
      		var endArr   = data[i].endde+" 00:00:00";
     		var termArr  = data[i].bgnde+" 00:00:00";
     		
     		var allDay   = true;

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
     			 var getDate = new Date(startVal);
     			 var todayDate = getDate.getFullYear()+"/"+(getDate.getMonth()<10?"0"+getDate.getMonth():getDate.getMonth())+"/"+(getDate.getDate()<10?"0"+getDate.getDate():getDate.getDate())
     			 
     			 while(termArrVal <= endDtOri){
     				 eventData.push({
           			 	allDay : allDay
           			    /*,color : data[i].color*/
           			 	,title : data[i].dataSj
   				        ,start : (new Date(startVal)).toISOString()
   				          ,end : (new Date(termArrVal)).toISOString()
   				          ,seq : data[i].dataSeq
   				          ,today : todayDate
							
           		 	});
     				 
     			     startVal += 1000 * 60 * 60 * 24;
     			   termArrVal += 1000 * 60 * 60 * 24;
     			   
     			 }
     		 } else {
     			 eventData.push({
      			 	allDay : allDay
      			    /*,color : data[i].color*/
      			 	,title : data[i].dataSj
				        ,start : start
				          ,end : end
				          ,seq : data[i].dataSeq
      		 	});
     		 }
     	 }
     	 //달력세팅
     	 setCalendar(eventData);
     	 
     	//일정 날짜 설정 종료
       	  },
      error : function() {
			   alert('오류가 발생했습니다\n관리자에게 문의해주세요.');
    },	
  });
 //일정 데이터 불러오기 종료
});	

//달력세팅
function setCalendar(eventData){
	var that = this;
    if ( !this.todayDate) {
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
	    	   //right : 'schdulModfify,month,agendaWeek,agendaDay'
	    	   /* right : 'schdulModfify,listMonth,month,agendaWeek,agendaDay' */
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
			 	 day : "일별"
		   /* ,listMonth : "일정목록" */
		  				},
	     buttonIcons : false, // show the prev/next text
		 weekNumbers : false,
	      timeFormat : "HH:mm",
		    editable : false,
		  eventLimit : false, // allow "more" link when too many events
		    weekends : true,
		      events : eventData,
	      eventClick : function(events, element) {
	    	  if (events.seq == null || events.seq === '') {
	    		  alert('등록된 일정이 존재하지않습니다.');
	    		  
	    	  }else{
		    	  location.href = "/<c:out value="${ctx}"/>/sc/dataSchdul/view.do?dataId=<c:out value="${dataId }"/>&mi=<c:out value="${mi }"/>&dataSeq="+ events.seq+"&dataDe="+events.today;    		  
	    	  }
			},
	  });
	};
//달력세팅종료
</script>


<input type="hidden" id = "sysId" name = "sysId" value = "<c:out value="${ctx }"/>">
<input type="hidden" id = "dataId" name = "dataId" value = "<c:out value="${dataId }"/>">
<input type="hidden" id = "mi" name = "mi" value = "<c:out value="${mi }"/>">

<div id='calendar'></div>

<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
<c:set var="appleInfo" value="${ssId }_SSmberInfo_apple_sch" />


<form name="actionForm" id="actionForm" method="post">
	<input type="hidden" name="sysId" id="at_sysId" >
	<input type="hidden" name="year" id="at_year" />
	<input type="hidden" name="month" id="at_month" />
</form>	

<c:if test="${writAuthor eq 'Y'}">
<div class="btn_st ar mgt20">
	<a href="/<c:out value="${ctx}"/>/sc/dataSchdul/insPage.do?dataId=<c:out value="${dataId }"/>&mi=<c:out value="${mi }"/>" title="글쓰기" class="blue" id="btnInt">글쓰기</a>
</div>
</c:if>
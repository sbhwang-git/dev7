<%@ page language="java" contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link rel="stylesheet" type="text/css" href="/css/sch/ap/sc/fullcalendar/fullcalendar.css" />
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/lib/moment.min.js"></script>
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/fullcalendar.js"></script>
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/gcal.js"></script> 
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/locale-all.js"></script>
<script type="text/javascript" src="/js/sch/ap/sc/dateFormat.js"></script>
<style>
#calendar{margin-top:20px}

/* .fc-body tr{height: auto;} */
/* .fc-body tr td{height: 68px;} */
/* .fc-day-grid-event .fc-content{height: 100%;} */
.fc-basic-view .fc-body .fc-row{height: 89px;}
.fc-day-grid-event .fc-content{height: 15px;}
/* 위젯 레이어 */
.Pstyle {
	opacity:0;
	display:none;
	position:relative;
	width:auto;
	border:5px solid #fff;
	padding:20px;
	background-color:#fff;
}
</style>

<style>
/* 화면에서는 숨기고 스크린리더만 읽게 하는 설정 */
.sr-only {
    position: absolute !important;
    width: 1px !important;
    height: 1px !important;
    padding: 0 !important;
    margin: -1px !important;
    overflow: hidden !important;
    clip: rect(0,0,0,0) !important;
    white-space: nowrap !important;
    border: 0 !important;
}
</style>

<script type="text/javascript">
$(document).ready(function(){
	
	//기본 첫화면, 이번달 데이터 조회
	var monthFirst = $("#monthFirst").val();
	var monthEnmt = $("#monthEnmt").val();

	//일정 데이터 설정
	setSchdulList(monthFirst, monthEnmt, monthEnmt);
	
});	

function renderAccessibleTable(events) {
    const tbody = document.getElementById("calendarTableBody");
    if (!tbody) return;

    tbody.innerHTML = "";

    events.forEach(ev => {
        const date = ev.start.format('YYYY-MM-DD');
        const day = ev.start.format('dddd');

        const tr = document.createElement("tr");
        tr.innerHTML = `
            <td>${date}</td>
            <td>${day}</td>
            <td>${ev.title}</td>
        `;
        tbody.appendChild(tr);
    });
}

//일정데이터 설정 ( 월 첫쨰날, 월 마지막날 )
function setSchdulList( paraFirst, paraEnmt, monthEnmt ) {
	
	//일정 데이터 불러오기
	var eventData = [];
	var resultAt =  "";
	
	 $.ajax({
		  url : "/<c:out value="${ctx}"/>/sv/schdulView/selectSvList.do", 
     	 type : 'post',
     dataType : "json",
     	 data : {
     			 sysId : $("#sysId").val(),
     	    monthFirst : paraFirst,
      	     monthEnmt : paraEnmt
      	     
     	},
      success : function(data) {
    		 //일정 날짜 설정
    	
	     	 for ( i = 0 ;i < data.length ; i ++){
	     		if(i != 0){
	     			  
	     		var datai_bgnde = dateFormat.getDateStr(data[i].bgnde);
	 			var datai_endde = dateFormat.getDateStr(data[i].endde);
	     		var startArr = datai_bgnde+" "+ data[i].bgndeTime;
	      		var endArr   = datai_endde+" "+ data[i].enddeTime;
	     		var termArr  = datai_bgnde+" "+ data[i].enddeTime;
	     		
	     		var allDay   = false;
	     		
	           if ( data[i].alldayAt == "Y"){
	     		   	startArr = datai_bgnde+" 00:00:00";
	    			endArr = datai_endde+" 00:00:00";
	    			termArr = datai_bgnde+" 00:00:00";
		        	allDay = true;
	     	  } 
	     		 
	     	  //1000 * 60 * 60 * 15 : 15시간, ISO 형식과 대한민국 표준시간이 15시간 차이
	 		  var startDt = new Date(Date.parse(startArr) - 1000 * 60 * 60 * 15 + 1 * 1000 * 60 * 60 * 24);
				    var endDt = new Date(Date.parse(endArr) - 1000 * 60 * 60 * 15 + 1 * 1000 * 60 * 60 * 24);
	     		    start = startDt.toISOString();
	     		      end = endDt.toISOString();
	     		     if(true){
	     				 
	     					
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
	     			 var title = data[i].schdulTitle;
	     			 var imageurl="/images/sch/ap/img1.png";
	     			 var seq =data[i].schdulSeq;
	     			 
	     			 if(title=="제헌절" || title=="삼일절" || title=="광복절" || title=="개천절" || title=="한글날" || title=="현충일" || title=="국군의날"){
	     				  imageurl:"/images/sch/ap/img1.png";
     					  seq = "golink";
     					  if(title=="국군의날"){
     						data[i].color = "";
     						imageurl = "";
     					  }
	     			 }else{
	     				imageurl="";
	     			 }
	     			 
	     			 if(title=="석가탄신일"){
	     				 title="부처님 오신 날";
	     			 }
	     			 eventData.push({
	      			 	allDay : allDay
	      			    ,color  : data[i].color 
	      			 	,title :title
	      			 	,imageurl :imageurl
				        ,start : start
				        ,end : end
				        ,seq : seq
	      		 	});
	     		 }
	     		     }
	     	 }else{
	    		  resultAt = data[i].resultAt;
	    	  }
    	  }
     	 //조회 할 월 설정
    	 var viewDate = paraFirst;
     	 //달력세팅
     	 setCalendar(eventData, viewDate,resultAt);
       	 //일정 날짜 설정 종료
       	 },
      error : function() {
			   alert('오류가 발생했습니다\n관리자에게 문의해주세요.');
    },	
  });
 //일정 데이터 불러오기 종료
	
};


//달력세팅
function setCalendar(eventData, viewDate, resultAt){
	
	//표시 월 날짜 변환 설정
   	var showDate = parseDateFunc(viewDate);
   	if(resultAt == "Y"){
		$('#calendar').fullCalendar({
			
			      header : {
			    	left : 'schdulToday,schdulPrev,schdulNext',
		          center : 'title',
		    	   right : 'month'
		    	   /* right : 'schdulAdd,schdulModfify,listMonth,month,agendaWeek,agendaDay' */
							},
			 defaultDate : showDate,
		  	 defaultView : "month",
		 displayEventEnd : false,
			    editable : false,
			  allDaySlot : true,
				  locale : 'ko',
			  buttonText : {
				   month : "월별",
				   week : "주별",
				   day : "일별"  
			   /* ,listMonth : "일정목록" */
			  				},
  				dayNamesShort: ['일요일','월요일','화요일','수요일','목요일','금요일','토요일'],
		     buttonIcons : false, // show the prev/next text
			 weekNumbers : false,
		      timeFormat : "HH:mm",
			  eventLimit : true, // allow "more" link when too many events
			  /* ---------------- 여기서부터 복사해서 붙여넣으세요 ---------------- */
			  viewRender: function(view, element) {
			      // 날짜 칸(Cell)에 스크린리더용 날짜/요일 정보 주입
			      element.find('.fc-day-number').each(function() {
			          var date = $(this).closest('td').data('date');
			          if(date) {
			              var mDate = moment(date);
			              var dayLabel = mDate.format('YYYY년 MM월 DD일 dddd');
			              // 화면엔 안 보이고 스크린리더만 읽는 태그 추가
			              $(this).prepend('<span class="sr-only">' + dayLabel + ' </span>');
			          }
			      });
			  },
			  /* ---------------- 여기까지 ---------------- */
		   customButtons : {
						   
			   				/* schdulAdd : {
								  text : '일정추가',
								 click :  function() {
									$("#actionForm").attr('action','/${ctx}/sv/schdulView/schdulInsertPage.do').submit();
								 }							          	     
						    },  */
			   				schdulPrev : {
								  text : '이전달',
								 click :  function() {
									 //날짜 계산 후, 월별 데이터 재호출 
									 setMoveMonthEvnt('prev');
								 }							          	     
						    },
							 schdulNext : {
								  text : '다음달',
								 click :  function() {
									 //날짜 계산 후, 월별 데이터 재호출 
									 setMoveMonthEvnt('next');
								 }							          	     
						    },
							schdulToday : {
								  text : '오늘',
								 click :  function() {
									 //날짜 계산 후, 월별 데이터 재호출 
									 setMoveMonthEvnt('today');
								 }							          	     
						    }
				  },
			    weekends : true,
			      events : eventData,
			      eventAfterAllRender: function(view) {
			    	    renderAccessibleTable(eventData);
			    	},
			      eventRender: function(event, eventElement) {
			    	    // 기존 아이콘 처리
			    	    if(event.imageurl) {
			    	        eventElement.find("span.fc-title").prepend("<img src='" + event.imageurl + "' style='width:1.4rem;' alt='공휴일'>");
			    	    }

			    	    // 웹 접근성: 날짜/요일 정보 주입 (sr-only 클래스 필요)
			    	    var fullLabel = event.start.format('YYYY년 MM월 DD일 dddd') + " 일정: " + event.title;
			    	    eventElement.find(".fc-title").prepend('<span class="sr-only">' + fullLabel + ' </span>');

			    	    // 키보드 접근성: 중복 초점 방지
			    	    // a 태그(eventElement)에만 초점이 잡히게 하고 내부 요소는 무시하도록 설정
			    	    eventElement.attr('role', 'button'); // 버튼 역할 부여
			    	    eventElement.find('.fc-content, .fc-title').attr('tabindex', '-1'); 
			    	},
		            
		      eventClick : function(event, element) {
		    	  		   //일정조회 ( 공휴일 x )
					       if (event.seq != 'holiday'){
					    	   var sysId = $("#sysId").val();
				 	  			 $('#at_sysId').val(sysId);
				 	  			if(event.seq !="golink"){
					 	  			 $("#schdulSeq").val(event.seq);
		 	  				   	     $("#actionForm").attr('action','/<c:out value="${ctx}"/>/sv/schdulView/schdulDetailView.do?mi=${mi}').submit();
				 	  			 }else{
				 	  				window.open('https://www.mois.go.kr/chd/sub/a05/celebrationDay/screen.do');
			 	  				 }
				 	  	   }
		    	  		   
					},
		  });
	   	}else{
	   		$('#calendar').fullCalendar({
				
			      header : {
			    	left : 'schdulToday,schdulPrev,schdulNext',
		          center : 'title',
		    	   right : 'month'
		    	   /* right : 'listMonth,month' */
		    	   /* right : 'schdulModfify,listMonth,month,agendaWeek,agendaDay' */
							},
			 defaultDate : showDate,
		  	 defaultView : "month",
		 displayEventEnd : false,
			    editable : false,
			  allDaySlot : true,
				  locale : 'ko',
			  buttonText : {
				   month : "월별",
				   week : "주별",
				   day : "일별",
			   /* ,listMonth : "일정목록" */
			  				},
 				dayNamesShort: ['일요일','월요일','화요일','수요일','목요일','금요일','토요일'],
		     buttonIcons : false, // show the prev/next text
			 weekNumbers : false,
		      timeFormat : "HH:mm",
			  eventLimit : true, // allow "more" link when too many events
			  /* ---------------- 여기서부터 복사해서 붙여넣으세요 ---------------- */
			  viewRender: function(view, element) {
			      // 날짜 칸(Cell)에 스크린리더용 날짜/요일 정보 주입
			      element.find('.fc-day-number').each(function() {
			          var date = $(this).closest('td').data('date');
			          if(date) {
			              var mDate = moment(date);
			              var dayLabel = mDate.format('YYYY년 MM월 DD일 dddd');
			              // 화면엔 안 보이고 스크린리더만 읽는 태그 추가
			              $(this).prepend('<span class="sr-only">' + dayLabel + ' </span>');
			          }
			      });
			  },
			  /* ---------------- 여기까지 ---------------- */
		   customButtons : {
			   				schdulPrev : {
								  text : '이전달',
								 click :  function() {
									 //날짜 계산 후, 월별 데이터 재호출 
									 setMoveMonthEvnt('prev');
								 }							          	     
						    },
							 schdulNext : {
								  text : '다음달',
								 click :  function() {
									 //날짜 계산 후, 월별 데이터 재호출 
									 setMoveMonthEvnt('next');
								 }							          	     
						    },
							schdulToday : {
								  text : '오늘',
								 click :  function() {
									 //날짜 계산 후, 월별 데이터 재호출 
									 setMoveMonthEvnt('today');
								 }							          	     
						    }
				  },
			    weekends : true,
			      events : eventData,
			      eventAfterAllRender: function(view) {
			    	    renderAccessibleTable(eventData);
			    	},
			      eventRender: function(event, eventElement) {
			    	    // 기존 아이콘 처리
			    	    if(event.imageurl) {
			    	        eventElement.find("span.fc-title").prepend("<img src='" + event.imageurl + "' style='width:1.4rem;' alt='공휴일'>");
			    	    }

			    	    // 웹 접근성: 날짜/요일 정보 주입 (sr-only 클래스 필요)
			    	    var fullLabel = event.start.format('YYYY년 MM월 DD일 dddd') + " 일정: " + event.title;
			    	    eventElement.find(".fc-title").prepend('<span class="sr-only">' + fullLabel + ' </span>');

			    	    // 키보드 접근성: 중복 초점 방지
			    	    // a 태그(eventElement)에만 초점이 잡히게 하고 내부 요소는 무시하도록 설정
			    	    eventElement.attr('role', 'button'); // 버튼 역할 부여
			    	    eventElement.find('.fc-content, .fc-title').attr('tabindex', '-1'); 
			    	},
		      eventClick : function(event, element) {
		    	  		   //일정조회 ( 공휴일 x )
	// 				       if (event.seq != 'holiday'){
					    	   var sysId = $("#sysId").val();
				 	  			 $('#at_sysId').val(sysId);
				 	  			if(event.seq !="golink"){
					 	  			 $("#schdulSeq").val(event.seq);
		 	  				   	     $("#actionForm").attr('action','/<c:out value="${ctx}"/>/sv/schdulView/schdulDetailView.do?mi=${mi}').submit();
				 	  			 }else{
				 	  				window.open('https://www.mois.go.kr/chd/sub/a05/celebrationDay/screen.do');
			 	  				 }
	// 			 	  	   }
		    	  		   
					},
		  });
	   	}
		
};
//달력세팅종료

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
	$("#monthEnmt").val(monthEnmt);
	
	var sysId = $("#sysId").val();
	$('#at_sysId').val(sysId);
	$("#actionForm").attr("action","/<c:out value="${ctx}"/>/sv/schdulView/schdulCalendarView.do?mi=${mi}").submit();
	
};

//일정추가
$(document).on('click','.schdulInsert',function(){
//	document.actionForm.year.value = parseInt($("#paraDate").attr('data-year'));
//	document.actionForm.month.value = parseInt($("#paraDate").attr('data-month'));
	$("#actionForm").attr('action','/${ctx}/sv/schdulView/schdulInsertPage.do?mi=${mi}').submit();	
});

//엑셀업로드
$(document).on('click','.schdulExcelUpload',function(){
//	document.actionForm.year.value = parseInt($("#paraDate").attr('data-year'));
//	document.actionForm.month.value = parseInt($("#paraDate").attr('data-month'));
	var sysId = $("#sysId").val();
	$('#at_sysId').val(sysId);
	$("#actionForm").attr('action','/${ctx}/sv/schdulView/excelUploadPage.do?mi=${mi}').submit();	
});

$(document).on('focus', '#calendar .fc-day-grid-event', function() {
    $(this).css({
        'outline': '3px solid #000',
        'outline-offset': '2px'
    });
});

$(document).on('blur', '#calendar .fc-day-grid-event', function() {
    $(this).css({
        'outline': '',
        'outline-offset': ''
    });
});
</script>
	
<input type="hidden" id = "sysId" name = "sysId" value = "<c:out value="${ctx }"/>">

<div id="calendar" aria-hidden="true"></div>


<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
<c:set var="appleInfo" value="${ssId }_SSmberInfo_apple_sch" />


<c:if test="${isAuth}">
<div class="mgt20" style="text-align: right;">
	<button class="btn btn_green common_float_right schdulInsert" type="button">일정 추가</button>
	<button class="btn btn_green common_float_right schdulExcelUpload" type="button">엑셀 업로드</button>
	<input type="button" id="crawBtn" name="crawBtn" class="btn btn_blue common_cursor_pointer" value="나이스연계" onclick="fn_craw();"/>
</div>
</c:if>

<div id="insertAllDiv" class="Pstyle" style="display: none; width: auto; height: auto;">
	<div id="insertAllDivCnt"></div>
</div>
<script type="text/javascript">

//일괄등록버튼
$(document).on('click', '.btnInsertAll', function(){
	$.ajax({
		 type: "post",
		  url: "/${ctx}/sv/schdulView/excelUploadPage.do",
	 dataType: "html",
	     data: $("#actionForm").serialize(),
	  success: function(data) {
		 $('#insertAllDivCnt').html(data);
		 $('#insertAllDiv').bPopup({
				modalClose : false,
				opacity : 0.7
				});
		 },
		error : function(data) {
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	});
});
//식단관리 크롤링 기능
function fn_craw() {
	
	if(!confirm("기존데이터는 삭제되며, 나이스연계된 데이터가 신규등록됩니다.")){
		return;
	}
	
	var date = new Date($("#calendar").fullCalendar("getDate"));
	
	var sysId	= $("#sysId").val();
	var month	= date.getMonth() + 1;
	var year	= date.getFullYear();
	
	$("#at_sysId").val(sysId);
	$("#at_year").val(year);
	$("#at_month").val(month);

	$.ajax({
		url		: "/<c:out value="${ctx }"/>/sv/schdulView/newSchdulCrawling.do", 
		type	: 'post',
    	data	: $("#actionForm").serialize(),
    	dataType: "json",
    	success : function(data, status, xhr) {
    		if (data.result == "succ") {
    			alert("성공하였습니다.");
    		   	$('#actionForm').submit();
			} else if (data.result == "noData") {
				alert("데이터가 없습니다.");
			} else {
				alert("실패하였습니다.");
			}
    	}
		
	});
}


function moveDetail(event, seq){
	if(event.keyCode == "13"){
		$("#schdulSeq").val(seq);
		$("#actionForm").attr('action','/<c:out value="${ctx}"/>/sv/schdulView/schdulDetailView.do').submit();
			}		
	}
	

</script>

<form name="actionForm" id="actionForm" method="post">
<%-- 	<input type="hidden" name ="mi" value = "<c:out value="${mi }"/>"> --%>
	<input type="hidden" name="sysId" id="at_sysId" >
<%-- 	<input type="hidden" name ="upperMenuNm" id ="upperMenuNm" value="<c:out value="${upperMenuNm}"/>"> --%>
	<input type="hidden" name="year" id="at_year"/>
	<input type="hidden" name="month" id="at_month" />
	<input type="hidden" id="schdulSeq" name="schdulSeq" value="">
	<input type="hidden" id="monthFirst" name="monthFirst" value="<c:out value="${monthFirst}"/>" >
	<input type="hidden" id="monthEnmt" name="monthEnmt" value="<c:out value="${monthEnmt}"/>" >
	<input type="hidden" id="paraDate"  data-year="<c:out value="${ fn:substring(monthFirst,0,4) }"/>" data-month="<c:out value="${ fn:substring(monthFirst,5,7) }"/>" >
</form>	

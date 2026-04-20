<%@ page language="java" contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="calendarId" value="calendar0" />
<link rel="stylesheet" type="text/css" href="/css/sch/ap/sc/fullcalendar/fullcalendar.css" />
<link rel="stylesheet" type="text/css" href="/css/sch/ap/di/di_fullcalendar.css" />
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/lib/moment.min.js"></script>
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/fullcalendar.js"></script>
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/gcal.js"></script> 
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/locale-all.js"></script>
<script type="text/javascript" src="/js/sch/ap/di/di_fullcalendar.js"></script>
<script type="text/javascript">
var dietManage = {};
// js ready 
(function() {
	'use strict';
	dietManage.calendarId = '${calendarId}';
	try {
		$(function(){
			try {
				//기본 첫화면, 이번달 데이터 조회
				var monthFirst = $("#monthFirst").val();
				var monthEnmt = $("#monthEnmt").val();
				//일정 데이터 설정
				setDietList(monthFirst, monthEnmt);
			} catch ($e) {
				alert('[00]일시적인 오류가 발생했습니다.');
			}
		});
	} catch (e) {
		alert('[01]일시적인 오류가 발생했습니다.');
	}
} () );

//식단 데이터 설정 ( 월 첫째날, 월 마지막날 )
function setDietList( paraFirst, paraEnmt ) {
	
	 var eventData = [];
	 
	 $.ajax({
		     url : "/apple/di/diet/selectDietList.do", 
     	    type : 'post',
     	dataType : "json",
     	    data : {
	      	   dietTy : $("#dietTy").val(),     		
     	        sysId : $('#sysId').val(),
      	   monthFirst : paraFirst,
			monthEnmt : paraEnmt
     	},
     	 success : function(data) {
     		 
		           for ( i = 0 ;i < data.length ; i ++){
						 var dateArr =  data[i].dietDate;
		        		 var d_Date = new Date(Date.parse(dateArr) - 1000 * 60 * 60 * 15 + 1 * 1000 * 60 * 60 * 24);
		        		 dietDate = d_Date.toISOString();
		        		 
		        		 // 색상 설정
		        		 var color = '';
		        		 if ( data[i].dietSeq != 'holiday' ){
		        			 //color = '#0000FF';
		        		 } else {
		        			 color = data[i].color;
		        		 }
		        		
		        		 eventData.push({
		        			allDay : true
		        			,title : data[i].dietCn
						    ,start : dietDate
						      ,seq : data[i].dietSeq
						   ,dietTy : data[i].dietTy
						    ,color : color
		        		 });
		        		 
		        	 }
		           
		           	 // 달력 세팅
		           var viewDate = paraFirst;
		           setCalendar(eventData, viewDate);
       	  },
     	  error : function() {
     		      alert('오류가 발생했습니다\n관리자에게 문의해주세요.');
         },	
         
  });
//식단 데이터 호출 종료
	
};

//달력 세팅
function setCalendar(eventData, viewDate){
	
	//표시 월 날짜 변환 설정
   	var showDate = parseDateFunc(viewDate);
	var dietTy = $('#dietTy').val();
		$('#${calendarId}').fullCalendar({
				
			header : {
			  left : 'schdulToday,schdulPrev,schdulNext',
			center : 'title',
			 right : 'month'
			 /* right : 'schdulAdd,listMonth,month' */
			},
	   defaultDate : showDate,
	   defaultView : "month",
   displayEventEnd : false,
	      editable : false,
		allDaySlot : true,
		    locale : 'ko',
		buttonText : {
			 today : "오늘",
			 month : "월별",
		 /* ,listMonth : "식단목록" */
		  },
	   buttonIcons : false, 
	   weekNumbers : false,
		  editable : false,
		eventLimit : true, 
	 customButtons : {
					   /* schdulAdd : {
							text : '식단입력',
						   click : function() {
								$('#dietTy').val(dietTy);
								$('#dietManageForm').attr('action', '/apple/di/diet/dietInsertPage.do').submit();
							}
						}, */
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
	    eventClick : function(event, element) {
	    	
	    			 if ( event.seq !=  'holiday'){
	    				  $('#dietSeq').val(event.seq);
						  $('#dietTy').val(event.dietTy);
						  $('#dietManageForm').attr('action', '/apple/di/diet/selectDietInfo.do').submit();	 
	    			 }
		  }, 
		  windowResize : function(view) {
	  			di_fullcalendar.renderEllipsis(dietManage.calendarId);
	  		},
	  		eventAfterAllRender : function(view) {
				  di_fullcalendar.renderEllipsis(dietManage.calendarId);
			  },
	  });
   }
   
   
 //String -> Date 변환
function parseDateFunc(paraViewDate) {
      var y = paraViewDate.substr(0, 4);
      var m = paraViewDate.substr(5, 2);
      var d = paraViewDate.substr(8, 2);
	  return new Date(y,m-1,d);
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
	$("#monthEnmt").val(monthEnmt);
	$('#dietManageForm').attr('action', '/apple/di/diet/selectDietManage.do').submit();
	
};
 
</script>
<h4 class="tit1">
	<strong><c:out value="${diMap.sysNm }" /></strong> 식단
</h4>
<div class="top_box">
	<section class="boardTop">
	&nbsp;&nbsp;
		<select name="srchDietTy" id="srchDietTy" class="srchDietTy">
			<c:if test="${empty diMap.dietTyList}">
				<option value="N">식단을입력해주세요</option>
			</c:if>
			<c:forEach var="dietTyList" items="${diMap.dietTyList}">
				<option value="<c:out value="${dietTyList.dietTy}"/>" <c:if test ="${dietTyList.dietTy == diMap.dietTy}">selected</c:if> title="<c:out value="${dietTyList.dietTy}"/>"><c:out value="${dietTyList.dietTy}" /></option>
			</c:forEach> 
		</select>
		&nbsp;
		<c:if test="${adminAt eq 'Y'}">
			<button type="button" id="cancelBtn" title="목록" class="btn btn_dark fr">홈페이지 목록</button>
		</c:if>
		
		<c:if test="${!empty diMap.dietTyList}">
			<a href="javascript:" class="btn btn_yellow fr" id="dietTy_btn" style="display:none;">식단구분 설정</a>
		</c:if>
	</section>
</div>
<c:set var="width0" value="60%" />
<div id='${calendarId }' style="width:${width0};"></div>

<script type ="text/javascript">

	//식단 구분 박스 변경 시 검색
	$('#srchDietTy').on('change', function() {
		var dietTy = $("#srchDietTy option:selected").val();
		$('#dietTy').val(dietTy);
		$('#dietManageForm').attr('action', '/apple/di/diet/selectDietManage.do').submit();
	});
	
	//식단 구분 설정
	$(document).on("click", "#dietTy_btn", function() {
		$('#dietManageForm').attr('action', '/apple/di/diet/dietTyUpdatePage.do').submit();
	});
	
	//목록
	$(document).on('click','#cancelBtn',function(){
		$("#dietManageForm").attr("action","/apple/di/diet/selectDietSysList.do").submit();
			
	});
	
	//식단추가
	$(document).on('click','.dietInsert',function(){
		$('#dietManageForm').attr('action', '/apple/di/diet/dietInsertPage.do').submit();
	});
	
	//일괄등록 페이지 호출
	function inserDietAll(){
		var date = new Date($("#${calendarId }").fullCalendar("getDate"));
		var month	= date.getMonth() + 1;
		$.ajax({
			type : "post",
			url : "/apple/di/diet/insertAllDietPage.do",
		 	data : { 
					sysId : $("#sysId").val(),
					monthFirst : $("#monthFirst").val(),
					monthEnmt :$("#monthEnmt").val(),
					dietMonth : month
	    	},
			dataType : "html", 
			success : function(data) {
				
				$('#insertDietAllDivCnt').html(data);
				
				$('#insertDietAllDiv').bPopup({
					modalClose : false,
					opacity : 0.7
				});
				
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}		
		});
		
		}
</script>

<form name="dietManageForm" id="dietManageForm" method="post">
	<input type="hidden" name="dietSeq" id="dietSeq" >
	<input type="hidden" name="sysId" id="sysId" value="<c:out value="${diMap.sysId}"/>">
	<input type="hidden" name="sysNm" value="<c:out value="${diMap.sysNm}"/>">
	<input type="hidden" name="dietTy" id="dietTy"  value="<c:out value="${diMap.dietTy}"/>">
	<input type="hidden" id="monthFirst" name="monthFirst" value="<c:out value="${monthFirst}"/>" >
	<input type="hidden" id="monthEnmt" name="monthEnmt" value="<c:out value="${monthEnmt}"/>" >
	<input type="hidden" id="paraDate"  data-year="<c:out value="${ fn:substring(monthFirst,0,4) }"/>" data-month="<c:out value="${ fn:substring(monthFirst,5,7) }"/>" >
</form>

<div style="width:${width0}">
<button class="btn btn_green common_float_right dietInsert" type="button">일별등록</button>
<button class="btn btn_green common_float_right dietAllInsert" onclick="javascript:inserDietAll();" type="button">일괄등록</button>
	<jsp:include page="../../inc/incCrawBtn.jsp" >
		<jsp:param name="sysId" value="${diMap.sysId}"/>
		<jsp:param name="view_type" value="diet"/>
		<jsp:param name="calendar_id" value="${calendarId }"/>
	</jsp:include>
	<jsp:include page="../../inc/diet/allergie.jsp" />
	
	<div id="insertDietAllDiv" class="Pstyle" style="display: none; width: 60%; height: 60%;">
	<div id="insertDietAllDivCnt"></div>
</div>
</div>
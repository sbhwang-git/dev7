<%@ page language="java" contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<link rel="stylesheet" type="text/css" href="/css/sch/ap/sc/fullcalendar/fullcalendar.css" />
<link rel="stylesheet" type="text/css" href="/css/sch/ap/di/di_fullcalendar.css" />
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/lib/moment.min.js"></script>
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/fullcalendar.js"></script>
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/gcal.js"></script> 
<script type="text/javascript" src="/js/sch/ap/sc/fullcalendar/locale-all.js"></script>
<script type="text/javascript" src="/js/sch/ap/di/di_fullcalendar.js"></script>
<style>
.rightDietTy{ float:right;margin-bottom:10px; margin-left:5px;}
.dietContent{ margin-top:20px;}

</style>
<script type="text/javascript">
$(document).ready(function(){
	
	
	//기본 첫화면, 이번달 데이터 조회
	var monthFirst = $("#monthFirst").val();
	var monthEnmt = $("#monthEnmt").val();
	
	//일정 데이터 설정
	setDietList(monthFirst, monthEnmt);
});	



//식단 데이터 설정 ( 월 첫째날, 월 마지막날 )
function setDietList( paraFirst, paraEnmt ) {
	
	//일정 데이터 호출
	 var eventData = [];
	 var resultAt =  "";
	 $.ajax({
	 	 url : "/<c:out value="${ctx }"/>/dv/dietView/selectDvList.do", 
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
     		   	 if(i != 0){
       		   		 var dateArr =  data[i].dietDate;
				     var d_Date = new Date(Date.parse(dateArr) - 1000 * 60 * 60 * 15 + 1 * 1000 * 60 * 60 * 24);
       		     	 dietDate = d_Date.toISOString();
       		    
       		     // 색상 설정
	        		 var color = '';
	        		 if ( data[i].dietSeq != 'holiday' ){
	        			 eventData.push({
			        			allDay : true
			        			,title : data[i].dietCn
							    ,start : dietDate
							      ,seq : data[i].dietSeq
							   ,dietTy : data[i].dietTy
							    ,color : color
							    ,date : dateArr
							    
			             });
	        		 } else {
	        			 color = data[i].color;
	        		 }
	        		 
       		   	 }else{
	        		 resultAt = data[i].resultAt;
       		   	 }
       		 }
       	 //달력 세팅
       	 var viewDate = paraFirst;
       	 setCalendar(eventData, viewDate,resultAt);
      	  },
      error : function() {
  		  	   alert('오류가 발생했습니다\n관리자에게 문의해주세요.');
      }
  });
  //일정 데이터 호출 종료
};

//달력 세팅
function setCalendar(eventData, viewDate,resultAt){
  //표시 월 날짜 변환 설정
  var showDate = parseDateFunc(viewDate);
  var dietTy = $('#dietTy').val();
  if(resultAt == "Y"){
	  $('#calendar').fullCalendar({
			 header : {
			   left : 'schdulToday,schdulPrev,schdulNext',
			 center : 'title',
		      right : 'month',
// 		      right : 'schdulAdd,listMonth,month',
		         },
	    defaultDate : showDate,
	    defaultView : "month",
	displayEventEnd : false,
		   editable : false,
		 allDaySlot : true,
			 locale : 'ko',
		 buttonText : {
			  today : "오늘",
			
			  month : "월별" 
// 		  ,listMonth : "식단목록"
	   			},
	   		  dayNamesShort: ['일요일','월요일','화요일','수요일','목요일','금요일','토요일'],
		buttonIcons : false, 
		weekNumbers : false,
		   editable : false,
		 eventLimit : true, 
	  customButtons : {
				  /* schdulAdd : {
						text : '식단입력',
					   click : function() {
							$('#dietTy').val(dietTy);
							$('#actionForm').attr('action', '/${ctx}/dv/dietView/dietInsertPage.do').submit();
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
				       	if ( event.seq != 'holiday'){
				       		  var sysId	= $("#sysId").val();
				       		  $('#at_dietSeq').val(event.seq);
							  $('#at_sysId').val(sysId);
							  $('#at_dietTy').val(event.dietTy);
							  $('#at_date').val(event.date);
							  $('#actionForm').attr('action', "/<c:out value="${ctx }"/>/dv/dietView/selectDietDetailView.do?mi=${mi}").submit();	 	 
		    			 }
				       	
				     }, 
			  		windowResize : function(view) {
			  			di_fullcalendar.renderEllipsis();
			  		},
			  		eventAfterAllRender : function(view) {
			  			di_fullcalendar.renderEllipsis();
			  		}
	  			});
  }else{
	  $('#calendar').fullCalendar({
			 header : {
			   left : 'schdulToday,schdulPrev,schdulNext',
			 center : 'title',
		      right : 'month',
		      /* right : 'listMonth,month', */
		         },
	    defaultDate : showDate,
	    defaultView : "month",
	displayEventEnd : false,
		   editable : false,
		 allDaySlot : true,
			 locale : 'ko',
		 buttonText : {
			  today : "오늘",
			  month : "월별"
			  /* ,listMonth : "식단목록" */
	   			},
	   			dayNamesShort: ['일요일','월요일','화요일','수요일','목요일','금요일','토요일'],
		buttonIcons : false, 
		weekNumbers : false,
		   editable : false,
		 eventLimit : true, 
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
	     eventClick : function(event, element) {
				       	if ( event.seq != 'holiday'){
				       		  var sysId	= $("#sysId").val();
				       		  $('#at_dietSeq').val(event.seq);
							  $('#at_sysId').val(sysId);
							  $('#at_dietTy').val(event.dietTy);
							  $('#at_date').val(event.date);
							  $('#actionForm').attr('action', "/<c:out value="${ctx }"/>/dv/dietView/selectDietDetailView.do?mi=${mi}").submit();	 	 
		    			 }
				       	
				     }, 
			  		windowResize : function(view) {
			  			di_fullcalendar.renderEllipsis();
			  		},
			  		eventAfterAllRender : function(view) {
			  			di_fullcalendar.renderEllipsis();
			  		}
	  			});
  }		 
  
  
  
  
  
  
  
  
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
	var sysId = $("#sysId").val();
	var dietTy = $("#srchDietTy option:selected").val();
	$('#at_sysId').val(sysId);
   	$('#at_dietTy').val(dietTy);
	$("#monthFirst").val(monthFirst);
	$("#monthEnmt").val(monthEnmt);
	$('#actionForm').attr('action', "/<c:out value="${ctx }"/>/dv/dietView/selectDietCalendarView.do?mi=${mi}").submit();
	
};

//식단 추가
$(document).on('click','.dietInsert',function(){
	$('#actionForm').attr('action', '/${ctx}/dv/dietView/dietInsertPage.do?mi=${mi}').submit();
});

//주별 등록
$(document).on('click','.dietWeekInsert',function(){
	$('#actionForm').attr('action', '/${ctx}/dv/dietView/dietWeekInsertPage.do?mi=${mi}').submit();
});

</script>
<div class="dietContent">
	<h4 class="tit1">식단표</h4>
	<div class="rightDietTy">
	<label for="srchDietTy">
	<select name="srchDietTy" id="srchDietTy" class="srchDietTy">
		<c:if test="${empty diMap.dietTyList}">
			<option value="N">식단을입력해주세요</option>
		</c:if>
		
		<c:forEach var="dietTyList" items="${diMap.dietTyList}">
		<c:if test="${mi eq '176316'}">
		
		<option value="${dietTyList.dietTy}"<c:if test ="${dietTyList.dietTy eq '석식'}">selected</c:if> title="<c:out value="${dietTyList.dietTy}"/>" ><c:out value="${dietTyList.dietTy}"/></option>
		</c:if>
		<c:if test="${mi eq '181925'}">
		
		<option value="${dietTyList.dietTy}"<c:if test ="${dietTyList.dietTy eq '간식'}">selected</c:if> title="<c:out value="${dietTyList.dietTy}"/>" ><c:out value="${dietTyList.dietTy}"/></option>
		</c:if>
		<c:if test="${mi ne '176316' && mi ne '181925'}">
			<option value="${dietTyList.dietTy}"<c:if test ="${dietTyList.dietTy == diMap.dietTy}">selected</c:if> title="<c:out value="${dietTyList.dietTy}"/>" ><c:out value="${dietTyList.dietTy}"/></option>
			</c:if>
		</c:forEach>
		
	</select>
	</label>
	<button class="seldietTy btn btn_blue common_cursor_pointer" type="button">선택</button>
	</div>
</div>
	
	<input type="hidden" id ="sysId" name ="sysId" value ="<c:out value="${ctx }"/>">
	<c:if test="${mi eq '176316'}">
	<input type="hidden" id ="dietTy" name ="dietTy" value ="석식">
	</c:if>
	<c:if test="${mi eq '181925'}">
	<input type="hidden" id ="dietTy" name ="dietTy" value ="간식">
	</c:if>
		<c:if test="${mi ne '176316' && mi ne '181925'}">
	<input type="hidden" id ="dietTy" name ="dietTy" value ="<c:out value="${diMap.dietTy}"/>">
	</c:if>
	<div id='calendar'></div>
	
	
	<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
	<c:set var="appleInfo" value="${ssId }_SSmberInfo_apple_sch" />
	
	<c:if test="${isAuth}">
	<div class="mgt20" style="text-align: right;">
		<button class="btn btn_green common_float_right dietInsert" type="button">일별등록</button>
		<button class="btn btn_green common_float_right dietWeekInsert" type="button">주별등록</button>
		<button class="btn btn_green common_float_right dietAllInsert" onclick="javascript:inserDietAll();" type="button">일괄등록</button>
		
		<c:if test ="${diMap.dietTy eq '아침식사' || diMap.dietTy eq '점심식사' || diMap.dietTy eq '저녁식사'}">
		<input type="button" id="crawBtn" name="crawBtn" class="btn btn_blue common_cursor_pointer" value="나이스연계" onclick="fn_craw();"/>
		</c:if>
	</div>
	</c:if>
	<p class="common_pt_px_12">
		* 알레르기 정보<br>
		①난류 ②우유 ③메밀 ④땅콩 ⑤대두 ⑥밀 ⑦고등어 ⑧게 ⑨새우 ⑩돼지고기 ⑪복숭아 ⑫토마토 ⑬아황산류 ⑭호두 ⑮닭고기 ⑯쇠고기 ⑰오징어 ⑱조개류(굴,전복,홍합 포함) ⑲잣
	</p>
<script type ="text/javascript">
//식단 구분 박스 변경 시 검색
$('.seldietTy').on('click',function(){
	var sysId = $("#sysId").val();
	var dietTy = $("#srchDietTy option:selected").val();
	$('#at_sysId').val(sysId);
   	$('#at_dietTy').val(dietTy);
   	$('#actionForm').attr('action',"/<c:out value="${ctx}"/>/dv/dietView/selectDietCalendarView.do").submit();
});

function inserDietAll(){
	var date = new Date($("#calendar").fullCalendar("getDate"));
	var month	= date.getMonth() + 1;
	$("#at_month").val(month);
	$('#actionForm').attr('action',"/<c:out value="${ctx }"/>/dv/diet/insertAllDietPage.do?mi=${mi}").submit();
}

// 식단관리 크롤링 기능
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
		url		: "/<c:out value="${ctx }"/>/dv/dietView/newDietCrawling.do", 
// 		url		: "/<c:out value="${ctx }"/>/dv/dietView/dietCrawling.do", 
		type	: 'post',
    	data	: $("#actionForm").serialize(),
    	dataType: "json",
    	success : function(data, status, xhr) {
    		if (data.result == "succ") {
    			alert("성공하였습니다.");
    			var sysId = $("#sysId").val();
    			var dietTy = $("#srchDietTy option:selected").val();
    			$('#at_sysId').val(sysId);
    		   	$('#at_dietTy').val(dietTy);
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
		$("#at_dietSeq").val(seq);
		$("#actionForm").attr('action','/<c:out value="${ctx }"/>/dv/dietView/selectDietDetailView.do').submit();
			}		
	}
</script>

<form name="actionForm" id="actionForm" method="post">
<%-- 	<input type="hidden" name ="mi" value = "<c:out value="${mi }"/>"> --%>
	<input type="hidden" name="dietSeq" id="at_dietSeq" >
	<input type="hidden" name="sysId" id="at_sysId" >
	<input type="hidden" name="dietTy" id="at_dietTy" >
	<input type="hidden" name="year" id="at_year" />
	<input type="hidden" name="month" id="at_month" />
	<input type="hidden" id="monthFirst" name="monthFirst" value="<c:out value="${monthFirst}"/>" >
	<input type="hidden" id="monthEnmt" name="monthEnmt" value="<c:out value="${monthEnmt}"/>" >
	<input type="hidden" id="at_date" name="dietDate" >
	<input type="hidden" id="paraDate"  data-year="<c:out value="${ fn:substring(monthFirst,0,4) }"/>" data-month="<c:out value="${ fn:substring(monthFirst,5,7) }"/>" >
	
</form>

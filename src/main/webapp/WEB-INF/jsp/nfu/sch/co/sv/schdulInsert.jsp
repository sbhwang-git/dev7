<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
        <link rel="stylesheet" href="/css/sch/com/calendar/jquery-ui.css" type="text/css">
        <script src="/js/sch/jquery-ui.min.js"></script>
        <script src="/js/sch/calendar.js"></script>
        <script type="text/javascript">
var schdulInsert = {};
//
schdulInsert.isBorderOn = false;
// document.ready
$(function() {
	$("input.color").each(function(index) {
		var $span0 = $("span.color").eq(index);
		$span0.css("width", "2em");
		$span0.css("display", "inline-block");
		$span0.css("background-color", $(this).val() );
// 		if (schdulInsert.isBorderOn) {
			$span0.css("border", "solid 1px black");
// 		}
	});
	
	
	$("#schdulInsertForm").on("change",".beginDt", function () {
	  	var index = $(this).attr("data");
	   $('#endDt'+index).val($(this).val());
	})
});
//돌아가기 
function schdul_Cancle(){
	if (!confirm("취소하시겠습니까?"))return;
	$("#schdulInsertForm").attr('action','/${ctx}/sv/schdulView/schdulCalendarView.do').submit();
}

//일정 입력
function schdul_Insert(){
	var schdulTitle = $('#schdulTitle').val();
	var itemCnt = $(".schdulTitle").length;	
	$("#schdulCnt").val(itemCnt);
	if (itemCnt >= 1){
		for (var i = 1; i <= itemCnt; i++) {

			var schdulTitle = $("#schdulTitle"+i).val();
			var beginDt = $('#beginDt'+i).val(); 
			var endDt   = $('#endDt'+i).val()
			var bgndeTime = $('#bgndeTime'+i).val()+":"+$('#bgndeMin'+i).val()+":00";
			var enddeTime = $('#enddeTime'+i).val()+":"+$('#enddeMin'+i).val()+":00";
			var dayVal ="";
			var ckDay ="";
			var ckDayCnt=0;
			
			if(schdulTitle == ""){
				alert(i+"번째 일정제목을 입력해주세요");
				$("#schdulTitle"+i).focus();
				 return;
			}
			if ( beginDt > endDt ){
				 alert(i+"번째날짜 선택을 다시해주세요. 시작일이 종료일보다 큽니다.");
				 return;
			}
			if ( bgndeTime > enddeTime ) {
				 alert("시간을 다시 선택해 주세요. 시작시간이 종료시간보다 큽니다.");
				 return;
			}
			$("#day"+i+" ").each(function () {
				dayVal = $(this).val();
				if($(this).is(":checked") == true){
					ckDay += dayVal+",";
					ckDayCnt ++ ;
				}
			});
			if(ckDayCnt == 7){
				$("#sumDay"+i).val("allDay");
			}else if(ckDayCnt == 0){
				 alert(i+"번째 요일을 선택해주세요");
				 return;			
			}else{
				$("#sumDay"+i).val(ckDay);	
			}
		}
	}
	for (var i = 0; i < itemCnt; i++) {
		//문항 name태그의 이름을 다시 설정해줌(테이블 길이만큼 반복하여)
		var schdulTitle = document.getElementsByClassName('schdulTitle')[i].getAttribute('name');
		schdulTitle = document.getElementsByClassName('schdulTitle')[i].name = 'schdulTitle/'+i;
		
		var schdulCn = document.getElementsByClassName('schdulCn')[i].getAttribute('name');
		schdulCn = document.getElementsByClassName('schdulCn')[i].name = 'schdulCn/'+i;
		
		var bgnde = document.getElementsByClassName('beginDt')[i].getAttribute('name');
		bgnde = document.getElementsByClassName('beginDt')[i].name = 'bgnde/'+i;
		
		var endDt = document.getElementsByClassName('endDt')[i].getAttribute('name');
		endDt = document.getElementsByClassName('endDt')[i].name = 'endDt/'+i;
		
		var bgndeTime = document.getElementsByClassName('bgndeTime')[i].getAttribute('name');
		bgndeTime = document.getElementsByClassName('bgndeTime')[i].name = 'bgndeTime/'+i;
		
		var bgndeMin = document.getElementsByClassName('bgndeMin')[i].getAttribute('name');
		bgndeMin = document.getElementsByClassName('bgndeMin')[i].name = 'bgndeMin/'+i;
		
		var enddeTime = document.getElementsByClassName('enddeTime')[i].getAttribute('name');
		enddeTime = document.getElementsByClassName('enddeTime')[i].name = 'enddeTime/'+i;
		
		var enddeMin = document.getElementsByClassName('enddeMin')[i].getAttribute('name');
		enddeMin = document.getElementsByClassName('enddeMin')[i].name = 'enddeMin/'+i;
		
		var col = document.getElementsByClassName('col')[i].getAttribute('name');
		col = document.getElementsByClassName('col')[i].name = 'col/'+i;
		
		var sumDay = document.getElementsByClassName('sumDay')[i].getAttribute('name');
		sumDay = document.getElementsByClassName('sumDay')[i].name = 'sumDay/'+i;
		
	}
	
	var sysId   = $('#sysId').val();
	
	if (!confirm("일정을 등록하시겠습니까?"))return;
	
	//입력
	$.ajax({
		type : "POST",
	datatype : "json",
		data :  $("#schdulInsertForm").serialize(),
		 url : "/${ctx}/sv/schdulView/insertSchdulInfo.do",
	 success : function(result){ 
			    var result = JSON.parse(result);
			    if ( result.resultAt == 'Y' ){
				     alert("등록되었습니다.");
					 $("#schdulInsertForm").attr('action','/${ctx}/sv/schdulView/schdulCalendarView.do').submit();	
			    
			    } else {
				     alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
				}
	   },
	  error : function(result) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	}
});
}

$(document).on('focus', '.addbgnde', function(){
	var addDt = $(this).attr("data-id");
	
	calendar.addCalendar = function(selector) {
		$(selector).datepicker({
		dateFormat : 'yy/mm/dd',
		closeText : '닫기',
		prevText : '이전 달',
		nextText : '다음 달',
		currentText : '오늘',
		yearRange : 'c-100:c+10',
		monthNames : ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
		monthNamesShort : ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
		dayNames : ['일', '월', '화', '수', '목', '금', '토'],
		dayNamesShort : ['일', '월', '화', '수', '목', '금', '토'],
		dayNamesMin : ['일', '월', '화', '수', '목', '금', '토'],
		weekHeader : 'Wk',
		firstDay : 0,
		isRTL : false,
		buttonImageOnly : true, // 이미지표시
		showMonthAfterYear : true,
		showButtonPanel : true,
		changeMonth : true,
		changeYear : true,
		});
	};
	// 문자열 변환, YYYY/MM/DD 포맷
	calendar.toString = function(date) {
		var retStr = "";
		switch (calendar.isValidDate(date)) {
			case true :
				break;
			default :
				return "";
		}
		try {
			var curYear = date.getFullYear();
			retStr += curYear;
			retStr += "/";
			var curMonth = date.getMonth() + 1;
			retStr += curMonth;
			retStr += "/";
			var curDate = date.getDate();
			retStr += curDate;
		} catch (e0) {
			retStr = "";
		}
		return retStr;
	};
	
	calendar.addCalendar("#"+addDt);
	
});

// 돌아가기 
function schdulCancle() {
	if ( !confirm("취소하시겠습니까?"))return;
	$("#schdulInsertForm").attr('action','/${ctx}/sv/schdulView/schdulCalendarView.do').submit();
}

var addSchdulCount = 1 ;
function addSchdul(){
	addSchdulCount++;
		var viewList = "";
		viewList += "<div class='BD_table'><table class='detail_tb symbolTb' id = 'symbolTb"+addSchdulCount+"' data-sn="+addSchdulCount+">";
		viewList += "  <colgroup>";
		viewList += "    <col style='width: 15%'>";
		viewList += "    <col style='width: 85%'>";
		viewList += "  </colgroup>";
		viewList += "<tr><th scope='row'><span class='ess_itm'>*</span>일정제목 </th><td class='font_b'>"
		             +"<input type='text' name='schdulTitle"+addSchdulCount+"' class='schdulTitle' id = 'schdulTitle"+addSchdulCount+"' size='50'/>"
					 +" <a href='javascript:' class='btn_S btn_red delSchdul' data-id='"+addSchdulCount+"'>삭제</a></td> </tr>";
		viewList += "<tr><th scope='row'>일정내용 </th><td class='font_b'>  <input type='text'  class='schdulCn' name='schdulCn"+addSchdulCount+"' id = 'schdulCn"+addSchdulCount+"' size='80'/></td></tr>";                        
		viewList += "<tr><th scope='row'><span class='ess_itm'>*</span>기간</th><td class='font_b'><input name='bgnde"+addSchdulCount+"' data-id='beginDt"+addSchdulCount+"' data='"+addSchdulCount+"' title='시작일' id='beginDt"+addSchdulCount+"' class='addbgnde beginDt' type='text' maxlength='10' value='<c:out value='${scMap.today }'/>' readonly >"
					+"<img alt='' src='/images/sch/btn_calendar.png'>~<input name='endde"+addSchdulCount+"' class='addbgnde endDt' title='종료일' data-id='endDt"+addSchdulCount+"' id='endDt"+addSchdulCount+"' type='text' maxlength='10' value='<c:out value='${scMap.endDt}'/>' readonly>"
					+"<img alt='' src='/images/sch/btn_calendar.png'></td></tr>";
	    viewList += "<tr><th scope='row'><span class='ess_itm'>*</span>요일</th><td class='font_b'>"
					+"<input type='checkbox' id ='day"+addSchdulCount+"' name = 'day"+addSchdulCount+"'  value='월' class='day' checked />월"
                    +"<input type='checkbox' id ='day"+addSchdulCount+"' name = 'day"+addSchdulCount+"'  value='화' class='day' checked/>화"
                    +"<input type='checkbox' id ='day"+addSchdulCount+"' name = 'day"+addSchdulCount+"'   value='수'class='day'  checked/>수"
                    +"<input type='checkbox' id ='day"+addSchdulCount+"' name = 'day"+addSchdulCount+"'   value='목'class='day'  checked/>목"
                    +"<input type='checkbox' id ='day"+addSchdulCount+"' name = 'day"+addSchdulCount+"'  value='금' class='day' checked/>금"
                    +"<input type='checkbox' id ='day"+addSchdulCount+"' name = 'day"+addSchdulCount+"'  value='토' class='day' checked/>토"
                    +"<input type='checkbox' id ='day"+addSchdulCount+"' name = 'day"+addSchdulCount+"'  value='일' class='day' checked/>일"
                    +"<input type='hidden' id='sumDay"+addSchdulCount+"' name = 'sumDay"+addSchdulCount+"' class='sumDay' value='' /></td></tr>"; 
		viewList += "<tr class = 'time'><th scope='row'>시간</th><td class='font_b'><select class='bgndeTime' name='bgndeTime"+addSchdulCount+"' id = 'bgndeTime"+addSchdulCount+"''><c:forEach var='stimeVal' begin='0' end='23' varStatus='status'>"
				    +"<option value='<c:if test='${stimeVal < 10 }'>0</c:if>${stimeVal }' title ='${stimeVal }' ><c:if test='${stimeVal < 10 }'>0</c:if><c:out value='${stimeVal }'/></option>"
			        +"</c:forEach></select>&nbsp;시&nbsp;&nbsp;<select name='bgndeMin"+addSchdulCount+"' class='bgndeMin' id = 'bgndeMin"+addSchdulCount+"'><c:forEach var='stimeVal' begin='0' end='59' varStatus='status'>"
				    +"<option value='<c:if test='${stimeVal < 10 }'>0</c:if>${stimeVal }' title ='${stimeVal }' ><c:if test='${stimeVal < 10 }'>0</c:if><c:out value='${stimeVal }'/></option>"
			        +"</c:forEach></select>&nbsp;분&nbsp;&nbsp;~&nbsp;&nbsp;	&nbsp;&nbsp;<select name='enddeTime"+addSchdulCount+"' class='enddeTime' id = 'enddeTime"+addSchdulCount+"'><c:forEach var='etimeVal' begin='0' end='23' varStatus='status'>"
			        +"<option value='<c:if test='${etimeVal < 10 }'>0</c:if>${etimeVal }' title ='${etimeVal }' ><c:if test='${etimeVal < 10 }'>0</c:if><c:out value='${etimeVal }'/></option>"
					+"</c:forEach></select>&nbsp;시&nbsp;&nbsp;<select name='enddeMin"+addSchdulCount+"' class='enddeMin'  id = 'enddeMin"+addSchdulCount+"'><c:forEach var='etimeVal' begin='0' end='59' varStatus='status'>"
				    +"<option value='<c:if test='${etimeVal < 10 }'>0</c:if>${etimeVal }' title ='${etimeVal }' ><c:if test='${etimeVal < 10 }'>0</c:if><c:out value='${etimeVal }'/></option>"
					+"</c:forEach></select>&nbsp;분</td></tr>";
		viewList +="<tr><th scope='row'>색상선택</th><td class='font_b'>"
        	+"<span class='color' >&nbsp;</span>&nbsp;<input class='color' type='radio' id = 'color"+addSchdulCount+"' name = 'color"+addSchdulCount+"'  value='' checked onClick='javascript:document.schdulInsertForm.color.value=this.value'/>&nbsp;"
        	+"<span class='color' >&nbsp;</span>&nbsp;<input class='color' type='radio' id = 'color"+addSchdulCount+"' name = 'color"+addSchdulCount+"'  value='#99CCFF' onClick='javascript:document.schdulInsertForm.color.value=this.value'/>&nbsp;"
        	+"<span class='color' >&nbsp;</span>&nbsp;<input class='color' type='radio' id = 'color"+addSchdulCount+"' name = 'color"+addSchdulCount+"'  value='#F87878' onClick='javascript:document.schdulInsertForm.color.value=this.value'/>&nbsp;"
        	+"<span class='color' >&nbsp;</span>&nbsp;<input class='color' type='radio' id = 'color"+addSchdulCount+"' name = 'color"+addSchdulCount+"'  value='#8BD38B' onClick='javascript:document.schdulInsertForm.color.value=this.value'/>&nbsp;"
        	+"<span class='color' >&nbsp;</span>&nbsp;<input class='color' type='radio' id = 'color"+addSchdulCount+"' name = 'color"+addSchdulCount+"'  value='#FFCCE5' onClick='javascript:document.schdulInsertForm.color.value=this.value'/>&nbsp;"
        	+"<span class='color' >&nbsp;</span>&nbsp;<input class='color' type='radio' id = 'color"+addSchdulCount+"' name = 'color"+addSchdulCount+"'  value='#BBBBF5' onClick='javascript:document.schdulInsertForm.color.value=this.value'/>&nbsp;"
        	+"<span class='color' >&nbsp;</span>&nbsp;<input class='color' type='radio' id = 'color"+addSchdulCount+"' name = 'color"+addSchdulCount+"'  value='#FFE400' onClick='javascript:document.schdulInsertForm.color.value=this.value'/>"
        	+"<span class='color' >&nbsp;</span>&nbsp;<input class='color' type='radio' id = 'color"+addSchdulCount+"' name = 'color"+addSchdulCount+"'  value='#FFBB00' onClick='javascript:document.schdulInsertForm.color.value=this.value'/></td></tr>"
        	+"<input type='hidden' id ='col"+addSchdulCount+"' class='col' name='col"+addSchdulCount+"' value=''>";
        	
        viewList += "</table></div>"
        
		$(".optionDiv").append(viewList);
        $("input.color").each(function(index) {
    		var $span0 = $("span.color").eq(index);
    		$span0.css("width", "2em");
    		$span0.css("display", "inline-block");
    		$span0.css("background-color", $(this).val() );
    		$span0.css("border", "solid 1px black");
    	});
};
$(document).on('click', '.color', function() {
	var color = $(this).val();
	var colNum = $(this).prop('name');
	colNum = colNum.replace("color","");
	$("#col"+colNum).val(color);
	
});

//일정 삭제
$(document).on('click', '.delSchdul', function() {
	if($('.BD_table').length > 1){
		$(this).closest(".BD_table").remove();
	}else{
		alert("한개이상 일정을 등록해주세요.");
	}
	
});


</script>


                        <!-- 디테일Table -->
                       <form method="post"  name="schdulInsertForm" id = "schdulInsertForm">
						<input type="hidden" id = "sysId" name = "sysId" value = "<c:out value="${scMap.sysId }"/>">
						<input type="hidden" id = "sysNm" name = "sysNm" value = "<c:out value="${scMap.sysNm }"/>">
						<input type = "hidden" name = "bgndeTime" id ="bgndeTime" value ="">
						<input type = "hidden" name = "enddeTime" id ="enddeTime" value ="">
						<input type = "hidden" name = "schdulCnt" id ="schdulCnt" value ="">
						
						
						<div id='schdulAddView'>
				<h4 class="tit1 cut"><strong>일정 등록</strong> <span style="float:right; color:red;font-size:16px;padding-top:8px;">* 필수 입력 항목</span> </h4> 
						
						<div class="BD_table">
						<table class="detail_tb">
                            <colgroup>
                            <col style="width:15%">
                            <col style="width:85%">
                            </colgroup>
                            <tbody>
                                <tr>
                                    <th scope="row"><span class="ess_itm">*</span>일정제목 </th>
                                    <td class="font_b">
								       <input type="text"  class="schdulTitle" name="schdulTitle1" id = "schdulTitle1" size="50"/>
                                    </td>
                                </tr>                        
                                <tr>
                                    <th scope="row">일정내용 </th>
                                    <td class="font_b">
                                     <input type="text"  name="schdulCn1" id = "schdulCn1" class="schdulCn" size="80"/>
                                    </td>
                                </tr>                        
                                <tr>
                                    <th scope="row"><span class="ess_itm">*</span>기간</th>
                                     <td class="font_b">
										<input name="bgnde1" title="시작일" id="beginDt1" class="beginDt addbgnde" data-id="beginDt1" type="text" maxlength="10" data="1" value="<c:out value="${scMap.today }"/>" readonly >
										~
										<input name="endde1" title="종료일" id="endDt1" class="endDt addbgnde" data-id="endDt1"  type="text" maxlength="10" value="<c:out value="${scMap.endDt}"/>" readonly>
										</td>
                                </tr> 
                                  <tr>
                                    <th scope="row"><span class="ess_itm">*</span>요일</th>
                                     <td class="font_b">
										<input type="checkbox" id ="day1" name = "day1"  value="월" class="day" checked />월
	                                	<input type="checkbox" id ="day1" name = "day1"  value="화" class="day" checked/>화
	                                	<input type="checkbox" id ="day1" name = "day1"   value="수"class="day"  checked/>수
	                                	<input type="checkbox" id ="day1" name = "day1"   value="목"class="day"  checked/>목
	                                	<input type="checkbox" id ="day1" name = "day1"  value="금" class="day" checked/>금
	                                	<input type="checkbox" id ="day1" name = "day1"  value="토" class="day" checked/>토
	                                	<input type="checkbox" id ="day1" name = "day1"  value="일" class="day" checked/>일
	                                	<input type="hidden" id="sumDay1" name ="sumDay1" class="sumDay" value="" />
										</td>
                                </tr> 
                                <tr class = "time">
                                <th scope="row">시간</th>
                                 <td class="font_b">
									 	<select name="bgndeTime1" id = "bgndeTime1" class="bgndeTime">
			            				<c:forEach var="stimeVal" begin="0" end="23" varStatus="status">
			            					<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }" title ="${stimeVal }" ><c:if test="${stimeVal < 10 }">0</c:if><c:out value="${stimeVal }"/></option>
			            				</c:forEach>
			            				</select>&nbsp;시&nbsp;&nbsp;
			            				<select name="bgndeMin1" id = "bgndeMin1" class="bgndeMin">
			            				<c:forEach var="stimeVal" begin="0" end="59" varStatus="status">
			            					<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }" title ="${stimeVal }" ><c:if test="${stimeVal < 10 }">0</c:if><c:out value="${stimeVal }"/></option>
			            				</c:forEach>
			            				</select>&nbsp;분&nbsp;&nbsp;~&nbsp;&nbsp;
			            				&nbsp;&nbsp;
			            				<select name="enddeTime1" id = "enddeTime1" class="enddeTime">
			            				<c:forEach var="etimeVal" begin="0" end="23" varStatus="status">
			            					<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }" title ="${etimeVal }" ><c:if test="${etimeVal < 10 }">0</c:if><c:out value="${etimeVal }"/></option>
			            				</c:forEach>
			            				</select>&nbsp;시&nbsp;&nbsp;
			            				<select name="enddeMin1" id = "enddeMin1" class="enddeMin">
			            				<c:forEach var="etimeVal" begin="0" end="59" varStatus="status">
			            					<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }" title ="${etimeVal }" ><c:if test="${etimeVal < 10 }">0</c:if><c:out value="${etimeVal }"/></option>
			            				</c:forEach>
			            				</select>&nbsp;분 
			            			</td>
                                </tr>
                                 <tr>
                                	<th scope="row">색상선택</th>
                                	<td class="font_b">
	                                	<span class="color" >&nbsp;</span>&nbsp;<input class="color" type="radio" id = "color1" name = "color1"  value="" checked onClick="javascript:document.schdulInsertForm.color.value=this.value"/>&nbsp;
	                                	<span class="color" >&nbsp;</span>&nbsp;<input class="color" type="radio" id = "color1" name = "color1"  value="#99CCFF" onClick="javascript:document.schdulInsertForm.color.value=this.value"/>&nbsp;
	                                	<span class="color" >&nbsp;</span>&nbsp;<input class="color" type="radio" id = "color1" name = "color1"  value="#F87878" onClick="javascript:document.schdulInsertForm.color.value=this.value"/>&nbsp;
	                                	<span class="color" >&nbsp;</span>&nbsp;<input class="color" type="radio" id = "color1" name = "color1"  value="#8BD38B" onClick="javascript:document.schdulInsertForm.color.value=this.value"/>&nbsp;
	                                	<span class="color" >&nbsp;</span>&nbsp;<input class="color" type="radio" id = "color1" name = "color1"  value="#FFCCE5" onClick="javascript:document.schdulInsertForm.color.value=this.value"/>&nbsp;
	                                	<span class="color" >&nbsp;</span>&nbsp;<input class="color" type="radio" id = "color1" name = "color1"  value="#BBBBF5" onClick="javascript:document.schdulInsertForm.color.value=this.value"/>&nbsp;
	                                	<span class="color" >&nbsp;</span>&nbsp;<input class="color" type="radio" id = "color1" name = "color1"  value="#FFE400" onClick="javascript:document.schdulInsertForm.color.value=this.value"/>
	                                	<span class="color" >&nbsp;</span>&nbsp;<input class="color" type="radio" id = "color1" name = "color1"  value="#FFBB00" onClick="javascript:document.schdulInsertForm.color.value=this.value"/>
	                                	<input type="hidden" id ="col1" class="col" name="col1" value="">
                                	</td>
                                	
                                </tr>
                                <tr style="display:none;">
	                                <th scope="row">종일여부</th>
	                                <td class="font_b">
	                                <input type="checkbox" id = "allday" name = "allday"  value="" />
	                                </td>
                                </tr>
                            </tbody>
                        </table>
                        </div>
                        <div class="optionDiv">
                        
                        </div>
	  					<div class="ar mgt20">
	  					<a  href="javascript:" class="btn btn_sky" id = "add" onclick="javascipt:addSchdul()">일정추가</a>
	  						<a href="javascript:schdul_Insert();" class="btn btn_blue" title="일정등록하기" >저장</a>
                            <a href="javascript:schdul_Cancle();" class="btn btn_dark" title="돌아가기" >취소</a>
                        </div>
		</div>
	</form>
									 	

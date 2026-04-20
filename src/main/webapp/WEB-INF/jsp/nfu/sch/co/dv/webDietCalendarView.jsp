<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" type="text/css" href="/css/sch/co/webcalendar.css" />

<div class="dv_calendar_view">
	<c:import url="/${ctx}/dv/cldr/webDietCalendar.do" />
</div>


<form id="dietManageForm" name="dietManageForm" method="post">
	
	<input type="hidden" name="mi" id = "mi" value="<c:out value="${mi}"/>">
	<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx}"/>">
	<input type="hidden" id="year" name="year" value="" >
	<input type="hidden" id="month" name="month" value="">
	<input type="hidden" id="dietSeq" name="dietSeq" value="">
	<input type="hidden" id="dietTy" name="dietTy" value="">  
	<input type="hidden" id="date" name="date" value="">
	<input type="hidden" id="monthFirst" name="monthFirst" value="">
	<input type="hidden" id="monthEnmt" name="monthEnmt" value="">
	
	
	
	
	

	

</form>
	<c:if test="${isAuth}">
	<div class="mgt20" style="text-align: right;">
		<button class="btn btn_green common_float_right dietInsert" type="button">식단 입력</button>
		<button class="btn btn_green common_float_right dietAllInsert" onclick="javascript:inserDietAll();" type="button">일괄 등록</button>
		<input type="button" id="crawBtn" name="crawBtn" class="btn btn_blue common_cursor_pointer" value="나이스연계" onclick="fn_craw();"/>
	</div>
	</c:if>
<script>
function inserDietAll(){
	var year = $('.year').val();
	var month = $('.month').val();
	var lastDay = ( new Date( year, month, 0) ).getDate();
	//월초 날짜 설정
	var monthFirst =  year+"/"+month+"/"+"01";
	//월말 날짜 설정
	var monthEnmt =  year+"/"+month+"/"+lastDay;
	$('#date').val(monthFirst);
	$('#monthFirst').val(monthFirst);
	$('#monthEnmt').val(monthEnmt);
	$('#dietManageForm').attr('action',"/<c:out value="${ctx }"/>/dv/cldr/webInsertAllDietPage.do?mi=${mi}").submit();
	
}

function fn_craw() {
	
	if(!confirm("기존데이터는 삭제되며, 나이스연계된 데이터가 신규등록됩니다.")){
		return;
	}
	
	var sysId	= $("#sysId").val();
	var month	= $('.month').val();
	var year	= $('.year').val();
	var dietTy = $("#srchDietTy option:selected").val();
	$('#dietTy').val(dietTy);

	$("#year").val(year);
	$("#month").val(month);

	$.ajax({
		url		: "/<c:out value="${ctx }"/>/dv/dietView/newDietCrawling.do", 
		type	: 'post',
    	data	: $("#dietManageForm").serialize(),
    	dataType: "json",
    	success : function(data, status, xhr) {
    		if (data.result == "succ") {
    			alert("성공하였습니다.");
    		   	$('#dietManageForm').attr('action',"/<c:out value="${ctx}"/>/dv/cldr/webSelectDvCalendarView.do").submit();
			} else if (data.result == "noData") {
				alert("데이터가 없습니다.");
			} else {
				alert("실패하였습니다."+JSON.stringify(data));
			}
    	}
		
	});
}

$(document).on('click','.dietInsert',function(){
	$("#dietManageForm").attr('action','/${ctx}/dv/cldr/webDietInsertPage.do?mi=${mi}').submit();	
});

</script>
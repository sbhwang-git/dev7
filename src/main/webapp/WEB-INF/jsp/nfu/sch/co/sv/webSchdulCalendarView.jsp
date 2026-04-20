<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" type="text/css" href="/css/sch/co/webcalendar.css" />

<div class="sv_calendar_view">
	<c:import url="/${ctx}/sv/cldr/webSchdulCalendar.do" />
</div>


<form id="schdulManageForm" name="schdulManageForm" method="post">
	
	<input type="hidden" name="mi" value="<c:out value="${mi}"/>">
	<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx}"/>">
	<input type="hidden" id="year" name="year" value="" >
	<input type="hidden" id="month" name="month" value="">
	<input type="hidden" id="schdulSeq" name="schdulSeq" value=""> 
	<input type="hidden" id="date" name="date" value="">
	

</form>
<c:if test="${isAuth}">
	<div class="mgt20" style="text-align: right;">
		<button class="btn btn_green common_float_right schdulInsert" type="button">일정 추가</button>
		<input type="button" id="crawBtn" name="crawBtn" class="btn btn_blue common_cursor_pointer" value="나이스연계" onclick="fn_craw();"/>
	</div>
</c:if>
<script>


function fn_craw() {
	
	if(!confirm("기존데이터는 삭제되며, 나이스연계된 데이터가 신규등록됩니다.")){
		return;
	}
	
	var sysId	= $("#sysId").val();
	var month	= $('.month').val();
	var year	= $('.year').val();
	

	$("#year").val(year);
	$("#month").val(month);

	$.ajax({
		url		: "/<c:out value="${ctx }"/>/sv/schdulView/newSchdulCrawling.do", 
		type	: 'post',
    	data	: $("#schdulManageForm").serialize(),
    	dataType: "json",
    	success : function(data, status, xhr) {
    		if (data.result == "succ") {
    			alert("성공하였습니다.");
    		   	$('#schdulManageForm').attr('action',"/<c:out value="${ctx}"/>/sv/cldr/webSelectSvCalendarView.do").submit();
			} else if (data.result == "noData") {
				alert("데이터가 없습니다.");
			} else {
				alert("실패하였습니다."+JSON.stringify(data));
			}
    	}
		
	});
}

$(document).on('click','.schdulInsert',function(){
	$("#schdulManageForm").attr('action','/${ctx}/sv/cldr/webSchdulInsertPage.do?mi=${mi}').submit();	
});

</script>
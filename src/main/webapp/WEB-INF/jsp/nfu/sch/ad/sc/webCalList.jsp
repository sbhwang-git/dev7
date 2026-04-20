<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" type="text/css" href="/css/sch/co/webcalendar.css" />

<div class="sc_calendar_view">
	<c:import url="/${ctx}/sc/cldr/webScCalendar.do" />
</div>


<form id="scManageForm" name="scManageForm" method="post">
	
	<input type="hidden" name="mi" value="<c:out value="${mi}"/>">
	<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx}"/>">
	<input type="hidden" id="year" name="year" value=""; >
	<input type="hidden" id="month" name="month" value="";>
	<input type="hidden" id = "dataId" name = "dataId" value = "<c:out value="${dataId }"/>">
	<input type="hidden" id="date" name="date" value="">
	

</form>
	<c:if test="${writAuthor eq 'Y' }">
	<div class="btn_st ar mgt20">
	<a href="/<c:out value="${ctx}"/>/sc/cldr/insPage.do?dataId=<c:out value="${dataId }"/>&mi=<c:out value="${mi }"/>" title="글쓰기" class="blue" id="btnInt">글쓰기</a>
</div>
</c:if>
<script>
function inserDietAll(){
	
	$('#dietManageForm').attr('action',"/<c:out value="${ctx }"/>/dv/cldr/webInsertAllDietPage.do?mi=${mi}").submit();
	
}


</script>
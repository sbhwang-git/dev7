<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>craw_btn</title>
<script type="text/javascript" src="/js/sch/inc/crawBtn.js"></script>
<script type="text/javascript">
var incCrawBtn = {};
$(document).ready(function() {
	incCrawBtn.viewType = '<c:out value="${param.view_type}"/>';
	incCrawBtn.calendarId = '<c:out value="${param.calendar_id}"/>';
	$("#actionForm div input").prop("disabled", true);
	$("#actionForm #" + incCrawBtn.viewType + "_only input").prop("disabled", false);
});
</script>
</head>
<body>
<c:if test="${isAuth}">
<div class="mgt20" style="text-align: right;">
	<input type="button" id="crawBtn" name="crawBtn" class="btn btn_blue common_cursor_pointer" value="나이스연계" onclick="crawBtn.fn_craw('<c:out value="${param.sysId}"/>', incCrawBtn);"/>
</div>
</c:if>
<form name="actionForm" id="actionForm" method="post">
	<div id="diet_only">
		<input type="hidden" name="dietSeq" id="at_dietSeq" >
		<input type="hidden" name="dietTy" id="at_dietTy" >
	</div>
	<div id="schdul_only">
		<input type="hidden" id="schdulSeq" name="schdulSeq" value="">
	</div>
	<input type="hidden" name="sysId" id="at_sysId" >
	<input type="hidden" name="year" id="at_year" />
	<input type="hidden" name="month" id="at_month" />
	<input type="hidden" id="monthFirst" name="monthFirst" value="<c:out value="${monthFirst}"/>" >
	<input type="hidden" id="monthEnmt" name="monthEnmt" value="<c:out value="${monthEnmt}"/>" >
	<input type="hidden" id="paraDate"  data-year="<c:out value="${ fn:substring(monthFirst,0,4) }"/>" data-month="<c:out value="${ fn:substring(monthFirst,5,7) }"/>" >
</form>
</body>
</html>
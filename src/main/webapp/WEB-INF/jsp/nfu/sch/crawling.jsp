<%@ page language="java" contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="ko">
<head>
<title>크롤링</title>
<script type="text/javascript" src="/js/sch/web/help/jquery.min.1.11.0.js"></script>
<script type="text/javascript">
function fn_schd(sysId, year, month, object) {
	$("#year").val(year);
	$("#month").val(month);
	$("#sysId").val(sysId);

	$.ajax({
		url		: "/" + sysId + "/sv/schdulView/newSchdulCrawling.do", 
		type	: 'post',
    	data	: $("#actionForm").serialize(),
    	dataType: "json",
    	success : function(data, status, xhr) {
    		var span = $(object).closest("td").find("span");
    		
    		if (data.result == "succ") {
    			$(object).closest("td").find("input").remove();
    			span.text("처리완료");
			} else if (data.result == "noData") {
				$(object).closest("td").find("input").remove();
    			span.text("데이터없음");
			} else {
    			span.text("실패 : " + xhr);
			}
    	}
		
	});
}

function fn_diet(sysId, year, month, object) {
	$("#year").val(year);
	$("#month").val(month);
	$("#sysId").val(sysId);
	
	$.ajax({
		url		: "/" + sysId + "/dv/dietView/newDietCrawling.do", 
		type	: 'post',
    	data	: $("#actionForm").serialize(),
    	dataType: "json",
    	success : function(data, status, xhr) {
    		var span = $(object).closest("td").find("span");
    		
    		if (data.result == "succ") {
    			$(object).closest("td").find("input").remove();
    			span.text("처리완료");
			} else if (data.result == "noData") {
				$(object).closest("td").find("input").remove();
    			span.text("데이터없음");
			} else {
    			span.text("실패 : " + xhr);
			}
    	}
		
	});
}

function fn_all() {
	$("#crawling_tbl").find("input").each(function(idx, object) {
		$(object).trigger("click");
	});
}

function fn_row(index) {
	$("#crawling_tbl").find("tbody tr").each(function(idx, object) {
		$(object).find("td:eq(" + (index + 1) + ") input").trigger("click");
	});
}
</script>
</head>
<body>
<c:set var="appleInfo" value="${ssId }_SSmberInfo_apple" />
<c:if test="${empty sessionScope[appleInfo]}">
<p>관리자 권한으로 로그인 해주세요.</p>
</c:if>
<c:if test="${not empty sessionScope[appleInfo]}">
<input type="button" value="전체실행" onclick="fn_all()" />
</c:if>

<table id="crawling_tbl" style="border: 1px solid #666;">
	<colgroup>
		<col width="300px;">
		<col width="200px;">
		<col width="200px;">
		<col width="200px;">
		<col width="200px;">
		<col width="200px;">
		<col width="200px;">
		<col width="200px;">
		<col width="200px;">
		<col width="200px;">
		<col width="200px;">
		<col width="200px;">
	</colgroup>
	
	<thead>
	<tr>
		<th rowspan="2">시스템명</th>
		<th colspan="2">2018년 09월</th>
		<th colspan="2">2018년 10월</th>
		<th colspan="2">2018년 11월</th>
		<th colspan="2">2018년 12월</th>
		<th colspan="2">2019년 01월</th>
	</tr>
	<tr>
		<th><input type="button" value="일정관리" onclick="fn_row(0);" /></th>
		<th><input type="button" value="식단관리" onclick="fn_row(1);" /></th>
		<th><input type="button" value="일정관리" onclick="fn_row(2);" /></th>
		<th><input type="button" value="식단관리" onclick="fn_row(3);" /></th>
		<th><input type="button" value="일정관리" onclick="fn_row(4);" /></th>
		<th><input type="button" value="식단관리" onclick="fn_row(5);" /></th>
		<th><input type="button" value="일정관리" onclick="fn_row(6);" /></th>
		<th><input type="button" value="식단관리" onclick="fn_row(7);" /></th>
		<th><input type="button" value="일정관리" onclick="fn_row(8);" /></th>
		<th><input type="button" value="식단관리" onclick="fn_row(9);" /></th>
	</tr>
	</thead>
	<tbody>
<c:forEach var="item" items="${list}" varStatus="status">
		<tr>
			<td><c:out value="${item.SYS_NM}"/></td>
			<td>
				<input type="button" value="크롤링" onclick="fn_schd('<c:out value="${item.SYS_ID}"/>', '2018', '9', this)" />
				&nbsp;결과 : <span></span>
			</td>
			<td>
				<input type="button" value="크롤링" onclick="fn_diet('<c:out value="${item.SYS_ID}"/>', '2018', '9', this)" />
				&nbsp;결과 : <span></span>
			</td>
			<td>
				<input type="button" value="크롤링" onclick="fn_schd('<c:out value="${item.SYS_ID}"/>', '2018', '10', this)" />
				&nbsp;결과 : <span></span>
			</td>
			<td>
				<input type="button" value="크롤링" onclick="fn_diet(<c:out value="'${item.SYS_ID}"/>', '2018', '10', this)" />
				&nbsp;결과 : <span></span>
			</td>
			<td>
				<input type="button" value="크롤링" onclick="fn_schd('<c:out value="${item.SYS_ID}"/>', '2018', '11', this)" />
				&nbsp;결과 : <span></span>
			</td>
			<td>
				<input type="button" value="크롤링" onclick="fn_diet('<c:out value="${item.SYS_ID}"/>', '2018', '11', this)" />
				&nbsp;결과 : <span></span>
			</td>
			<td>
				<input type="button" value="크롤링" onclick="fn_schd('<c:out value="${item.SYS_ID}"/>', '2018', '12', this)" />
				&nbsp;결과 : <span></span>
			</td>
			<td>
				<input type="button" value="크롤링" onclick="fn_diet('<c:out value="${item.SYS_ID}"/>', '2018', '12', this)" />
				&nbsp;결과 : <span></span>
			</td>
			<td>
				<input type="button" value="크롤링" onclick="fn_schd('<c:out value="${item.SYS_ID}"/>', '2019', '01', this)" />
				&nbsp;결과 : <span></span>
			</td>
			<td>
				<input type="button" value="크롤링" onclick="fn_diet('<c:out value="${item.SYS_ID}"/>', '2019', '01', this)" />
				&nbsp;결과 : <span></span>
			</td>
		</tr>
</c:forEach>
	</tbody>
</table>

<form id="actionForm" method="post">
	<input type="hidden" id="sysId" name="sysId" value="">
	<input type="hidden" id="year" name="year" value="">
	<input type="hidden" id="month" name="month" value="">
</form>
</body>
</html>
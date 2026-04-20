<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<script>
$(document).ready(function(){
	$('#pageTitle').text("시간표");
	$('#subContent h1').text("시간표");
	$('#subContent p strong ').text("학급소개");
});

</script>

<div>

	<div class="schedule tableScroll">
		<table>
			<caption>이달의 우리학교 행사일정</caption>
			<colgroup>
				<col style="width: 16%">
				<col style="width: 12%">
				<col style="width: 12%">
				<col style="width: 12%">
				<col style="width: 12%">
				<col style="width: 12%">
			</colgroup>
			<thead>
				<tr>
					<th scope="col">&nbsp;</th>
					<th scope="col">월</th>
					<th scope="col">화</th>
					<th scope="col">수</th>
					<th scope="col">목</th>
					<th scope="col">금</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="cSchdul" items="${clasSchdulList }">
					<tr>
						<td><b><c:out value='${cSchdul.clasSchdulPd }' /></b>교시</td>
						<td><c:out value='${cSchdul.clasMonSchdul }' /></td>
						<td><c:out value='${cSchdul.clasTuesSchdul }' /></td>
						<td><c:out value='${cSchdul.clasWedSchdul }' /></td>
						<td><c:out value='${cSchdul.clasThurSchdul }' /></td>
						<td><c:out value='${cSchdul.clasFriSchdul }' /></td>
					</tr>
				</c:forEach>
			</tbody>
		</table>
	</div>
</div>

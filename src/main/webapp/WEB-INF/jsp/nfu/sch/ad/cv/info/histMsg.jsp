<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<table class="mgt20">
	<caption>발송내역</caption>
	<colgroup>
	<col style=" width: 10%">
	<col style=" width: *">
	</colgroup>
	<thead>
		<tr>
			<th class="al" colspan="2">발송내역</th>
		</tr>
	</thead>
	<tbody>
		<c:forEach items="${cvplHist}" var="hist" varStatus="status">
		<tr>
			<td class="ac"><c:out value="${status.count}"/></td>
			<td><c:out value="${hist.trnsmisDe}" /><c:if test="${not empty hist.msgKey}"> MK : <c:out value="${hist.msgKey}"/></c:if><br /><c:out value="${hist.sndngCn}" /></td>
		</tr>
		</c:forEach>
	</tbody>
</table>
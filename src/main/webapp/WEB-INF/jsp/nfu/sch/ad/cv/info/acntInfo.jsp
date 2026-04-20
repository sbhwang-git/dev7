<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<table class="mgt20">
	<caption>통합회원 정보</caption>
	<colgroup>
		<col style="width: 20%;">
		<col style="width: 20%;">
		<col style="width: *">
	</colgroup>
	<c:choose>
		<c:when test="${empty acntInfo}">
	<tr>
		<th scope="row">통합회원정보</th>
		<td colspan="2">	
			<span>통합회원정보 없음</span>
		</td>
	</tr>
		</c:when>
		<c:otherwise>
		<c:choose>
			<c:when test="${cvplInfo.cvplSeCode eq '5'}">
	<tr>
		<th scope="row" rowspan="2">통합회원정보</th>
		<th scope="row">기관아이디</th>
		<td><c:out value="${acntInfo.SSO_ID}" /></td>		
	</tr>
	<tr>
		<th scope="row">기관명</th>
		<td><c:out value="${acntInfo.SSO_NAME}" /></td>		
	</tr>
			</c:when>
			<c:otherwise>
	<tr>
		<th scope="row" rowspan="3">통합회원정보</th>
		<th scope="row">아이디</th>
		<td><c:out value="${acntInfo.SSO_ID}" /></td>		
	</tr>
	<tr>
		<th scope="row">성명</th>
		<td><c:out value="${acntInfo.SSO_NAME}" /></td>		
	</tr>
	<tr>
		<th scope="row">생년월일</th>
		<td><c:out value="${acntInfo.SSO_BIRTHDAY}" /></td>		
	</tr>
			</c:otherwise>
		</c:choose>
		</c:otherwise>
	</c:choose>
</table>
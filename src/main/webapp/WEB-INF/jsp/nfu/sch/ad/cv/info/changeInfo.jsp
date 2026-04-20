<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<table class="mgt20">
	<caption>회원정보 변경</caption>
	<colgroup>
		<col style="width: 20%;">
		<col style="width: 20%;">
		<col style="width: *">
	</colgroup>
<c:choose>
	<c:when test="${cvplInfo.cvplSeCode eq '1'}">
	<tr>
		<th scope="row" rowspan="2">회원정보 변경</th>
		<th scope="row">신청일</th>
		<td>
			<span><c:out value="${cvplInfo.regDt}"/></span>
		</td>
	</tr>
	<tr>
	<th scope="row">접수일&nbsp;|&nbsp;완료일</th>
		<td>
			<span><c:out value="${cvplInfo.recde}"/></span>
			<c:if test="${not empty cvplInfo.recde && not empty cvplInfo.trede}">
			&nbsp;/&nbsp;
			</c:if>
			<c:if test="${not empty cvplInfo.trede}">
			<span><c:out value="${cvplInfo.trede}" /></span>&nbsp;
			<span style="color: red; font-weight: bold;">[변경완료]</span>&nbsp;
			<span>(<c:out value="${cvplInfo.opetrId}" />) <%-- | 처리기간 : ${cvplInfo.dayCnt}) --%></span>
			</c:if>
			<c:choose>
				<c:when test="${empty acntInfo}">
			&nbsp;&nbsp;<span style="color: red; font-weight: bold;">※ 일치하는 통합회원 정보가 없어 변경불가</span>
				</c:when>
				
				<c:when test="${fn:replace(acntInfo.SSO_NAME, ' ', '') ne fn:replace(cvplInfo.legacyUserNm, ' ', '') and empty cvplInfo.trede}"> 
			&nbsp;&nbsp;<span style="color: red; font-weight: bold;">※ 신청자 성명과 통합회원 성명이 달라 변경불가</span>
				</c:when>
			</c:choose>
		</td>
	</tr>
	</c:when>
	<c:when test="${cvplInfo.cvplSeCode eq '2'}">
	<tr>
		<th scope="row" rowspan="3">회원정보 변경</th>
		<th scope="row">성명</th>
		<td>
			<input type="text" id="changeUserNm" name="changeUserNm" value="${cvplInfo.changeUserNm}"  />
		</td>
	</tr>
	<tr>
		<th scope="row">신청일</th>
		<td>
			<span><c:out value="${cvplInfo.regDt}"/></span>
		</td>
	</tr>
	<th scope="row">접수일&nbsp;|&nbsp;완료일</th>
		<td>
			<span><c:out value="${cvplInfo.recde}"/></span>
			<c:if test="${not empty cvplInfo.trede}">
			&nbsp;/&nbsp;
			<span><c:out value="${cvplInfo.trede}" /></span>&nbsp;
			<span style="color: red; font-weight: bold;">[변경완료]</span>&nbsp;
			<span>(<c:out value="${cvplInfo.opetrId}" />)<%--  | 처리기간 : ${cvplInfo.dayCnt}) --%></span>
			</c:if>
			<c:choose>
				<c:when test="${empty acntInfo}">
			&nbsp;&nbsp;<span style="color: red; font-weight: bold;">※ 일치하는 통합회원 정보가 없어 변경불가</span>
				</c:when>
				<c:when test="${fn:replace(acntInfo.SSO_NAME, ' ', '') ne fn:replace(cvplInfo.legacyUserNm, ' ', '') and empty cvplInfo.trede}"> 
			&nbsp;&nbsp;<span style="color: red; font-weight: bold;">※ 신청자 성명과 통합회원 성명이 달라 변경불가</span>
				</c:when>
			</c:choose>
		</td>
	</tr>
	</c:when>
	<c:when test="${cvplInfo.cvplSeCode eq '3'}">
	<tr>
		<th scope="row" rowspan="3">회원정보 변경</th>
		<th scope="row">생년월일</th>
		<td>
			<c:if test="${not empty cvplInfo.trede}">
				${cvplInfo.changeBrthdy}&nbsp;&nbsp;(양력 / 주민등록상 생년월일)
			</c:if>
			<c:if test="${empty cvplInfo.trede}">
			<jsp:useBean id="now" class="java.util.Date"/>
			<fmt:formatDate var="year" value="${now}" type="DATE" pattern="yyyy" />
			<select id="birthday0" name="birthday0">
				<option value="">년</option>
				<c:forEach var="idx" begin="1916" end="${year}">
				<option value="<c:if test="${idx < 10 }">0</c:if><c:out value="${idx}" />"><c:if test="${idx < 10 }">0</c:if><c:out value="${idx}" /></option>
				</c:forEach>
			</select>
			&nbsp;년&nbsp;&nbsp;
			<select id="birthday1" name="birthday1">
				<option value="">월</option>
				<c:forEach var="idx" begin="1" end="12">
				<option value="<c:if test="${idx < 10 }">0</c:if><c:out value="${idx}" />"><c:if test="${idx < 10 }">0</c:if><c:out value="${idx}" /></option>
				</c:forEach>
			</select>
			&nbsp;월&nbsp;&nbsp;
			<select id="birthday2" name="birthday2">
				<option value="">일</option>
				<c:forEach var="idx" begin="1" end="31">
				<option value="<c:if test="${idx < 10 }">0</c:if><c:out value="${idx}" />"><c:if test="${idx < 10 }">0</c:if><c:out value="${idx}" /></option>
				</c:forEach>
			</select>
			&nbsp;일&nbsp;&nbsp;(양력 / 주민등록상 생년월일)
			<input type="hidden" id="changeBrthdy" name="changeBrthdy" value="0000-00-00" />
			</c:if>
		</td>
	</tr>
	<tr>
		<th scope="row">신청일</th>
		<td>
			<span><c:out value="${cvplInfo.regDt}"/></span>
		</td>
	</tr>
	<th scope="row">접수일&nbsp;|&nbsp;완료일</th>
		<td>
			<span><c:out value="${cvplInfo.recde}"/></span>
			<c:if test="${not empty cvplInfo.trede}">
			&nbsp;/&nbsp;
			<span><c:out value="${cvplInfo.trede}" /></span>&nbsp;
			<span style="color: red; font-weight: bold;">[변경완료]</span>&nbsp;
			<span>(<c:out value="${cvplInfo.opetrId}" />)<%--  | 처리기간 : ${cvplInfo.dayCnt}) --%></span>
			</c:if>
			<c:choose>
				<c:when test="${empty acntInfo}">
			&nbsp;&nbsp;<span style="color: red; font-weight: bold;">※ 일치하는 통합회원 정보가 없어 변경불가</span>
				</c:when>
				<c:when test="${acntInfo.SSO_NAME ne fn:replace(cvplInfo.legacyUserNm, ' ', '') and empty cvplInfo.trede}"> 
			&nbsp;&nbsp;<span style="color: red; font-weight: bold;">※ 신청자 성명과 통합회원 성명이 달라 변경불가</span>
				</c:when>
			</c:choose>
		</td>
	</tr>
	</c:when>
	<c:when test="${cvplInfo.cvplSeCode eq '4'}">
	<tr>
		<th scope="row" rowspan="3">회원정보 변경</th>
		<th scope="row">본인인증</th>
		<td><textarea rows="2" cols="38" disabled><c:out value="${cvplInfo.selfCrtfcInfo}" /></textarea></td>
	</tr>
	<tr>
		<th scope="row">신청일</th>
		<td>
			<span><c:out value="${cvplInfo.regDt}"/></span>
		</td>
	</tr>
	<th scope="row">접수일&nbsp;|&nbsp;완료일</th>
		<td>
			<span><c:out value="${cvplInfo.recde}"/></span>
			<c:if test="${not empty cvplInfo.trede}">
			&nbsp;/&nbsp;
			<span><c:out value="${cvplInfo.trede}" /></span>&nbsp;
			<span style="color: red; font-weight: bold;">[변경완료]</span>&nbsp;
			<span>(<c:out value="${cvplInfo.opetrId}" />)<%--  | 처리기간 : ${cvplInfo.dayCnt}) --%></span>
			</c:if>
			<c:choose>
				<c:when test="${empty acntInfo}">
			&nbsp;&nbsp;<span style="color: red; font-weight: bold;">※ 일치하는 통합회원 정보가 없어 변경불가</span>
				</c:when>
				<c:when test="${fn:replace(acntInfo.SSO_NAME, ' ', '') ne fn:replace(cvplInfo.legacyUserNm, ' ', '') and empty cvplInfo.trede}"> 
			&nbsp;&nbsp;<span style="color: red; font-weight: bold;">※ 신청자 성명과 통합회원 성명이 달라 변경불가</span>
				</c:when>
			</c:choose>
		</td>
	</tr>
	</c:when>
	<c:when test="${cvplInfo.cvplSeCode eq '5'}">
	<tr>
		<th scope="row" rowspan="2">회원정보 변경</th>
		<th scope="row">신청일</th>
		<td>
			<span><c:out value="${cvplInfo.regDt}"/></span>
		</td>
	</tr>
	<th scope="row">접수일&nbsp;|&nbsp;완료일</th>
		<td>
			<span><c:out value="${cvplInfo.recde}"/></span>
			<c:if test="${not empty cvplInfo.trede}">
			&nbsp;/&nbsp;
			<span><c:out value="${cvplInfo.trede}" /></span>&nbsp;
			<span style="color: red; font-weight: bold;">[변경완료]</span>&nbsp;
			<span>(<c:out value="${cvplInfo.opetrId}" />)<%--  | 처리기간 : ${cvplInfo.dayCnt}) --%></span>
			</c:if>
			<%-- <c:choose>
				<c:when test="${empty acntInfo}">
			&nbsp;&nbsp;<span style="color: red; font-weight: bold;">※ 일치하는 통합회원 정보가 없어 변경불가</span>
				</c:when>
				<c:when test="${acntInfo.SSO_NAME ne fn:replace(cvplInfo.legacyUserNm, ' ', '') and empty cvplInfo.trede}"> 
			&nbsp;&nbsp;<span style="color: red; font-weight: bold;">※ 신청자 성명과 통합회원 성명이 달라 변경불가</span>
				</c:when>
			</c:choose> --%>
		</td>
	</tr>
	</c:when>
</c:choose>
</table>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%
	request.setAttribute("psexamInqireSn",""+request.getParameter("psexamInqireSn"));
%>
<%-- 조회고유번호가 없을 경우 목록으로 리턴 --%>
<c:set var="returnUrl" value="/${ctx}/ad/selectClPsexamInqireList.do"/>
<c:set var="selPsexamInqireSn" value="${psexamMap.psexamInqireSn}"/>
<c:if test="${empty selPsexamInqireSn || selPsexamInqireSn eq ''}">
	<c:set var="selPsexamInqireSn" value="${psexamInqireSn}"/>
</c:if>
<c:if test="${not empty selPsexamInqireSn && selPsexamInqireSn ne ''}">
	<c:set var="returnUrl" value="/${ctx}/ad/selectClPsexamInqireInfo.do?psexamInqireSn=${selPsexamInqireSn}"/>
</c:if>

<div class="table_st">
	<table>
		<colgroup>
				<col style="width: 40%">
				<col style="width: 60%">
			</colgroup>
		<tbody>
			<c:choose>
				<c:when test="${empty psexamMap}" >
				<tr>
					<th scope="row">접수번호</th>
					<td rowspan="3">조회 결과가 없습니다.</td>
				</tr>
				<tr>
					<th scope="row">이름</th>
				</tr>
				<tr>
					<th scope="row">결과</th>
				</tr>
				</c:when>
				<c:otherwise>
					<tr>
						<th scope="row">접수번호</th>
						<td><c:out value="${psexamMap.aditCol1}"/></td>
					</tr>
					<tr>
						<th scope="row">이름</th>
						<td><c:out value="${psexamMap.aditCol2}"/></td>
					</tr>
					<tr>
						<th scope="row">결과</th>
						<td><c:out value="${psexamMap.aditCol3}"/></td>
					</tr>
				</c:otherwise>
			</c:choose>
		</tbody>
	</table>
</div>

<div class="btn_st ar mgt20">
	<span class="btn_st"><a title="목록" href="<c:out value='${returnUrl}'/>">조회화면</a></span>
</div>


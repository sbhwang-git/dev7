<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%
	request.setAttribute("clasInqireSn",""+request.getParameter("clasInqireSn"));
%>
<%-- 조회고유번호가 없을 경우 목록으로 리턴 --%>
<c:set var="returnUrl" value="/${ctx}/ad/selectClClasInqireList.do"/>
<c:set var="selClasInqireSn" value="${clasMap.clasInqireSn}"/>
<c:if test="${empty selClasInqireSn || selClasInqireSn eq ''}">
	<c:set var="selClasInqireSn" value="${clasInqireSn}"/>
</c:if>
<c:if test="${not empty selClasInqireSn && selClasInqireSn ne ''}">
	<c:set var="returnUrl" value="/${ctx}/ad/selectClClasInqireInfo.do?clasInqireSn=${selClasInqireSn}"/>
</c:if>

<div class="table_st">
	<table>
		<colgroup>
			<col style="width: 20%">
			<col style="width: 80%">
		</colgroup>
		<tbody>
			<c:choose>
				<c:when test="${empty clasMap}" >
					<tr>
						<th scope="row">조회조건항목1</th>
						<td rowspan="2">조회 결과가 없습니다.</td>
					</tr>
					<tr>
						<th scope="row">조회 결과1</th>
					</tr>
				</c:when>
				<c:otherwise>
					<tr>
						<th scope="row">조회조건항목1</th>
						<td><c:out value='${clasMap.aditCol1}'/></td>
					</tr>
					<tr>
						<th scope="row">조회 결과1</th>
						<td><c:out value='${clasMap.aditCol3}'/> 학년 <c:out value='${clasMap.aditCol4}'/> <c:if test="${fn:indexOf(clasMap.aditCol4,'반') eq -1 }">반</c:if>
							<c:if test="${not empty clasMap.aditCol5}"><c:out value='${clasMap.aditCol5}'/>번</c:if>
						</td>
					</tr>
				</c:otherwise>
			</c:choose>
			
		</tbody>
	</table>
</div>

<div class="btn_st ar mgt20">
	<span class="btn_st"><a title="목록" href="<c:out value='${returnUrl}'/>">조회화면</a></span>
</div>


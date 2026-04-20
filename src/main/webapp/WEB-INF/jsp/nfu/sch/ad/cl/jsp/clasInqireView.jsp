<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<form id="clasInsertForm" name="clasInsertForm" enctype="multipart/form-data" method="post">
	<input type="hidden" name="selSysId" id="selSysId" value="<c:out value='${selSysId}'/>"/>
	<input type="hidden" name="clasInqireSn" id="clasInqireSn" value="<c:out value='${clasInqireSn}'/>"/>
	<input type="hidden" name="regUpdateAt" id="regUpdateAt" value="N"/>
	<input type="hidden" name="beginTime" id="beginTime" value="" />
	<input type="hidden" name="endTime" id="endTime" value="" />
	<h6 class="tit2 mgt20">반배정 조회</h6>
	<div class="BD_table">
		<table>
			<colgroup>
				<col style="width: 20%">
				<col style="width: 80%">
			</colgroup>
			<tbody>
				<tr>
					<th scope="row"><label for="nttSj">제목</label></th>
					<td><c:out value='${clasMap.nttSj}'/></td>
				</tr>
				<tr>
					<th scope="row"><span class="ess_itm"></span>게시기간</th>
					<td>
						<c:set var="beginTime" value="${fn:replace(clasMap.beginTime, ':', '시')}분"/>
						<c:set var="endTime" value="${fn:replace(clasMap.endTime, ':', '시')}분"/>
		
						<c:out value='${clasMap.bgnde}'/> <c:out value='${beginTime}'/> ~ <c:out value='${clasMap.endde}'/> <c:out value='${endTime}'/>
					</td>
				</tr>
				<tr>
					<th scope="row">사용여부</th>
					<td class="font_b">
					<c:if test="${clasMap.useAt eq 'Y' }"> 사용 </c:if>
					<c:if test="${clasMap.useAt eq 'N' }"> 미사용 </c:if>
					</td>
				</tr>
			</tbody>
		</table>
	</div><br>
	<h6 class="tit2 mgt20">반배정 명단</h6>
	<!-- 온라인학교일 경우 조건 처리 -->
	<c:set var="excSchool" value="${(selSysId eq 'cneonline-h') or (selSysId eq 'school')}"/>
	
	<div class="BD_table">
		<table>
			<colgroup>
				<c:choose>
					<c:when test="${excSchool}">
						<col style="width: 5%">
						<col style="width: 15%">
						<col style="width: 15%">
						<col style="width: 15%">
						<col style="width: 15%">
						<col style="width: 15%">
						<col style="width: auto;">
					</c:when>
					<c:otherwise>
						<col style="width: 5%">
						<col style="width: 20%">
						<col style="width: 20%">
						<col style="width: 20%">
						<col style="width: 20%">
						<col style="width: 20%">
					</c:otherwise>
				</c:choose>
			</colgroup>
			<tbody>
				<tr>
					<th scope="row"></th>
					<th scope="row">이름</th>
					<th scope="row">생년월일</th>
					<th scope="row">학년</th>
					<th scope="row">반</th>
					<th scope="row">번호</th>
					<c:if test="${excSchool}">
						<th scope="row">조회일시</th>
					</c:if>
				</tr>
				<c:forEach items="${clasData}" var="Data" varStatus="var">
				<tr>
					<td class="ac">
						<c:out value="${var.count}"/>
					</td>
					<td class="ac">
						<c:out value="${Data.aditCol1}"/>
					</td>
					<td class="ac">
						<c:out value="${Data.aditCol2}"/>
					</td>
					<td class="ac">
						<c:out value="${Data.aditCol3}"/>
					</td>
					<td class="ac">
						<c:out value="${Data.aditCol4}"/>
					</td>
					<td class="ac">
						<c:out value="${Data.aditCol5}"/>
					</td>
					<c:if test="${excSchool}">
						<td class="ac">
							<c:if test="${not empty Data.conectDt}">
								<fmt:formatDate value="${Data.conectDt}" pattern="yyyy/MM/dd HH:mm"/>
							</c:if>
							<c:if test="${empty Data.conectDt}">-</c:if>
						</td>
					</c:if>
				</tr>
			 </c:forEach>

			</tbody>
		</table>
	</div>
	
</form>
<div class="btn_st ar mgt20">
	<a href="/apple/ad/selectClClasInqireList.do?selSysId=<c:out value='${selSysId}'/>" title="목록" id="btnCancel">목록</a>
</div>

<script>

</script>


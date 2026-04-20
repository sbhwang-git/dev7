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
	<h6 class="tit2 mgt20">합격자발표 조회</h6>
	<div class="BD_table">
		<table>
			<colgroup>
				<col style="width: 20%">
				<col style="width: 80%">
			</colgroup>
			<tbody>
				<tr>
					<th scope="row"><label for="nttSj">제목</label></th>
					<td><c:out value="${psexamMap.nttSj}"/></td>
				</tr>
<th scope="row"><span class="ess_itm"></span>게시기간</th>
				<td>
				<c:set var="beginTime" value="${fn:replace(psexamMap.beginTime, ':', '시')}분"/>
				<c:set var="endTime" value="${fn:replace(psexamMap.endTime, ':', '시')}분"/>

				<c:out value="${psexamMap.bgnde}"/> <c:out value="${beginTime}"/> ~ <c:out value="${psexamMap.endde}"/> <c:out value="${endTime}"/>
				</td>
			</tr>
			<tr>
				<th scope="row">사용여부</th>
				<td class="font_b">
				<c:if test="${psexamMap.useAt eq 'Y' }"> 사용 </c:if>
				<c:if test="${psexamMap.useAt eq 'N' }"> 미사용 </c:if>
				</td>
			</tr>				

			</tbody>
		</table>
	</div><br>
	<h6 class="tit2 mgt20">합격자발표 명단</h6>
	<div class="BD_table">
		<table>
			<colgroup>
			<col style="width: 5%">
				<col style="width: 30%">
				<col style="width: 30%">
				<col style="width: 30%">
			</colgroup>
			<tbody>
				<tr>
				<th scope="row"></th>
					<th scope="row">접수번호</th>
					<th scope="row">이름</th>
					<th scope="row">결과</th>
				</tr>
				<c:forEach items="${psexamData}" var="Data" varStatus="var">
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
			</tr>
			 </c:forEach>

			</tbody>
		</table>
	</div>
	
</form>
<div class="btn_st ar mgt20">
	<a href="/apple/ad/selectClPsexamInqireList.do?selSysId=<c:out value='${selSysId}'/>" title="목록" id="btnCancel">목록</a>
</div>

<script>

</script>


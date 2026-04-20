<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
.select2-container .select2-choice .select2-arrow{right:-5px !important}
</style>

<script>
	//목록
	$(document).on('click','#cancelBtn',function(){
		$("#srchForm").attr("action", '/apple/dt/dta/selectDtaList.do').submit();
	});
	
</script>
<!-- 오른쪽 -->
<h4 class="tit1">자료관리자 조회</h4>

<form name="dtaInsForm" id="dtaInsForm" method="post">
	<input type="hidden" name="sysId" value="<c:out value="${dataInfo.sysId }"/>" /> 
	<input type="hidden" name="dtaSn" value="<c:out value="${dataInfo.dtaSn }"/>" />
	
	<table class="basic_tb">
		<colgroup>
			<col style="width: 20%;">
			<col style="width: 80%;">
		</colgroup>
		<tbody>
			<tr>
				<th scope="col">시스템</th>
				<td scope="col"><c:out value="${retMap.sysNm}" /></td>
			</tr>
			<tr>
				<th scope="col">메뉴</th>
				<td scope="col">
					<c:forEach var="menu" items="${menuList }" varStatus="status">
						<c:set var="upperMenu" value="" />
						<c:if test="${menu.menuLevel > 1 }">
							<c:set var="upperMenu" value="${menu.upperMenuNm } > "/>
						</c:if>
						<c:if test="${menu.menuId eq dataInfo.menuId }"><c:out value="${menu.menuNm }" />&nbsp;[&nbsp;<c:out value="${menu.menuLevel }" />레벨&nbsp;<c:if test="${menu.menuLevel > 1 }">_&nbsp;<c:out value="${dataInfo.menuPath }" />&nbsp;</c:if>]&nbsp;</c:if>
					</c:forEach>
				</td>
			</tr>
			<tr>
				<th scope="col">소속</th>
				<td scope="col"><c:out value="${dataInfo.dtaPsitn }"/></td>
			</tr>
			<tr>
				<th scope="col">담당자명</th>
				<td scope="col"><c:out value="${dataInfo.dtaNm }"/></td>
			</tr>
			<tr>
				<th scope="col">전화번호</th>
				<td scope="col"><c:out value="${dataInfo.dtaTelno }"/></td>
			</tr>
		</tbody>
	</table>
</form>
<div class="ar mgt10">
	<a href="javascript:" class="btn btn_dark" id="cancelBtn" title="목록">목록</a>
</div>

<form id="srchForm" name="srchForm" method="post">
	<input type="hidden" name="sysId" value="<c:out value="${retMap.sysId }"/>" /> 
	<input type="hidden" name="sysNm" value="<c:out value="${retMap.sysNm }"/>" /> 
	<input type="hidden" name="pageIndex" value="<c:out value="${retMap.pageIndex }"/>" /> 		
	<input type="hidden" name="menuId" value="<c:out value="${retMap.menuId }"/>" />
	<input type="hidden" name="srchMenuNm" value="<c:out value="${retMap.srchMenuNm }"/>" />
</form>
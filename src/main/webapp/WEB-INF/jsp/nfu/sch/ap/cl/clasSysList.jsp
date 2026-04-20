<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<style>
.sysList tr th{text-align:center}
.sysList tbody tr td{text-align:center}
</style>
<form method="post" name="sysListForm" id="sysListForm">
<input type="hidden" name="sysId" id="sysId" value="">
<input type="hidden" name="sysNm" id="sysNm" value="">
<input type="hidden" name="srchTy" id="srchTy" value="">
<input type="hidden" name="sysSize" value="<c:out value="${sysMap.sysSize }"/>" />

	<!-- 콘텐츠 -->
	<h4 class="tit1">누리집 목록</h4>
	<div class="top_box">
		<section class="boardTop">
		  <p class="board-total">
		  <span>전체<strong>&nbsp;<c:out value="${sysListPaging.totalCo }"/></strong>건 </span>
		  &nbsp;
		  <span><strong><c:out value="${sysListPaging.currPage}"/>/<c:out value="${sysListPaging.totalPage}"/></strong>페이지</span>
		  &nbsp;
		  <select name="pageIndex" id="srchPaging" class="srchBox" title="페이지 목록 수를 선택해주세요.">
					<option value=10 title="10건"  <c:if test="${sysMap.pageIndex eq '10'}">selected</c:if> >10건</option>
					<option value=20 title="20건"  <c:if test="${sysMap.pageIndex eq '20'}">selected</c:if> >20건</option>
					<option value=30 title="30건"  <c:if test="${sysMap.pageIndex eq '30'}">selected</c:if> >30건</option>
					<option value=40 title="40건"  <c:if test="${sysMap.pageIndex eq '40'}">selected</c:if> >40건</option>
					<option value=50 title="50건"  <c:if test="${sysMap.pageIndex eq '50'}">selected</c:if> >50건</option>
		   </select>
<%-- 		   &nbsp;년도&nbsp; 
		   <select name="srchClasYear" id="srchClasYear" class="srchClasYear" title="운영년도" style="width: 70px;">
				<c:forEach var="yearList" items="${yearList }" varStatus="status">
					<option value="<c:out value="${yearList.year }"/>" title="<c:out value="${yearList.year }"/>"
							<c:if test="${yearList.year eq sysMap.srchClasYear }">selected</c:if>><c:out value="${yearList.year }" /> </option>
					</c:forEach>
				</select> --%>
			&nbsp;
		   <input name="srchSmTxt" id="srchTxt" title="검색어 입력" class="input_150" type="text" value="<c:out value="${sysMap.srchSmTxt}"/>" placeholder="검색어 입력">
		   <button type="button" onclick="javascript:goSearch()" id = "srchBtn" title="검색" class="btnSearch">검색</button>
		</p>
		</section>
	</div>
	<!-- 셀렉트table -->
	<table class="select_tb sysList">
		<colgroup>
			<col style="width: 10%;" >
			<col style="width: 25%;" >
			<col style="width: 15%;" >
			<col style="width: 15%;" >
			<col style="width: 15%;" >
			<col style="width: 15%;" >
			<col style="width: 10%;" >
		</colgroup>
		<thead>
			<tr>
				<th>번호</th>
				<th>누리집</th>
				<th>전체</th>
				<th>학교</th>
				<th>유치원</th>
				<th>특수학급</th>
				<th></th>
			</tr>
		</thead>
		<tbody class="select_tb">
			<c:set var="currIdx" value="${sysListPaging.maxIdx }" />
			<c:forEach var="sysList" items="${sysListPaging.list}" varStatus="status">
				<tr>
					<td><c:out value="${status.count}" /></td>
					<td class="al"><c:if test="${sysList.upperInsttNm ne null }"><c:out value="${sysList.upperInsttNm }"/>_</c:if><c:out value="${sysList.sysNm}" /></td>
					<td><strong><c:out value="${sysList.totalCnt}" /></strong></td>
					<td><strong><c:out value="${sysList.schoolCnt}" /></strong></td>
					<td><c:out value="${sysList.kndrgrCnt}" /></td>
					<td><c:out value="${sysList.specialCnt}" /></td>
					<td>
						<a href="javascript:" onClick="goViewSys('<c:out value="${sysList.sysId}"/>', '<c:out value="${sysList.sysNm}"/>')" class="btn btn_green">조회</a>
					</td>
				</tr>
				<c:set var="currIdx" value="${currIdx-1 }" />
			</c:forEach>
		</tbody>
	</table>
</form>

<!-- 페이징 -->
<c:out value="${sysListPaging.pageTag }" escapeXml="false" />
<!-- //페이징 -->

<!-- //콘텐츠 -->

<script type="text/javascript">

	//검색 (클릭)
	function goSearch() {
		$("#sysListForm").attr("action", "/apple/cl/clas/selectClasSysList.do").submit();
	}
	
	//검색 (엔터)
	$(document).on('keydown', '#srchTxt', function(key) {
		
		if (key.keyCode == 13) {
			$("#sysListForm").attr("action", "/apple/cl/clas/selectClasSysList.do").submit();
		}
		
	});
	
	//조회
	function goViewSys( sysId, sysNm ) {
		$("#sysId").val(sysId);
		$("#sysNm").val(sysNm);
		$("#sysListForm").attr("action", "/apple/cl/clas/selectClasList.do").submit();
	};
</script>

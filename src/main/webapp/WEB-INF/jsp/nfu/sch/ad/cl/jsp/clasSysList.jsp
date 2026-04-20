<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<style>
.sysList tr th{text-align:center}
.sysList tbody tr td{text-align:center}
</style>
<form method="post" name="sysListForm" id="sysListForm">
<input type="hidden" name="selSysId" id="selSysId" value="">
<input type="hidden" name="hiHmpginfoSn" id=hiHmpginfoSn value="<c:out value='${hmpgInfo.hiHmpginfoSn}'/>" />

	<!-- 콘텐츠 -->
	<h4 class="tit1">홈페이지 목록</h4>
	<div class="top_box">
		<section class="boardTop">
		  <p class="board-total">
		  <span>전체<strong>&nbsp;<c:out value="${sysListPaging.totalCo }"/></strong>건 </span>
		    &nbsp;
			<span><strong><c:out value="${sysListPaging.currPage}"/>/<c:out value="${sysListPaging.totalPage}"/></strong>페이지</span>
		  	&nbsp;
		</p>
			<fieldset class="board-srch" style="float: left">
				<div class="sele">
					<div class="search_input">
						<input name="srchTxt" id="srchTxt" title="검색어 입력" class="txt" type="text" value="<c:out value="${sysMap.srchTxt}"/>" placeholder="검색어 입력">
						<button type="button" onclick="javascript:goSearch()" id = "srchBtn" title="검색" class="btnSearch">검색</button>
					</div>
				</div>
			</fieldset>
		</section>
	</div>
	<!-- 셀렉트table -->
	<table class="select_tb sysList">
		<colgroup>
			<col style="width: 10%;"  >
			<col style="width: 60%;"  >
			<col style="width: 30%;"  >
		</colgroup>
		<thead>
			<tr>
				<th>번호</th>
				<th>반배정 명</th>
				<th></th>
			</tr>
		</thead>
		<tbody class="select_tb">
			<c:set var="currIdx" value="${sysListPaging.maxIdx }" />
			<c:forEach var="sysList" items="${sysListPaging.list}" varStatus="status">
				<tr>
					<td><c:out value="${status.count}" /></td>
					<td><c:if test="${sysList.upperInsttNm ne null }"><c:out value="${sysList.upperInsttNm }"/>_</c:if><c:out value="${sysList.sysNm}" /></td>
					<td>
						<a href="javascript:" onClick="goViewSys('<c:out value="${sysList.sysId}"/>')" class="btn btn_green">바로가기</a>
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
		$("#sysListForm").attr("action", "/apple/ad/selectClClasInqireSysList.do").submit();
	}
	
	//검색 (엔터)
	$(document).on('keydown', '#srchBtn', function(key) {
		
		if (key.keyCode == 13) {
			$("#sysListForm").attr("action", "/apple/ad/selectClClasInqireSysList.do").submit();
		}
		
	});

	//상세 보기(selSysId)
	function goViewSys(selSysId) {
		location.href = "/apple/ad/selectClClasInqireList.do?selSysId=" + selSysId ;
	}
</script>

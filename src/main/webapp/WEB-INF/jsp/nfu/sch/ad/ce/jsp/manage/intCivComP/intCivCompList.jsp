<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<h4 class="tit1">홈페이지 목록</h4>
<form id="listForm" name="listForm" method="post" target="_self">
	<input type="hidden" name="sysId" value="">
	<div class="top_box">
		<section class="boardTop">
			<p class="board-total">
				<span>전체<strong><c:out value="${sysListPaging.totalCoComma}"/></strong>건</span>
				<select name="pageList" id="pageList" title="목록 수를 선택해주세요" style="width: 50px;">
					<option value="10" title="10건" <c:if test="${pageList eq '10'}">selected="selected"</c:if>>10건</option>
					<option value="20" title="20건" <c:if test="${pageList eq '20'}">selected="selected"</c:if>>20건</option>
					<option value="30" title="30건" <c:if test="${pageList eq '30'}">selected="selected"</c:if>>30건</option>
					<option value="40" title="40건" <c:if test="${pageList eq '40'}">selected="selected"</c:if>>40건</option>
					<option value="50" title="50건" <c:if test="${pageList eq '50'}">selected="selected"</c:if>>50건</option>
				</select>&nbsp;&nbsp;
				<span><strong><c:out value="${sysListPaging.currPage}"/>/<c:out value="${sysListPaging.totalPage}"/></strong>페이지</span>
			</p>
			<fieldset class="board-srch" style="float:left">
				<div class="sele">
					<div class="search_input">
						<input name="srchSj" id="srchSj" title="홈페이지명 입력" class="txt" value="<c:out value="${srchSj}"/>" placeholder="홈페이지명 입력" type="text">
						<button type="submit" title="검색" class="btnSearch">검색</button>
					</div>
				</div>
			</fieldset>
		</section>
	</div>
	
	<table class="select_tb">
		<colgroup>
			<col style="width: 15%;">
			<col style="width: 55%;">
			<col style="width: 30%;">
			<col>
		</colgroup>
		<thead>
			<tr>
				<th class="ac">번호</th>
				<th class="ac">홈페이지</th>
				<th></th>
			</tr>
		</thead>
		<tbody>
			<c:set var="currIdx" value="${sysListPaging.maxIdx}" />
			<c:forEach items="${sysListPaging.list}" var="sys" varStatus="status">
				<tr class="ac">
					<td scope="col" class="ac"><c:out value="${currIdx}"/></td>
					<td scope="col" class="ac"><c:if test="${sys.upperInsttNm ne null }"><c:out value="${sys.upperInsttNm }"/>_</c:if><c:out value="${sys.sysNm}"/></td>
					<td class="ac">
						<button class="btn btn_green sysInfo" data-id="<c:out value="${sys.sysId}"/>" type="button">바로가기</button>
					</td>
					<c:set var="currIdx" value="${currIdx - 1}" />
				</tr>
			</c:forEach>
		</tbody>
	</table>
</form>

<c:out value="${sysListPaging.pageTag}" escapeXml="false"/>

<script type="text/javascript">
// 바로가기
$(".sysInfo").click(function(){
	$("input[name='sysId']").val($(this).attr("data-id"));
	$("#listForm").attr("action", "/apple/ce/commonsLicenseInfo/selectLicenseSysInfo.do").submit();
});
</script>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<h4 class="tit1">템플릿 목록</h4>
<form id="listForm" name="listForm" method="post" target="_self">
	<input type="hidden" name="tmplatId" id="tmplatId">
	<input type="hidden" name="tmplatNm" id="tmplatNm">
	<div class="top_box">
		<section class="boardTop">
			<p class="board-total">
				<span>전체<strong><c:out value="${RStmplatListMap.totalCoComma}"/></strong>건</span>
				&nbsp;
				<span><strong><c:out value="${RStmplatListMap.currPage}"/>/<c:out value="${RStmplatListMap.totalPage}"/></strong>페이지</span>
				&nbsp;
				<select name="pageList" id="pageList" title="목록 수를 선택해주세요" style="width: 50px;">
					<option value="10" title="10건" <c:if test="${retMap.listCo eq '10'}">selected="selected"</c:if>>10건</option>
					<option value="20" title="20건" <c:if test="${retMap.listCo eq '20'}">selected="selected"</c:if>>20건</option>
					<option value="30" title="30건" <c:if test="${retMap.listCo eq '30'}">selected="selected"</c:if>>30건</option>
					<option value="40" title="40건" <c:if test="${retMap.listCo eq '40'}">selected="selected"</c:if>>40건</option>
					<option value="50" title="50건" <c:if test="${retMap.listCo eq '50'}">selected="selected"</c:if>>50건</option>
				</select>
			</p>
			<fieldset class="board-srch" style="float:left">
				<div class="sele">
					<div class="search_input">
						<input name="srchTmplatKey" title="홈페이지명 입력" class="txt" value="<c:out value="${retMap.srchTmplatKey}"/>" placeholder="템플릿명, 아이디" type="text">
						<button type="submit" title="검색" class="btnSearch">검색</button>
					</div>
				</div>
			</fieldset>
		</section>
		<button class="btn btn_blue insertObj" style="float: right;" type="button">템플릿 추가</button>
	</div>
	
	<table class="select_tb">
		<colgroup>
			<col style="width: 5%;">
			<col style="width: 10%;">
			<col style="width: 15%;">
			<col style="width: 10%;">
			<col style="width: 10%;">
			<col style="width: 10%;">
			<col style="width: 10%;">
			<col style="width: 30%;">
		</colgroup>
		<thead>
			<tr>
				<th class="ac">번호</th>
				<th class="ac">템플릿 아이디</th>
				<th class="ac">템플릿명</th>
				<th class="ac">구분</th>
				<th class="ac">사용여부</th>
				<th class="ac">사용건수</th>
				<th class="ac">템플릿 메뉴</th>
				<th class="ac">관리</th>
			</tr>
		</thead>
		<tbody>
			<c:set var="currIdx" value="${RStmplatListMap.maxIdx}" />
			<c:forEach items="${RStmplatListMap.list}" var="tmplat" varStatus="status">
				<tr class="ac">
					<td scope="col" class="ac"><c:out value="${currIdx}"/></td>
					<td scope="col" class="ac"><c:out value="${tmplat.tmplatId}"/></td>
					<td scope="col" class="ac"><c:out value="${tmplat.tmplatNm}"/></td>
					<td scope="col" class="ac"><c:out value="${tmplat.tmplatTyNm}"/></td>
					<td scope="col" class="ac"><c:out value="${tmplat.tmplatUseAt eq 'Y' ? '사용' : '미사용'}"/></td>
					<td scope="col" class="ac"><c:out value="${tmplat.tmplatUseCo}"/></td>
					<td scope="col" class="ac"><c:out value="${tmplat.tmplatMenuId}"/></td>
					<td class="ac">
						<button class="btn btn_green selectObj" data-id="<c:out value="${tmplat.tmplatId}"/>" type="button">조회</button>
						<button class="btn btn_yellow updateObj" data-id="<c:out value="${tmplat.tmplatId}"/>" type="button">수정</button>
						<button class="btn btn_blue widgMangeObj" data-id="<c:out value="${tmplat.tmplatId}"/>" data-sn="${tmplat.tmplatNm}" type="button">콘텐츠관리</button>
						<button class="btn btn_green previewTmplat" data-id="<c:out value="${tmplat.tmplatId}"/>" type="button">미리보기</button>
					</td>
					<c:set var="currIdx" value="${currIdx - 1}" />
				</tr>
			</c:forEach>
		</tbody>
	</table>
</form>

<c:out value="${RStmplatListMap.pageTag}" escapeXml="false"/>

<script type="text/javascript">
<%-- 조회페이지--%>
$(".selectObj").click(function(){
	$("#tmplatId").val($(this).attr("data-id"));
	$("#listForm").attr("action","/apple/tm/tmplat/selectTmplatPage.do").attr("target","_self").submit();
})
<%-- 등록페이지--%>
$(".insertObj").click(function(){
	$("#listForm").attr("action","/apple/tm/tmplat/insertTmplatPage.do").attr("target","_self").submit();
})
<%-- 수정페이지--%>
$(".updateObj").click(function(){
	$("#tmplatId").val($(this).attr("data-id"));
	$("#listForm").attr("action","/apple/tm/tmplat/updateTmplatPage.do").attr("target","_self").submit();
});
<%-- 콘텐츠관리페이지--%>
$(".widgMangeObj").click(function(){
	$("#tmplatId").val($(this).attr("data-id"));
	$("#tmplatNm").val($(this).attr("data-sn"));
	$("#listForm").attr("action","/apple/tm/tmplat/tmplatWidgManage.do").attr("target","_self").submit();
});
<%-- 템플릿 미리보기 --%>
$(".previewTmplat").click(function(){
	$("#tmplatId").val($(this).attr("data-id"));
	$("#listForm").attr("action","/apple/tm/tmplat/previewTmplat.do").attr("target","_blank").submit();
})

</script>
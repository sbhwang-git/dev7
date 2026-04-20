<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!-- popover 사용 -->
<script src="/js/sch/ap/hc/bootstrap.min.js"></script>
<!-- <link href="/css/sch/common/bootstrap.css" rel="stylesheet"> -->
<!-- popover 사용 -->

<!-- 게시판 리스트 -->
<form id="listForm" name="listForm" method="post" target="_self">
	<input type="hidden" name="sysId" id="sysId" value="<c:out value="${bbsInfo.sysId}"/>"/>
	<input type="hidden" name="bbsId" id="bbsId" value="<c:out value="${bbsInfo.bbsId}"/>"/>
	<input type="hidden" name="subjectId" id="subjectId" value="<c:out value="${bbsInfo.subjectId}"/>">
</form>
<div class="BD_list">
	<table>
		<caption>
			<span>주제별 게시판 리스트</span>
			<p>게시판목록을 번호,주제,작성자, 최근글 등록일로 나타내는 테이블로 제목링크를 통해 상세 내용을 확인 할 수 있습니다.</p>
		</caption>
		<colgroup>
			<col style="width:10%;" class="BD_tm_none">
			<col style="width:40%;">
			<col style="width:15%;" class="widS15">
			<col style="width:15%;" class="widS15">
			
		</colgroup>
		<thead>
			<tr>
				<th scope="col" class="BD_tm_none">번호</th>
				<th scope="col">주제</th>
				<th scope="col widS15">작성자</th>
				<th scope="col widS15">최신글 등록일</th>
			</tr>
		</thead>
		<tbody>
			<c:set var="currIdx" value="${subjectBbsList.maxIdx}" />
			<c:forEach items="${subjectBbsList.list}" var="vo" varStatus="status">
			<c:if test="${status.count == 1}">
				<c:set var="top_bbsId" value="${vo.bbsId}"/>
				<c:set var="top_mi" value="${vo.menuId}"/>
			</c:if>
			<tr>
				<td class="BD_tm_none"><c:out value="${currIdx}"/></td>
				<td><a href="javascript:bbsAccessCheck('<c:out value="${mi }"/>', '<c:out value="${ctx}"/>', '<c:out value="${vo.bbsId}"/>', '<c:out value="${vo.subjectId}"/>', '<c:out value="${vo.nttSn}"/>')" target="_self" title="<c:out value="${vo.subjectSj}"/>">
				<c:out value="${vo.subjectSj}"/>
				<c:if test="${not empty vo.nttCount}">
				<span class="common_font_weight_bold">[<c:out value="${vo.nttCount }"/>건]</span>
				</c:if>
				</a></td>
				<%-- <td><a href="${vo.bbsUrl}&mi=${vo.menuId}&subjectId=${vo.subjectId}" target="_blank" title="${vo.subjectSj}">
				<c:out value="${vo.subjectSj}"/>
				<c:if test="${not empty vo.nttCount}">
				<span class="common_font_weight_bold">[${vo.nttCount }건]</span>
				</c:if>
				</a></td> --%>
				<td><c:out value="${vo.regNm}"/></td>
				<td><fmt:formatDate value="${vo.regDt}" pattern="yyyy-MM-dd"/></td>
				<c:set var="currIdx" value="${currIdx - 1}" />
			</tr>
			
			
			
			</c:forEach>
			
		</tbody>
	</table>
</div>

<c:if test="${manageYn  eq 'Y'}">
<div class="ar mgt20">
	<a href="javascript:" onClick="goViewSys2('<c:out value="${bbsInfo.bbsId}"/>')" class="btn btn_yellow" >세부 주제등록 하러가기</a>
</div>
</c:if>
<c:out value="${subjectBbsList.pageTag}" escapeXml="false"/>

<script>
function goViewSys( bbsId, subjectId ) {
	$("#bbsId").val(bbsId);
	$("#subjectId").val(subjectId);
	$("#listForm").attr("action", "/${ctx}/na/ntt/selectSubjectView.do").submit();

};
function goViewSys2(bbsId) {
	$("#bbsId").val(bbsId);
	$("#listForm").attr("action", "/${ctx}/na/ntt/selectSubjectFinsert.do").submit();

};
</script>
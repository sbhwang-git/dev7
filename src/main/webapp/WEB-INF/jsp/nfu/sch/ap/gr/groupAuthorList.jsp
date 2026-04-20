<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<style>
.srchBtn { position:absolute; right:0; top:0; width:30px; height:28px; font-size:0; background:url('/images/sch/ap/btnSrch.gif') no-repeat;}
.authorList tr th{text-align:center}
.authorList tbody tr td{text-align:center}
</style>

<!-- 오른쪽 -->
<form method="post" name="authorListForm" id = "authorListForm">
<input type="hidden" name="authorCode" id ="authorCode" value=""> 
<input type="hidden" name="sysId" id="sysId" value="<c:out value="${auMap.sysId}"/>" />
<input type="hidden" name="sysNm" id="sysNm" value="<c:out value="${auMap.sysNm}"/>" />
<input type="hidden" name="insttCode" id="insttCode" value="<c:out value="${auMap.insttCode}"/>" />
	
	<!-- 콘텐츠 -->
	<h4 class="tit1">권한 목록</h4>
	<div class="top_box">

		<section class="boardTop">
			<p class="board-total">
				<span>전체<strong><c:out value="${authorListPaging.totalCoComma}"/></strong>건</span> 
				<span class="mgl10"><strong class="pc_blue"><c:out value="${authorListPaging.currPage}"/></strong>/<c:out value="${authorListPaging.totalPage}"/> 페이지</span>
				<input name="srchTxt" id="srchTxt" title="권한명 입력" class="txt" type="text" value="<c:out value="${auMap.srchTxt}"/>" placeholder="권한명 입력"  style=" margin-right: 35px;">
				<button type="button" onclick="javascript:goSearch()" title="검색" class="btn btn_green srchBtn">검색</button>
			</p>
			<fieldset class="board-srch">
				<c:if test="${auMap.author ne null }">
				<%--<a href="javascript:" id="insertBtn" title="권한등록" class="btn btn_blue">권한등록</a>--%>
        			
       			</c:if> 
			</fieldset>
		</section>
	</div>
	
	<!-- 셀렉트table -->
	<table class="select_tb authorList">
		<colgroup>
			<col style="width: 15%;">
			<col style="width: 8%;">
			<col style="width: 20%;">
			<col style="width: 20%;">
			<col style="width: 15%;">
		</colgroup>
		<thead>
			<tr>
				<th>기관명</th>
				<th>권한번호</th>
				<th>권한명</th>
				<th>메뉴경로</th>
				<th>권한활동</th>
			</tr>
		</thead>
		<tbody>
			<c:set var="currIdx" value="${authorListPaging.maxIdx }" />
			<c:forEach var="aList" items="${authorListPaging.list}">
				<tr>
					<td><c:out value="${aList.sysNm}"/></td>
					<td><c:out value="${aList.authorCode}"/></td>
					<td><c:out value="${aList.authorNm}"/>&nbsp;&nbsp;</td>
					<c:choose>
					<c:when test="${fn:indexOf(aList.menuCours,'|') ne -1 }">
					<c:set var="menuCours" value="${fn:split(aList.menuCours,'|')}" />
					<td> 
					<c:forEach var="menu" items="${menuCours}" varStatus="status">
				    <c:out value="${status.count}"/>.&nbsp;<c:out value="${menu}" escapeXml="false"/><br>
				    </c:forEach> 
					</td>

					</c:when>
					<c:otherwise>
					<td><c:out value="${aList.menuCours}"/>&nbsp;&nbsp;</td>
					</c:otherwise>
					</c:choose>
					<td>
						<button type="button" onclick=" javascript:goAuthorGive('<c:out value="${aList.authorCode}"/>') " title="권한부여하기" class="btn_M btn_yellow ">권한부여</button>&nbsp;&nbsp;
						<button type="button" onclick=" javascript:goAuthorDiscard('<c:out value="${aList.authorCode}"/>') " title="권한회수하기" class="btn_M btn_red ">권한회수</button>&nbsp;&nbsp;
						<button type="button" onclick=" javascript:goViewAuthor('<c:out value="${aList.authorCode}"/>') " title="권한회수하기" class="btn_M btn_green ">권한조회</button>&nbsp;&nbsp;
					</td>
				</tr>
				<c:set var="currIdx" value="${currIdx-1 }" />
			</c:forEach>
		</tbody>
	</table>
</form>

<!-- 페이징 -->
<c:out value="${authorListPaging.pageTag }" escapeXml="false" />
<!-- //페이징 -->

<script type="text/javascript">

	$(function(){
		$("#smList").on("click",function(){
			$("#authorListForm").attr("action","/apple/gr/group/selectAuthorSmList.do").submit();	
		});
	})

	//권한등록
	$(document).on(	'click','#insertBtn',function() {
		$("#authorListForm").attr('action','/apple/gr/group/insertAuthorPage.do').submit();
	});

	//권한부여
	function goAuthorGive(authorCode) {
		$("#authorCode").val(authorCode);
		$("#authorListForm").attr('action','/apple/gr/group/insertAuthorMberPage.do').submit();
	}
	
	//권한회수
	function goAuthorDiscard(authorCode) {
		$("#authorCode").val(authorCode);
		$("#authorListForm").attr('action','/apple/gr/group/deleteAuthorMberPage.do').submit();
	}
	
	//권한조회
	function goViewAuthor(authorCode) {
		$("#authorCode").val(authorCode);
		$("#authorListForm").attr('action','/apple/gr/group/selectAuthorInfo.do').submit();
	}
	
	//검색
	function goSearch() {
		$("#authorListForm").attr('action','/apple/gr/group/selectAuthorList.do').submit();
	}
</script>

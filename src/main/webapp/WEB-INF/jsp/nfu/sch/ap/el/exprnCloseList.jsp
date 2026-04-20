<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<style type="text/css">
/* 셀렉트 박스 화살표 여백 때문에 추가 -*/
.searchBtn { position:absolute; right:0; top:0; width:30px; height:28px; font-size:0; background:url('/images/sch/ap/btnSrch.gif') no-repeat;}
</style>

<script type="text/javascript" src="/js/sch/calendar.js"></script>
<script type="text/javascript">
$(function () {
	
	//등록페이지 
	$("#insertExprnClose").click(function () {
		$("#searchForm").attr("action","/apple/el/exprn/insertExprnClosePage.do").submit();
	});
	//검색
	$("#searchBtn").click(function () {
		$("#searchForm").attr("action","/apple/el/exprn/closeExprnList.do").submit();
	});
	
	//체험목록 바로가기
	$("#exprnList").click(function () {
		$("#searchForm").attr("action","/apple/el/exprn/selectExprnList.do").submit();
	})
	
	//수정페이지
	$(".updateClose").click(function () {
		var closeSn = $(this).attr("data-id");
		$("#closeSn").val(closeSn);
		$("#searchForm").attr("action","/apple/el/exprn/updateExprnClosePage.do").submit();
	})
	
	
	//삭제
	$(".deleteClose").click(function () {
		var closeSn = $(this).attr("data-id");
		$("#closeSn").val(closeSn);
		
		if(!confirm("삭제하시겠습니까?")) return;
		$.ajax({
			type : "post",
			url : "/apple/el/exprn/exprnCloseDelete.do",
			data : $("#searchForm").serialize(),
			dataType : "json",
			success : function(data) {
				if (data == 1){
					 alert("삭제되었습니다.");
					 $("#searchForm").attr("action","/apple/el/exprn/closeExprnList.do").submit();
				} else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
				
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}		
		});	
		
	})
	
})
</script>

<h4 class="tit1 mgt30">체험학습 휴관일 목록
</h4>
<br>
	<form id="searchForm" name="searchForm" method="post">
<div class="top_box">
		<input type="hidden" name="sysId" id="sysId" value="${getMap.sysId}" />
		<input type="hidden" name="closeSn" id="closeSn" value="" />
		<section class="boardTop">
			<p class="board-total">
					<span>전체<strong><c:out value="${closeListPaging.totalCoComma}"/></strong>건</span> 
					<span class="mgl10"><strong class="pc_blue"><c:out value="${closeListPaging.currPage}"/></strong>/<c:out value="${closeListPaging.totalPage}"/> 페이지</span>
				
				&nbsp;&nbsp;
				<select name="pageIndex" id="pageIndex" class="" title="페이지 목록 수를 선택해주세요.">
					<option value=10 title="10" <c:if test="${getMap.pageIndex eq '10' }">selected</c:if>>10건</option>
					<option value=20 title="20" <c:if test="${getMap.pageIndex eq '20' }">selected</c:if>>20건</option>
					<option value=30 title="30" <c:if test="${getMap.pageIndex eq '30' }">selected</c:if>>30건</option>
					<option value=40 title="40" <c:if test="${getMap.pageIndex eq '40' }">selected</c:if>>40건</option>
					<option value=50 title="50" <c:if test="${getMap.pageIndex eq '50' }">selected</c:if>>50건</option>
				</select>
				&nbsp;&nbsp;
				
				<input name="srchTxt" id="srchTxt" title="검색단어" class="txt" type="text" value="${getMap.srchTxt}" placeholder="제목 입력" style=" margin-right: 35px;">
				<button type="button" title="검색" class="btn_M btn_green searchBtn" id="searchBtn">검색</button>	
			</p>
				<fieldset class="board-srch">
					<div class="sele">
						<div class="search_input">
							<button class="btn btn_blue" id="insertExprnClose" type="button" title="등록">등록</button>
			         		<button type="button" class="btn btn_green" id="exprnList">체험 목록</button>
						</div>
					</div>
				</fieldset>
		</section>
</div>

<table class="select_tb">
	<colgroup>
		<col style="width: 5%;">
		<col style="width: 10%;">
		<col style="width: 8%;">
		<col style="width: 10%;">
		<col style="width: 15%;">
		<col style="width: 10%;">
		<col style="width: 10%;">
		<col style="width: 6%;">
	</colgroup>
	<tbody>
		<tr>
			<th scope="col" class="ac">번호</th>
			<th scope="col" class="ac">휴관구분</th>
			<th scope="col" class="ac">휴관일명</th>
			<th scope="col" class="ac">휴관기간</th>
			<th scope="col" class="ac"></th>
		</tr>
		<c:set var="currIdx" value="${closeListPaging.maxIdx}" />
		<c:forEach items="${closeListPaging.list}" var="closeList" varStatus="status">
			<tr class="ac">
				<td class="ac" scope="col"><c:out value="${currIdx}"/></td>
				<td>
					<c:if test="${closeList.allAt eq 'Y' }"> 전체휴관</c:if>
					<c:if test="${closeList.allAt eq 'N' }">${closeList.exprnSj }</c:if>
				</td>
				<td>
					${closeList.closeSj }
				</td>
				<td class="ac">
					${closeList.bgnde} ~ ${closeList.endde }
				</td>
				<td class="ac" scope="col">
					<button type="button"  data-id="${closeList.closeSn }"class="btn btn_yellow updateClose">수정</button>
					<button type="button"  data-id="${closeList.closeSn }" class="btn btn_red deleteClose">삭제</button>
				
					
				</td>
				<c:set var="currIdx" value="${currIdx-1}" />
			</tr>		
		</c:forEach>
	</tbody>
</table>
</form>
<c:out value="${closeListPaging.pageTag}" escapeXml="false"/>

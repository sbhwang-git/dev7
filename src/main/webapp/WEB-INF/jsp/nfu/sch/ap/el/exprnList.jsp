<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<style type="text/css">
/* 셀렉트 박스 화살표 여백 때문에 추가 -*/
.searchBtn { position:absolute; right:0; top:0; width:30px; height:28px; font-size:0; background:url('/images/sch/ap/btnSrch.gif') no-repeat;}
</style>

<!-- <script type="text/javascript" src="/js/sch/calendar.js"></script> -->
<script type="text/javascript">
$(function () {
	$("#insertExprn").click(function () {
		$("#searchForm").attr("action","/apple/el/exprn/insertExprnPage.do").submit();
	});
	
	$("#searchBtn").click(function () {
		$("#searchForm").attr("action","/apple/el/exprn/selectExprnList.do").submit();
	});
	
	$(".selectExprn").click(function () {
		var exprnSn = $(this).attr("data-id");
		$("#exprnSn").val(exprnSn);
		$("#searchForm").attr("action","/apple/el/exprn/selectExprnInfo.do").submit();
	});
	
	
	$(".updateExprn").click(function () {
		var exprnSn = $(this).attr("data-id");
		$("#exprnSn").val(exprnSn);
		$("#searchForm").attr("action","/apple/el/exprn/updateExprnPage.do").submit();
	})
	
	$(".closeExprn").click(function () {
		$("#searchForm").attr("action","/apple/el/exprn/closeExprnList.do").submit();
	})
	
	$(".deleteExprn").click(function () {
		var exprnSn = $(this).attr("data-id");
		$("#exprnSn").val(exprnSn);
		
		if(!confirm("삭제하시겠습니까?")) return;
		$.ajax({
			type : "post",
			url : "/apple/el/exprn/exprnDelete.do",
			data : $("#searchForm").serialize(),
			dataType : "json",
			success : function(data) {
				if (data == 1){
					 alert("삭제되었습니다.");
					 $("#searchForm").attr("action","/apple/el/exprn/selectExprnList.do").submit();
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

<h4 class="tit1 mgt30">체험학습 목록
</h4>
<br>
	<form id="searchForm" name="searchForm" method="post">
<div class="top_box">
		<input type="hidden" name="sysId" id="sysId" value="${getMap.sysId}" />
		<input type="hidden" name="exprnSn" id="exprnSn" value="" />
		<section class="boardTop">
			<p class="board-total">
					<span>전체<strong><c:out value="${exprnListPaging.totalCoComma}"/></strong>건</span> 
					<span class="mgl10"><strong class="pc_blue"><c:out value="${exprnListPaging.currPage}"/></strong>/<c:out value="${exprnListPaging.totalPage}"/> 페이지</span>
				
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
<!-- 							<button type="button" class="btn btn_green closeExprn">체험 휴관일 관리</button> -->
							<button class="btn btn_blue" id="insertExprn" type="button" title="등록">등록</button>
							<c:if test="${getMap.author ne null }">
			         			<button type="button" class="btn btn_dark" id="smList">홈페이지 목록</button>
		         			</c:if> 
						</div>
					</div>
				</fieldset>
		</section>
</div>

<table class="select_tb">
	<colgroup>
		<col style="width: 5%;">
		<col style="width: 20%;">
		<col style="width: 10%;">
		<col style="width: 15%;">
		<col style="width: 20%;">
		<col style="width: 10%;">
		<col style="width: 6%;">
	</colgroup>
	<tbody>
		<tr>
			<th scope="col" class="ac">번호</th>
			<th scope="col" class="ac">체험학습명</th>
			<th scope="col" class="ac">신청권한</th>
			<th scope="col" class="ac">운영기간</th>
			<th scope="col" class="ac">신청기간</th>
			<th scope="col" class="ac">운영요일</th>
			<th scope="col" class="ac">사용여부</th>
			<th scope="col" class="ac"></th>
		</tr>
		<c:set var="currIdx" value="${exprnListPaging.maxIdx}" />
		<c:forEach items="${exprnListPaging.list}" var="exprnList" varStatus="status">
			<tr class="ac">
				<td class="ac" scope="col"><c:out value="${currIdx}"/></td>
				<td scope="col">
					<c:out value="${exprnList.exprnSj}"/>
				</td>
				<td class="ac"  scope="col">
					<c:set var="exprnAuthor" value=",${exprnList.exprnAuthor}," />
	                  <c:if test="${fn:indexOf(exprnAuthor,',common=0,') > -1}">전체
	                  </c:if>
	                  <c:if test="${fn:indexOf(exprnAuthor,',common=5,') > -1}">학생
	                  </c:if>
	                  <c:if test="${fn:indexOf(exprnAuthor,',common=6,') > -1}">학부모
	                  </c:if>	                  
	                  <c:if test="${fn:indexOf(exprnAuthor,',common=8,') > -1}">교사
	                  </c:if>	                  	
	                  <c:if test="${fn:indexOf(exprnAuthor,',common=3,') > -1}">직원
	                  </c:if>
	                  <c:if test="${fn:indexOf(exprnAuthor,',common=2,') > -1}">일반
	                  </c:if>
				</td>		
				<td class="ac"  scope="col">
					${exprnList.operBgnde} ~ ${exprnList.operEndde}
				</td>
				<td class="ac"  scope="col">
					${exprnList.reqstBgnde} ${exprnList.reqstBgndeTime } ~ ${exprnList.reqstEndde} ${exprnList.reqstEnddeTime }
				</td>
					<td class="ac"  scope="col">
					<c:if test="${fn:indexOf(exprnList.operDay, 2)> -1 }">월 </c:if>
					<c:if test="${fn:indexOf(exprnList.operDay, 3)> -1 }">화 </c:if>
					<c:if test="${fn:indexOf(exprnList.operDay, 4)> -1 }">수 </c:if>
					<c:if test="${fn:indexOf(exprnList.operDay, 5)> -1 }">목 </c:if>
					<c:if test="${fn:indexOf(exprnList.operDay, 6)> -1 }">금 </c:if>
					<c:if test="${fn:indexOf(exprnList.operDay, 7)> -1 }">토 </c:if>
					<c:if test="${fn:indexOf(exprnList.operDay, 1)> -1 }">일 </c:if>
				</td>
				<td class="ac" scope="col">
					<c:if test="${exprnList.useAt eq 'Y'}">사용</c:if>
					<c:if test="${exprnList.useAt eq 'N'}">미사용</c:if>
				</td>
				<td class="ac" scope="col">
					<button type="button" data-id="${exprnList.exprnSn }" class="btn btn_green selectExprn">조회</button>
					<button type="button"  data-id="${exprnList.exprnSn }"class="btn btn_yellow updateExprn">수정</button>
					<button type="button"  data-id="${exprnList.exprnSn }" class="btn btn_red deleteExprn">삭제</button>
					
				</td>
				<c:set var="currIdx" value="${currIdx-1}" />
			</tr>		
		</c:forEach>
	</tbody>
</table>
</form>
<c:out value="${exprnListPaging.pageTag}" escapeXml="false"/>

<%@ page language="java" contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
	pageContext.setAttribute("sp", " ");
</jsp:scriptlet>
<style>
.srchBtn { position:absolute; right:0; top:0; width:30px; height:28px; font-size:0; background:url('/images/sch/ap/btnSrch.gif') no-repeat;}
</style>
<script type="text/javascript">
	
//등록페이지 이동
function rentFcltsInsPage (){
	$('#actionForm').attr('action','/apple/rf/rentfclts/rentFcltsManageInsPage.do').submit();
}
function goSearch() {
	$('#actionForm').attr('action','/apple/rf/rentfclts/rentFcltsManage.do').submit();
}
$(function () {
	
	$(document).on("click",".fcltsSeq_btn",function(){
	 var fcltsSeq = $(this).attr("data-id");
	 $('#fclts_seq').val(fcltsSeq);
		$('#actionForm').attr('action','/apple/rf/rentfclts/fcltsSchdulListPage.do').submit();
	

	});
	
	$(".rentFcltsListView").click(function () {
		 var fcltsSeq = $(this).attr("data-id");
			$('#fclts_seq').val(fcltsSeq);
			$('#actionForm').attr('action','/apple/rf/rentfclts/rentFcltsListView.do').submit();
	});
			
			
$(".rentFcltsModifyPage").click(function () {
	 var fcltsSeq = $(this).attr("data-id");
		$('#fclts_seq').val(fcltsSeq);
		$('#actionForm').attr('action','/apple/rf/rentfclts/rentFcltsManageModifyPage.do').submit();
});


	$(".rentFcltsdelete").click(function () {
		 var fcltsSeq = $(this).attr("data-id");
			$('#fclts_seq').val(fcltsSeq);
		if(!confirm("시설물을 삭제하시겠습니까?"))return;
		
		$("#actionForm").ajaxSubmit({
		type: "POST",
		datatype:"json",
		url: "/apple/rf/rentfclts/rentFcltsdelete.do",
		success:function(data){ 
			if(data !=0){
				alert("삭제되었습니다.");
			   	$('#actionForm').attr('action',"/apple/rf/rentfclts/rentFcltsManage.do").submit();		
			}else{
				alert("오류가 발생하였습니다.\n관리자에게 문의 바랍니다.");
			}
		}
	});

	});
});
</script>
<br>
<form name="actionForm" id="actionForm" method="post">
<input type="hidden" name="sys_id" id="at_sys_id" value="${Map.sys_id}">
<input type="hidden" name="fclts_seq" id="fclts_seq" value="">
<h4 class="tit1">시설물 목록</h4>
<div class="top_box">
	<section class="boardTop">
		<p class="board-total">
			<span>전체 <strong class="pc_blue"><c:out value="${fcltsListPaging.totalCoComma}"/> </strong>건</span>
			<span class="mgl10"><strong class="pc_blue"><c:out value="${fcltsListPaging.currPage}"/></strong>/<c:out value="${fcltsListPaging.totalPage}"/> 페이지</span>
			&nbsp;&nbsp;
			<select name="pageIndex" id="pageIndex" class="" title="페이지 목록 수를 선택해주세요.">
				<option value=10 title="10" <c:if test="${Map.pageIndex eq '10' }">selected</c:if>>10건</option>
				<option value=20 title="20" <c:if test="${Map.pageIndex eq '20' }">selected</c:if>>20건</option>
				<option value=30 title="30" <c:if test="${Map.pageIndex eq '30' }">selected</c:if>>30건</option>
				<option value=40 title="40" <c:if test="${Map.pageIndex eq '40' }">selected</c:if>>40건</option>
				<option value=50 title="50" <c:if test="${Map.pageIndex eq '50' }">selected</c:if>>50건</option>
			</select>
			&nbsp;&nbsp;
			<input type="text" class="txt" name="srchTxtCntnts" id="srchTxtCntnts" title="시설명 입력" value="<c:out value="${Map.srchTxtCntnts}"/>" placeholder="시설명 입력" style=" margin-right: 30px;">
			<button type="button" onclick="javascript:goSearch()" title="검색" class="btn btn_green srchBtn">검색</button>
		</p>
		<fieldset class="board-srch">
			<div class="sele">
				<div class="search_input">
						<button type="button" onclick="javascript:rentFcltsInsPage();" title="일괄등록" class="btn btn_sky">시설정보 등록</button>
						
				</div>
			</div>
		</fieldset>
	</section>						
</div>
	 
	 
	 
	 
	 <table class="select_tb mgt20">
	<colgroup>
		<col style="width: 5%;">
 		<col style="width: 15%;">
        <col style="width: 10%;">
        <col style="width: 5%;">
        <col style="width: 15%;">
        <col style="width: 15%;">
        <col style="width: 25%;">
    </colgroup>
	<thead>
		<tr>
			<th class="ac">번호</th>
			<th class="ac">시설물</th>
			<th class="ac">운영시간</th>
			<th class="ac">수용인원</th>
			<th class="ac">신청대상</th>
			<th class="ac">운영요일</th>
			<th class="ac"></th>
		</tr>
	</thead>
	<tbody>
		<c:set var="currIdx" value="${fcltsListPaging.maxIdx}" />
		<c:forEach items="${fcltsListPaging.list}" var="fcltsList">
			<tr class="ac">
				<td class="ac"><c:out value="${currIdx}"/></td>
				<td class="ac"><c:out value="${fcltsList.fcltsNm}"/></td>
				<td class="ac">${fcltsList.wkdyBgntm } ~ ${fcltsList.wkdyEndtm } </td>
				<td class="ac">${fcltsList.aceptncNmpr }</td>
				<td class="ac"> <c:set var="reqstAuthor" value=",${fcltsList.reqstAuthor}," />
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">전체
	                  	<c:choose>
	                  		<c:when test="${fn:indexOf(reqstAuthor,',common=1,') > -1}">,</c:when>
	                  		<c:when test="${fn:indexOf(reqstAuthor,',common=3,') > -1}">,</c:when>
	                  		<c:when test="${fn:indexOf(reqstAuthor,',common=8,') > -1}">,</c:when>
	                  		<c:when test="${fn:indexOf(reqstAuthor,',common=5,') > -1}">,</c:when>
	                  		<c:when test="${fn:indexOf(reqstAuthor,',common=6,') > -1}">,</c:when>
	                  		<c:when test="${fn:indexOf(reqstAuthor,',common=2,') > -1}">,</c:when>
	                  	</c:choose>
	                  </c:if>
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=5,') > -1}">학생
	                  	<c:choose>
	                  		<c:when test="${fn:indexOf(reqstAuthor,',common=5,') > -1}">,</c:when>
	                  	</c:choose>
	                  </c:if>
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=6,') > -1}">학부모
	                  	<c:choose>
	                  		<c:when test="${fn:indexOf(reqstAuthor,',common=6,') > -1}">,</c:when>
	                  	</c:choose>
	                  </c:if>	                  
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=8,') > -1}">교사
	                  	<c:choose>
	                  		<c:when test="${fn:indexOf(reqstAuthor,',common=8,') > -1}">,</c:when>
	                  	</c:choose>
	                  </c:if>	                  	
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=3,') > -1}">직원
	                  	<c:choose>
	                  		<c:when test="${fn:indexOf(reqstAuthor,',common=3,') > -1}">,</c:when>
	                  	</c:choose>
	                  </c:if>
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=2,') > -1}">일반
	                  	<c:choose>
	                  		<c:when test="${fn:indexOf(reqstAuthor,',common=2,') > -1}">,</c:when>
	                  	</c:choose>
	                  </c:if>
				</td>
				<td class="ac">${fcltsList.reqstDay }
				</td>
				<td class="ac">
				<a  class="btn_M btn_sky rentFcltsListView" href="#" data-id="<c:out value="${fcltsList.fcltsSeq}"/>">조회</a>
				<a class="btn_M btn_blue fcltsSeq_btn" href="#" data-id="<c:out value="${fcltsList.fcltsSeq}"/>">예약불가 일정관리</a>
				<a  class="btn_M btn_yellow rentFcltsModifyPage" href="#" data-id="<c:out value="${fcltsList.fcltsSeq}"/>">수정</a>
				<a class="btn_M btn_red rentFcltsdelete" href="#" data-id="<c:out value="${fcltsList.fcltsSeq}"/>">삭제</a>
				
				
				</td>
			</tr>
			<c:set var="currIdx" value="${currIdx - 1}" />
		</c:forEach>
	</tbody>
</table>
</form>
		<c:out value="${fcltsListPaging.pageTag }" escapeXml="false"/>

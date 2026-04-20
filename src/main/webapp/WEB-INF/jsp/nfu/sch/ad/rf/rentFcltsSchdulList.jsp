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
	
//시설관리페이지 이동
function fcltsManagePage (){
	$('#actionForm').attr('action','/apple/rf/rentfclts/rentFcltsManage.do').submit();
}
// 일정등록페이지 이동
function fcltsShdulInsertPage (){
	$('#actionForm').attr('action','/apple/rf/rentfclts/fcltsSchdulInsertPage.do').submit();
}
function goSearch() {
	$('#actionForm').attr('action','/apple/rf/rentfclts/fcltsSchdulListPage.do').submit();
}


$(function () {
	
	//일정수정페이지 이동
	$(".schdulFcltsInfo").click(function () {
		var fcltsSchdulSeq = $(this).attr("data-id");
		$('#fclts_schdul_seq').val(fcltsSchdulSeq);
		$('#actionForm').attr('action','/apple/rf/rentfclts/selectFcltsSchdulInfo.do').submit();
	});

	//휴관일정삭제
	$(".schdulFcltsdelete").click(function () {
		 var fcltsSchdulSeq = $(this).attr("data-id");
			$('#fclts_schdul_seq').val(fcltsSchdulSeq);
		if(!confirm("시설일정을 삭제하시겠습니까?"))return;
		
		$("#actionForm").ajaxSubmit({
		type: "POST",
		datatype:"json",
		url: "/apple/rf/rentfclts/deleteFcltsSchedulInfo.do",
		success:function(data){ 
			if(data !=0){
				alert("삭제되었습니다.");
			   	$('#actionForm').attr('action',"/apple/rf/rentfclts/fcltsSchdulListPage.do").submit();		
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
<input type="hidden" name="fclts_seq" id="fclts_seq" value="${fcltsInfo.fcltsSeq }">
<input type="hidden" name="fclts_schdul_seq" id="fclts_schdul_seq" value="">
<h4 class="tit1">${fcltsInfo.fcltsNm} 휴관일정</h4>
<div class="top_box">
	<section class="boardTop">
		<p class="board-total">
			<span>전체 <strong class="pc_blue"><c:out value="${fcltsSchdulListPaging.totalCoComma}"/> </strong>건</span>
			<span class="mgl10"><strong class="pc_blue"><c:out value="${fcltsSchdulListPaging.currPage}"/></strong>/<c:out value="${fcltsSchdulListPaging.totalPage}"/> 페이지</span>
			&nbsp;&nbsp;
			<select name="pageIndex" id="pageIndex" class="" title="페이지 목록 수를 선택해주세요.">
				<option value=10 title="10" <c:if test="${Map.pageIndex eq '10' }">selected</c:if>>10건</option>
				<option value=20 title="20" <c:if test="${Map.pageIndex eq '20' }">selected</c:if>>20건</option>
				<option value=30 title="30" <c:if test="${Map.pageIndex eq '30' }">selected</c:if>>30건</option>
				<option value=40 title="40" <c:if test="${Map.pageIndex eq '40' }">selected</c:if>>40건</option>
				<option value=50 title="50" <c:if test="${Map.pageIndex eq '50' }">selected</c:if>>50건</option>
			</select>
			&nbsp;&nbsp;
			<span>일자</span><%-- <c:out value="${pmMap.bgnde}"/> --%>
			<input name="beginDt" id="beginDt"  title="시작일" type="text" maxlength="10" value="${Map.beginDt}" readonly>
		 	<img alt="" src="/images/sch/btn_calendar.png"> ~
		 	<input name="endDt" id="endDt" title="종료일"  type="text" maxlength="10" value="<c:out value="${Map.endDt}"/>" readonly>
		 	<img alt="" src="/images/sch/btn_calendar.png">&nbsp;&nbsp;
			<input type="text" class="txt" name="srchTxtCntnts" id="srchTxtCntnts" title="일정내용 입력" value="<c:out value="${srchTxtCntnts}"/>" placeholder="일정내용 입력" style=" margin-right: 30px;">
			<button type="button" onclick="javascript:goSearch()" title="검색" class="btn btn_green srchBtn">검색</button>
		</p>
		<fieldset class="board-srch">
			<div class="sele">
				<div class="search_input">
					<button type="button" onclick="javascript:fcltsShdulInsertPage();" title="일괄등록" class="btn btn_blue">일정등록</button>
						<button type="button" onclick="javascript:fcltsManagePage();" title="일괄등록" class="btn btn_dark">돌아가기</button>
						
				</div>
			</div>
		</fieldset>
	</section>						
</div>
	 
	 
	 
	 
	 <table class="select_tb mgt20">
	<colgroup>
		<col style="width: 5%;">
 		<col style="width: 15%;">
        <col style="width: 25%;">
        <col style="width: 10%;">
    </colgroup>
	<thead>
		<tr>
			<th class="ac">번호</th>
			<th class="ac">일정내용</th>
			<th class="ac">일자</th>
			<th class="ac"></th>
		</tr>
	</thead>
	<tbody>
		<c:set var="currIdx" value="${fcltsSchdulListPaging.maxIdx}" />
		<c:forEach items="${fcltsSchdulListPaging.list}" var="schdulList">
			<tr class="ac">
				<td class="ac"><c:out value="${currIdx}"/></td>
				<td class="ac"><c:out value="${schdulList.fcltsSchdulNm}"/></td>
				<td class="ac">${schdulList.bgnde } ~ ${schdulList.endde } </td>
				</td>
				<td class="ac"><a  class="btn_M btn_green schdulFcltsInfo" href="#" data-id="<c:out value="${schdulList.fcltsSchdulSeq}"/>">수정</a>
				<a  class="btn_M btn_red schdulFcltsdelete" href="#" data-id="<c:out value="${schdulList.fcltsSchdulSeq}"/>">삭제</a>
				</td>
			</tr>
			<c:set var="currIdx" value="${currIdx - 1}" />
		</c:forEach>
	</tbody>
</table>
</form>
	<c:out value="${fcltsSchdulListPaging.pageTag }" escapeXml="false"/>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<!-- 오른쪽 -->
<h4 class="tit1">
메세지 전송 이력
</h4>
<form method="post" name="msgHistForm" id="msgHistForm" method="post">
	<!-- 콘텐츠 -->
	<div class="top_box">
		<section class="boardTop">
		  <p class="board-total">
			<span>전체<strong>&nbsp;<c:out value="${msgHistListPaging.totalCo }"/></strong>건 </span>
			<span><strong><c:out value="${msgHistListPaging.currPage}"/>/<c:out value="${msgHistListPaging.totalPage}"/></strong>페이지</span>
		  	<select name="pageIndex" id="srchPaging" class="srchBox" title="페이지 목록 수를 선택해주세요.">
					<option value=10 title="10건"  <c:if test="${getMap.pageIndex eq '10'}">selected</c:if> >10건</option>
					<option value=20 title="20건"  <c:if test="${getMap.pageIndex eq '20'}">selected</c:if> >20건</option>
					<option value=30 title="30건"  <c:if test="${getMap.pageIndex eq '30'}">selected</c:if> >30건</option>
					<option value=40 title="40건"  <c:if test="${getMap.pageIndex eq '40'}">selected</c:if> >40건</option>
					<option value=50 title="50건"  <c:if test="${getMap.pageIndex eq '50'}">selected</c:if> >50건</option>
			</select>
			&nbsp;
			<div  style="float:left">
				&nbsp;
				<span>전송기간</span>
				<input name="srchBgnDt" id="beginDt"  title="시작일" type="text" maxlength="10" value="${getMap.srchBgnDt}" readonly>
				<img alt="" src="/images/sch/btn_calendar.png"> ~
				<input name="srchEndDt" id="endDt" title="종료일"  type="text" maxlength="10" value="<c:out value="${getMap.srchEndDt}"/>" readonly>
				<img alt="" src="/images/sch/btn_calendar.png">
				&nbsp;
			</div>
		</p>
		
		<fieldset class="board-srch" style="float: left">
				<div class="sele">
					<div class="search_input">
						<input name="srchMegKey" id="srchMegKey" title="메세지 키 입력" class="txt" type="text" value="<c:out value="${getMap.srchMegKey }"/>" placeholder="메세지 키 입력">
						<a href="javascript:" id="srchBtn" title="조회" onclick="javascript:goSearch()" class="btnSearch">검색</a>
					</div>
				</div>
		</fieldset>
		
		</section>
		
	</div>
	<table class="select_tb" >
		<colgroup>
			<col style="width: 10%;" >
			<col style="width: 10%;" >
			<col style="width: 10%;" >
			<col style="width: 10%;" >
			<col style="width: 10%;" >
			<col style="width: 10%;" >
			<col style="width: 10%;" >
			<col style="width: 15%;" >
			<col style="width: 15%;" >
		</colgroup>
		<thead>
			<tr>
				<th class="ac">메세지키</th>
				<th class="ac">상태</th>
				<th class="ac">요청시간</th>
				<th class="ac">접수시간</th>
				<th class="ac">상세코드</th>
				<th class="ac">통신사</th>
				<th class="ac">메세지유형</th>
				<th class="ac">발송타입 히스토리</th>
				<th class="ac">상세코드 히스토리</th>
			</tr>
		</thead>
		<tbody>
			<c:set var="currIdx" value="${msgHistListPaging.maxIdx }" />
			<c:forEach var="msgHist" items="${msgHistListPaging.list }" varStatus="status">
				<tr>
					<td class="ac"><c:out value="${msgHist.msgKey}" /></td>
					<td class="ac"><c:out value="${msgHist.msgState}"  escapeXml="false"/></td>
					<td class="ac"><c:out value="${msgHist.resDate}" /></td>
					<td class="ac"><c:out value="${msgHist.sentDate}" /></td>
					<td class="ac"><c:out value="${msgHist.rsltCode}" /></td>
					<td class="ac"><c:out value="${msgHist.rsltNet}" /></td>
					<td class="ac"><c:out value="${msgHist.rsltType}" /></td>
					<td class="ac"><c:out value="${msgHist.historyMsgType}" /></td>
					<td class="ac"><c:out value="${msgHist.historyRsltCode}" /></td>
				</tr>
				<c:set var="currIdx" value="${currIdx-1 }" />
			</c:forEach>
		</tbody>
	</table>
</form>

<!-- 페이징 -->
<c:out value="${msgHistListPaging.pageTag }" escapeXml="false"/>
<!-- //페이징 -->

<script type="text/javascript">

//홈페이지 목록 이동
$(document).on('click','#btnSysList',function(){
	  $("#msgHistForm").attr('action', "/apple/ch/cvplHist/selectCvplMsgHist.do").submit();
});


//검색 ( 엔터 )
$('#srchMegKey').keypress(function(event){
    if ( event.which == 13 ) {
		 goSearch();
         return false;
    }
});

//검색
function goSearch(){
	$("#msgHistForm").attr("action", "/apple/ch/cvplHist/selectCvplMsgHist.do").submit();	
};

</script>

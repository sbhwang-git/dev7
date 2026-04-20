<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="egovframework.nfu.utlsch.CommonUtil"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link href="/css/sch/ad/rf/rentfclts.css" rel="stylesheet">
<link rel="stylesheet" href="/css/sch/com/calendar/jquery-ui.css" type="text/css">
<script src="/js/sch/jquery-ui.min.js"></script>
<script src="/js/sch/calendar.js"></script>
	<!-- 디테일Table -->
	<form method="post"  name="rentFcltsInsertForm" id = "rentFcltsInsertForm">
		<input type="hidden" id = "sys_id" name = "sys_id" value = "<c:out value="${Map.sys_id}"/>">
		<input type="hidden" id = "fclts_seq" name = "fclts_seq" >
		
		<div class='rentFcltsAddView BD_table'>
			<table summary="시설물 사용 신청">
				<colgroup>
					<col style="width:5%">
					<col style="width:15%">
					<col style="width:20%">
					<col style="width:20%">
					<col style="width:10%">
					<col style="width:25%">
					<col style="width:5%">
				</colgroup>
	               <tbody>
	                   <tr>
						<th scope="row">순번</th>
						<th scope="row">시설명</th>
						<th scope="row">운영시간</th>
						<th scope="row">운영요일</th>
						<th scope="row">수용인원</th>
						<th scope="row">신청대상</th>
						<th scope="row"></th>
					</tr> 
					<c:if test="${empty fcltsList }">
					<td class="ac" colspan="7">등록된 시설물이 없습니다.</td>
					</c:if>
					<c:forEach items="${fcltsList }" var="fc" varStatus="var">
					<tr>
						<td class="ac" scope="row"><c:out value="${var.count}"/></td>
						<td class="ac"  scope="row"><c:out value="${fc.fcltsNm}"/></td>
						<td class="ac" scope="row"> <c:out value="${fc.wkdyBgntm}"/> ~ <c:out value="${fc.wkdyEndtm}"/></td>
						<td class="ac" scope="row"><c:out value="${fc.reqstDay}"/></td>
							<td class="ac" scope="row"><c:out value="${fc.aceptncNmpr}"/>명</td>
							<td class="ac"> <c:set var="reqstAuthor" value=",${fc.reqstAuthor}," />
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">전체</c:if>
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=5,') > -1}">학생</c:if>
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=6,') > -1}">학부모</c:if>	                  
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=8,') > -1}">교사</c:if>	                  	
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=3,') > -1}">직원</c:if>
	                  <c:if test="${fn:indexOf(reqstAuthor,',common=2,') > -1}">일반</c:if>
				</td>
						<td class="ac"  scope="row">
						<button class="btn_S btn_sky goInsert"  data-id="<c:out value="${fc.fcltsSeq}"/>">예약하기</button>
						
						</td>
					</tr> 
					</c:forEach>
				</tbody>
			</table>
		</div>
		<br>
		<div class="ar">
		<button class="btn btn_dark schdulCancle"  data-id="<c:out value="${fc.fcltsSeq}"/>">돌아가기</button>
		</div>
		</form>
	<script type="text/javascript">

// 돌아가기 
function schdulCancle(){
	if(!confirm("취소하시겠습니까?"))return;
	$('#at_sys_id').val($('#sys_id').val());
   	$('#at_sch_date').val($('#sch_date').val());
   	$('#actionForm').attr('action',"/<c:out value="${Map.sys_id}"/>/rf/rentfclts/rentFcltsView.do").submit();		
}
$(function () {
	$(".goInsert").click(function () {
		var data = $(this).attr("data-id");
		$("#fclts_seq").val(data);
		$("#rentFcltsInsertForm").attr('action',"/<c:out value="${Map.sys_id}"/>/rf/rentfclts/rentFcltsInsertView.do").submit();	
	});
	
	$(".schdulCancle").click(function () {
		$("#rentFcltsInsertForm").attr('action',"/<c:out value="${Map.sys_id}"/>/rf/rentfclts/rentFcltsView.do").submit();	
	});
});


</script>

<form name="actionForm" id="actionForm" method="post">
	<input type="hidden" name="schdul_seq" id="at_schdul_seq" >
	<input type="hidden" name="sys_id" id="at_sys_id" >
	<input type="hidden" name ="sch_month" id ="at_sch_month">
	<input type="hidden" name ="sch_date" id ="at_sch_date">	
</form>	
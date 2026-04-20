<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link rel="stylesheet" href="/css/sch/com/calendar/jquery-ui.css" type="text/css">
<script src="/js/sch/jquery-ui.min.js"></script>
<script src="/js/sch/calendar.js"></script>
<style>
#dietCal{
width:130px;
;text-align:center;
}
</style>
<script type="text/javascript">
$(document).ready(function(){
	$(".addTy_tr").hide();	
});	
	
$(function () {
		
	$("#dietTy").val($("#srchDietTy option:selected").text());

	$("#srchDietTy").on("change",function(){
		$("#dietTy").val($("#srchDietTy option:selected").text());
	});
});
</script>

<!-- 디테일Table -->
<div id='dietAddView'>
	<form method="post" name="dietWeekInsertForm" id="dietWeekInsertForm" enctype="multipart/form-data">
		<input type="hidden" id="sysId" name="sysId" value="<c:out value="${diMap.sysId}"/>">
		<input type="hidden" id="sysNm" name="sysNm" value="<c:out value="${diMap.sysNm}"/>">
		<input type="hidden" id = "schDt" name="schDt" value="<c:out value="${diMap.schDt}"/>" />
		<input type="hidden" id = "schStDt" name="schStDt" value="<c:out value="${diMap.schStDt}"/>" />
		<input type="hidden" id = "schEdDt" name="schEdDt" value="<c:out value="${diMap.schEdDt}"/>" />
		<input type="hidden" id ="dietTy" name ="dietTy" value ="">
		<input type="hidden" name="dietTySeq" id="dietTySeq" value="">
		<input type="hidden" id="dietAddTy" name="dietAddTy" value=""/>
		
		<div class="today_box ac mgt20">
			<div class="date1">
				<h3 class="tit1" style="background: none">
					<span class="txt_p"><c:out value="${diMap.schStDt}"/> ~ <c:out value="${diMap.schEdDt}"/></span>
					<input type="hidden" class="dtpic1" value="">
				</h3>
			</div>
			<div class="btn_st al">
				<a href="javascript:;" class="bt_calr_today" onclick="fn_insertView('<c:out value="${diMap.beginDt}"/>');">오늘</a>
				<a href="javascript:;" onclick="fn_insertView('<c:out value="${resultWeekMap.prevDt}"/>');" class="bt_calr_pre">이전</a>
				<a href="javascript:;" onclick="fn_insertView('<c:out value="${resultWeekMap.nextDt}"/>');" class="bt_calr_next">다음</a>
			</div>	
		</div>
			
		<div class="box_st1 mgt10">
			<span class="ess_itm">*</span><span class="mgr20">식단구분</span>
			<select name="srchDietTy" id="srchDietTy" class="srchDietTy" title="식단구분">
				<c:if test="${empty diMap.dietTyList}">
					<option value="N">조식</option>
					<option value="N">중식</option>
					<option value="N">석식</option>
				</c:if>
				<c:if test="${!empty diMap.dietTyList}">
					<c:forEach var="dietTyList" items="${diMap.dietTyList}">
						<option value="<c:out value="${dietTyList.dietTySeq}"/>" <c:if test ="${dietTyList.dietTy == diMap.dietTy}">selected</c:if> ><c:out value="${dietTyList.dietTy}" /></option>
					</c:forEach>
				</c:if>
			</select>
		</div>
			
		<div class="food_table mgt30">
			<table class="detail_tb dietTb">
				<caption>식단 등록</caption>
				<colgroup >
					<col style="width:15%;">
					<col style="width:32.5%;">
					<col style="width:32.5%;">
					<col style="width:20%;">
				</colgroup>
				<tbody>
					<tr>
						<th scope="col">날짜</th>
						<th scope="col"><span class="ess_itm">*</span>식단메뉴</th>
						<th scope="col">원산지</th>
						<th scope="col">칼로리</th>
					</tr>
					<c:forEach var="resultWeek" items="${resultWeekList}" varStatus="status">
						<tr>
							<th scope="row">
							<c:choose>
								<c:when test="${status.index eq 0}">일</c:when>
								<c:when test="${status.index eq 1}">월</c:when>
								<c:when test="${status.index eq 2}">화</c:when>
								<c:when test="${status.index eq 3}">수</c:when>
								<c:when test="${status.index eq 4}">목</c:when>
								<c:when test="${status.index eq 5}">금</c:when>
								<c:when test="${status.index eq 6}">토</c:when>
							</c:choose>
							<br>
							<input name="dietDate${status.index}" id="dietDate${status.index}" type="hidden" value="${resultWeek}">${resultWeek}</th>
							<td class="font_b"><textarea name="dietCn${status.index}" id="dietCn${status.index}" cols="32.5%" rows="4" maxlength="500" title="식단메뉴"/></textarea></td>
							<td class="font_b"><textarea name="orgplce${status.index}" id="orgplce${status.index}" cols="32.5%" rows="4" title="원산지"/></textarea></td>
							<td class="font_b"><input type="text" id="dietCal${status.index}" name="dietCal${status.index}" value="" maxlength="60" size="7%" title="칼로리"/> .Kcal</td>
						</tr>
					</c:forEach>
				</tbody>
			</table>
			<p>* 식단메뉴가 공란인 일자는 식단 정보가 등록되지 않습니다.</p>
		</div>
		<div class="ar mgt20">
			<a href="javascript:" onClick="javascript:dietInsert()" class="btn btn_blue" title="일정등록하기">식단등록</a>
			<a href="javascript:" onClick="javascript:dietInCancle()" class="btn btn_dark" title="돌아가기">돌아가기</a>
		</div>
	</form>
</div>


<script type="text/javascript">


	// 돌아가기 
	function dietInCancle() {
		if (!confirm("취소하시겠습니까?")) return;
		$("#dietWeekInsertForm").attr('action', "/<c:out value="${ctx}"/>/dv/dietView/selectDietCalendarView.do").submit();
	}

	//식단 등록
	function dietInsert() {
		var schStDtVal = $("#schStDt").val();
		var schEdDtVal = $("#schEdDt").val();
		if ( !confirm("선택한 주("+schStDtVal+" ~ "+schEdDtVal+")의 기존 식단은 삭제됩니다. \n식단을 등록하시겠습니까?")) return;
		var dietAddTy = $('#dietAddTy').val();

		if ( dietAddTy == "") {
			 $("#dietAddTy").val("N");

			var dietTy = $("#srchDietTy option:selected").text();
			$("#dietTy").val(dietTy);

			var dietTySeq = $("#srchDietTy option:selected").val();
			if ( dietTySeq != "N") {
				 $("#dietTySeq").val(dietTySeq);
			}
			if ( dietTySeq == "N") {
				 $("#dietTySeq").val("N");
			}
		}

		formData = new FormData($("#dietWeekInsertForm")[0]);
		// 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
		$("#dietWeekInsertForm").ajaxSubmit(
		{
			formData : formData,
			url : "/<c:out value="${ctx}"/>/dv/dietView/dietWeekInsert.do",
			dataType : "json",
			async : true,
			success : function(result) {
				if (result.resultAt == 'Y') {
					alert("완료되었습니다.");
					$("#dietWeekInsertForm").attr('action', "/<c:out value="${ctx}"/>/dv/dietView/selectDietCalendarView.do").submit();
				}else if(result.resultAt == 'DPLCT'){
					alert("해당 날짜에 식단정보가 있습니다.");
				}else {
					alert("오류 발생\n 관리자에게 문의해주세요");
				}
			},
			error : function(result) {
				alert("오류 발생\n 관리자에게 문의해주세요");
			}
		});
	}
	
	function fn_insertView(paramSchDt){
		var url = "/<c:out value='${ctx}'/>/dv/dietView/dietWeekInsertPage.do";
		$("#schDt").val(paramSchDt);
		$("#dietWeekInsertForm").attr("action",url).submit();
	}
	
</script>

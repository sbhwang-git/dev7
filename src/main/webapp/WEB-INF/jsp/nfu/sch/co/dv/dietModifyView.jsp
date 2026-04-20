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
	
	$("#srchDietTy").change(function () {
		var seq = $(this).val();
		var dietTySeq = "${dietInfo.dietTySeq}";
		if(seq != dietTySeq ){
			$("#dietTyCk").val("Y");
		}else{
			$("#dietTyCk").val("N");
		}
	});
	
});	
</script>

<!-- 디테일Table -->
<div id='dietAddView'>
	<form method="post" name="dietUpdateForm" id="dietUpdateForm" enctype="multipart/form-data">
		<input type="hidden" id="sysId" name="sysId" value="<c:out value="${diMap.sysId}"/>">
		<input type="hidden" id="sysNm" name="sysNm" value="<c:out value="${diMap.sysNm}"/>">
		<input type="hidden" name="dietTy" id="dietTy" value="<c:out value="${dietInfo.dietTy}"/>">
		<input type="hidden" name="dietSeq" id="dietSeq" value="<c:out value="${dietInfo.dietSeq}"/>">
		<input type="hidden" name="dietTySeq" id="dietTySeq" value="<c:out value="${dietInfo.dietTySeq}"/>">
		<input type="hidden" name="imageId" id="imageId" value="<c:out value="${dietInfo.imageId}"/>">
		<input type="hidden" name="dietTyCk" id="dietTyCk" value="">
		<h4 class="tit1"><strong>식단 조회</strong></h4>
		<div class="BD_table">
		<table class="detail_tb dietTb">
		<caption>식단 조회</caption>
			<colgroup>
				<col style="width: 15%">
				<col style="width: 85%">
			</colgroup>
			<tbody>
				<tr class="dietTy_tr">
					<th scope="row" ><span class="ess_itm">*</span>식단구분</th>
					<td class="font_b">
					<select name="srchDietTy" id="srchDietTy" class="srchDietTy" title="식단구분">
						<c:forEach var="dietTyList" items="${diMap.dietTyList}">
						 <option value="${dietTyList.dietTySeq}" <c:if test ="${dietTyList.dietTy == diMap.dietTy}">selected</c:if> title="<c:out value="${dietTyList.dietTy}"/>">${dietTyList.dietTy}</option>
						</c:forEach>
					</select> &nbsp;&nbsp;<a href="#" class="btn_S btn_blue" id="addTyBtn" style="display:none;">식단구분 추가</a>
					</td>
				</tr>
				<tr class="addTy_tr">
					<th scope="row" ><span class="ess_itm">*</span>식단구분</th>
					<td class="font_b"><input type="text" id="dietAddTy" name="dietAddTy" value="" placeholder="ex) 중식,석식"  title="식단구분"/>&nbsp;&nbsp;
					<a href="#" class="btn_S btn_yellow" id="dietAdTyBtn">저장</a>&nbsp;&nbsp;
					<a href="#" class="btn_S btn_red" id="cancelTyBtn">취소</a>
					</td>
				</tr>
				<tr>
					<th scope="row"><span class="ess_itm">*</span>식단메뉴</th>
					<td class="font_b">
					<textarea style="width:600px;" name="dietCn" id="dietCn" cols="100" rows="8" maxlength="500" title="식단메뉴" ><c:out value="${dietInfo.dietCn}" escapeXml="false" /></textarea>
					</td>
				</tr>
				<tr>
					<th scope="row">원산지</th>
					<td class="font_b">
					<textarea style="width:600px;"  name="orgplce" id="orgplce" cols="100" rows="8"  title="원산지" >${dietInfo.orgplce}</textarea>
					</td>
				</tr>
				<tr>
					<th scope="row">칼로리</th>
					<td class="font_b">
					<input type="text" id="dietCal" name="dietCal" value="<c:out value="${dietInfo.dietCal}"/>" maxlength="60" class="onylNum" title="칼로리"/> .Kcal
					</td>
				</tr>
				<tr>
					<th scope="row">날짜</th>
					<td class="font_b">
					<input name="dietDate" title="날짜" id="beginDt" type="text" value="<c:out value="${dietInfo.dietDate}"/>" readonly>클릭해주세요.
					</td>
				</tr>
				<tr>
					<th scope="row">식단이미지</th>
					<td>
					<c:import url="/common/coFileUpload.do">
						<c:param name="fileSavePath" value="${diMap.sysId}" />
						<c:param name="fileGrpKey" value="${fileGrpKey}" />
						<c:param name="fileAllowExt" value="image" />
					</c:import>
					</td>
				</tr>
			</tbody>
		</table>
		</div>
	</form>
	<div class="ar mgt20">
		<a href="javascript:" onClick="javascript:dietUpdate()" class="btn btn_yellow" title="수정">수정</a> 
		<a href="javascript:" onClick="javascript:dietDelete()" class="btn btn_red" title="삭제">삭제</a>
		<a href="javascript:" onClick="javascript:dietInCancle()" class="btn btn_dark" title="취소">취소</a>
	</div>
</div>

<script type="text/javascript">
	//식단구분추가하기
	$(document).on("click", "#addTyBtn", function() {
		$(".addTy_tr").show();
		$("#dietAddTy").val("");
		$(".dietTy_tr").hide();
	});

	//식단구분추가 저장 하기
	$(document).on("click", "#dietAdTyBtn", function() {
		if ($("#dietAddTy").val() == "") {
			alert("추가할 식단 구분을 입력해주세요");
			return;
		}
		var newTy = $("#dietAddTy").val();
		$("#dietTy").val(newTy);
		$("#dietAddTy").attr("readonly", true);
		alert("저장되었습니다.");
	});

	//식단구분추가 취소
	$(document).on("click", "#cancelTyBtn", function() {
		if (!confirm("취소하시겠습니까?"))
			return;
		$(".addTy_tr").hide();
		$(".dietTy_tr").show();
		$("#dietAddTy").val("");
		$("#dietAddTy").attr("readonly", false);
	});

	// 돌아가기 
	function dietInCancle() {
		if (!confirm("취소하시겠습니까?"))
			return; 
		$("#dietUpdateForm").attr('action', "/<c:out value="${ctx}"/>/dv/dietView/selectDietCalendarView.do").submit();
	}

	//식단 수정
	function dietUpdate() {

		var dietAddTy = $('#dietAddTy').val();
		if (dietAddTy == "") {
			$("#dietAddTy").val("N");
			var dietTy = $("#srchDietTy option:selected").text();
			$("#dietTy").val(dietTy);
			var dietTySeq = $("#srchDietTy option:selected").val();
			$("#dietTySeq").val(dietTySeq);
		}

		if ($('#dietAddTy').val() != "N"
				&& $("#dietAddTy").prop("readonly") == false) {
			alert("식단구분추가 시 저장 버튼을 눌러주세요.");
			return;
		}

		var dietCn = $('#dietCn').val();
		if (dietCn == "") {
			alert("식단 메뉴를 입력해주세요");
			return;
		}
		var dietDate = $('#beginDt').val();
		if (dietDate == "") {
			alert("날짜를 선택해주세요");
			return;
		}
		
		if (!confirm("식단을 수정하시겠습니까?"))
			return;
		
		if (fn_html5Support()) {
			// 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
			$("#dietUpdateForm").ajaxSubmit(
					{
						data : $("#dietUpdateForm").serialize(),
						url : "/<c:out value="${ctx}"/>/dv/dietView/updateDietInfo.do",
						dataType : "json",
						async : true,
						success : function(result) {
							if (result.resultAt == 'Y') {
								alert("완료되었습니다.");
								$("#dietUpdateForm").attr('action',"/<c:out value="${ctx}"/>/dv/dietView/selectDietCalendarView.do").submit();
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
		} else {
			
			$("#dietUpdateForm").ajaxForm(
					{
						url : "/<c:out value="${ctx}"/>/dv/dietView/updateDietInfo.do",
						dataType : "json",
						success : function(result) {
							if (result.resultAt == 'Y') {
								alert("완료되었습니다.");
								$("#dietUpdateForm").attr('action',"/<c:out value="${ctx}"/>/dv/dietView/selectDietCalendarView.do").submit();
							}else if(result.resultAt == 'DPLCT'){
								alert("해당 날짜에 식단정보가 있습니다.");
							}else {
								alert("오류 발생\n 관리자에게 문의해주세요");
							}
						},
						error : function(result) {
							alert("오류 발생\n 관리자에게 문의해주세요");
						}
					}).submit();
		}
	}

	//식단삭제
	function dietDelete() {
		
		if (!confirm("해당 식단을 삭제하시겠습니까?"))return;

		$.ajax({
			type : "POST",
			datatype : "json",
			data : {
				dietSeq : $('#dietSeq').val(),
				sysId : $('#sysId').val()
			},
			url : "/<c:out value="${ctx}"/>/dv/dietView/deleteDietInfo.do",
			success : function(result) {
				var result = JSON.parse(result);
				if (result.resultAt == 'Y') {
					alert("완료되었습니다.");
					$("#dietUpdateForm").attr('action', "/<c:out value="${ctx}"/>/dv/dietView/selectDietCalendarView.do").submit();
					
				} else {
					alert("오류 발생\n 관리자에게 문의해주세요");
				}
			},
			error : function(result) {
				alert("오류 발생\n 관리자에게 문의해주세요");
			}
		});
	}
</script>

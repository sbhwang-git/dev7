<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <script src="/js/sch/jquery-ui.min.js"></script>
<style>
.select_tb {
	margin-top: 50px;
	margin: auto;
	text-align: center;
}
.select_tb tr th {
	text-align: center;
}
.dietTy_tbody tr td {
	text-align: center;
}
#ordr_btn {
	float: left;
}
.dietTy {
	width: 85%;
	text-align: center;
}
.insertDietTy {
	width: 85%;
	text-align: center;
	margin-left: 15px;
}
</style>
<script type="text/javascript">
	$(document).ready(function() {
		$("#dietTy_tbody").sortable();
	});
</script>
<!-- 오른쪽 -->

<h4 class="tit1"><strong>식단구분설정</strong></h4>
<form method="post" name="dietTyUpdateForm" id="dietTyUpdateForm">
	<div id="job_list">
		<input type="hidden" name="dietTySeq" id="dietTySeq" value="">
		<input type="hidden" name="sysId" id="sysId" value="<c:out value="${diMap.sysId}"/>">
		<input type="hidden" name="seq_arr" id="seq_arr" value=""> 
		<input type="hidden" id="dietOrdr" name="dietOrdr" value="">
		
		<div class="top_box">
		<section class="boardTop">
		  <p class="ar">
		    <a href="javascript:" id="update_dietOrdrbtn" class="btn btn_yellow update_dietOrdrbtn">순서저장</a>&nbsp;
			<a href="javascript:" id="insertDietTybtn" class="btn btn_sky insertDietTybtn">식단구분추가</a>&nbsp;
			<a href="javascript:" onclick="cancelOrder()" title="저장" class="btn btn_dark">돌아가기</a>
		</p>
		</section>
	</div>

		<!-- 셀렉트table -->
		<table class="select_tb" id="dietTy_update">
			<thead>
				<tr>
					<th style="width: 10%">식단구분</th>
				</tr>
			</thead>
			<tbody class="dietTy_tbody" id="dietTy_tbody">
				<c:forEach var="dyList" items="${diMap.dietTyList}" varStatus="status">
					<tr>
						<td data-sn="<c:out value="${dyList.dietTySeq }"/>">
						<a href="javascript:" id="ordr_btn" class="btn_S btn_default"><span class="ui-icon ui-icon-arrowthick-2-n-s"></span>순서변경</a	>&nbsp;
						<input type="text" class="dietTy" name="dietTy/<c:out value="${dyList.dietTySeq}"/>" id="dietTy<c:out value="${dyList.dietTySeq}"/>" value="<c:out value="${dyList.dietTy}"/>" />&nbsp; 
						<a href="javascript:"  data-seq="<c:out value="${dyList.dietTySeq}"/>" class="btn_S btn_yellow updateDietTyBtn">수정</a>&nbsp; 
						<a href="javascript:"  data-seq="<c:out value="${dyList.dietTySeq}"/>" class="btn_S btn_red deleteDietTyBtn">삭제</a>
						</td>
					</tr>
				</c:forEach>
			</tbody>
			<tbody class="insertDietTyTbody" id="insertDietTyTbody">
			</tbody>
		</table>
	</div>
</form>

<script type="text/javascript">
	//식단구분 수정
	$(".updateDietTyBtn").click(function() {
		var dietTySeq = $(this).attr("data-seq");
		var dietTy_val = $.trim($("#dietTy" + dietTySeq).val());
		if (dietTy_val == "") {
			alert("식단구분을 입력해주세요.");
			$("dietTy" + dietTySeq).focus();
			return;
		}

		if (!confirm("식단구분을 수정하시겠습니까?"))
			return;
		
		$.ajax({
			type : "POST",
			datatype : "json",
			data : {
				dietTy : dietTy_val,
				dietTySeq : dietTySeq,
				sysId : $("#sysId").val()
			},
			url : "/apple/di/diet/updateDietTyInfo.do",
			success : function(result) {
				var result = JSON.parse(result);
				if (result.resultAt == "Y") {
					alert("수정되었습니다.");
				} else {
					alert("오류발생했습니다\n관리자에게 문의해주세요.");
				}

			},
			error : function(result) {
				alert("오류발생했습니다\n관리자에게 문의해주세요.");
			}
		});

	});

	//식단구분 순서저장
	$(".update_dietOrdrbtn").click(function() {
		if (!confirm("순서를 저장하시겠습니까?"))
			return;
		var seq = "";

		$('#dietTy_tbody tr td').each(function(idx) {
			if (idx == 0) {
				seq = $(this).attr('data-sn');
			} else {
				seq += "/" + $(this).attr('data-sn');
			}
		});

		$("#seq_arr").val(seq);

		$.ajax({
			type : "POST",
			datatype : "json",
			data : $("#dietTyUpdateForm").serialize(),
			url : "/apple/di/diet/updateDietTyOrdr.do",
			success : function(result) {
				var result = JSON.parse(result);
				if (result.resultAt == 'Y') {
					alert("저장되었습니다.");
				} else {
					alert("오류발생했습니다\n관리자에게 문의해주세요.");
				}
			},
			error : function(date) {
				alert("오류발생했습니다\n관리자에게 문의해주세요.");
			}
		});
	});

	//식단구분 추가
	$(".insertDietTybtn").click( function() {
		
		var dietTy_rows = $(".dietTy_tbody tr td");
		var addDietTy_rows = $(".insertDietTyTbody tr td");
		var rows = dietTy_rows.length + addDietTy_rows.length
		
		if (rows == 10) {
			alert("10개까지 추가 가능 합니다.");
			return;
		}

			var viewList = "";
			    viewList += "<tr><td>";
				viewList += "<li href='#' class='btn_S btn_default' >구분추가</li>";
				viewList += "&nbsp;&nbsp;<input type = 'text' class='insertDietTy' name ='insertDietTy/"+rows+"' id ='insertDietTy/"+rows+"'   value ='' />&nbsp";
				viewList += "&nbsp;&nbsp;<a href='#' onClick ='insertDietTyinfo(" + rows + ",this)' class='btn_S btn_blue insertDietTyinfo'>등록</a>";
				viewList += "&nbsp;<a href='#'  id='deleteDietTyBtn' class='btn_S btn_red cancelDietTyBtn'>취소</a>";
				viewList += "</td></tr>";
			$("#insertDietTyTbody").append(viewList);
	});

	//식단구분 추가 등록하기
	function insertDietTyinfo(rows, el) {
		var dietTy_val = $("#insertDietTy" + rows).val();
		if (dietTy_val == "") {
			alert("식단구분을 입력해주세요.");
			$("#insertDietTy" + rows).focus();
			return;
		}

		if (!confirm("등록하시겠습니까?"))	return;
		$("#dietOrdr").val(rows);

		$.ajax({
			type : "POST",
			datatype : "json",
			data : $("#dietTyUpdateForm").serialize(),
			url : "/apple/di/diet/insertDietTyInfo.do",
			success : function(result) {
				var result = JSON.parse(result);
				if (result.resultAt == 'Y') {
					alert("저장되었습니다.");
					$('#dietTyUpdateForm').attr('action', '/apple/di/diet/dietTyUpdatePage.do').submit();
					
				} else {
					alert("오류발생, 관리자에게 문의해주세요.");
				}
			},
			error : function(result) {
				alert("오류발생, 관리자에게 문의해주세요.");
			}
		});
	}

	//식단구분 등록 취소 시 tr 제거
	$(document).on("click", "#deleteDietTyBtn", function() {
		$(this).parent().remove();
	});

	//식단구분 삭제
	$(".deleteDietTyBtn").click( function() {  
				
		if (!confirm("식단구분 삭제시 해당 식단구분의 식단들도 전부 삭제됩니다.\n식단구분을 삭제하시겠습니까?")) return;
			var sysId = $("#sysId").val();
			var dietTySeq = $(this).attr("data-seq");

			$.ajax({
				type : "POST",
			datatype : "json",
				data : {
						dietTySeq : dietTySeq,
						sysId : $("#sysId").val()
				},
				 url : "/apple/di/diet/deleteDietAllInfo.do",
			 success : function(result) {
						var result = JSON.parse(result);
						if (result.resultAt == 'Y') {
							alert("삭제되었습니다.");
							$('#dietTyUpdateForm').attr('action', '/apple/di/diet/dietTyUpdatePage.do').submit();
					     
						} else {
							alert("오류발생, 관리자에게 문의해주세요.");
						}
					},
			   error : function(result) {
						alert("오류발생 관리자에게 문의해주세요.");
				}
					
			});
	});

	// 돌아가기 
	function cancelOrder() {
		$('#dietTyUpdateForm').attr('action', '/apple/di/diet/selectDietManage.do').submit();
	}
</script>

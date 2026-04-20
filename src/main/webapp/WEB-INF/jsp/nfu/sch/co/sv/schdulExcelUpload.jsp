<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<h4 class="tit1 mgt30">학사일정 엑셀 업로드</h4>
<form id="excelUploadForm" method="post" enctype="multipart/form-data">
	<input type="hidden" name="sysId" id="sysId" value="<c:out value="${commonMap.sysId}"/>" />
 
	<div class="BD_table">
		<table class="detail_tb dietTb">
			<colgroup>
				<col style="width: 20%">
				<col style="width: 80%">
			</colgroup>
			<tbody>
				<tr>
					<th class="ac"><span class="ess_itm">*</span>엑셀 업로드 양식</th>
					<td class="font_b"><a id="dwldFile" href="javascript:" class="btn btn_green">다운로드</a></td>
				</tr>
				<tr>
					<th class="ac"><span class="ess_itm">*</span>업로드 파일 첨부</th>
					<td class="font_b"><input type="file" name="file" id="excelFile" size="20" value="" /></td>
				</tr>
			</tbody>
		</table>
	</div>
	<br>
	<div class="ar mgt20">
		<button type="button" onclick="javascript:fnAllInsert();" title="등록" class="btn btn_blue">등록</button>
		<button type="button" onclick="location.href='javascript:fnCancle();' " title="취소" class="btn btn_dark">취소</button>
	</div>
</form>

<script type="text/javascript">
	var sysId = $("#sysId").val();
	//취소
	function fnCancle() {
		$('#excelUploadForm').attr("action","/${ctx}/sv/schdulView/schdulCalendarView.do?mi=${mi}").submit();
	}
	
	$(function() {

		$("#excelFile").on("change", function() {
			var file = this.files[0];
			fileName = file.name;
			filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);

			if (filesExt != "xlsx") {
				alert("올바른 양식 파일이  아닙니다.\n일괄등록양식을 다운로드해주세요.");
				$("#excelFile").val("");

			} 
		});

		$("#dwldFile").click(function(){
			$('#excelUploadForm').attr("action","/${ctx}/sv/schdulView/samepleExcelDownload.do?mi=${mi}").submit();
		});
	});

	//일괄등록
	function fnAllInsert() {

		 var fileObj = $("#excelFile").val();

		if (fileObj == "") {
			alert("일괄등록 양식을 첨부해주세요.");
			$("#excelFile").focus();
			return;
		}
		
		if(!confirm('일정을 등록하시겠습니까?')){
			return;
		}else{
			$("#excelUploadForm").ajaxSubmit({
				data : $("#excelUploadForm").serialize(),
				 url : "/${ctx}/sv/schdulView/insertCalendarUpload.do",
			dataType : "json",
			 success : function(result) {
				 if (result.resultAt == 'Y') {
					 alert("완료되었습니다.");
					$("#excelUploadForm").attr("action", "/${ctx}/sv/schdulView/schdulCalendarView.do?mi=${mi}").submit();
				 } else {
					 alert("일괄등록 양식이 잘못되었습니다.\n양식을 다시 확인 해주세요 ");
					 $("#excelFile").val("");
					}
				 },
				 error : function(data) {
					 alert("오류가 발생했습니다\n관리자에게 문의해주세요");
					 }
			});		
		} 
 
	}
</script>
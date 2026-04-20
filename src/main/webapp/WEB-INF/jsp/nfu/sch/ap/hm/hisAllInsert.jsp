<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<h4 class="tit1 mgt30">연혁 정보 일괄등록</h4>
<form name="histAllInsertForm" id="histAllInsertForm" enctype="multipart/form-data" method="post" >
<input type="hidden" name = "fileName" id="fileName" value=""/>
<input type="hidden" name="sysId" value="<c:out value="${retMap.sysId}"/>" />
	<div class="top_box">
		<fieldset class="board-srch">
			<button type="button" onclick=" location.href='javascript:histAllInsert();' " title="등록" class="btn btn_blue">등록</button>
			<button type="button" onclick=" location.href='javascript:acsCancle();' " title="취소" class="btn btn_dark">취소</button>
		</fieldset>
	</div>
	
	<table class="detail_tb">
		<colgroup>
			<col style="width: 20%">
			<col style="width: 80%">
		</colgroup>
		<tbody>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>일괄등록 양식</th>
				<td class="font_b">
					<a href="/apple/hm/hist/dwldHisForm.do?sysId=<c:out value="${retMap.sysId}"/>" class="btn_M btn_green">연혁 다운로드</a>
					<br>
					*연혁일 연도는 4자리로 작성해야 정상적인 정렬이 가능합니다. 예시 )2020.01.01  
				</td>
			</tr>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>일괄등록 양식 첨부</th>
				<td class="font_b">
					<input type="file" name="file" id ="histAllFile" size="20" value="" />
				</td>
			</tr>
		</tbody>
	</table>
</form>

<script type="text/javascript">

//취소
function acsCancle() {
	$('#insertHistAllDiv').bPopup().close();
}

//연혁 추가 취소 
$(document).on('click', '#clasCancelBtn', function() {
	$(this).closest("tr").remove();
});


$(function() {
	
	$("#histAllFile").on("change", function () {

	    var file = this.files[0];
	    fileName = file.name
	    filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);
	    
	    /* if ( fileName.indexOf("HistInfo_BndeRegistForm") < 0  ) {
	    	 alert("올바른 양식 파일이  아닙니다.\n일괄등록양식을 다운로드해주세요.");
	    	 $("#histAllFile").val("");
	    	 
	    } else  */if ( filesExt != "xlsx" ) {
	    	alert("올바른 양식 파일이  아닙니다.\n일괄등록양식을 다운로드해주세요.");
	    	$("#histAllFile").val("");
	    	
	    } else {
	    	$("#fileName").val(fileName);
	    }

	});
	
});


//일괄등록
function histAllInsert() {
	
	var fileObj = $("#histAllFile").val();
	if ( fileObj == "" ) {
		 alert("일괄등록 양식을 첨부해주세요.");
		 $("#histAllFile").focus();
		 return;
				
	} 
	
 	$("#histAllInsertForm").ajaxSubmit({
		data     : $("#histAllInsertForm").serialize(),
        url      : "/apple/hm/hist/insertHistAllForm.do",
        dataType : "json",
        async    : true,
        success  : function(result){
        		if ( result.resultAt == 'Y') {
        				alert("완료되었습니다.");
        				$('#insertHistAllDiv').bPopup().close();
        				$("form[name='histAllInsertForm']").attr("action","/apple/hm/hist/histMain.do").submit();	
        				
        		} else {
        			alert("일괄등록 양식이 잘못되었습니다.\n양식을 다시 확인 해주세요 ");
        			$("#histAllFile").val("");
        		}
        		
		             	
        },
    	error    : function(data){   
    		alert("오류가 발생했습니다\n관리자에게 문의해주세요");
		 }
    }); 
	
}

</script>
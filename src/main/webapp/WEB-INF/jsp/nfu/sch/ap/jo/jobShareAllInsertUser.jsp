<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" href="/css/sch/web/common/usrUdtPage.css"/>
<h4 class="tit1 mgt30">업무분장 일괄등록</h4>
<form name="allInsertForm" id="allInsertForm" method="post" >
<input type="hidden" name = "fileName" id="fileName" value=""/>
<input type="hidden" name = "filePath" id="filePath" value=""/>
<input type="hidden" name="sysId" id="sysId" value="<c:out value="${joMap.sysId}"/>">
<input type="hidden" name="mi" id="mi" value="<c:out value="${mi}"/>">

	<div class="top_box">
		<fieldset class="board-srch">
			<button type="button" onclick=" location.href='javascript:jobAllInsert();' " title="등록" class="btn btn_blue">등록</button>
			<button type="button" onclick=" location.href='javascript:jobCancle();' " title="취소" class="btn btn_dark">취소</button>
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
					<a href="/<c:out value="${ctx }"/>/jo/jobshare/downloadUserJobShareFile.do" class="btn_M btn_green">다운로드</a>
				</td>
			</tr>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>일괄등록 양식 첨부</th>
				<td class="font_b">
					<input type="file" name="file" id ="jobAllFile" size="20" value="" />
				</td>
			</tr>
		</tbody>
	</table>
</form>

<script type="text/javascript">

//취소
function jobCancle() {
	$('#insertAllDiv').bPopup().close();
}

$(function() {
	
	$("#jobAllFile").on("change", function () {

	    var file = this.files[0];
	    fileName = file.name;
	    filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);
	    
	    if ( filesExt != "xlsx" ) {
	    	alert("올바른 양식 파일이  아닙니다.\n일괄등록양식을 다운로드해주세요.");
	    	$("#jobAllFile").val("");
	    	
	    } else {
	    	$("#fileName").val(fileName);
	    }

	});
	
});
/* 로딩처리 */
function loadingStart(){
	$('html, body').scrollTop(0);
	$('.container').hide();
	$('.loading').show();
}
function loadingEnd(){
	$('.container').show();
	$('.loading').hide();
}
//일괄등록
function jobAllInsert() {
	
	var fileObj = $("#jobAllFile").val();
	if ( fileObj == "" ) {
		 alert("일괄등록 양식을 첨부해주세요.");
		 $("#jobAllFile").focus();
		 return;
				
	} 
	
	if(!confirm("등록하시겠습니까?")) return;
	
	//로딩화면 시작
	loadingStart();
	
	$("#allInsertForm").ajaxSubmit({
		data     : $("#allInsertForm").serialize(),
        url      : "/<c:out value="${ctx }"/>/jo/jobshare/insertUserJobShareAll.do",
        dataType : "json",
        async    : true,
        success  : function(result){
	        	//로딩 화면 종료
		 		loadingEnd();
        	
        		if ( result.resultAt == 'Y') {
       				alert("완료되었습니다.");
       				$('#insertAllDiv').bPopup().close();
       				$("form[name='jobListForm']").attr("action","/<c:out value="${ctx }"/>/jo/jobshare/selectUserJobShareList.do").submit();	
        				
        		} else if(result.resultAt == 'N'){
       				alert("첨부된 파일에 내용이 없습니다.");
        			$("#jobAllFile").val("");
        				
        		}else{
        			alert("일괄등록 양식이 잘못되었습니다.\n양식을 다시 확인 해주세요 ");
        			$("#jobAllFile").val("");
        		}
        		
		             	
        },
    	error    : function(data){   
    		alert("오류가 발생했습니다\n관리자에게 문의해주세요");
		 }
    });
	
}

</script>
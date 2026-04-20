<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<h4 class="tit1 mgt30">보고서 양식 등록</h4>
<form name="reportInsertForm" id="reportInsertForm" method="post" >
	<input type="hidden" name="sysId" id="sysId" value="<c:out value="${getMap.sysId}"/>">
	<div class="top_box">
		<fieldset class="board-srch">
			<button type="button" onclick=" location.href='javascript:reportInsert();' " title="등록" class="btn btn_blue">등록</button>
			<button type="button" onclick=" location.href='javascript:cancle();' " title="취소" class="btn btn_dark">취소</button>
		</fieldset>
	</div>
	
	<table class="detail_tb">
		<colgroup>
			<col style="width: 20%">
			<col style="width: 80%">
		</colgroup>
		<tbody>
		<c:if test="${reportInfo ne null }">
			<tr>
				<th scope="row"><span class="ess_itm">*</span>보고서 다운로드</th>
				<td class="font_b">
					<a href="/apple/er/etrmt/downloadReportFile.do?fileKey=<c:out value="${reportInfo.fileId }"/>" class="btn_M btn_green">다운로드</a>
				</td>
			</tr>
		</c:if>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>보고서 양식 첨부</th>
				<td class="font_b">
					<input type="file" name="file" id ="file" size="20" value="" />
				</td>
			</tr>
		</tbody>
	</table>
</form>

<script type="text/javascript">

//취소
function cancle() {
	$('#insertDiv').bPopup().close();
}

//일괄등록
function reportInsert() {
	
	var fileObj = $("#file").val();
	if ( fileObj == "" ) {
		 alert("보고서 양식을 첨부해주세요.");
		 $("#file").focus();
		 return;
				
	} 
	
	if(!confirm("등록하시겠습니까?")) return;
	
	$("#reportInsertForm").ajaxSubmit({
		data     : $("#reportInsertForm").serialize(),
        url      : "/apple/er/etrmt/reportInsert.do",
        dataType : "json",
        async    : true,
        success  : function(result){
        	
        		if ( result =='Y') {
       				alert("완료되었습니다.");
       				$('#insertDiv').bPopup().close();
        		}else{
        			alert("오류가 발생했습니다\n관리자에게 문의해주세요");
        		}
        		
		             	
        },
    	error    : function(data){   
    		alert("오류가 발생했습니다\n관리자에게 문의해주세요");
		 }
    });
	
}

</script>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<h4 class="tit1 mgt30">식단 정보 일괄등록</h4>
<form name="DietAllInsertForm" id="DietAllInsertForm" enctype="multipart/form-data" method="post" >
<input type="hidden" name = "fileName" id="fileName" value=""/>
<input type="hidden" name="sysId" value="${retMap.sysId }" />
<input type="hidden" name="monthFirst" value="${retMap.monthFirst }" />
<input type="hidden" name="monthEnmt" value="${retMap.monthEnmt}" />
 


	<div class="BD_table">
	<table class="detail_tb dietTb">
	<caption>식단 정보 일괄 등록</caption>
		<colgroup>
			<col style="width: 20%">
			<col style="width: 80%">
		</colgroup>
		<tbody>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>일괄등록 양식 </th>
				<td class="font_b">
					<button type="button" id ="dwldDiet" title="엑셀다운로드" class="btn btn_green">양식 다운로드</button>
				</td>
			</tr>
			<tr>
				
				<th scope="row"><span class="ess_itm">*</span>식단 구분</th>
				<td>
					<c:forEach var ="dietTyList" items="${dietTyList}" >
					<input type="radio" name="dietTySeq" <c:if test="${dietTyList.dietTy eq '점심식사'}">checked</c:if> value="${dietTyList.dietTySeq }">${dietTyList.dietTy}
				</c:forEach>
				</td>
			</tr>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>등록월</th>
				<td>
					<select id="dietMonth" name="dietMonth">
						<c:forEach begin="1" end="12" var="mo">
							<option value="<c:if test="${mo < 10 }">0</c:if>${mo }"  <c:if test="${mo eq retMap.month }">selected</c:if>>${mo }월 </option>
						</c:forEach>
					</select>
				</td>
			</tr>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>일괄등록 양식 첨부 </th>
				<td class="font_b">
					<input type="file" name="file" id ="dietAllFile" size="20" value="" title="일괄등록 양식 첨부"/>
				</td>
			</tr>
		</tbody>
	</table>
  </div>
</form>

<div class="ar mgt20">
	<button type="button" onclick=" location.href='javascript:dietAllInsert();' " title="등록" class="btn btn_blue">등록</button>
	<button type="button" onclick=" location.href='javascript:acsCancle();' " title="취소" class="btn btn_dark">취소</button>	
</div>


<script type="text/javascript">

$(function () {
	$("#dwldDiet").click(function(){
		$("#DietAllInsertForm").attr("action", "/${ctx}/dv/diet/dwldDietForm.do").submit();
	});
	});
//취소
function acsCancle() {
	$("#DietAllInsertForm").attr("action", "/${ctx}/dv/dietView/selectDietCalendarView.do?mi=${mi}").submit();
}

//연혁 추가 취소 
$(document).on('click', '#clasCancelBtn', function() {
	$(this).closest("tr").remove();
});


$(function() {
	
	$("#dietAllFile").on("change", function () {

	    var file = this.files[0];
	    fileName = file.name
	    filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);
	    
	   if ( filesExt != "xlsx" ) {
	    	alert("올바른 양식 파일이  아닙니다.\n일괄등록양식을 다운로드해주세요.");
	    	$("#dietAllFile").val("");
	    	
	    } else {
	    	$("#fileName").val(fileName);
	    }

	});
	
});


//일괄등록
function dietAllInsert() {
	
	var fileObj = $("#dietAllFile").val();
	if ( fileObj == "" ) {
		 alert("일괄등록 양식을 첨부해주세요.");
		 $("#dietAllFile").focus();
		 return;
				
	} 
	
	if(!confirm("기존 "+ $("#dietMonth :selected").text() +"월데이터는 삭제되며, 데이터가 신규 등록됩니다")){
		return;
	}
	
 	$("#DietAllInsertForm").ajaxSubmit({
		data     : $("#DietAllInsertForm").serialize(),
        url      : "/${ctx}/dv/diet/insertDietAllForm.do",
        dataType : "json",
        async    : true,
        success  : function(result){
        		if ( result.resultAt == 'Y') {
        				alert("완료되었습니다.");
        				$("#DietAllInsertForm").attr('action', "/<c:out value="${ctx}"/>/dv/dietView/selectDietCalendarView.do").submit();
        				
        		} else {
        			alert("일괄등록 양식이 잘못되었습니다.\n양식을 다시 확인 해주세요 ");
        			$("#dietAllFile").val("");
        		}
        		
		             	
        },
    	error    : function(data){   
    		alert("오류가 발생했습니다\n관리자에게 문의해주세요");
		 }
    }); 
	
}


</script>
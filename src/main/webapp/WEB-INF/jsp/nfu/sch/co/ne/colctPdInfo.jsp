<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
</head>

<style>
 .tbody{text-align:center;} 
.search_input{float: right;}
.btnSmSearch { position:absolute; right:0; top:0; width:30px; height:28px; font-size:0; background:url('/images/sch/ap/btnSrch.gif') no-repeat;}
</style>

<script>
	
	$(function () {
		$("#colctPdUpdate").click(function () {
			
			if (!confirm("수정하시겠습니까?"))
				return;
			
			$.ajax({
				type : "post",
				url : '/apple/co/colct/updateColctPdInfo.do',
				data : $("form[name='colctPdForm']").serialize(),
				dataType : "json",
				success : function(data) {
					if (data == 1){
						alert("완료되었습니다.");
						$('#colctDiv').bPopup().close();
					} else {
						alert("실패하였습니다.");
					}
					
				},
				error : function(data) {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}		
			});		
		});
	});
	
	
	
	
//취소
$(document).on('click','#cancelBtn_call',function(){
	$('#colctDiv').bPopup().close();
	
// 	e.preventDefault();
// 	$('#insertAllDiv').hide();

	return false;
	
});
</script>
                                                                            
<body>
<!-- 오른쪽 -->

<form method="post" name="colctPdForm" id ="colctPdForm" method="post">  
<input type="hidden" id="sysId" name="sysId" value="${sysMap.sysId }"/>
 
<!-- 콘텐츠 -->               
   <h4 class="tit1">모아보기 기간 관리 </h4>
   <div class="top_box">
       
			<fieldset class="board-srch">
					<div class="sele">
						<div class="search_input">
						<button class="btn btn_green"  id="colctPdUpdate" type="button" title="">수정</button>
						<button class="btn btn_blue" id="cancelBtn_call" type="button" title="닫기">닫기</button>
						</div>
					</div>
				</fieldset>
        </section>
    </div>
    <table class="select_tb" >
    	<colgroup>
         <col style="width:20%;">
         <col style="width:25%;">
        </colgroup>
        <thead>
            <tr>
               <th class="ac">타입</th>
               <th class="ac">수집기간</th>
           </tr>
         </thead>
        <tbody class ="tbody" id="tbody" >
        <tr>
        	<td class="ac">게시판</td>
        	<td class="ac">
	        	<select id="bbsColctPd" name="bbsColctPd">
	        	
	        		<option value="1" <c:if test="${colctPdInfo.bbsColctPd eq '1' }">selected</c:if>>1주</option>
	        		<option value="2" <c:if test="${colctPdInfo.bbsColctPd eq '2' }">selected</c:if>>2주</option>
	        		<option value="3" <c:if test="${colctPdInfo.bbsColctPd eq '3' }">selected</c:if>>3주</option>
	        		<option value="4" <c:if test="${colctPdInfo.bbsColctPd eq '4' }">selected</c:if>>4주</option>
	        	</select>
        	</td>
        </tr>
         <tr>
        	<td class="ac">일정</td>
        	<td class="ac">
	        	<select id="schdulColctPd" name="schdulColctPd">
	        		<option value="1" <c:if test="${colctPdInfo.schdulColctPd eq '1' }">selected</c:if>>1주</option>
	        		<option value="2" <c:if test="${colctPdInfo.schdulColctPd eq '2' }">selected</c:if>>2주</option>
	        		<option value="3" <c:if test="${colctPdInfo.schdulColctPd eq '3' }">selected</c:if>>3주</option>
	        		<option value="4" <c:if test="${colctPdInfo.schdulColctPd eq '4' }">selected</c:if>>4주</option>
	        	</select>
        	</td>
        </tr>
         <tr >
        	<td class="ac">식단</td>
        	<td class="ac" >
	        	<select id="dietColctPd" name="dietColctPd">
	        		<option value="1" <c:if test="${colctPdInfo.dietColctPd eq '1' }">selected</c:if>>1주</option>
	        		<option value="2" <c:if test="${colctPdInfo.dietColctPd eq '2' }">selected</c:if>>2주</option>
	        		<option value="3" <c:if test="${colctPdInfo.dietColctPd eq '3' }">selected</c:if>>3주</option>
	        		<option value="4" <c:if test="${colctPdInfo.dietColctPd eq '4' }">selected</c:if>>4주</option>
	        	</select>
        	</td>
        </tr>
       	</tbody>
    </table>
</form>
</body>
</html>
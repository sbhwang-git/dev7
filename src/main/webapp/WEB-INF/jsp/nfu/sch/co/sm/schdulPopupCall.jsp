<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<script src="/js/sch/calendar.js"></script>
<style>
.addBtnDiv{text-align: right;}
.addSchdulTbody{text-align:center;}
.chsTbody{text-align:center;}
.clasNm{text-align:center;}
.clasSchdul{width:80%;text-align:center;}
.addSchdulDiv {padding-top:20px;}
</style>

<script>
$(document).ready(function(){
	$('#pageTitle').text("시간표");
	$('#sideContent h1').text("시간표");
	
	
});


</script>

                <!-- 오른쪽 -->
                    <form method="post" name="MainSchdulForm" id ="MainSchdulForm"  method="post" >
                    <input type="hidden" id="sysId" name="sysId" value="${sysMap.sysId }"/>
	                         
	                         
	<div class="BD_table">
	<table class="detail_tb dietTb">
	<caption>식단 정보 일괄 등록</caption>
		<colgroup>
			<col style="width: 20%">
			<col style="width: 80%">
		</colgroup>
		<tbody>
			<tr>
		
				<th scope="row"><span class="ess_itm">*</span>메인화면 팝업 호출 설정 </th>
				<td class="font_b">
					<input type="radio" id="popupCall1" name="popupCall" value="Y" <c:if test="${sysInfo.schdulPopupCall eq null || sysInfo.schdulPopupCall eq 'Y' }">checked </c:if>>사용	
					<input type="radio" id="popupCall2" name="popupCall" value="N" <c:if test="${sysInfo.schdulPopupCall eq 'N' }">checked </c:if>>미사용
				</td>
			</tr>
		</tbody>
	</table>
  </div>
	                         </form>  
	                         
	                         <div class="ar mgt20">
	<a href="javascript:updatePopupCall()" title="등록" class="btn btn_blue">수정</a>
	<a href="/${ctx }/mainSchedul.do" title="돌아가기" class="btn btn_dark">돌아가기</a>	
</div>
<br>
<script>


//일괄등록
function updatePopupCall() {
	
 	$("#MainSchdulForm").ajaxSubmit({
		data     : $("#MainSchdulForm").serialize(),
        url      : "/${ctx}/updateSchdulPopupCall.do",
        dataType : "json",
        async    : true,
        success  : function(result){
        		if ( result.resultAt == 'Y') {
        				alert("완료되었습니다.");
        				location.href="/${ctx }/mainSchedul.do";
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
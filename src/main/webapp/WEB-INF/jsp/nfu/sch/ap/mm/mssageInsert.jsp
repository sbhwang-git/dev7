<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page import="java.util.UUID"%>
<%@page import="egovframework.nfu.utlsch.SystemSchSessionInfo"%>
<%
String tk = UUID.randomUUID().toString();//tempKey, 자동화공격 방지를 위해 전송 페이지에서 임시키 생성 및 세션에 추가
SystemSchSessionInfo.setSessionInfo(request, "tk",tk);
request.setAttribute("tk", tk);
%>
<c:set var="now" value="<%=new java.util.Date()%>" />
<c:set var="sysDate"><fmt:formatDate value="${now}" pattern="YYYY-MM-dd" /></c:set> 


<style>
.Pstyle {
	opacity:0;
	display:none;
	position:relative;
	width:auto;
	border:5px solid #fff;
	padding:20px;
	background-color:#fff;
}
</style>

<h4 class="tit1 mgt30">쪽지쓰기</h4>
<!-- 디테일Table -->
<form name="mssageInsertForm" id="mssageInsertForm" method="post">
 <input type="hidden" name="sysId" value="<c:out value="${sysMap.sysId }"/>">
 <input type="hidden" name="tk" value="<c:out value="${tk}"/>">
<c:set var="mberId" value=""/>
<c:forEach items="${sysMap.mberId }" var="mb" varStatus="var">
<c:if test="${var.count eq 1 }">
<c:set var="mberId" value="${mb }"/>
</c:if>
<c:if test="${var.count ne 1 }">
<c:set var="mberId" value="${mberId },${mb }"/>
</c:if>
</c:forEach>

<table class="select_tb " >
		<colgroup>
					<col style="width: 20%;" >
					<col style="width: *;" >

		</colgroup>
		
		<thead>
			<tr>
				<th>받는사람</th>
				<td><input type="hidden" name="mberId" id="mberId"  value="<c:out value="${mberId}"/>">
				<input type="text" name="mberNm" id="mberNm" readonly="readonly" style="width:80%;" value="<c:out value="${sysMap.msgMber}"/>">
				</td>
			</tr>
		</thead>
		<tbody class="select_tb">
		<tr >
		<td colspan="2"><textarea name="mssageCn" id="mssageCn" style="width:100%; height:200px;"></textarea>
		</td>
		
		</tr>
		</tbody> 
	</table>
</form>

<div class="ar mgt20">
	<button type="button" id="insertMssage" title="적용" class="btn btn_yellow">보내기</button>
	<button type="button" id="cancelBtn_call" title="취소" class="btn btn_dark">취소</button>
</div>
 </form>


<script type="text/javascript">

//취소
$(document).on('click','#cancelBtn_call',function(){
	$('#mssageDiv').bPopup().close();
	return false;
	
});


$(function () {
	
	//쪽지 보내기
	$("#insertMssage").click(function(){
		
		var msgCn = $("#mssageCn").val();
		if (msgCn == ""){
			alert("내용을 입력해주세요.");
			return;
		}
		if(!confirm("쪽지를 보내시겠습니까?")) return;
		
		$.ajax({
			type : "post",
			url : "/apple/mg/mssage/mssageInsert.do",
			data : $("#mssageInsertForm").serialize(),
			success : function(data){
				var result = JSON.parse(data);
				if ( result.resultAt == 'Y') {
						alert("완료되었습니다.");
						$('#mssageDiv').bPopup().close();
						return false;
				} else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요." );
				}
			},
			error : function(data){
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}			
		});
		
		
	});
	
});				
</script>    

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<% String mi = (String) request.getAttribute("currMenuId"); %>

<c:if test="${ctx ne 'apple'}">
<style type="text/css">
.detail_tb { width:100%; border:1px solid #cdd2d9; font-family:"Nanum"; font-size:13px; letter-spacing:-1px;}
.detail_tb th { font-size:14px; background:#e8ebf0; font-family:"NanumBold"}
.detail_tb th, 
.detail_tb td { color:#222; line-height:20px; padding:15px; border:1px solid #cdd2d9}
.detail_tb td { font-size:13px; font-family:"Nanum";}
.detail_tb td button.btn, .detail_tb td button.btn_default { margin:0 !important}
</style>
</c:if>

<link href="/css/sch/com/jquery/select2.css" rel="stylesheet" />
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>
<script type="text/javascript" src="/js/sch/calendar.js"></script>
<script src="/js/sch/select2.js"></script>
<script type="text/javascript">
$(function () {
	
	//항목관리 수정
	$("#updateColct").click(function () {
		
		$("#bbsSj").val($("#bbsId option:selected").attr("data-id"));
		if (!confirm("수정하시겠습니까?"))
			return;
		
		$.ajax({
			type : "post",
			url : '/apple/co/colct/updateColctManage.do',
			data : $("form[name='updateForm']").serialize(),
			dataType : "json",
			success : function(data) {
				if (data == 1){
					alert("완료되었습니다.");
					$("#updateForm").attr("action", "/apple/co/colct/selectColctManage.do").submit();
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


//메인
function selectColctMain(){
	var action = "/apple/co/colct/selectColctManage.do";
	$("form[name='updateForm']").attr("action", action).submit();
}



</script>

 
<form name="updateForm" id="updateForm" method="post">
<input type="hidden" name="sysId" value="<c:out value="${sysMap.sysId}"/>">
<input type="hidden" name="colctSn" value="<c:out value="${colctMap.colctSn}"/>">
<h4 class="tit1 mgt30">모아보기 수정</h4>
<table class="detail_tb">
	<colgroup>
		<col style="width: 20%">
		<col style="width: 80%">
	</colgroup>
	<tbody>
		<tr>
			<th>타입</th>
			<td><c:if test="${colctMap.colctTy eq 'BBS' }">게시판</c:if>
			<c:if test="${colctMap.colctTy eq 'SCHDUL' }">일정</c:if>
			<c:if test="${colctMap.colctTy eq 'DIET' }">식단</c:if>
			</td>
		</tr>
		<tr>
		<th>메뉴명</th>
		<td>${colctMap.menuNm } (${colctMap.menuId })</td>
		</tr>
		<c:if test="${colctMap.colctTy eq 'BBS'}">
		<tr>
		<th>게시판명</th>
		<td>${colctMap.bbsSj } (${colctMap.bbsId })</td>
		</tr>
		</c:if>
		<tr >
			<th scope="row">사용유무</th>
			<td>
				<input type="radio"  name="useAt" value="Y" <c:if test="${colctMap.useAt eq 'Y' }">checked</c:if>>사용
				<input type="radio"  name="useAt" value="N" <c:if test="${colctMap.useAt eq 'N' }">checked</c:if>>미사용
			</td>
		</tr>		
				
	</tbody>
</table>
</form>

<div class="ac mgt10">
	<button class="btn btn_blue" id="updateColct" type="button" title="등록">수정</button>
	<button class="btn btn_dark " onclick="javascript:selectColctMain();" type="button" title="취소">취소</button>
</div>
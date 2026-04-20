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
	$(".bbsTd").hide();
	//select2
// 	$('#bbsId').select2({
// 	   	   width : '600px'
// 	});
	
	 $('[name="menuIdSel"]').select2({
	    	   width : '500px'
	    });
	 $('[name="bbsIdSel"]').select2({
  	   width : '200px'
  });
	
 $("#colctTy").change(function () {
	var colctTy = $(this).val();
	if(colctTy =="BBS"){
		$(".bbsTd").show();
	}else{
		$(".bbsTd").hide();
	}
});
	
	
	//항목관리 등록
	$("#insertColctMange").click(function () {
		var bbsId = $("#bbsIdSel").val();
		var menuId = $("#menuIdSel").val();
		var colctTy = $("#colctTy").val();
		if(colctTy ==""){
			alert("타입을 선택해주세요");
			return;
		}
		if(colctTy == "BBS"){
			if(bbsId == ""){
				alert("게시판을 선택해주세요");
				return;
			}else{
				$("#bbsId").val(bbsId);
			}
		}else{
			$("#bbsId").val("");
			
		}
		if(menuId ==""){
			alert("연결 메뉴를 선택해주세요");
			return;
		}else{
			$("#menuId").val(menuId);
		}
		if (!confirm("등록하시겠습니까?"))
			return;
		
		$.ajax({
			type : "post",
			url : '/apple/co/colct/insertColctMange.do',
			data : $("form[name='insertForm']").serialize(),
			dataType : "json",
			success : function(data) {
				if (data == 1){
					alert("완료되었습니다.");
					$("#insertForm").attr("action", "/apple/co/colct/selectColctManage.do").submit();
				} else if(data == -1) {
					var colctNm = ""
					if(colctTy =="SCHDUL"){
						colctNm = "일정";
					}else{
						colctNm = "식단"
					}
					alert("등록된 "+ colctNm +"타입이 있습니다.")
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
	$("form[name='insertForm']").attr("action", action).submit();
}



</script>

 
<form name="insertForm" id="insertForm" method="post">
<input type="hidden" name="sysId" value="<c:out value="${sysMap.sysId}"/>">
<input type="hidden" name="bbsId" id="bbsId" value="">
<input type="hidden" name="menuId" id="menuId" value="">


<h4 class="tit1 mgt30">모아보기 추가</h4>
<table class="detail_tb">
	<colgroup>
		<col style="width: 20%">
		<col style="width: 80%">
	</colgroup>
	<tbody>
		<tr>
		<th>타입</th>
		<td><select name="colctTy" id="colctTy">
				<option value="">선택</option>
				<option value="BBS">게시판</option>
				<option value="SCHDUL">일정</option>
				<option value="DIET">식단</option>
			</select></td>
		</tr> 
		<tr class="bbsTd">
			<th>게시판 선택</th>
			<td><select name="bbsIdSel" id="bbsIdSel">
				<option value="">선택</option>
				<c:forEach items="${bbsList }" var="bm">
				<option value="<c:out value="${bm.bbsId }"/>" data-id="<c:out value="${bm.bbsSj }"/>"><c:out value="${bm.bbsSj }"/> (<c:out value="${bm.bbsId }"/>)</option>
				</c:forEach>
			</select></td>
		</tr>
		
		<tr >
			<th>연결메뉴</th>
			<td><select name="menuIdSel" id="menuIdSel">
				<option value="">선택</option>
				<c:forEach items="${menuList }" var="mn">
				<option value="<c:out value="${mn.menuId }"/>"><c:out value="${mn.menuNavi}"/>, 메뉴 번호 - <c:out value="${mn.menuId }"/><c:if test="${mn.menuTy eq 'BBS'}">, 게시판 번호 - <c:out value="${mn.cntntsId }"/></c:if>)</option>
				</c:forEach>
			</select></td>
		</tr>
	</tbody>
</table>
</form>

<div class="ac mgt10">
	<button class="btn btn_blue" id="insertColctMange" data-id="insert" type="button" title="등록">등록</button>
	<button class="btn btn_dark " onclick="javascript:selectColctMain();" type="button" title="취소">취소</button>
</div>
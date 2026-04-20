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
	$(".iem").hide();
	var useAt1 = "${groupMap.iemUseAt1}";
	var useAt2 = "${groupMap.iemUseAt4}";
	var useAt3 = "${groupMap.iemUseAt5}";
	
	if(useAt2 == "Y"){
		$(".iem04").show();
	}
	if(useAt3 == "Y"){
		$(".iem05").show();
	}
	
	
	$(".reqstCk").click(function () {
		var checked = $(this).is(":checked");
		var data = $(this).attr("data-id");
		
		if (checked){
			if(data >= 4 ){
				$(".iem0"+data).show();
			}
			$("#iemUseAt"+data).val("Y");
		}else{
			if(data >= 4 ){
				$(".iem0"+data).hide();
			}
			$("#iemUseAt"+data).val("N");
			
		}
		
	});
	
	//항목관리 등록
	$("#insertReqstIem").click(function () {
		var groupTitle = $("#reqstGroupTitle").val();
		var colctPuprs = $('#colctPuprs').val();
		var holdPd = $('#holdPd').val();
		var etc1 = $('#etc1').val();
		var etc2 = $('#etc2').val();
		
		var iemUseAt01 = $("[name='iemUseAt1']").val();
		var iemUseAt04 = $("[name='iemUseAt4']").val();
		var iemUseAt05 = $("[name='iemUseAt5']").val();
		
		if(groupTitle == ""){
			alert("그룹제목을 입력해주세요");
			return;
		}
		if(iemUseAt01 =="Y"){
			if(colctPuprs == ""){
				alert("수집 목적 내용을 입력해주세요");
				return;
			}
			if(holdPd == ""){
				alert("보유 및 이용기간 내용을 입력해주세요");
				return;
			}
		}else{
			$('#colctPuprs').val("");
			$('#holdPd').val("");
		}
		
		if(iemUseAt04=="Y"){
			if(etc1 == ""){
				alert("첫번째 기타항목 내용을 입력해주세요");
				return;
			}
		}else{
			$('#etc1').val("");
		}
		
		if(iemUseAt05=="Y"){
			if(etc2 == ""){
				alert("두번째 기타항목 내용을 입력해주세요");
				return;
			}
		}else{
			$('#etc2').val("");
		}
		
		var type = $(this).attr("data-id");
		$("#reqstIemType").val(type);
		var msg="";
		if(type =="insert"){
			msg="등록하시겠습니까?";
		}else{
			msg="수정하시겠습니까?";
		}
		if (!confirm(msg))
			return;
		
		
		$.ajax({
			type : "post",
			url : '/apple/rm/reqst/insertReqstIem.do',
			data : $("form[name='iemReqstFrom']").serialize(),
			dataType : "json",
			success : function(data) {
				if (data == 1){
					alert("완료되었습니다.");
					$("#iemReqstFrom").attr("action", "/apple/rm/reqst/reqstGroup.do").submit();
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
function selectReqstMain(){
	var action = "/apple/rm/reqst/reqstGroup.do";

	
	$("form[name='iemReqstFrom']").attr("action", action).submit();
}



</script>

 
<form name="iemReqstFrom" id="iemReqstFrom" method="post">
<input type="hidden" name="sysId" value="<c:out value="${sysId}"/>">
<input type="hidden" name="reqstIemType" id="reqstIemType" value="">
<input type="hidden" name="reqstGroupId" id="reqstGroupId" value="${groupMap.reqstGroupId }">
<c:if test="${empty groupMap }">
<input type="hidden" name="iemUseAt1" id="iemUseAt1" value="Y" >
<input type="hidden" name="iemUseAt2" id="iemUseAt2" value="N" >
<input type="hidden" name="iemUseAt3" id="iemUseAt3" value="N" >
<input type="hidden" name="iemUseAt4" id="iemUseAt4" value="N" >
<input type="hidden" name="iemUseAt5" id="iemUseAt5" value="N" >
</c:if>
<c:if test="${!empty groupMap }">
<input type="hidden" name="iemUseAt1" id="iemUseAt1" value="Y" >
<input type="hidden" name="iemUseAt2" id="iemUseAt2" value="${groupMap.iemUseAt2 }" >
<input type="hidden" name="iemUseAt3" id="iemUseAt3" value="${groupMap.iemUseAt3 }" >
<input type="hidden" name="iemUseAt4" id="iemUseAt4" value="${groupMap.iemUseAt4 }" >
<input type="hidden" name="iemUseAt5" id="iemUseAt5" value="${groupMap.iemUseAt5 }" >
</c:if>

<h4 class="tit1 mgt30">온라인 신청 그룹관리</h4>
<table class="detail_tb">
	<colgroup>
		<col style="width: 20%">
		<col style="width: 80%">
	</colgroup>
	<tbody>
		<tr>
			<th>그룹제목</th>
			<td><input type="text" name="reqstGroupTitle" id ="reqstGroupTitle" value="${groupMap.reqstGroupTitle }"></td>
		</tr>
		<tr class="iem01">
			<th scope="row">개인정보 수집 목적</th>
			<td>
			<input type="text" name="colctPuprs" id="colctPuprs" class="iemUseAt" style="width: 50%" value="${groupMap.colctPuprs }" placeholder="ex) 온라인 신청자 현황 관리 및 온라인 신청관련 안내">
			</td>
		</tr>	
		<tr>
		<th scope="row">개인정보 수집 항목
		<br><span style="color:blue;">* 아이디, 이름은 자동수집됩니다.</span></th>
			<td>
			<input type="checkbox" class="reqstCk" name="iemUse2" <c:if test="${groupMap.iemUseAt2 eq 'Y'}">checked</c:if> data-id="2">연락처
			<input type="checkbox" class="reqstCk" name="iemUse3" <c:if test="${groupMap.iemUseAt3 eq 'Y'}">checked</c:if> data-id="3">이메일
			<input type="checkbox" class="reqstCk" name="iemUse4"  <c:if test="${groupMap.iemUseAt4 eq 'Y'}">checked</c:if> data-id="4">기타1(직접설정)
			<input type="checkbox" class="reqstCk" name="iemUse5"  <c:if test="${groupMap.iemUseAt5 eq 'Y'}">checked</c:if> data-id="5">기타2(직접설정)
			</td>
		</tr>
		<tr class="iem04 iem">
			<th scope="row">기타1 제목</th>
			<td class="font_b">
			<input type="text" name="etc1" id="etc1"  style="width: 50%"   class="iemUseAt" value="${groupMap.etc1 }">
			</td>
		</tr>
		<tr class="iem05 iem">
			<th scope="row">기타2 제목</th>
			<td class="font_b">
			<input type="text" name="etc2" id="etc2"   style="width: 50%"  class="iemUseAt" value="${groupMap.etc2 }">
			</td>
		</tr>
		<tr class="iem01 ">
			<th scope="row">개인정보 보유 및 이용기간</th>
			<td>
<!-- 			<input type="text" name="reqstIemCn02" id="reqstIemCn02" class="iemUseAt" style="width: 50%" placeholder="ex) 신청 강의 종료시까지"> -->
			<input type="text" name="holdPd" id="holdPd" class="iemUseAt" style="width: 50%"  value="${groupMap.holdPd }"  placeholder="ex) 신청 강의 종료시까지">
			</td>
		</tr>
		<tr >
			<th scope="row">다중 신청 여부</th>
			<td>
			<input type="radio" name="reqstMulit" id="reqstMulit1" value="Y" <c:if test="${groupMap.reqstMulit eq 'Y'}">checked</c:if>>사용
			&nbsp;&nbsp;<input type="radio" name="reqstMulit" id="reqstMulit2" <c:if test="${groupMap.reqstMulit eq 'N'}">checked</c:if> value="N">미사용
			</td>
		</tr>				
		
		
	</tbody>
</table>
</form>

<div class="ac mgt10">
	<c:if test="${empty groupMap}">
	<button class="btn btn_blue" id="insertReqstIem" data-id="insert" type="button" title="등록">등록</button>
	</c:if>
	<c:if test="${!empty groupMap }">
	<button class="btn btn_blue" id="insertReqstIem" data-id="update" type="button" title="수정">수정</button>
	</c:if>
	<button class="btn btn_dark " onclick="javascript:selectReqstMain();" type="button" title="취소">취소</button>
</div>
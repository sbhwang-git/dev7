<%//미사용기능 %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>

<c:set var="registerNm" value="수정"/>
<c:if test="${registerType eq 'insert' }">
	<c:set var="registerNm" value="등록"/>
</c:if>

<h4 class="tit1 mgt30">이용약관 <c:out value='${registerNm}'/></h4>

<!-- 디테일Table -->
<form name="licenseForm" id="licenseForm" >
<input type="hidden" name="sysId" value="<c:out value='${sysInfo.sysId}'/>" />
<input type="hidden" name="registerType" value="<c:out value='${registerType}'/>" />
<c:if test="${registerType eq 'update'}">
	<input type="hidden" name="detailInfoSn" value="<c:out value='${nttInfo.detailInfoSn}'/>" />
</c:if>
	<table class="detail_tb">
		<colgroup>
			<col style="width: 20%">
			<col style="width: 80%">
		</colgroup>
		<tbody>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>학교명</th>
				<td class="font_b"><input type="text" name="detailInfo01" id="detailInfo01" value="<c:out value='${sysInfo.sysNm}'/>" size="50" maxlength="50" readonly/></td>
			</tr>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>주소</th>
				<td class="font_b"><input type="text" name="detailInfo02" id="detailInfo02" value="<c:out value='${nttInfo.detailInfo02}'/>" size="100" maxlength="250" /></td>
			</tr>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>문의전화</th>
				<td class="font_b"><input type="text" name="detailInfo03" id="detailInfo03" value="<c:out value='${nttInfo.detailInfo03}'/>" size="50" maxlength="50" /></td>
			</tr>
		</tbody>
	</table>
</form>

<div class="ar mgt20">
	<c:choose>
		<c:when test="${registerType eq 'insert' }">
			<button type="button" title="등록" class="btn btn_blue btn_insert">등록</button>
		</c:when>
		<c:otherwise>
			<button type="button" title="수정" class="btn btn_blue btn_update">수정</button>
		</c:otherwise>
	</c:choose>
	<button type="button" id="cancelBtn" title="취소" class="btn btn_dark" onclick="goList()">취소</button>
</div>

<script>
	//입력(등록)
	$(".btn_insert").click(function(){
		
		if($("#detailInfo02").val() == "") {
			alert("주소를 입력해주세요.");
			$("#detailInfo02").focus();
			return;
		}
		if($("#detailInfo03").val() == "") {
			alert("전화번호를 입력해주세요.");
			$("#detailInfo03").focus();
			return;
		}
		
		if(!confirm("등록하시겠습니까?")){
			return;
		}
			
		$.ajax({
			url : "/apple/ce/commonsLicenseInfo/insertCivocompinfoSysInfo.do",
			type: "POST",
			data: $("#licenseForm").serialize(),
			dataType :"JSON",
			success:function(result){
				if(result == 'Y'){
					alert("등록이 완료되었습니다.");
					//goList();
					goView();
				}else{
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			},
			error: function(xhr,status, error){
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	});
	
	//수정
	$(".btn_update").click(function(){
		if($("#detailInfo02").val() == "") {
			alert("주소를 입력해주세요.");
			$("#detailInfo02").focus();
			return;
		}
		if($("#detailInfo03").val() == "") {
			alert("전화번호를 입력해주세요.");
			$("#detailInfo03").focus();
			return;
		}
		
		if(!confirm("수정하시겠습니까?")){
			return;
		}
			
		$.ajax({
			url : "/apple/ce/commonsLicenseInfo/updateCivocompinfoSysInfo.do",
			type: "POST",
			data: $("#licenseForm").serialize(),
			dataType :"JSON",
			success:function(result){
				if(result == 'Y'){
					alert("수정이 완료되었습니다.");
					//goList();
					goView();
				}else{
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			},
			error: function(xhr,status, error){
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	});
	
	function goList(){
		$('#licenseForm').attr('action','/apple/ap/selectCivocompinfoSysList.do').submit();
	}
	
	function goView(){
		$('#licenseForm').attr('action','/apple/ce/commonsLicenseInfo/selectCivocompinfoSysInfo.do').submit();
	}
	
</script>

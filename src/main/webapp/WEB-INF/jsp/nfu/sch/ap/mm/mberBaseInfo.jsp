<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script src="/js/sch/calendar.js"></script>
<script type="text/javascript">
$(document).ready(function(){
	var mberTy_val = $("#mber_ty").val();
	$("#modMberTy").val(mberTy_val).attr("selected", "selected");
});
</script>

	<!-- 콘텐츠 -->
	<form method="post" name="mberBaseForm" id="mberBaseForm">
	 <input type="hidden" name="mberId" id="mberId" value="<c:out value="${mberInfo.mberId}"/>" />
	 <input type="hidden" name="mberNm" id="mberNm" value="<c:out value="${mberInfo.mberNm}"/>" />
	 <input type="hidden" name="mbtlnum" id="mbtlnum" value="<c:out value="${mberInfo.mbtlnum}"/>" />
											
	<!-- 셀렉트table -->
	<h4 class="tit1">회원정보 조회</h4>
	<h6 class="tit2 mgt20">회원정보</h6>
	
	<table class="basic_tb">
		<colgroup>
			<col style="width: 20%">
			<col style="width: 80%">
		</colgroup>						
		<tbody>
			<tr>									
				<th scope="row">아이디</th>
				<td><strong><c:out value="${mberInfo.mberId}"/></strong></td>
			</tr>
			<tr>
				<th>이름</th>
				<td><strong><c:out value="${mberInfo.mberNm}"/></strong></td>
			</tr>
			<tr>
				<th>휴대폰 번호</th>
				<td><c:out value="${mberInfo.mbtlnum}"/></td>
			</tr>
			<tr>									
				<th>전화번호</th>
				<td><c:out value="${mberInfo.telno}"/></td>
			</tr>
			<tr>
				<th>이메일</th>
				<td><c:out value="${mberInfo.email}"/></td>
			</tr>
			<tr>
				<th>가입일</th>
				<td><c:out value="${mberInfo.creatDt}"/></td>
			</tr>
		</tbody>
	</table>
	</form>				
					
	<!-- //셀렉트table -->
	<div class="ar mgt40">
		<button class="btn btn_red" type="button" onclick="javascript:updateAction('delete')">삭제</button>
		<button class="btn btn_dark" type="button" onclick="javascript:updateAction('list')">목록</button>
	</div>									

<c:if test="${realServerAt eq 'N'}">
<h6 class="tit2 mgt20">비밀번호 초기화</h6>
<form method="post" name="passwordInitlForm" id="passwordInitlForm">
<input type="hidden" name="mberId" value="<c:out value="${paramMap.mberId}"/>" />

	<table class="basic_tb">
			<colgroup>
				<col style="width: 20%;">
				<col style="width: 80%;">
				<col>
			</colgroup>
			<tbody>
				<tr>
					<th scope="col">신규 비밀번호</th>
					<td scope="col">
					<input type="password" class="input_250" name="newPassword" id="password1" value="" />&nbsp;
					<span class="ess_itm">*</span><strong>반드시 영문과 숫자, 특수문자를 혼합하여 9~16자 입력해주시기 바랍니다.</strong>
					</td>
				</tr>
				<tr>
					<th scope="col">신규 비밀번호 확인</th>
					<td scope="col">
					<input type="password" class="input_250" id="password2" value="" />
					<span class="ess_itm">*</span><strong>입력한 신규 비밀번호를 다시 입력해주세요.</strong>
					</td>
				</tr>
			</tbody>
		</table>
		
</form>

<div class="ar mgt20">
	<a href="javascript:" class="btn btn_yellow" id="initlBtn" >비밀번호 초기화</a>
</div>
</c:if>

<form id="searchForm" name="searchForm" method="post">
<input type="hidden" name="sysId" value="<c:out value="${mbMap.sysId }"/>"/>
<input type="hidden" name="sysSize" value="<c:out value="${mbMap.sysSize }"/>"/>
<input type="hidden" name="srchTy" value="<c:out value="${mbMap.srchTy }"/>">
<input type="hidden" name="pageIndex" value="<c:out value="${mbMap.pageIndex }"/>">
<input type="hidden" name="inpSrchwrd" value="<c:out value="${mbMap.inpSrchwrd }"/>">
</form>
		

<!-- //콘텐츠 -->
<script type="text/javascript">
	
	//페이지 이동 
	function updateAction(act) {

		if ( act == "list" ){
			$("#searchForm").attr('action', '/apple/mm/mber/selectAllMberList.do').submit();
			
		} else {
			
			if (!confirm("회원을 삭제시키겠습니까?\n삭제 할 경우, 회원과 관련된 정보는 모두 삭제됩니다.")) return;
			
			$.ajax({
				type : "POST",
				datatype : "json",
				data : $("#mberBaseForm").serialize(),
				url : "/apple/mm/mber/deleteMberInfo.do",
				success : function(result) {
					var result = JSON.parse(result);
					if (result.resultAt == 'Y') {
						alert("완료되었습니다.");
						$("#searchForm").attr('action', '/apple/mm/mber/selectAllMberList.do').submit();

					} else {
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");1
					}

				},
				error : function(data) {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
			});
			
			
		}
	}
	
	<c:if test="${realServerAt eq 'N'}">
	//비밀번호 초기화
	$(document).on('click','#initlBtn',function(){
		var pw1 = $("#password1").val();
		var pw2 = $("#password2").val();
		var mberId = $("#mberId").val();
		
		if ( pw1 == "" ) {
			 alert("비밀번호를 입력해주세요.");
			 $("#password1").focus();
			 return;
		}
		
		if ( pw2 == "" ) {
			 alert("비밀번호를 한번 더 입력해주세요.");
			 $("#password2").focus();
			 return;
		}
		
		if( pw1.indexOf(mberId) > -1 ) {
			alert("비밀번호에 아이디가 포함되어 있습니다.");
			$("#password1").val("");
			$("#password2").val("");
			$("#password1").focus();
			return;
		}
		
		//비밀번호 정규식 체크
		var chkPw = /^(?=.*[a-zA-Z])(?=.*[!@#$%^*+=-])(?=.*[0-9]).{9,16}/;
		if( !chkPw.test(pw1) ){
			alert("숫자와 영문자 특수문자 조합으로 9~16 자리를 사용해야 합니다.");
			$("#password1").val("");
			$("#password2").val("");
			$("#password1").focus();
			return;
		}
		
		if ( pw1 != pw2 ) {
			 alert("입력한 비밀번호가 일치하지 않습니다.");
			 $("#password2").focus(); 
			 return;
		}
		
		if (!confirm("비밀번호를 초기화 하시겠습니까?")) return;
		
		$.ajax({
			type : "POST",
			datatype : "json",
			data : $("#passwordInitlForm").serialize(),
			url : "/apple/mm/mber/initlPasswordInfo.do",
			success : function(result) {
				var result = JSON.parse(result);
				if (result.resultAt == 'Y') {
					alert("완료되었습니다.");
					$("#password1").attr('readOnly',true);
					$("#password2").attr('readOnly',true);
					$("#searchForm").attr('action', '/apple/mm/mber/selectAllMberList.do').submit();

				} else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}

			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
		
			
	});
	</c:if>
	
</script>
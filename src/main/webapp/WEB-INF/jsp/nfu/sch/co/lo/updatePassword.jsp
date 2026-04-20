<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>


<link type="text/css" rel="stylesheet" href="/css/sch/co/na/font.css">
<link type="text/css" rel="stylesheet" href="/css/sch/co/sb/member.css">

<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
<c:if test="${empty sessionScope[loginInfo]}">
	<script>
		alert("로그인이 필요한 메뉴입니다.");
		location.href = "/${ctx}/main.do";
	</script>
</c:if>
<style>
#sideContent {width: 0px;}
#subContent { position: relative; margin: 0 0 100px 0px; }
</style>

		<!-- 서브콘텐츠 -->
		<div class="idpw_wrap_main">
			<form method="post" name="updatePasswordForm" id="updatePasswordForm">
			<input type="hidden" name="mberId" id = "mberId" value="<c:out value="${userInfo.mberId }"/>"/>
				<h2 class="tit">홈페이지 비밀번호 변경</h2>
				<p class="txt_con">개인정보 보호을 위해 주기적으로 비밀번호를 변경해주세요.</p>
				<div class="boxType2">					
					<div class="inform_tbl">
						<table>
							<colgroup>
								<col style="width:30%">
								<col style="width:70%">
							</colgroup>
							<caption>홈페이지 비밀번호 변경</caption>
							<tbody>
								<tr>
									<th scope="row"><label for="new_pw" class="required">현재 비밀번호</label></th>
									<td><input type="password" name="oriPassword" class="frm_input" id="oriPassword" autocomplete="off"></td>
								</tr>
								<tr>
									<th scope="row"><label for="new_pw" class="required">새 비밀번호</label></th>
									<td><input type="password" name="newPassword" class="frm_input" id="password1" autocomplete="off"></td>
								</tr>
								<tr>
									<th scope="row"><label for="new_pw2" class="required">새 비밀번호 확인</label></th>
									<td><input type="password" name="new_pw2" class="frm_input" id="password2" autocomplete="off"></td>
								</tr>
							</tbody>
						</table>
						<div class="pdt5 pdl10" style="font-size:15px;">※ 비밀번호 변경시 영문, 숫자, 특수문자를 조합하여 9~16 자리 이내로 작성하여 주시기 바랍니다.</div>	
					</div>

					<div class="btn_st1 mgt30">
						<button class="btn_white" id="mainBtn" type="button"><span>돌아가기</span></button>
						<button class="btn_black" id="updateBtn" type="button"><span>비밀번호 변경</span></button>
					</div>
				</div>
			 </form>
		 </div>
		 <!-- //서브콘텐츠 -->

<script type="text/javascript">

	$(document).ready(function(){
		$("#oriPassword").focus();
		if($("#pageTitle").text() == null || $("#pageTitle").text() == ""){
			$('#pageTitle').text("비밀번호변경");
		}
		
	});

	//다음에 변경하기 
	$(document).on("click","#mainBtn",function(){
		$('#updatePasswordForm').attr('action', "/${ctx}/main.do").submit();
		
	});
	
	//비밀번호 변경하기
	$(document).on("click","#updateBtn",function(){
		var mberId = $("#mberId").val();
		var oriPw = $("#oriPassword").val();
		var pw1 = $("#password1").val();
		var pw2 = $("#password2").val();
		
		if ( oriPw == "" ) {
			 alert("비밀번호를 입력해주세요.");
			 $("#oriPassword").focus();
			 return;
		}
		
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
		
		if ( oriPw == pw1) {
			 alert("현재 비밀번호와 동일합니다.");
			 $("#password1").val();
			 $("#password1").focus();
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
		
		if (!confirm("비밀번호를 변경 하시겠습니까?")) return;
		
		$.ajax({
			type : "POST",
			datatype : "json",
			data : $("#updatePasswordForm").serialize(),
			url : "/<c:out value="${ctx }"/>/lo/login/updatePasswordInfo.do",
			success : function(result) {
				var result = JSON.parse(result);
				
				//비밀번호 변경 완료
				if ( result.resultAt == 'Y' ) {
					 alert("완료되었습니다.\n다시 로그인해 주세요.");
					 $("#updatePasswordForm").attr('action', '/<c:out value="${ctx}"/>/lo/login/loginPage.do').submit();
					
				//잘못된 현재 비밀번호
				} else if ( result.resultAt == 'N' ) {
					 alert("현재 비밀번호가 잘못되었습니다. 확인해주세요.");
					 $("#updatePasswordForm").attr('action', '/<c:out value="${ctx}"/>/lo/login/updatePasswordPage.do').submit();
				
				//기존 비밀번호와 현재 비밀번호 일치할 경우.
				} else if ( result.resultAt == 'E' ) {
					alert("현재 비밀번호와 신규 비밀번호가 동일합니다.\n새로운 비밀번호를 입력해주세요.");
					$(".required").val("");
					$("#oriPassword").focus();
					
				//비밀번호 변경 오류	
				} else {	 
				  alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}

			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
		
	});
	
</script>

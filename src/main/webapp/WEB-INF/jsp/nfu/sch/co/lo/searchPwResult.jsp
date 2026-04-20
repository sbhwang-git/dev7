<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<style>
.find_choice {
	font-family: "Gulim";
}
</style>

<!-- 서브콘텐츠 -->
<div class="idpw_find">
	<h3 class="id_find">비밀번호변경하기</h3>
	<c:if test="${empty reqMap.mberId }">
		<p class="find_choice search1">
			<strong>존재하지 않는 아이디입니다.</strong>
		</p>
		<p class="btn_st3 ta_c mgt20">
			<a href="/<c:out value="${ctx }"/>/main.do" class="blue login">취소</a> 
			<a href="/<c:out value="${ctx }"/>/lo/login/searchPwPage.do" class="blue">재시도</a>
		</p>
	</c:if>
	
	<c:if test="${!empty reqMap.mberId }">
		<form name="changePwForm" id="changePwForm">
			<input type="hidden" name="sysId" id="sysId" value="<c:out value="${ctx}"/>">
			<input type="hidden" name="mberId" id="mberId" value="<c:out value="${reqMap.mberId}"/>">
			<p class="find_choice search1">
				<strong>아이디</strong> <span> <c:out value="${reqMap.mberId}"/> </span>
			</p>
			<p class="find_choice search1">
				<strong>신규 비밀번호</strong>
				<span> <input type="password" id="mber_pw1" value="" style="width: 90px;"></span> 
			</p>
			<p class="find_choice search2">
				<strong>비밀번호 확인</strong> 
				<span><input type="password" id="mber_pw2" value="" style="width: 90px;"></span>
			</p>
		</form>
		<p class="btn_st3 ta_c mgt20">
			<a href="javascript:" class="blue login">취소</a>
			<a href="javascript:" class="blue changePw">비밀번호변경</a>
		</p>
	</c:if>
</div>
<!-- //서브콘텐츠 -->

<script type="text/javascript">
	//로그인
	$(document).on("click",".login",function(){
		location.href = "/<c:out value="${ctx}"/>/lo/login/loginPage.do";
	});

	//비밀번호변경
	$(document).on("click",".changePw",function(){
		var sysId = $("#sysId").val(); 
		var mberId = $("#mberId").val();
		//비밀번호 확인		
		var mber_pw1 = $("#mber_pw1").val();
		var mber_pw2 = $("#mber_pw2").val();
		var chkPw = /^(?=.*[a-zA-Z])(?=.*[!@#$%^*+=-])(?=.*[0-9]).{9,16}/;
		
		if(mber_pw1 == ""){
			alert("변경할 비밀번호를 입력해주세요.");
			return;
		}
		if(mber_pw2 == ""){
			alert("비밀번호를 한번더 입력해주세요");
			return;
		}

		if( mber_pw1 != mber_pw2){
			alert("비밀번호가 일치하지 않습니다.\n 확인해주세요.");
			return;
		}
		
		if(mber_pw1.search(mberId) > -1){
			alert("비밀번호에 아이디가 포함되었습니다.");
			return;
		}
		
		if( !chkPw.test(mber_pw1) ){
			 alert("숫자와 영문자 특수문자 조합으로 9~16 자리를 사용해야 합니다.");
			 return;
		}

		$("#mberPassword").val(mber_pw1);
		
		$.ajax({
			type: "POST",
			datatype:"json",
			data: {
				 mberId	   : mberId
				,mberPassword : mber_pw1
			},
			url: "/"+sysId+"/lo/login/updateMberPwInfo.do",
			success:function(data){ 
					alert("비밀번호가 변경되었습니다.\n 다시 로그인해 주세요");
					location.href = "/"+sysId+"/lo/login/loginPage.do";
			}
		});
		
	});
	</script>

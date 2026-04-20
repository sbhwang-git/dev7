<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>


<link type="text/css" rel="stylesheet" href="/css/sch/co/na/font.css">
<link type="text/css" rel="stylesheet" href="/css/sch/co/sb/member.css">

<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
<c:choose>
	<c:when test="${empty sessionScope[loginInfo]}">
		<script>
			alert("로그인이 필요한 메뉴입니다.");
			location.href = "/${ctx}/main.do";
		</script>
	</c:when>
	<c:otherwise>
		<script>
		location.href = "/<c:out value='${ctx}'/>/lo/login/updatePasswordPage.do";
		</script>
	</c:otherwise>
</c:choose>


<style>
#sideContent {width: 0px;}
#subContent { position: relative; margin: 0 0 100px 0px; }
</style>
	
<!-- 서브콘텐츠 -->

<div>
	<div class="pw_message">
		<div class="pw_mess_box">
			<dl>
				<dt>비밀번호 변경</dt>
				<dd>
					주기적인 비밀번호 변경으로 개인정보를 안전하게 보호하세요!<br>비밀번호는 3개월마다 변경하시는 것이
					안전합니다.
				</dd>
			</dl>
			
			<form method="post" name="updatePasswordForm" id="updatePasswordForm">
			</form>
			
			<div class="btn_st1 mgt30">
				<button class="btn_white" id="mainBtn"  type="button">
					<span>3개월 후 변경</span>
				</button>
				<button class="btn_black" id="changeBtn" type="button">
					<span>지금 변경</span>
				</button>
			</div>

		</div>
	</div>
</div>

<!-- //서브콘텐츠 -->

<script type="text/javascript">
	

	$(document).ready(function(){
		$("#oriPassword").focus();
		if($("#pageTitle").text() == null || $("#pageTitle").text() == ""){
			$('#pageTitle').text("비밀번호변경안내");
		}
		
	});
	

	//비밀번호 변경 페이지
	$(document).on("click","#changeBtn",function(){
		location.href = "/<c:out value='${ctx}'/>/lo/login/updatePasswordPage.do";
	});
	
	//다음에 변경하기
	$(document).on("click","#mainBtn",function(){
		$('#updatePasswordForm').attr('action', "/${ctx}/main.do").submit();
		
	});
</script>

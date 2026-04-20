<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<link type="text/css" rel="stylesheet" href="/css/sch/co/na/font.css">
<link type="text/css" rel="stylesheet" href="/css/sch/co/sb/member.css">

<script type="text/javascript">
	
	$(document).ready(function(){
		$('#pageTitle').text("회원가입");
		$('#sideContent h1').text("회원가입");
		alert("학교회원가입 승인 후 정상이용 가능합니다.");
		location.href = "${logoutLinkUrl}";
	});

	// BackSpace 키 방지 이벤트
    $(document).keydown(function(e){   
        if(e.target.nodeName != "INPUT" && e.target.nodeName != "TEXTAREA"){       
            if(e.keyCode === 8){
            	alert("이전페이지로 돌아갈 수 없습니다.");
            return;
            }
        }
    });
    window.history.forward(0);
    
</script>
	
<div class="joinCont">
	<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx}"/>">
		
	<!--//회원가입단계 -->

	<!-- s : 가입완료 -->
	<div class="join_wrap_main">
			<div class="boxType2">
				<h2>감사합니다.</h2>
				<p>회원가입 신청이 완료되었습니다.<br> <span>홈페이지 관리자의 승인이 필요하며, 승인대기 중에는 홈페이지 이용에 제약이 따를 수 있습니다.</span></p><br>
				
			<div class="btn_cert ac">
<!-- 				<button class="btn_black" id="loginBtn" type="button">
					<span>로그인</span>
				</button> -->
			</div>
		</div>
	</div>
	<!--// e : 가입완료 -->
</div>


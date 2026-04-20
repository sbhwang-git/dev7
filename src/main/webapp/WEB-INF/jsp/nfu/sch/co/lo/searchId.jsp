<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
								<!-- 서브콘텐츠 -->	
								<div class="idpw_find">
									<form name="searchIdForm" id="searchIdForm" method = "post">
									<input type ="hidden" name ="sysId" id = "sysId" value="<c:out value="${ctx}"/>">
									<input type="hidden" name="certiType" value="safe" />
									<h3 class="id_find">아이디 찾기</h3>
									<%--
									<p class="find_choice"><strong>회원구분</strong>
										<span>
											<input type="radio" name="id_find" id="id_find1" value="1" checked > <label for="id_find1">교직원</label>
											<input type="radio" name="id_find" id="id_find2" value="2"> <label for="id_find2">퇴직 교직원</label>
										</span>
									</p> 
									 --%>
									 </form>
									<p class="btn_st3 ta_c mgt20">
										<a href="#" class="blue_l phone">아이디 찾기(휴대폰 인증)</a>
										<a href="#" class="blue_l login">로그인</a>
									</p>
									
								</div>
								<!-- //서브콘텐츠 -->
                    	
<!-- 본인인증 FORM -->                    	
<form name="joinForm" id="joinForm" method="post" action="/<c:out value="${ctx}"/>/lo/login/searchId.do">
<input type="hidden" name="ciKey" />
<input type="hidden" name="mberNm" />
</form>

	<script type="text/javascript">
	//로그인 바로가기
	$(document).on("click",".login",function(){
		var sysId = $("#sysId").val(); 
		location.href = "/"+sysId+"/lo/login/loginPage.do";
	});
	
	// 본인인증 서비스
	$(document).on("click",".phone",function(){
		var sysId = $("#sysId").val(); 
		
		window.open('', 'safeCertiPop', 'width=500, height=550, top=100, left=100, fullscreen=no, menubar=no, status=no, toolbar=no, titlebar=yes, location=no, scrollbar=no');
		document.searchIdForm.action = "/"+sysId+"/lo/login/certiPage.do";
		document.searchIdForm.target = "safeCertiPop";
		document.searchIdForm.submit();
	});
	
	
		
	</script>

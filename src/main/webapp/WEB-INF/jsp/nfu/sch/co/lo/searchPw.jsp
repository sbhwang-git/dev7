<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
								<!-- 서브콘텐츠 -->	
								<div class="idpw_find">
  								<form name="searchForm" id="searchForm" method="post" action="/<c:out value="${sysId}"/>/lo/login/searchPw.do">
 									<input type="hidden" name="ciKey" />  
 									<input type="hidden" name="mberNm" />    
									<input type ="hidden" name ="sysId" id = "sysId" value="<c:out value="${ctx}"/>">
									<input type="hidden" name="certiType" value="safe" />
									<h3 class="id_find">비밀번호 찾기</h3>
									<p class="find_choice"><strong>회원구분</strong>
										<span>
											<input type="radio" name="id_find" id="id_find1" value="" checked > <label for="id_find1">교직원</label>
											<input type="radio" name="id_find" id="id_find2" value=""> <label for="id_find2">퇴직 교직원</label>
										</span>
									</p>
									<p class="find_choice search"><strong>아이디</strong>
										<span>
											<input type="text" name="mberId" value=""  style="width:200px" />
										</span>
									</p>
									
									 
									<p class="btn_st3 ta_c mgt20">
										<a href="#" class="blue_l phone">비밀번호 찾기(휴대폰 인증)</a>
									</p>
								</form>	
								</div>
								<!-- //서브콘텐츠 -->
								
								<form name="joinForm" id="joinForm" method="post" action="/<c:out value="${sysId}"/>/lo/login/searchPw.do">
 									<input type="hidden" name="ciKey" />  
 									<input type="hidden" name="mberNm" />    
									<input type ="hidden" name ="sysId" id = "sysId" value="<c:out value="${ctx}"/>" />
									<input type ="hidden" name ="mberId" id = "mberId" />
								</form>

	<script type="text/javascript">
	//공인인증서 찾기
	$(document).on("click",".ogcr",function(){
	});
	
	//휴대폰 본인인증 찾기
	$(document).on("click",".phone",function(){
		var sysId = $("#sysId").val(); 
		
		var forms = document.searchForm;
		if(forms.mberId.value == ""){
			alert("아이디를 입력해주세요."	);
			return;
		}
		
		
		
		window.open('', 'safeCertiPop', 'width=500, height=550, top=100, left=100, fullscreen=no, menubar=no, status=no, toolbar=no, titlebar=yes, location=no, scrollbar=no');
		document.searchForm.action = "/"+sysId+"/lo/login/certiPage.do";
		document.searchForm.target = "safeCertiPop";
		document.searchForm.submit();
	});
	
	
	//아이디찾기 바로가기
	$(document).on("click",".searchId",function(){
		var sysId = $("#sysId").val(); 
		location.href = "/"+sysId+"/lo/login/searchIdPage.do";
	});
	//로그인 바로가기
	$(document).on("click",".login",function(){
		var sysId = $("#sysId").val(); 
		location.href = "/"+sysId+"/lo/login/loginPage.do";
	});
	</script>

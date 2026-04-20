<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- 서브콘텐츠 -->

<!--승인대기 회원 카운트 수 표시 -->
<link rel="stylesheet" href="/css/sch/co/lo/common.css" media="all">
<style>
#sideContent {width: 0px;}
#subContent { position: relative; margin: 0 0 100px 0px; }
</style>

<div class="alert" id="confmViewDiv" style="display: none;">
	<div class="top_bar copy">
		<h3>알림!</h3>
		<p>
			<a href="javascript:" class='b-close'><img src="/images/sch/co/lo/cancel.png" alt=""></a>
		</p>
	</div>
	<div class="login copy">
		<p class="user_img">
			<img src="/images/sch/co/lo/user.png" alt="">
		</p>
		<p class="user_txt" id='confmViewDivCnt'></p>
	</div>
</div>

<!-- 타시도/퇴직교직원, 모바일 교직원용 -->
<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />

<c:if test="${empty sessionScope[loginInfo]}">
<div class="login_box">
	<div class="login_wrap_main">
		<form name="login_form" id="login_form" method="POST">
		<input type="hidden" id="sessionInfo" name="sessionInfo" value=""/>
		<input type="hidden" name="agreAt" id="agreAt" value="">
		<input type="hidden" name="sysId" id="sysId" value="<c:out value="${ctx}"/>">
		<input type="hidden" name="loginType" value="2" />
		
		<div class="login_box_01">
			<div class="tab">
				<ul>
					<li class="on common_font_weight_bold">회원</li>
					<li></li>	
				</ul>
			</div>	
			<div class="inner login_form ">
				<fieldset>
				<legend>회원 정보입력</legend>
				<dl>
					<dt class="hid"><label for="dgtlMmbrId">아이디</label></dt>
					<dd><input class="common_imemode_inactive" title="아이디를 입력해 주세요." id="mberId" name="mberId" type="text" maxlength="12" placeholder="아이디" value="" onkeypress="onNextFocus('mberPassword');"></dd>
					<dt class="hid"><label for="pswde">비밀번호</label></dt>
					<dd><input class="common_imemode_inactive" title="비밀번호를 입력해 주세요." id="mberPassword" name="mberPassword" type="password" maxlength="20" placeholder="비밀번호" value=""></dd>
				</dl>
				<button class="btn_submit" type="button" onclick="javascript:login();"><span>로그인</span></button>
				</fieldset>
			</div>
		</div>
		         
		</form>
	</div>
</div>
</c:if>



<script type="text/javascript">
	$(document).ready(function(){
		$("#mberId").focus();
		if($("#pageTitle").text() == null || $("#pageTitle").text() == ""){
			$('#pageTitle').text("로그인");
		}
		
	});


	
	//로그인 function
	function login(){
		
		var sysId = $("#sysId").val(); 
	    var mberId = $("#mberId").val();
	    var mberPassword = $("#mberPassword").val();
	    
		if( mberId == "" ){
			alert("아이디를 입력해주세요");
			$("#mberId").focus();
			return
		}
		
		if( mberPassword == ""){
			alert("비밀번호를 입력해주세요");
			$("#mberPassword").focus();
			return
		}
		
		var data = $("#login_form").serialize();
		
		$.ajax({
				type: "POST",
				dataType:"json",
				data: data,
				url: "/"+sysId+"/lo/login/login.do",
				//url: "/school/lo/login/login.do",
				/* headers: {
			        "X-Requested-With": "XMLHttpRequest"  // Ajax 요청임을 명시
			    }, */
				success:function(data){
					//data = JSON.parse(data);
					
					//회원정보 없음
					if ( data.result == "N" ){
						 alert("아이디와 비밀번호를 확인해주세요.");
					}
					
					//본인인증 정보 체크
					if ( data.result == "C" ){
						 alert("회원정보에 본인인증정보가 누락되어 본인인증 등록페이지로 이동합니다.\n본인인증은 최초1회만 등록하시면 됩니다.");
						 $('#checkStr').val(data.checkStr);
						 $("#login_form").attr('action','/<c:out value='${ctx}'/>/sb/sbscrb/insertSbscrbPinPage.do').submit();
					}
					
					//회원 승인 대기중
					if ( data.result == "W" ){
						  location.href = "/"+sysId+"/main.do";
					}
					
					//해당 홈페이지 외 가입정보 존재
					if ( data.result == "NM" ){
						 
						 //개인정보 동의 여부 체크
						 if ( data.agreCnt > 0) {
							  $("#agreAt").val('N');
							  $("#login_form").attr('action','/<c:out value='${ctx}'/>/sb/sbscrb/indvdlinfoAgerPage.do').submit();
						
						 //비밀번호 변경 주기 체크
						 }/*  else if ( data.cpmCnt == 0 ) {
							 location.href = "/"+sysId+"/lo/login/updatePasswordAlert.do";
							 
						 } */					
					     // 리턴페이지가 존재할 경우 전환
					     else if(data.authReturnUrl != null && data.authReturnUrl != ""){
							location.href = data.authReturnUrl; 
						 } else {
							 location.href = "/"+sysId+"/main.do";	 
						 }
					}
					
					//해당 홈페이지 가입 확인
					if ( data.result == "Y" ){
						 
						 //학급홈페이지 승인 대기자 수 
						 clas = data.clasCntInfo;
						 
						 //학년코드
						 clasGradeCode = data.clasGradeCode;
						 
						 //회원 승인 대기자 수 체크 ( 관리자 )
						 if ( data.mberCnt > 0 ) {
// 							  alertMberCnt( data.mberCnt , clas, clasGradeCode, data.agreCnt, data.cpmCnt );	 
							 location.href = "/"+sysId+"/main.do"; 
						 } else {
							 
							 //개인정보 동의 여부 체크
							 if ( data.agreCnt > 0 ) {
								  $("#agreAt").val('N');
								  $("#login_form").attr('action','/<c:out value='${ctx}'/>/sb/sbscrb/indvdlinfoAgerPage.do').submit();
									 
							 //비밀번호 변경주기 체크	  
							 }/*  else if ( data.cpmCnt == 0 ) { 
								  location.href = "/"+sysId+"/lo/login/updatePasswordAlert.do";
								  
							 } */ 
							 // 리턴페이지가 존재할 경우 전환
						     else if(data.authReturnUrl != null && data.authReturnUrl != ""){
								location.href = data.authReturnUrl; 
							 } else {
								  location.href = "/"+sysId+"/main.do"; 
							 }
							 
							  	 
						 }
					}
					
		   		},
		   	    error: function(xhr, status, error) {
		   	    	alert("처리중 오류가 발생했습니다. 관리자에게 문의하세요.")
		   	    }
			});
		
		
	};
	
	//회원 승인 대기 수 알림 ( 승인대기 회원, 학급홈페이지 승인대기정보, 학년코드, 개인정보동의여부, 비밀번호 변경 여부)
	function alertMberCnt( mberCnt, clas, clasGradeCode, agreCnt, cpmCnt){
			
			if ( mberCnt > 0 ) {
				
			var addHtmlCnt ="<strong>승인 대기 회원은 <strong>&nbsp;<strong style='font-size:20px;'>"+mberCnt+"명<br></strong>";
			$.each(clas, function(i, item) { 
				if (item.clasCnt != 0) {
					$.each(clasGradeCode, function(i, grade) {
						if (grade.cmmnDetailCode == item.clasGradeCode) {
							addHtmlCnt += grade.cmmnDetailCodeNm;
						}
					})
				
					addHtmlCnt += "&nbsp;"+item.clasHmpgNm+"반&nbsp;<strong style='font-size:20px;'>"+item.clasCnt+"명</strong><br>";
				}
			})
			addHtmlCnt +="입니다.";
			
			var windowWidth = $( window ).width();
			
			//모바일
			if(windowWidth < 500) {
				var addHtmlCnt ="승인 대기 회원은 "+mberCnt+"명\n";
				$.each(clas, function(i, item) { 
					if (item.clasCnt != 0) {
						$.each(clasGradeCode, function(i, grade) {
							if (grade.cmmnDetailCode == item.clasGradeCode) {
								addHtmlCnt += grade.cmmnDetailCodeNm;
							}
						})
						addHtmlCnt += " "+item.clasHmpgNm+"반 "+item.clasCnt+"명\n";
					}
				})
				addHtmlCnt +=" 입니다.";
				alert(addHtmlCnt);
			
			//윈도우
			} else {
				
				$('#confmViewDivCnt').html(addHtmlCnt);
				
				$('#confmViewDiv').bPopup({
					modalClose : false,
					opacity : 0.3,
					speed : 450,
	 				autoClose : 1800,
	 				followSpeed: 1500,
					transition: 'slideDown',
					transitionClose: 'slideBack',
					positionStyle: 'fixed',
					onClose:function(){
						
						//개인정보 동의 여부 체크
						 if ( agreCnt > 0 ) {
							  $("#agreAt").val('N');
							  $("#login_form").attr('action','/<c:out value='${ctx}'/>/sb/sbscrb/indvdlinfoAgerPage.do').submit();
								 
						 //비밀번호 변경주기 체크	  
						 } /* else if ( cpmCnt == 0 ) { 
							  location.href = "/<c:out value='${ctx}'/>/lo/login/updatePasswordAlert.do";
							  
						 } */ 
						 // 리턴페이지가 존재할 경우 전환
					     else if(data.authReturnUrl != null && data.authReturnUrl != ""){
							location.href = data.authReturnUrl; 
						 }
					     else {
							  location.href = "/<c:out value='${ctx}'/>/main.do"; 
						 }
					 }
				
					
				});
				
				// 닫기
				$(".b-close").click(function(){
					$('#confmViewDiv').bPopup().close();
				});
				
			}
		}
			
	}
	
	//로그아웃
	$(document).on("click",".logout",function(){
		var sysId = $("#sysId").val(); 
		if(!confirm("로그아웃 하시겠습니까?")) return;
		location.href = "/"+sysId+"/lo/login/logout.do";
	});
	
	//아이디찾기
	$(document).on("click",".id_search",function(){
		var sysId = $("#sysId").val(); 
		location.href = "/"+sysId+"/lo/login/searchIdPage.do";
	});
	
	//비밀번호찾기
	$(document).on("click",".pw_search",function(){
		var sysId = $("#sysId").val(); 
		location.href = "/"+sysId+"/lo/login/searchPwPage.do";
	});
	
	//비밀번호변경
	$(document).on("click",".updatePw",function(){
		var sysId = $("#sysId").val(); 
		location.href = "/"+sysId+"/lo/login/searchPw.do";
	});
	
	//회원정보 확인/수정
	$(document).on("click",".updateMberbtn",function(){
		var sysId = $("#sysId").val(); 
		location.href = "/"+sysId+"/sb/sbscrb/selectSbscrbInfo.do";
	});
	
</script>
	
	

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<link type="text/css" rel="stylesheet" href="/css/sch/co/na/font.css">
<link type="text/css" rel="stylesheet" href="/css/sch/co/sb/member.css">

<script>
	$(document).ready(function(){
		if($('#pageTitle').text() == null || $('#pageTitle').text() == ""){
			$('#pageTitle').text("개인정보동의");
		}
	});
</script>

<!-- 03 회원가입 : 회원정보입력 -->
<div class="join_wrap_main">
	<!--//회원가입단계 -->

	<form id="indvdlinfoAgreForm" name="indvdlinfoAgreForm" method="POST">
		<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx }"/>">
		<input type="hidden" id="mberId" name="mberId" value="<c:out value="${mberInfo.mberId }"/>">
		
		<!-- 01 회원가입 : 약관동의 -->
		<!-- 회원가입단계 -->
		<div class="step">
			<ul class="othinst">
				<li class="on">01 약관동의<span class="bar"></span></li>
				<li>02 회원정보 입력<span class="bar"></span></li>
			</ul>
		</div>
		
		<h2 class="tit ">약관동의</h2>
				<p class="txt_con">아래 이용약관 및 개인정보활용을 읽고 동의해 주세요.</p>
				<div class="boxType1">
					<p class="chk_all">
						<span class="input_chk">
							<input id="chk_all" class="agr_Allchk" type="checkbox">
							<label for="chk_all">이용약관 및 개인정보 보호정책에 모두 동의합니다.</label>
						</span>
					</p>
					<ul class="clause_ul">
						<li>
							<span class="input_chk">
								<input name="" id="chk_1" type="checkbox" class="agr_chk">
								<label for="chk_1">이용약관 동의</label>
							</span>
							<div class="terms_box">
								<div class="article">
									<h3>제 1 조 (목적)</h3>
									<p>이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의</p>
								</div>
							</div>
						</li>
						<li class="mgt30">
							<span class="input_chk">
								<input name="" id="chk_2" type="checkbox" class="agr_chk">
								<label for="chk_2">개인정보 보호정책 동의</label>
							</span>
							<div class="terms_box">
								<div class="article">
									<h3 class="article__title">제 1 조 (목적)</h3>
									<p class="article__text">이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의이용약관 동의</p>
								</div>
							</div>
						</li>
					</ul>
				</div>

			<p class="btn_cert ac">
			  <c:if test="${empty sbMap.agreAt}">
			  	<button  type="button" id = "nextBtn" class="btn_black">다음</button>
			  </c:if>
			  
			  <c:if test="${!empty sbMap.agreAt && sbMap.agreAt eq 'N'}">
				<button  type="button" id = "updtBtn" class="btn_black">완료</button> 
			   </c:if>
				
				<button  type="button" class="btn_white cancelBtn">취소</button>
			</p>
	</form>
</div>

<script type="text/javascript">

	//다음단계
	$(document).on("click", "#nextBtn", function() {
		
		var chk_length = $('input:checkbox[class="agr_chk"]:checked').length
		if (chk_length != 2) {
			alert("모두 동의해주셔야 가입이 가능합니다.");
			return;
		}
		location.href = "/<c:out value="${ctx }"/>/sb/sbscrb/insertMberTyPage.do";
		
	});

	//전체동의
	$(document).on("click", ".agr_Allchk", function() {

		//전체 선택 헤제
		if ($(".agr_Allchk").prop("checked")) {
			$("input[type=checkbox]").prop("checked", true);
		}
		//전체 선택 
		else {
			$("input[type=checkbox]").prop("checked", false);
		}
		
	});

	//취소
	$(document).on("click", ".cancelBtn", function() {
		location.href = "/<c:out value="${ctx }"/>/lo/login/loginPage.do";
	});
	
	//완료
	$(document).on("click", "#updtBtn", function() {
		
		var chk_length = $('input:checkbox[class="agr_chk"]:checked').length
		if (chk_length != 4) {
			alert("모두 동의해주셔야 가입이 가능합니다.");
			return;
		}
		
		$.ajax({
			type : "post",
			url : "/<c:out value="${ctx }"/>/sb/sbscrb/insertAgreAt.do",
			data : { 
				sysId : $("#sysId").val(),
				mberId : $("#mberId").val()
			},
			success : function(data) {
				var result = JSON.parse(data);
				if ( result.resultAt == 'Y' ) {
						alert("완료되었습니다.");
						location.href="/<c:out value="${ctx }"/>/main.do";
				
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

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="ko">
	<head>
		<meta charset="utf-8">
		<meta http-equiv="X-UA-Compatible" content="IE=edge">
		<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">
		
		<link href="/css/sch/ad/qr/common.css" rel="stylesheet">
		<link href="/css/sch/ad/qr/style.css" rel="stylesheet">
		<link href="/css/sch/web/common/common_style.css" rel="stylesheet">
		<link href="/css/sch/web/common/common.css" rel="stylesheet">
		<link href="/css/sch/web/common/webfont.css" rel="stylesheet">
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
				<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
		
<c:if test="${empty sessionScope[loginInfo]}">
	<script>
		$(document).ready(function(){
			alert("로그인후 만족도 조사가 가능합니다.");
			location.href = "/${ctx}/main.do";
		});
	</script>
</c:if>
		<script type="text/javascript">
		
		function qestnarInsert (){
			
			var chk1 = $("[name='answer1']").is(":checked"); 
			var chk2 = $("[name='answer2']").is(":checked");
			var chk3 = $("[name='answer3']").is(":checked");
			var chk4 = $("[name='answer4']").is(":checked");
			var chk5 = $("[name='answer5']").is(":checked");
			var chk6 = $("[name='answer6']").is(":checked");
			var chk7 = $("[name='answer7']").is(":checked");
			var chk8 = $("[name='answer8']").is(":checked");
			var chk9 = $("[name='answer9']").is(":checked");
			var chkVal = 0;
			
			if(!chk1){
				alert("1번 문항을 선택해주세요.");
				$("[name='answer1']").focus();
				return;
			}
			
			if(!chk2){
				alert("2번 문항을 선택해주세요.");
				$("[name='answer2']").focus();
				return;
			}else{
				if($(".etcVal2").is(":checked")){
					if($(".etcTxt2").val()==""){
						alert("2번문항 기타의견을 입력해주세요.");
						$(".etcTxt2").focus();
						return;
					}else{
						$(".etcVal2").val($(".etcTxt2").val());	
					}
					
				}
				
			}
			if(!chk3){
				alert("3번 문항을 선택해주세요.");
				$("[name='answer3']").focus();
				return;
			}
			<%--if(!chk3){
				alert("3번 문항을 선택해주세요.");
				$("[name='answer3']").focus();
				return;
			}else{
				if($(".etcVal3").is(":checked")){
					if($(".etcTxt3").val()==""){
						alert("3번문항 기타의견을 입력해주세요.");
						$(".etcTxt3").focus();
						return;
					}else{
						$(".etcVal3").val($(".etcTxt3").val());	
					}
					
				}
				
			}--%>
			
			if(!chk4){
				alert("4번 문항을 선택해주세요.");
				$("[name='answer4']").focus();
				return;
			}
			
			if(!chk5){
				alert("5번 문항을 선택해주세요.");
				$("[name='answer5']").focus();
				return;
			}
			
			if(!chk6){
				alert("6번 문항을 선택해주세요.");
				$("[name='answer6']").focus();
				return;
			}
			
			if(!chk7){
				alert("7번 문항을 선택해주세요.");
				$("[name='answer7']").focus();
				return;
			}
			
			if(!chk8){
				alert("8번 문항을 선택해주세요.");
				$("[name='answer8']").focus();
				return;
			}
			if(!chk9){
				alert("9번 문항을 선택해주세요.");
				$("[name='answer9']").focus();
				return;
			}
			var agree = $("#agreY").is(":checked") || $("#agreN").is(":checked");
			if(!agree){
				alert("개인정보 수집 및 이용에 관한 동의 여부를 선택해주세요.");
				$("#agreY").focus();
				return;
			}
			
			const phoneNum = $("#phoneNum").val();
			const pattern = /^[0-9]{2,3}-[0-9]{3,4}-[0-9]{4}$/;
			if ($("#agreY").is(":checked") && $("#phoneNum").val().trim() === "") {
				alert("전화번호를 입력해주세요.");
				$("#phoneNum").focus();
				return;
			}
			if ($("#agreY").is(":checked") && !pattern.test(phoneNum)) {
				alert("올바른 형식의 전화번호를 입력해주세요.\n('-'을 포함한 12~13자, 예: 010-1234-5678)");
				$("#phoneNum").focus();
				return;
			}
			if(!confirm("설문 제출하시겠습니까?")){
				return;
			}
			chkVal++;
			if(chkVal != 1){
				alert("이미 만족도 조사를 참여하였습니다.");
				return;
			}
			else if(chkVal == 1){
				
				$("#qrInsForm").attr("action","/${ctx}/surveyResult2.do").submit();
			}
			
		}
		
		
		
		
		$(function(){
			
			
			$("[name=answer5]").click(function () {
				var len = $("[name=answer5]:checked").length;
				if(len > 2){
					alert("최대 두개까지 선택이 가능합니다.");
					$(this).attr("checked",false);
				}
			})
			
			
			$(".answerDl input:radio[name*='answer']").click(function(){
				if($(this).hasClass("etcAns")){
					$(this).parent().parent().find(".etcTxt").addClass("common_display_block");
				}else{
					$(this).parent().parent().find(".etcTxt").removeClass("common_display_block");
				}
			});
			
			$(".answerDl input:checkbox[name*='answer']").click(function(){
				var valueCheck = false;
				$(this).closest(".answerDl").find("li").each(function(index, item){ 
					if($(this).find($("input[name*='answer']:checked")).hasClass("etcAns")){
						$(this).find(".etcTxt").addClass("common_display_block");
						valueCheck = true;
					}
				})
				if(!valueCheck){
					$(this).parent().parent().find(".etcTxt").removeClass("common_display_block");
				}
			});
			$("#phoneNum").prop("disabled", true);
			
			$("#agreY").click(function(){
				$("#phoneNum").prop("disabled", false).attr("required", true);
			});
			
			$("#agreN").click(function(){
				$("#phoneNum").val("").prop("disabled", true).removeAttr("required");
			});
		})
		
		</script>
		<Style>
		.info p {font-size:15px; line-height:1.7; font-family:"NotoR"; color:#222;}
		.tit1 {padding-left:32px; font-size:16px; line-height:1.6; font-family:"NotoR"; color:#111; background:url("/images/sch/co/na/tit_2.png") no-repeat left 7px; }
		.list_st2 li {padding:4px 0 4px 12px; font-size:14px; line-height:1.4; font-family:"NotoR"; color:#222; background:url("/images/sch/ad/qr/bu2.png") no-repeat left 9px;}
		.answerDl dt span {font-size: 15px; font-weight:bold;}
		.fontemphasis {font-size: 18px !important; font-weight:bold; color: #0080FF;}
		.etcTxt { display: none;}
		.etc {min-width: 160px; display: inline-block;}
		</Style>
	</head>
	<body>
	<!-- sub Content -->
	<!-- 서브 페이지 내용 -->
		<div id="wrap">
			<div id="header">
<!-- 			<a href="javascript:qestnarInsert();">설문 제출</a></span> -->
				<h1><img src="/images/sch/ad/qr/logo3.png" alt="경상남도교육청 교육정보원"></h1>
				<ul class="utill">
				</ul>
			</div>
			<h2 class="title2"><img src="/images/sch/ad/qr/title3.png"></h2>
			<div class="container">
			<form id="qrInsForm" name="qrInsForm" method="post">
			<input type="hidden" name="qestTy" value="user">
				<div class="info">
					<p>안녕하십니까? 경상남도교육청 교육정보원에서 학교 누리집 서비스 품질 향상을 위해 아래와 같이 만족도 조사를 시행하고 있으니, 학교 누리집 이용자들의 많은 참여를 부탁드립니다.
					<br/><strong>추첨을 통하여 참여해 주신 30분께는 모바일 상품권을 보내드립니다.</strong></p>
 					<ul class="list_st2">
						<li>설문기간:  2024. 11. 14.(목) ~ 11. 22.(금)
							<br/>※ 설문 기간은 참여율 저조 시 연장 될 수 있음
						</li> 
						<li>설문대상: 학교 누리집 이용자</li>
						<li>설문문항: 10문항(약 3분 소요)</li> 
					</ul>
				
				</div>
				<h3 class="tit1 mgt30">개인정보 수집 및 이용에 관한 동의</h3>
				<div class="join_agree_box">
					<ul>
						<li>수집·이용 목적: 학교 누리집 만족도 설문 조사 참여자 모바일 상품권 추첨 및 발송 </li> 
						<li>수집하려는 개인정보의 항목: 전화번호</li>
						<li><strong>개인정보 보유 및 이용 기간: 추첨 및 문자 발송 후 30일</strong></li> 
						<li>개인정보 수집을 거부할 권리가 있으며, 미동의 시 경품 추첨 대상에서 제외</li>
					</ul>
					<p style="text-align: right;" class="mgt10">개인정보 수집 및 이용에 <input class="agreAt" id="agreY" name="agreAt" type="radio" value="Y" class="mgl20"><label>동의합니다.</label><input class="agreAt" id="agreN" name="agreAt" type="radio" value="N" class="mgl20"><label>동의하지 않습니다.</label></p> 
					   <dl class="mgt20">
						<dt>추첨을 통한 모바일 상품권 발송을 위해 귀하의 휴대폰 번호를 입력해 주십시오('-'을 포함한 12~13자, 예: 010-1234-5678).</dt>
						<dd>
							<input type="text" style="width:200px" id="phoneNum" name="phoneNum" pattern="[0-9]{2,3}-[0-9]{3,4}-[0-9]{4}" placeholder="동의 시에만 입력 가능합니다." disabled>
						</dd>
					</dl>
				</div>
				<h3 class="tit1 mgt30">기본 사항</h3>
				<!--설문조사-->
				<div class="question_wrap">
					
					<dl class="question answerDl answerDlCk">
						<dt>1. 귀하는 다음 중 어디에 해당하십니까?</dt>
						<dd>
							<ul>
								<li><input name="answer1" type="radio" value="1"/><label>학생  </label></li>
								<li><input name="answer1" type="radio" value="2" /><label>학부모	 </label></li>
								<li><input name="answer1" type="radio" value="3" /><label>교직원	  </label></li>
								<li><input name="answer1" type="radio" value="4" /><label>일반	</label></li>
							</ul>
						</dd>
					</dl>
					
					<dl class="question answerDl answerDlCk">
						<dt>2. 귀하가 주로 방문하는 학교 누리집은 다음 중 어디에 해당합니까?</dt>
						<dd>
							<ul>
								<li><input name="answer2" type="radio" value="1"/><label>유치원</label></li>
								<li><input name="answer2" type="radio" value="2" /><label>초등학교 </label></li>
								<li><input name="answer2" type="radio" value="3" /><label>중학교</label></li>
								<li><input name="answer2" type="radio" value="4" /><label>고등학교</label></li>
								<li><input name="answer2" type="radio" value="5" /><label>특수학교</label></li>
								<li><input name="answer2" type="radio" value="txt" class="etcVal2 etcAns" /><label>기타(<span class="etc"><input type="text" class="etcTxt etcTxt2"/></span>)</label></li>
							</ul>
						</dd>
					</dl>
					
					<dl class="question answerDl answerDlCk">
						<dt>3. 귀하가 주로 방문하는 학교 누리집은 어느 지역에 있습니까?</dt>
						<dd>
							<ul>
								<li><input name="answer3" type="radio" value="1" /><label>창원</label></li>
								<li><input name="answer3" type="radio" value="2" /><label>진주</label></li>
								<li><input name="answer3" type="radio" value="3" /><label>통영</label></li>
								<li><input name="answer3" type="radio" value="4" /><label>사천</label></li>
								<li><input name="answer3" type="radio" value="5" /><label>김해</label></li>
								<li><input name="answer3" type="radio" value="6" /><label>밀양</label></li>
								<li><input name="answer3" type="radio" value="7" /><label>거제</label></li>
								<li><input name="answer3" type="radio" value="8" /><label>양산</label></li>
								<li><input name="answer3" type="radio" value="9" /><label>의령</label></li>
								<li><input name="answer3" type="radio" value="10"/><label>함안</label></li>
								<li><input name="answer3" type="radio" value="11"/><label>창녕</label></li>
								<li><input name="answer3" type="radio" value="12"/><label>고성</label></li>
								<li><input name="answer3" type="radio" value="13"/><label>남해</label></li>
								<li><input name="answer3" type="radio" value="14"/><label>하동</label></li>
								<li><input name="answer3" type="radio" value="15"/><label>산청</label></li>
								<li><input name="answer3" type="radio" value="16"/><label>함양</label></li>
								<li><input name="answer3" type="radio" value="17"/><label>거창</label></li>
								<li><input name="answer3" type="radio" value="18"/><label>합천</label></li>
							</ul>
						</dd>
					</dl>
					
					<dl class="question answerDl answerDlCk">
						<dt>4. 귀하는 학교 누리집을 얼마나 자주 방문하십니까?</dt>
						<dd>
							<ul>
								<li><input name="answer4" type="radio" value="1" /><label>일 1회 이상</label></li>
								<li><input name="answer4" type="radio" value="2" /><label>주 1회 이상  </label></li>
								<li><input name="answer4" type="radio" value="3" /><label>월 1회 이상 </label></li>
								<li><input name="answer4" type="radio" value="4" /><label>연 1회 이상</label></li>
								
							</ul>
						</dd>
					</dl>
					
					  <dl class="question answerDl answerDlCk">
						<dt>5. 학교 누리집을 주로 이용하시는 목적은 무엇인가요? (최대 2개 복수 선택)</dt>
						<dd>
							<ul>
								<li><input name="answer5" type="checkbox" value="1"/><label>공지사항 확인</label></li>
								<li><input name="answer5" type="checkbox" value="2"/><label>가정통신문 확인 </label></li>
								<li><input name="answer5" type="checkbox" value="3"/><label>학급누리집 방문 </label></li>
								<li><input name="answer5" type="checkbox" value="4"/><label>급식제공 사진 확인 </label></li>
								<li><input name="answer5" type="checkbox" value="5"/><label>교육활동 사진 및 동영상 확인 </label></li>
								<li><input name="answer5" type="checkbox" value="6"/><label>이달의 행사 확인 </label></li>
								<li><input name="answer5" type="checkbox" value="7"/><label>교직원 현황 검색</label></li>
								<li><input name="answer5" type="checkbox" value="8"/><label>그 외</label></li>
							</ul>					  
						</dd>
					</dl>
					<h3 class="tit1 mgt30">서비스 만족도</h3>
					<dl class="question answerDl answerDlCk">
						<dt>6. 교육정보원에서는 학교 누리집 응답속도 향상을 위해 이미지 경량화, DB성능 개선 등을 실시하고 있습니다. 귀하가 방문하는 학교 누리집의 응답속도는 적정합니까?</dt>
						<dd>
							<ul>
								<li><input name="answer6" type="radio" value="1"/><label>매우 만족 </label></li>
								<li><input name="answer6" type="radio" value="2" /><label>만족</label></li>
								<li><input name="answer6" type="radio" value="3" /><label>보통</label></li>
								<li><input name="answer6" type="radio" value="4"/><label>불만족</label></li>
								<li><input name="answer6" type="radio" value="5"/><label>매우 불만족  </label></li>
							</ul>					  
						</dd>
					</dl>
					
					
					<dl class="question answerDl answerDlCk">
						<dt>7. 교육정보원에서는 학교 누리집의 다양한 디자인 템플릿을 제공하고 있습니다. 귀하가 방문하는 학교 누리집 디자인 구성요소(아이콘, 색상, 글꼴 등)는 적절히 배치되어 보기에 편리합니까?</dt>
						<dd>
							<ul>
								<li><input name="answer7" type="radio" value="1"/><label>매우 만족</label></li>
								<li><input name="answer7" type="radio" value="2" /><label>만족</label></li>
								<li><input name="answer7" type="radio" value="3" /><label>보통   </label></li>
								<li><input name="answer7" type="radio" value="4" /><label>불만족</label></li>
								<li><input name="answer7" type="radio" value="5" /><label>매우 불만족</label></li>
							</ul>
						</dd>
					</dl>
					
					  <dl class="question answerDl answerDlCk">
						<dt>8. 학교 누리집의 메뉴는 정보 접근이 용이하도록 구성되어 있습니다. 귀하가 방문하는 학교 누리집의 메뉴는 명확하게 구분되어 있습니까?</dt>
						<dd>
							<ul>
								<li><input name="answer8" type="radio" value="1"/><label>매우 만족</label></li>
								<li><input name="answer8" type="radio" value="2" /><label>만족</label></li>
								<li><input name="answer8" type="radio" value="3" /><label>보통   </label></li>
								<li><input name="answer8" type="radio" value="4" /><label>불만족</label></li>
								<li><input name="answer8" type="radio" value="5" /><label>매우 불만족</label></li>
							</ul>					  
						</dd>
					</dl>
					
					  <dl class="question answerDl answerDlCk">
						<dt>9. 학교 누리집에 대한 전반적인 이용 만족도는 어떻습니까?</dt>
						<dd>
							<ul>
								<li><input name="answer9" type="radio" value="1"/><label>매우 만족</label></li>
								<li><input name="answer9" type="radio" value="2" /><label>만족</label></li>
								<li><input name="answer9" type="radio" value="3" /><label>보통   </label></li>
								<li><input name="answer9" type="radio" value="4" /><label>불만족</label></li>
								<li><input name="answer9" type="radio" value="5" /><label>매우 불만족</label></li>
							</ul>					  
						</dd>
					</dl>
					
					<h3 class="tit1 mgt30">개선 의견</h3>
					 <dl class="question">
						<dt>10. 학교 누리집에 대한 개선 및 기타 의견을 작성하여 주십시오.(선택사항)</dt>
						<dd>
							<ul>
								<li><textarea name="etc" style="height: 100px;" class="write_txt"></textarea> </li>
							</ul>
						</dd>
					</dl>
				</div>
				<!--//설문조사-->
				
				</form>
				<!--버튼-->
				<div class="btn_area">
					<span class="btn_answer"><a href="javascript:qestnarInsert();">설문 제출</a></span>
<!-- 					<span class="btn_result"><a href="">결과보기</a></span> -->
				</div>
				<!--//버튼-->
			</div>
		</div>
	</body>
</html>
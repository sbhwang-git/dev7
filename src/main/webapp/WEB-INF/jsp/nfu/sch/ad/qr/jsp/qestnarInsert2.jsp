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
			var chk11 = $("[name='answer11']").is(":checked");
			var chk12 = $("[name='answer12']").is(":checked");
			var chk13 = $("[name='answer13']").is(":checked");
			var chk14 = $("[name='answer14']").is(":checked");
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
			}else{
				if($(".etcVal6").is(":checked")){
					if($(".etcTxt6").val()==""){
						alert("6번문항 기타의견을 입력해주세요.");
						$(".etcTxt6").focus();
						return;
					}else{
						$(".etcVal6").val($(".etcTxt6").val());	
					}
					
				}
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
				$("[name='answer10']").focus();
				return;
			}
			
			if(!chk11){
				alert("11번 문항을 선택해주세요.");
				$("[name='answer11']").focus();
				return;
			}
			
			if(!chk12){
				alert("12번 문항을 선택해주세요.");
				$("[name='answer11']").focus();
				return;
			}else{
				if($(".etcVal12").is(":checked")){
					if($(".etcTxt12").val()==""){
						alert("12번문항 기타의견을 입력해주세요.");
						$(".etcTxt12").focus();
						return;
					}else{
						$(".etcVal12").val($(".etcTxt12").val());	
					}
					
				}
			}
			
			
			
			if(!chk13){
				alert("13번 문항을 선택해주세요.");
				$("[name='answer13']").focus();
				return;
			}
			
			if(!chk14){
				alert("14번 문항을 선택해주세요.");
				$("[name='answer14']").focus();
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
			
			
			$("[name=answer6]").click(function () {
				var len = $("[name=answer6]:checked").length;
				if(len > 2){
					alert("최대 두개까지 선택이 가능합니다.");
					$(this).attr("checked",false);
				}
			})
			
			$("[name=answer9]").click(function () {
				var len = $("[name=answer9]:checked").length;
				if(len > 2){
					alert("최대 두개까지 선택이 가능합니다.");
					$(this).attr("checked",false);
				}
			})
			
			$("[name=answer12]").click(function () {
				var len = $("[name=answer12]:checked").length;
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
			<h2 class="title2"><img src="/images/sch/ad/qr/title2.png"></h2>
			<div class="container">
			<form id="qrInsForm" name="qrInsForm" method="post">
			<input type="hidden" name="qestTy" value="admin">
				<div class="info">
					 <p>안녕하십니까? 경상남도교육청 교육정보원은 예산 절감 및 교직원 업무 경감을 위해 학교 누리집을 통합 운영하고 있습니다. 더 나은 학교 누리집 서비스 위해 아래와 같이 만족도 조사를 시행하고 있으니, 학교 누리집 관리자들의 많은 참여를 부탁드립니다.
					 						<br/>
 						<ul class="list_st2">
							<li>설문기간:  2024. 11. 14.(목) ~ 11. 22.(금)
								<br/>※ 설문 기간은 참여율 저조 시 연장 될 수 있음
							</li> 
							<li>설문대상: 학교 누리집 관리자(업무 담당자)</li>
							<li>설문문항: 15문항(약 3분 소요)</li> 
						</ul>
					</p>
				</div>
				<h3 class="tit1 mgt30">기본 사항</h3>
				<!--설문조사-->
				<div class="question_wrap">
					
					<dl class="question answerDl answerDlCk">
						<dt>1. 귀하의 직군은 어디에 해당하십니까?</dt>
						<dd>
							<ul>
								<li><input name="answer1" type="radio" value="1"/><label>교원</label></li>
								<li><input name="answer1" type="radio" value="2" /><label>교육행정직  </label></li>
								<li><input name="answer1" type="radio" value="3" /><label>교육공무직   </label></li>
								<li><input name="answer1" type="radio" value="4" /><label>기타 </label></li>
							</ul>
						</dd>
					</dl>
					
					<dl class="question answerDl answerDlCk">
						<dt>2. 귀하의 소속 학교급은 어디십니까?</dt>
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
						<dt>3. 귀하의 소속 지역은 어디십니까?</dt>
						<dd>
							<ul>
								<li><input name="answer3" type="radio" value="1"/><label>창원</label></li>
								<li><input name="answer3" type="radio" value="2" /><label>진주</label></li>
								<li><input name="answer3" type="radio" value="3" /><label>통영</label></li>
								<li><input name="answer3" type="radio" value="4" /><label>사천</label></li>
								<li><input name="answer3" type="radio" value="5" /><label>김해</label></li>
								<li><input name="answer3" type="radio" value="6"/><label>밀양</label></li>
								<li><input name="answer3" type="radio" value="7" /><label>거제</label></li>
								<li><input name="answer3" type="radio" value="8" /><label>양산</label></li>
								<li><input name="answer3" type="radio" value="9" /><label>의령</label></li>
								<li><input name="answer3" type="radio" value="10"/><label>함안</label></li>
								<li><input name="answer3" type="radio" value="11" /><label>창녕</label></li>
								<li><input name="answer3" type="radio" value="12" /><label>고성</label></li>
								<li><input name="answer3" type="radio" value="13" /><label>남해</label></li>
								<li><input name="answer3" type="radio" value="14" /><label>하동</label></li>
								<li><input name="answer3" type="radio" value="15"/><label>산청</label></li>
								<li><input name="answer3" type="radio" value="16" /><label>함양</label></li>
								<li><input name="answer3" type="radio" value="17" /><label>거창</label></li>
								<li><input name="answer3" type="radio" value="18" /><label>합천</label></li>
							</ul>
						</dd>
					</dl>
					
					<dl class="question answerDl answerDlCk">
						<dt>4. 현재 재직 중인 학교에서 누리집 관리업무를 담당한 기간은 어떻게 되십니까?</dt>
						<dd>
							<ul>
								<li><input name="answer4" type="radio" value="1" /><label>6개월 미만</label></li>
								<li><input name="answer4" type="radio" value="2"/><label>6개월~1년 </label></li>
								<li><input name="answer4" type="radio" value="3" /><label> 1~2년</label></li>
								<li><input name="answer4" type="radio" value="4" /><label> 2~3년</label></li>
								<li><input name="answer4" type="radio" value="5" /><label> 3년 초과</label></li>
								
							</ul>
						</dd>
					</dl>
					<h3 class="tit1 mgt30">관리자 시스템 만족도</h3>
					  <dl class="question answerDl answerDlCk">
						<dt>5. 학교 누리집 관리자 페이지를 얼마나 자주 방문하십니까?</dt>
						<dd>
							<ul>
								<li><input name="answer5" type="radio" value="1"/><label>매일   </label></li>
								<li><input name="answer5" type="radio" value="2"/><label>주 1회 이상</label></li>
								<li><input name="answer5" type="radio" value="3"/><label>월 1회 이상</label></li>
								<li><input name="answer5" type="radio" value="4"/><label>분기 1회 이상</label></li>
								<li><input name="answer5" type="radio" value="5"/><label>연 1회 이상</label></li>
							</ul>					  
						</dd>
					</dl>

					<dl class="question answerDl answerDlCk">
						<dt>6. 학교 누리집 관리자 페이지를 접속하는 주요 목적은 무엇입니까?(최대 2개 복수 선택)</dt>
						<dd>
							<ul>
								<li><input name="answer6" type="checkbox" value="1"/><label>메인메뉴 생성·수정·삭제   </label></li>
								<li><input name="answer6" type="checkbox" value="2" /><label>콘텐츠(웹페이지) 수정</label></li>
								<li><input name="answer6" type="checkbox" value="3" /><label>게시판 및 게시물 관리</label></li>
								<li><input name="answer6" type="checkbox" value="4"/><label>팝업 및 배너 등록</label></li>
								<li><input name="answer6" type="checkbox" value="5"/><label>회원 및 회원 권한 관리  </label></li>
								<li><input name="answer6" type="checkbox" value="txt" class="etcVal6 etcAns"/><label>기타(<span class="etc"><input type="text" class="etcTxt etcTxt6"/></span>)</label></li>
							</ul>					  
						</dd>
					</dl>
					
					

					<dl class="question answerDl answerDlCk">
						<dt>7. 학교 누리집 관리자 시스템에 대해 전반적으로 만족하십니까?</dt>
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
						<dt>8. 교육정보원에서는 관리자시스템 온라인 교육을 상시 실시하고 있습니다. 경상남도교육청 온라인전달연수(http://gnlec.kr)에서 제공 중인 「2024년 학교 통합누리집 관리자시스템 교육」은 만족하십니까?</dt>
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
						<dt>9. 교육정보원에서는 매년 기능 개선을 추진하고 있습니다. 2024년 기능 개선 사항 중 가장 도움이 된 부분에 대해 선택하여 주십시오.(최대 2개 복수 선택)</dt>
						<dd>
							<ul>
								<li><input name="answer9" type="checkbox" value="1"/><label>학부모 회원 가입 시 자녀(학생) 인적 사항 입력 항목 추가</label></li>
								<li><input name="answer9" type="checkbox" value="2" /><label>신규가입자 승인 알림 팝업 클릭 시 승인메뉴로 이동 기능 추가</label></li>
								<li><input name="answer9" type="checkbox" value="3" /><label>마이페이지 기능 추가(마지막 접속이력, 가입되어 있는 학교누리집 목록 조회 등)</label></li>
								<li><input name="answer9" type="checkbox" value="4"/><label>회원 가입 승인 시 메모 입력 기능 추가</label></li>
								<li><input name="answer9" type="checkbox" value="5"/><label>메뉴별 담당자 지정 기능 추가</label></li>
								<li><input name="answer9" type="checkbox" value="6"/><label>사진 일괄 다운로드 기능 추가</label></li>
								<li><input name="answer9" type="checkbox" value="7"/><label>게시판 임시 저장 기능 추가</label></li>
								<li><input name="answer9" type="checkbox" value="8"/><label>QR코드 생성 시 이미지 첨부 기능 추가</label></li>
							</ul>					  
							
						</dd>
					</dl>

					 <dl class="question">
						<dt>10. 학교 누리집 관리자 시스템에서 불편하거나 개선이 필요한 부분을 작성해 주세요.(선택사항)</dt>
						<dd>
							<ul>
								<li><textarea name="etc" style="height: 100px;" class="write_txt"></textarea> </li>
							</ul>
						</dd>
					</dl>
					
					
					<h3 class="tit1 mgt30">통합지원센터 및 콜센터 만족도(http://helpsc.cne.go.kr, 070-4018-1043~5)</h3>
					
					<dl class="question answerDl ">
						<dt>11. 학교 누리집 통합지원센터에 얼마나 자주 방문하십니까?</dt>
						<dd>
							<ul>
								<li><input name="answer11" type="radio" value="1"/><label>매일   </label></li>
								<li><input name="answer11" type="radio" value="2" /><label>주 1회 이상</label></li>
								<li><input name="answer11" type="radio" value="3" /><label>월 1회 이상</label></li>
								<li><input name="answer11" type="radio" value="4" /><label>분기 1회 이상 </label></li>
								<li><input name="answer11" type="radio" value="5" /><label>연 1회 이상</label></li>
							</ul>					  
						</dd>
					</dl>

					<dl class="question answerDl answerDlCk">
						<dt>12. 학교 누리집 통합지원센터에 접속하는 주요 목적은 무엇입니까?(최대 2개 복수 선택)</dt>
						<dd>
							<ul>
								<li><input name="answer12" type="checkbox" value="1"/><label>메인메뉴 관련 문의(요청)</label></li>
								<li><input name="answer12" type="checkbox" value="2" /><label>콘텐츠(웹페이지) 관련 문의(요청)</label></li>
								<li><input name="answer12" type="checkbox" value="3" /><label>게시판 및 게시물 관련 문의(요청)</label></li>
								<li><input name="answer12" type="checkbox" value="4"/><label>팝업 및 배너 관련 문의(요청)</label></li>
								<li><input name="answer12" type="checkbox" value="5"/><label>회원 및 회원 권한 관련 문의(요청)</label></li>
								<li><input name="answer12" type="checkbox" value="txt" class="etcVal12 etcAns"/><label>기타(<span class="etc"><input type="text" class="etcTxt etcTxt12"/></span>)</label></li>
							</ul>					  
							
						</dd>
					</dl>
					
					 <dl class="question answerDl ">
						<dt>13. 학교 누리집 통합지원센터 및 콜센터에서는 문의에 대한 답변, 수정 요청 사항을 처리하고 있습니다. 이에 대해 전반적으로 만족하십니까?</dt>
						<dd>
							<ul>
								<li><input name="answer13" type="radio" value="1"/><label>매우 만족</label></li>
								<li><input name="answer13" type="radio" value="2" /><label>만족</label></li>
								<li><input name="answer13" type="radio" value="3" /><label>보통   </label></li>
								<li><input name="answer13" type="radio" value="4" /><label>불만족</label></li>
								<li><input name="answer13" type="radio" value="5" /><label>매우 불만족</label></li>
							</ul>					  
						</dd>
					</dl>
					

					
					 <dl class="question answerDl ">
						<dt>14. 학교 누리집 수정·변경 요청에 대한 지원센터 및 콜센터의 대응이 신속하였습니까 ? (※ 일반적인 요청사항에 대해 2일 이내 조치를 원칙으로 함.)</dt>
						<dd>
							<ul>
								<li><input name="answer14" type="radio" value="1"/><label>매우 만족</label></li>
								<li><input name="answer14" type="radio" value="2" /><label>만족</label></li>
								<li><input name="answer14" type="radio" value="3" /><label>보통   </label></li>
								<li><input name="answer14" type="radio" value="4" /><label>불만족</label></li>
								<li><input name="answer14" type="radio" value="5" /><label>매우 불만족</label></li>
							</ul>					  
						</dd>
					</dl>
					

					<h3 class="tit1 mgt30">기타 의견</h3>
					 <dl class="question">
						<dt>15. 학교 누리집에 대한 개선 및 기타 의견을 작성하여 주십시오.(선택사항)</dt>
						<dd>
							<ul>
								<li><textarea name="etc2" style="height: 100px;" class="write_txt"></textarea> </li>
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
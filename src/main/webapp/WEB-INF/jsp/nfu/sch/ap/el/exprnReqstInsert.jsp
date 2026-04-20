<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%-- 로그인체크 --%>
<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
<%-- //로그인체크 --%>
<style>
.joinCont .box_agree .agrScroll {height:175px;}
</style>


<c:if test="${empty sessionScope[loginInfo]}">
	<script>
		$(document).ready(function(){
			alert("체험학습신청은 통합로그인 후 이용가능합니다.");
			location.href = "${loginLinkUrl}";
		});
	</script>
</c:if>
<h3 class="tit1">예약일자 확인 </h3>
<div class="table_st">
	<table>
		<tr>
			<th>체험학습명</th>
			<th>예약일자 </th>
			<th>운영시간</th>
		</tr>
		<tr>
			<td><c:out value="${exprnInfo.exprnSj }"/></td>
			<td><c:out value="${getMap.reqstDate }"/></td>
			<td><c:out value="${exprnInfo.operBgndeTime }"/> ~ <c:out value="${exprnInfo.operEnddeTime }"/></td>
		</tr>
	</table>
</div>

	<h3 class="tit1 mgt20">개인정보 수집 · 이용 동의</h3>
<!-- 서브콘텐츠 -->
<div class="joinCont">
	<div class="box_agree">
		<div class="agrScroll">
			<ul>
			<li><span >학교통합홈페이지를 통한 체험학습 신청을 위하여 아래와 같이 개인정보를 수집‧이용하고 있습니다. 내용을 자세히 읽으신 후 동의 여부를 결정하여 주십시오.</span></li>
			
				<li><span>1. 수집 목적 : 학교홈페이지 체험학습 신청 서비스 </span></li>
				<li><span>2. 수집 항목 : 이름,이메일,연락처</span>
				<li><span>3. 동의를 거부할 권리가 있으나 동의 거부 시 체험학습 신청에 제한을 받을 수 있습니다.
</span></li>
			</ul>
		</div>
		<p class="ta_r"><input type="checkbox" name="agr1" id="agr1" class="agr_chk"> <label for="agr1">개인정보 수집·이용에 동의합니다.</label></p>
	</div>
	
	
		<h3 class="tit1 mgt30">예약자 정보 입력</h3>
	<form id="insertReqstForm" name="insertReqstForm" method="post">
		<input type="hidden" name="exprnSn" value="<c:out value="${exprnInfo.exprnSn }"/>">
		<input type="hidden" name="reqstDt" value="<c:out value="${getMap.reqstDate }"/>">
		<fieldset>
			<legend>정보입력</legend>
			<div class="tbl_frm">
				<div class="join_table">
					<table>
						<caption>개인정보 입력</caption>
						<colgroup>
							<col style="width: 20%">
							<col style="width: 80%">
						</colgroup>
						<tbody>
							<tr>
								<th scope="row"><label for="reqstId">* 아이디</label></th>
								<td>
									<input type="text" name="reqstId" id="reqstId" value="<c:out value="${sessionScope[loginInfo].mberId}"/>" class="frm_input reChk" readOnly="readOnly"> 
								</td>
							</tr>
							<tr>
								<th scope="row"><label for="reqstNm">* 성명</label></th>
								<td><input type="text" name="reqstNm" id="reqstNm" value="<c:out value="${sessionScope[loginInfo].mberNm}"/>" class="frm_input1 reChk" readOnly="readOnly"></td>
							</tr>
							<tr>
								<th scope="row">* 연락처</th>
								<td>
									<input type="hidden" name="reqstPhone" id="reqstPhone" value="">
									<input size="10" type="text" name="phone1" id="phone1" value=""> -
									<input size="10" type="text" name="phone2" id="phone2" value=""> -
									<input size="10" type="text" name="phone3" id="phone3" value="">
									
								</td>
							</tr> 
							<tr>
								<th scope="col">* 이메일</th>
								<td scope="col">
										<input type="text" maxlength="25" id="email1" name="email1" title="이메일 아이디"/>
										<span class="email_dash">@</span>
										<input type="text" id="email2" maxlength="25" name="email2" title="이메일 주소">
										<select id="selectEmail"  >
											<option value="naver.com">naver.com</option>
											<option value="daum.net">daum.net</option>
											<option value="hanmail.net">hanmail.net</option>
											<option value="nate.com">nate.com</option>
											<option value="gmail.com">gmail.com</option>
											<option value="paran.com">paran.com</option>
											<option value="yahoo.com">yahoo.com</option>
											<option value="lycos.co.kr">lycos.co.kr</option>
											<option value="hotmail.com">hotmail.com</option>
											<option value=""  selected="selected">직접입력</option>
										</select>
 									<input type="hidden" id="reqstEmail" name="reqstEmail" value="" />
 								</td>
							</tr>
							<tr >
								<th scope="row">비고</th>
								<td>
									<input type="text" name="reqstEtc" value="" size="70">
								</td>
							</tr>
						</tbody>
					</table>
				</div>
			</div>
			
			<div class="tbl_frm common_display_none">
				<div class="join_table">
					<table id="chldDplctInfo">
					</table>
				</div>
			</div>
			
			
			<p class="btn_st3 ac mgt20">
				<a href="javascript:" class="btn btn_blue insertBtn">신청</a> 
				<a href="javascript:" class="btn btn_dark backBtn">취소</a>
			</p>
		</fieldset>
	</form>
	
	

</div>

<!-- //02 회원가입 : 회원정보입력 -->
	<script type="text/javascript">
$(function () {
	
		//이메일 변경 시 검색
		$('#selectEmail').on('change', function() {
			var email = $(this).val();
			$("#email2").val(email);
			
		});
		$(".backBtn").click(function () {
			$("#insertReqstForm").attr("action","/${ctx}/el/exprn/exprnReqstViewPage.do").submit();
		});

		$(".insertBtn").click(function () {
			
			//핸드폰 번호 설정
			if($("#phone1").val() == ""){
				alert("연락처(휴대폰) 앞번호를 입력해주세요.");
				$("#phone1").focus();
				 return;
			}else if($("#phone2").val() == ""){
				alert("연락처(휴대폰) 가운데 번호를 입력해주세요.");
				$("#phone2").focus();
				return;
			}else if($("#phone3").val() == ""){
				alert("연락처(휴대폰) 끝자리 번호를 입력해주세요.");
				$("#phone3").focus();
				return;
			}else{
				
				var mbtlChk = /^\d{3}-\d{3,4}-\d{4}$/;
				var mbtlnum = $("#phone1").val() + "-" + $("#phone2").val() + "-" + $("#phone3").val();			
				
				if ( !mbtlChk.test( mbtlnum ) ) {
					 alert("잘못된 전화번호입니다.");
					 $("#phone1").focus();
					 return;
				} else {
					$("#reqstPhone").val(mbtlnum);
				}
				
			}
			
			var emailId = $("#email1").val();
			var postfixEmail = $("#email2").val();
			var emailFullAddress = emailId + "@" + postfixEmail;
			var reg_email = /^([0-9a-zA-Z_\.-]+)@([0-9a-zA-Z_-]+)(\.[0-9a-zA-Z_-]+){1,2}$/;

		   if(!reg_email.test(emailFullAddress)) {     
			   alert("이메일 주소를 다시 확인해주세요.");
		          return;       
			}else{
				$("#reqstEmail").val(emailFullAddress);
			}  
		   
		   
		   if(!$("#agr1").prop("checked")){
				alert("개인정보 동의해주셔야 신청이 가능합니다.");
				$("#agr1").focus();
				return;
			}
		   if (!confirm("신청하시겠습니까?"))
				return;
			
		   $.ajax({
				type : "post",
				url : "/<c:out value='${ctx}'/>/el/exprn/insertExprnReqst.do",
				data : $("form[name='insertReqstForm']").serialize(),
				dataType : "json",
				success : function(data){
					if (data.reqstAuth == "N") {
						alert("신청 권한이 없습니다.");
					} else {
						if (data.checkValue == "N") {
							alert("정원이 초과되었습니다.");
							$("#insertReqstForm").attr("action","/${ctx}/el/exprn/exprnReqstViewPage.do").submit();
						}else{
							if(data.reqstCk =="N"){
								alert("이미 신청한 체험학습입니다.");	
							}else{
								if(data.queryCount > 0){
									alert("신청되었습니다.");
									$("#insertReqstForm").attr("action","/${ctx}/el/exprn/exprnReqstViewPage.do").submit();
								}else{
									alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
								}
							}
						} 
					}
				}
		 		,error : function(data){
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}			 
			}); 
		})
})		
		
	
	</script>

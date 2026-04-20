<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%-- 로그인체크 --%>
<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
<%-- //로그인체크 --%>
<style>
.joinCont .box_agree .agrScroll {height:175px;}
</style>


<h3 class="tit1">예약일자 확인 </h3>
<div class="table_st">
	<table>
		<tr>
			<th>체험학습명</th>
			<th>예약일자 </th>
			<th>운영시간</th>
		</tr>
		<tr>
			<td><c:out value="${reqstInfo.exprnSj }"/></td>
			<td><fmt:formatDate value="${reqstInfo.reqstDt}" pattern="yyyy.MM.dd"/></td>
			<td><c:out value="${reqstInfo.operBgndeTime }"/> ~ <c:out value="${reqstInfo.operEnddeTime }"/></td>
		</tr>
	</table>
</div>

<h3 class="tit1 mgt20">체험학습 신청 수정 </h3>
	<form id="updateReqstForm" name="updateReqstForm" method="post">
		<input type="hidden" id="nmprSn" name="nmprSn" value="<c:out value="${reqstInfo.nmprSn }"/>">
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
									<c:set value="${fn:split(reqstInfo.reqstPhone , '-')}" var ="phone"/>
									<input size="10" type="text" name="phone1" id="phone1" value="<c:out value="${phone[0] }"/>"> -
									<input size="10" type="text" name="phone2" id="phone2" value="<c:out value="${phone[1] }"/>"> -
									<input size="10" type="text" name="phone3" id="phone3" value="<c:out value="${phone[2] }"/>">
									
								</td>
							</tr> 
							<tr>
								<th scope="col">* 이메일</th>
								<td scope="col">
								<c:set value="${fn:split(reqstInfo.reqstEmail , '@')}" var ="email"/>
										<input type="text" maxlength="25" id="email1" name="email1" title="이메일 아이디" value="<c:out value="${email[0]}"/>"/>
										<span class="email_dash">@</span>
										<input type="text" id="email2" maxlength="25" name="email2" title="이메일 주소" value="<c:out value="${email[1]}"/>">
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
									<input type="text" name="reqstEtc" value="<c:out value="${reqstInfo.reqstEtc}"/>" size="70">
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
				<a href="javascript:" class="btn btn_blue updateBtn">수정</a> 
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
			$("#updateReqstForm").attr("action","/${ctx}/el/exprn/selectMberReqstList.do").submit();
		});

		$(".updateBtn").click(function () {
			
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
		   
		   
		   if (!confirm("수정하시겠습니까?"))
				return;
			
		   $.ajax({
				type : "post",
				url : "/<c:out value='${ctx}'/>/el/exprn/updateExprnReqstInfo.do",
				data : $("form[name='updateReqstForm']").serialize(),
				dataType : "json",
				success : function(data){
					if (data > 0 ) {
					 	alert("수정 완료되었습니다.");
					 	$("#updateReqstForm").attr("action","/${ctx}/el/exprn/selectMberReqstList.do").submit();
					} else {
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
				}
		 		,error : function(data){
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}			 
			}); 
		})
})		
		
	
	</script>

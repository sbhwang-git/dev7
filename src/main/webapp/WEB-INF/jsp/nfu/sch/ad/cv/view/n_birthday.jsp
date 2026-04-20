<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
String ssoDomain = "http://helpsc.cne.go.kr/cv/cvplView/";
%>
<!DOCTYPE html>
<html lang="ko">
	<head>
		<meta charset="utf-8">
		<meta http-equiv="X-UA-Compatible" content="IE=edge">
		<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">
		<link rel="stylesheet" type="text/css" href="/css/sch/ad/cv/default_new.css" />
		<title>생년월일변경 :: 통합로그인</title>
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.form.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
		<script type="text/javascript">
		function fn_save() {
			var regId = $("#regId").val();
			
			if (!!!regId) {
				alert("아이디를 입력하세요.");
				$("#regId").focus();
				return;
			}
			
			if (!/([a-z0-9]{4,20})$/.test(regId)) {
				alert("아이디는 4~20자의 영문 소문자 및 숫자를 입력하세요.");
				$("#regId").focus();
				return;
			}
			
			var legacyUserNm = $("#legacyUserNm").val();
			if (!!!legacyUserNm) {
				alert("성명을 입력하세요.");
				$("#legacyUserNm").focus();
				return;
			}
			
			if (legacyUserNm.trim().length < 2) {
				alert("성명은 2자 이상 입력하세요.");
				$("#legacyUserNm").focus();
				return;
			}
			
			var file = $("#file").val();
			if (!!!file) {
				alert("증빙서류를 첨부해주세요.");
				return;
			} else {
				var strExt  = file.substring(file.lastIndexOf( "." ) + 1);
										
				if ((strExt.toLowerCase() != "jpg") && 
					(strExt.toLowerCase() != "jpeg") &&
					(strExt.toLowerCase() != "gif") && 
					(strExt.toLowerCase() != "png") &&
					(strExt.toLowerCase() != "ppt") && 
					(strExt.toLowerCase() != "pptx") && 
					(strExt.toLowerCase() != "doc") && 
					(strExt.toLowerCase() != "docx") && 
					(strExt.toLowerCase() != "xls") && 
					(strExt.toLowerCase() != "xlsx") && 
					(strExt.toLowerCase() != "hwp") && 
					(strExt.toLowerCase() != "pdf")) {
						alert( "파일첨부는 JPG, GIF, PNG, HWP, PDF, DOC(X), PPT(X), XLS(X) 만 가능합니다");
						return;
				}
			}
			
			if (!$("input:radio[name='ntcnSeCode']").is(":checked")) {
				alert("처리결과 알림 신청을 선택하세요.");
				return;
			}
			
			var ntcnSeCode = $("input:radio[name='ntcnSeCode']:checked").val();
			if (ntcnSeCode == "1") {
				if (!$("#mbtlnum0").val()) {
					alert("휴대전화 첫번째 번호를 선택하세요.");
					return;
				}
				
				var mbtlnum1 = $("#mbtlnum1").val();
				if (!!!mbtlnum1 || isNaN(mbtlnum1)) {
					alert("휴대전화 가운데 번호를 입력하세요.");
					$("#mbtlnum1").focus();
					return;
				}
				
				var mbtlnum2 = $("#mbtlnum2").val();
				if (!!!mbtlnum2 || isNaN(mbtlnum2)) {
					alert("휴대전화 끝자리 번호를 입력하세요.");
					$("#mbtlnum2").focus();
					return;
				}
				
				var mbtlnum0 = $("#mbtlnum0").val();
				if (mbtlnum0 == "010") {
					if (mbtlnum1.length != 4) {
						alert("휴대전화 가운데 번호를 숫자 4자리로 입력하세요.");
						$("#mbtlnum1").focus();
						return;
					}
				} else {
					if (mbtlnum1.length != 3) {
						alert("휴대전화 가운데 번호를 숫자 3자리로 입력하세요.");
						$("#mbtlnum1").focus();
						return;
					}
				}
				
				if (mbtlnum2.length != 4) {
					alert("휴대전화 끝자리 번호를 숫자 4자리로 입력하세요.");
					$("#mbtlnum2").focus();
					return;
				}
				
				var mbtlnum = mbtlnum0 + "-" + mbtlnum1 + "-" + mbtlnum2;
				$("#mbtlnum").val(mbtlnum);
			} else if (ntcnSeCode == "2") {
				var email0 = $("#email0").val();
				if (!!!email0.trim()) {
					alert("이메일 아이디를 입력하세요.");
					$("#email0").focus();
					return;
				}

				var email1 = $("#email1").val();
				if (!!!email1.trim()) {
					alert("이메일 도메인을 입력하세요.");
					$("#email1").focus();
					return;
				}
				var email = email0 + "@" + email1;
				$("#email").val(email);
			}
			
			if (!$("#agree").is(":checked")) {
				alert("개인정보 수집 및 이용에 대한 동의를 해주세요. ");
				$("#agree").focus();
				return;
			}
			
			var isCheck = confirm("\n증빙서류는 [사진, 이름, 생년월일] 을 제외한 나머지 항목은 가렸나요?\n가리지 않고 신청하면 처리되지 않습니다.");
			
			if (isCheck) {
				$("#btn_before").css("display", "none");
				$("#btn_after").css("display", "block");
				
				var options = {
					dataType: "json",
					success : function(response, status, xhr) {
						var result	= response.result;
						var message = response.message;
						
						if (!!message) {
							alert(message);
						}
						
						if (result == 'succ') {
							location.href = "done.do";
						} else {
							$("#btn_before").css("display", "block");
							$("#btn_after").css("display", "none");
						}
					}
				}
				$("[name='forms']").attr("action", "save.do");
				$("[name='forms']").ajaxForm(options).submit();
				<%--
				$.ajax({
					type	: "post",
					url		: "save.do",
					data	: $("[name='forms']").serialize(),
					dataType: "json",
					success : function(response, status, xhr) {
						var result	= response.result;
						var message = response.message;
						
						if (!!message) {
							alert(message);
						}
						
						if (result == 'succ') {
							location.href = "done.do";
						} else {
							$("#btn_before").css("display", "block");
							$("#btn_after").css("display", "none");
						}
					}
				});
				--%>
			}
		}

		function docWindow() {
			window.open("guide.do","systemAdmin","width=400,height=680,left=300,top=300,status=no,toolbar=no,menubar=0");		
		}

		$().ready(function() {
			$("[name='ntcnSeCode']").change(function() {
				var seCode = $(this).val();
				if (seCode == "1") {
					$(".row_mbtlnum").children().prop("disabled", false);
					$(".row_email").children().prop("disabled", true);
					$(".row_email").children().val("");
				} else if (seCode == "2") {
					$(".row_mbtlnum").children().prop("disabled", true);
					$(".row_mbtlnum").children().val("");
					$(".row_email").children().prop("disabled", false);
				}
			});
			
			$("#domains").change(function() {
				var value = $(this).val();
				
				if (!!value) {
					$("#email1").attr("readonly", true);
				} else {
					$("#email1").attr("readonly", false);
				}
				
				$("#email1").val(value);
			});
		});		
		</script>
	</head>
	<body id="ft15">
		<div class="tit">통합로그인 생년월일 변경 신청</div>
		<div id="s_wrap">
			<form name="forms" method="post" enctype="multipart/form-data" accept-charset="UTF-8">
				<input type="hidden" name="cvplSeCode" value="3" />
				<div class="mgt20"></div>
				<table class="passwd_udt">
				<caption>통합로그인 생년월일 변경 신청을 위한 아이디,성명,증빙서류에 대한 입력정보를 제공합니다.</caption>
					<tr>
						<th><label for="regId">아이디 <span class="red">(필수)</span></label></th>
						<td><input type="text" id="regId" name="regId" title="아이디"/><br />통합로그인 아이디를 입력하세요. (4~20자의 영문소문자 및 숫자)</td>
					</tr>
					<tr>
						<td colspan="2"><div class="line_row"></div></td>
					</tr>
					<tr>
						<th><label for="legacyUserNm">성명 <span class="red">(필수)</span></label></th>
						<td><input type="text" id="legacyUserNm" name="legacyUserNm" title="성명"/><br />통합로그인 가입 시 등록한 성명를 입력하세요. 정보가 다를 시 변경되지 않습니다.</td>
					</tr>
					<tr>
						<td colspan="2"><div class="line_row"></div></td>
					</tr>
					<tr>
						<th><label for="file">증빙서류 <span class="red">(필수)</span></label></th>
						<td><input type="file" id="file" name="file" accept=".jpg, .gif, .png, .hwp, .pdf" title="증빙서류"/><br />
							첨부 파일의 크기는 10Mbyte 까지 가능하며,<br />
							파일형식은 JPG, GIF, PNG, HWP, PDF, DOC(X), PPT(X), XLS(X) 만 가능합니다.<br /><br />
							<div class="line"></div>
							증빙서류는 신분증, 주민등록등본, 건강보험증 등을 사진 또는 스캔하여 첨부합니다.
							<button type="button" onclick="docWindow();" title="증빙서류 종류 자세히 보기(새창)">증빙서류 종류 자세히 보기</button><br />
							<span class="red"><strong>증빙서류는 [사진, 이름, 생년월일]을 제외한 나머지 항목 [주민등록번호 뒤 7자리,<br />
							신분증 번호, 주소 등]을 반드시 가려서 보내주세요.<br />
							가리지 않고 보내주시면 처리할 수 없습니다.<br />
							(본 건은 "증빙서류 미비" 로 안내 후 신청내역은 삭제됩니다.)<br/></strong></span>
							<span><img src="/images/sch/ad/cv/sample.png" style="padding: 10px 0 5px 0;" alt="[증빙서류 샘플]"/><br/></span>
							<span style="padding-left:75px; !important;">[증빙서류 샘플]</span>							
						</td>
					</tr>
				</table>
				
				<div class="line_row"></div>
				
				<table class="pro_result">
				<caption>통합로그인 생년월일 변경 신청에 대한 처리결과를 휴대전화번호,이메일로 제공받을 수 있도록 신청정보를 제공합니다.</caption>
					<tr>
						<th>처리결과 알림 신청<br /><span class="red">(필수)</span></th>
						<td>
							<p>접수 및 처리결과를 휴대전화 문자메시지(SMS) 또는 이메일로 받을 수 있습니다.</p>
							<p><input type="radio" id="ntcnSeCode_mbtlnum" name="ntcnSeCode" value="1" title="휴대전화 문자메시지(SMS)"/> 
							<label for="ntcnSeCode_mbtlnum" class="pdr30">휴대전화 문자메시지(SMS)</label> 
							<input type="radio" id="ntcnSeCode_email" name="ntcnSeCode" value="2" title="이메일"/> 
							<label for="ntcnSeCode_email">이메일</label><br /></p>
						</td>
					</tr>
					<tr>
						<td colspan="2"><!-- 180824 수정--><div class="line_row"></div></td>
					</tr>
					<tr>
						<th>휴대전화번호</th>
						<td class="mobile row_mbtlnum">
							<input type="hidden" id="mbtlnum" name="mbtlnum" value="" disabled />
							<select id="mbtlnum0" disabled title="휴대전화번호 앞자리">
								<option value="">선택</option>
								<option value="010">010</option>
								<option value="011">011</option>
								<option value="016">016</option>
								<option value="017">017</option>
								<option value="018">018</option>
								<option value="019">019</option>
							</select>&nbsp;&nbsp;-&nbsp;
							<input type="tel" id="mbtlnum1" size="4" maxlength="4" disabled title="휴대전화번호 가운데자리"/>&nbsp;&nbsp;-&nbsp;
							<input type="tel" id="mbtlnum2" size="4" maxlength="4" disabled title="휴대전화번호 뒷자리"/>
						</td>
					</tr>
					<tr>
						<th>이메일</th>
						<td class="email row_email">
							<input type="hidden" id="email" name="email" value="" disabled />
							<input type="text" id="email0" style="width: 115px;" disabled title="이메일 아이디"/>&nbsp;@&nbsp;<input type="text" id="email1" style="width: 150px;" disabled title="이메일 도메인"/>
							<select id="domains" disabled title="이메일 도메인">
								<option value=''>직접입력</option>
								<option value='naver.com'>naver.com</option>
								<option value='hotmail.com'>hotmail.com</option>
								<option value='hanmail.net'>hanmail.net</option>
								<option value='yahoo.co.kr'>yahoo.co.kr</option>
								<option value='paran.com'>paran.com</option>
								<option value='nate.com'>nate.com</option>
								<option value='empal.com'>empal.com</option>
								<option value='dreamwiz.com'>dreamwiz.com</option>
								<option value='hanafos.com'>hanafos.com</option>
								<option value='korea.com'>korea.com</option>
								<option value='chol.com'>chol.com</option>
								<option value='gmail.com'>gmail.com</option>
								<option value='lycos.co.kr'>lycos.co.kr</option>
								<option value='netian.com'>netian.com</option>
								<option value='sayclub.com'>sayclub.com</option>
							</select>
						</td>
					</tr>
				</table>

				<div class="line_row"></div>

				<table class="pro_result ">
				<caption>개인정보수집동의와 수집항목, 이용목적, 보유기간 정보를 제공합니다.</caption>
					<tbody>
						<tr>
							<th class="tblthtop">개인정보 수집·이용에<br />대한 동의 <span class="red">(필수)</span></th>
							<td class="">
								<input type="checkbox" id="agree" name="indvdlinfoColctAt" value="Y" title="동의 (개인정보 수집·이용에 동의합니다.)"/> <label for="agree">개인정보 수집·이용에 동의합니다.</label>
								<table class="pri_tbl3 tablet_hid">
									<caption>개인정보수집동의에 대한 수집항목, 이용목적, 보유기간 정보를 제공합니다.</caption>
									<tbody><!-- 180824 tbody 감싸줌 -->
										<tr>
											<th>수집항목</th>
											<th>이용목적</th>
											<th>보유기간</th>
										</tr>
										<tr>
											<td>아이디, 성명</td>
											<td>이용자 확인</td>
											<td>계속</td>
										</tr>
										<tr>
											<td>인증정보, 증빙서류</td>
											<td>본인확인</td>
											<td rowspan="2">처리완료 후 30일</td>
										</tr>
										<tr>
											<td>휴대전화번호, 이메일</td>
											<td>접수 및 처리결과 안내</td>
										</tr>
									</tbody>
								</table>
								<label for="i_deny" class="tablet_hid">※ 동의를 거부할 권리가 있으나, 회원정보 변경 신청 시 필요한 항목으로 동의 거부 시 정보 변경이 제한됩니다.</label>
							</td>
						</tr>
					</tbody>
				</table>
				<table class="privacy web_hid">
					<caption>개인정보수집동의에 대한 수집항목, 이용목적, 보유기간 정보를 제공합니다.</caption>
					<tbody>
						<tr>						
							<td colspan="2">
								<table class="pri_tbl3">
									<tbody>
										<tr>
											<th>수집항목</th>
											<th>이용목적</th>
											<th>보유기간</th>
										</tr>
										<tr>
											<td>아이디, 성명</td>
											<td>이용자 확인</td>
											<td>계속</td>
										</tr>
										<tr>
											<td>인증정보, 증빙서류</td>
											<td>본인확인</td>
											<td rowspan="2">처리완료 후 30일</td>
										</tr>
										<tr>
											<td>휴대전화번호, 이메일</td>
											<td>접수 및 처리결과 안내</td>
										</tr>
									</tbody>
								</table>
								<label for="i_deny">※ 동의를 거부할 권리가 있으나, 회원정보 변경 신청 시 필요한 항목으로 동의 거부 시 정보 변경이 제한됩니다.</label>
							</td>
						</tr>
					</tbody>
				</table>				
			</form>
			<div class="mgt20">&nbsp;</div>
			<div id="btn_before" class="btn">
				<button type="button" class="request_btn" onclick="javascript:fn_save();" title="변경 신청">변경 신청</button>
				<button type="button" class="cancel_btn" onclick="location.href='<%=ssoDomain%>list.do'" title="취소">취소</button>
			</div>
			<div id="btn_after" class="btn" style="display: none;">
				<button type="button" class="request_btn" title="신청중">신청중</button>
				<button type="button" class="cancel_btn" onclick="location.href='<%=ssoDomain%>list.do'" title="취소">취소</button>
			</div>
			<div class="mgt40">&nbsp;</div>
		</div>
	</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.io.*, java.net.*, java.util.*" %>
<%@ page import="com.penta.sdk.bs.*, com.penta.sdk.easig.*, com.penta.issacweb.* " %>
<%	/* Server로 부터 Challenge값 생성 */
	response.setHeader("Cache-Control","no-cache"); // HTTP 1.1
	response.setHeader("Pragma","no-cache");		// HTTP 1.0
	response.setDateHeader ("Expires", 0); 			// prevents caching at the proxy server
	 
	IssacInitialize init		= new IssacInitialize();	// CIS 모듈 초기화
	IssacEASIGCONTEXT eaContext	= new IssacEASIGCONTEXT();	// 전자서명 인증 방식
	IssacBASE64 base64 = new IssacBASE64();		// challenge 값 base64 Encoding
	
	// Server challenge생성
	byte[] pbChallenge;
	String base64Challenge;
	
	try {
	    pbChallenge = eaContext.MakeChallenge();      		// challenge 생성
		base64Challenge = base64.Encode(pbChallenge); 		// challenge 값 base64 Encoding
	} finally {
		eaContext.Delete();
	}
%>

<!DOCTYPE html>
<html lang="ko">
	<head>
		<meta charset="utf-8">
		<meta http-equiv="X-UA-Compatible" content="IE=edge">
		<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">
		<link rel="stylesheet" type="text/css" href="/css/sch/ad/cv/style.css" />
		<link rel="stylesheet" type="text/css" href="/css/sch/ad/cv/default_new.css" />
		<title>비밀번호변경 :: 통합로그인</title>
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.form.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>

		<%@ include file="/WA_PKA/include_webcrypto/include_wc-all.jsp" %>
		
		<script type="text/javascript">
		function setupWebCryptoPKA() {
			// WC-PKA의 PFX 파일 다이얼로그를 위한 iframe include
			includeWebCryptoPfxFileIframe();
		
			// UI 초기 설정
			webcrypto.pka.ui.initialize();
		
			// 설치 프로그램과 통신을 위한 URL 초기화 및 동작 여부 확인
			 var whiteList = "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"; // 192.168.xxx.xxx
		
			var reqInit = webcrypto.addon.initializeCorsUrl(1500, whiteList);  // 입력 변수는 응답 대기 시간 msec 단위
			reqInit.onsuccess = function() {
			  // NOTE : 동작중 프로그램의 버전 확인 필요시 활용. 'reqInit.version' 변수 값을 이용하여 원하는 버전의 설치를 유도할 수도 있음
			  // 설치 프로그램의 최소버전, 최대버전을 선택하고 싶은 경우 활용
			  // 최대버전을 설정하면 다른 사이트와 버전이 다를 경우, 재설치 문제가 발생할 수 있다
			  if (webcrypto.addon.checkAddonVersion("3.0.1.7") === false) {
				// 자바스크립트 모듈 버전보다 동작중 프로그램 버전이 낮을 경우 false 발생. 설치 패키지의 업그레이드가 필요한 상황
				alert('D\'Amo WebCrypto 프로그램 버전이 낮습니다.  DAmoWebCryptoSetup.exe 설치가 필요합니다. 설치 후 진행이 가능합니다.') 
				  // NOTE : 다운로드 페이지 적용할 것
				  top.location.href =  "http://"+location.host+"/WA_PKA/package_download/DAmoWebCryptoSetup_3.0.1.7.exe";             
			  }
			};
			reqInit.onerror = function(err) {
			  alert('D\'Amo WebCrypto 프로그램이 실행중이 아닙니다. DAmoWebCryptoSetup.exe 설치가 필요합니다. 설치 후 진행이 가능합니다.')
				// NOTE : 다운로드 페이지 적용할 것
				top.location.href =  "http://"+location.host+"/WA_PKA/package_download/DAmoWebCryptoSetup_3.0.1.7.exe";    
			};
			reqInit.onforbidden = function() {
			  alert('허용되지 않은 도메인입니다. D\'Amo WebCrypto 프로그램을 사용할 수 없습니다.');
			};
		}
		// 이벤트 등록 메소드, 크로스브라우징 고려
		var addEvent = addEvent || (function(_window) {
			if (_window.addEventListener) {
				return function(element, eventName, callback, isCapture) {
					element.addEventListener(eventName, callback, isCapture);
				};
			} else if (_window.attachEvent) {
				return function(element, eventName, callback) {
					element.attachEvent('on' + eventName, callback);
				};
			} else {
				return function(element, eventName, callback) {
					element['on' + eventName] = callback;
				};
			}
		})(window);
		
		addEvent(window, 'load', setupWebCryptoPKA, false);
		
		function TryLogin(form) {
			var challenge64 = '<%= base64Challenge %>';
			var displayMediaTypes = ['HDD', 'USB','HSM', 'USIM'];
			if (webcrypto.pka.ui.setStorageType(displayMediaTypes) === false) {
				alert('저장매체 설정 실패! 기본 설정값으로 동작합니다.');
			}
			var caType = ['EPKI','NPKI'];
			var request = webcrypto.pka.ui.openCertSelectionBox(caType);
			request.onsuccess = function() {
				// Response 생성
				var reqMakeResp = webcrypto.pka.makeResponse(challenge64);
					reqMakeResp.onerror = function(errMsg) {
					alert("Error:" + errMsg);
					webcrypto.pka.finalize();
				};
				reqMakeResp.oncomplete = function(result) {
					document.forms['IssacForm'].response.value= result;
					document.forms['IssacForm'].challenge.value= challenge64;

					//alert("challenge == " + document.forms['IssacForm'].response.value);
					//alert("response == " + document.forms['IssacForm'].challenge.value);
					webcrypto.pka.finalize();
					form.submit();
				};
			};
		} 
			
		</script>
		<script type="text/javascript">
		function fn_save() {
			var pkiInfo = $("#pkiInfo").val();
			if (!!!pkiInfo) {
				alert("교육부인증서(EPKI) 인증을 받아야 합니다.");
				return;
			}
			
			var regId = $("#regId").val();
			if (!!!regId) {
				alert("기관 아이디를 입력하세요.");
				$("#regId").focus();
				return;
			}
			
// 			var idChk = /([a-z0-9]{6,8})$/;
// 			if (!idChk.test($("#regId").val())) {
// 				alert("기관 아이디는 6~8자의 영문 소문자 및 숫자를 입력하세요.");
// 				$("#regId").focus();
// 				return;
// 			}

			if ( regId.length < 6 || regId.length > 8 ) {
				alert("기관 아이디는 6~8자의 영문 소문자 및 숫자를 입력하세요.!!");
				$("#regId").focus();
				return;
			}
			if ( !( regId.lastIndexOf( "m_" ) >= 0 || regId.lastIndexOf( "t_" ) >= 0 ) ) {
				alert("기관아이디 형식이 잘못되었습니다.");
				$j("#i_id").focus();
				return false;
			}
			
			var legacyUserNm = $("#legacyUserNm").val();
			if (!!!legacyUserNm) {
				alert("기관명을 입력하세요.");
				$("#legacyUserNm").focus();
				return;
			}
			
			if (legacyUserNm.trim().length < 3) {
				alert("기관명은 3자 이상 입력하세요.");
				$("#legacyUserNm").focus();
				return;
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
			
			var isCheck = confirm("\n기관아이디 비밀번호 변경을 신청하시겠습니까?");
			
			if (isCheck) {
				$("#btn_before").css("display", "none");
				$("#btn_after").css("display", "block");
				
				$.ajax({
					type	: "post",
					url		: "save.do",
					data	: $("[name='infoForm']").serialize(),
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
			}
		}

		function docWindow() {
			window.open("guide.do","systemAdmin","width=400,height=680,left=300,top=300,status=no,toolbar=no,menubar=0");		
		}
		</script>
		<style>
		.btn3 { display:inline-block; *display:inline; zoom:1; margin:0 5px 5px 0; font-family:"NanumBold"; font-size:14px; color:#fff; line-height:20px; text-align:center; border-radius:3px; vertical-align:middle; -ms-touch-action:manipulation; touch-action:manipulation; border:1px solid transparent; white-space:nowrap; padding:6px 12px}
		.btn3 span { color: #ffff;}
		.btn_blue { background-color:#1A82C3; border-color:#1A82C3}
		</style>
	</head>
	<body id="ft15">
		<div class="tit">통합로그인 기관아이디 비밀번호 변경 신청</div>
		<div id="s_wrap">
			<form id="IssacForm" name="IssacForm" action="/WA_PKA/pki_verify.jsp" method="post" target="_blank">
			    <input type="hidden" name="issacweb_data"  maxlength="30000000" value="" />
				<input type="hidden" name="inputlen" value="" />
				<input type="hidden" name="response" value="" />
				<input type="hidden" name="challenge" value="" />
			</form>
			
			<%@ include file="/WA_PKA/ui_template/ui_template_body.jsp" %>
			
			<c:set var="disabled" value="" />
			<form name="infoForm" method="post">
			
				<input type="hidden" name="cvplSeCode" value="5" />
				<div class="mgt20"></div>
				<table class="org_udt">
					<tr>
						<th>교직원인증 <span class="red">(필수)</th>
						<td>
							<a href="javascript:"  onclick="TryLogin(document.IssacForm)" class="btn3 btn_blue epkiBtn" title="교육부인증서(EPKI) 인증(새창)"><span>교육부인증서(EPKI) 인증</span></a>
							<span id="certifyNote" class="blue bold epkiBtn">※ 교직원인증 후 진행하세요.</span>
							<span class="epkiIntt"></span>
						</td>
						
						<input type="hidden" name="pkiInfo" id="pkiInfo" />
						<input type="hidden" name="gpinDupInfo" id="gpinDupInfo" />
						<input type="hidden" name="pkiDay" id="pkiDay" />
					</tr>
					<tr>
						<td colspan="2"><div class="line_row"></div></td>
					</tr>
					<tr>
						<th><label for="regId">기관아이디 <span class="red">(필수)</span></label></th>
						<td><input type="text" id="regId" name="regId" title="기관아이디"/></td>
					</tr>
					<tr>
						<td colspan="2"><div class="line_row"></div></td>
					</tr>
					<tr>
						<th><label for="legacyUserNm">기관명 <span class="red">(필수)</span></label></th>
						<td><input type="text" id="legacyUserNm" name="legacyUserNm" title="기관명"/></td>
					</tr>
				</table>
				
				<div class="line_row"></div>
				
				<table class="pro_result">
				<caption>통합로그인 기관아이디 비밀번호 변경 신청에 대한 처리결과를 휴대전화번호,이메일로 제공받을 수 있도록 신청정보를 제공합니다.</caption>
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
					<tbody>
						<tr>						
							<td colspan="2">
								<table class="pri_tbl3">
								<caption>개인정보수집동의에 대한 수집항목, 이용목적, 보유기간 정보를 제공합니다.</caption>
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
				<button type="button" class="cancel_btn" onclick="location.href='list.do'" title="취소">취소</button>
			</div>
			<div id="btn_after" class="btn" style="display: none;">
				<button type="button" class="request_btn" title="신청중">신청중</button>
				<button type="button" class="cancel_btn" onclick="location.href='list.do'" title="취소">취소</button>
			</div>
			<div class="mgt40">&nbsp;</div>
		</div>
	</body>
	
	<script>
	function postgpki(epki,epkiDay,schNM,usrNM) {
		$('#pkiInfo').val(epki);
		$('#pkiDay').val(epkiDay);
		//$('#legacyUserNm').val(schNM);
		//$('#changeUserNm').val(usrNM);
		$('#gpinDupInfo').val(epki);
		
		$(".epkiBtn").hide();
		
		var epkiStart = epki.indexOf("=") + 1;
		var epkiEnd = epki.indexOf(",");
		var epkiInfo = epki.substring(epkiStart, epkiEnd);
		$('.epkiIntt').html(epkiInfo);
	}
	$(document).ready(function(){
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
</html>
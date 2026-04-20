<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page import ="java.util.*,java.text.SimpleDateFormat"%>
<%@ page import ="java.security.SecureRandom"%>
<%
    response.setHeader("Pragma", "no-cache" );
    response.setDateHeader("Expires", 0);
    response.setHeader("Pragma", "no-store");
    response.setHeader("Cache-Control", "no-cache" );
%>
<%
        //날짜 생성
        Calendar today = Calendar.getInstance();
        SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMddHHmmss");
        String day = sdf.format(today.getTime());

        SecureRandom ran = new SecureRandom();
        //랜덤 문자 길이
        int numLength = 6;
        String randomStr = "";

        for (int i = 0; i < numLength; i++) {
            //0 ~ 9 랜덤 숫자 생성
            randomStr += ran.nextInt(10);
        }

		//reqNum은 최대 40byte 까지 사용 가능
        String reqNum = day + randomStr;
		String certDate=day;
%>

<%
	
    String id       = "SGEJ001"; //request.getParameter("id");                               // 본인실명확인 회원사 아이디
    String srvNo    = "041003"; //request.getParameter("srvNo");                            // 본인실명확인 서비스번호
    String exVar    = "0000000000000000";                                       // 복호화용 임시필드
    String retUrl   = "32http://helpsc.cne.go.kr/cert/otherPcc.jsp"; //request.getParameter("retUrl");                           // 본인실명확인 결과수신 URL
	String certGb	= "H"; //request.getParameter("certGb");                           // 본인실명확인 본인확인 인증수단
	String addVar	= request.getParameter("addVar");                           // 본인실명확인 추가 파라메터

	session.setAttribute("reqNum", reqNum);


	//공공아이핀 정의화
	 String id2       = "GEJ003";
	 String retUrl2   = "23http://helpsc.cne.go.kr/cert/otherIpin.jsp";
	 String srvNo2    = "046001";		

   //01. 암호화 모듈 선언
	com.sci.v2.pcc.secu.SciSecuManager seed  = new com.sci.v2.pcc.secu.SciSecuManager();

	//01. 암호화 모듈 선언(공공아이핀)
	com.sci.v2.ipin.secu.SciSecuManager seed2  = new com.sci.v2.ipin.secu.SciSecuManager();
	
	//02. 1차 암호화
	String encStr = "";
	String reqInfo      = id+"^"+srvNo+"^"+reqNum+"^"+certDate+"^"+certGb+"^"+addVar+"^"+exVar;  // 데이터 암호화
	encStr              = seed.getEncPublic(reqInfo);

	//02. 공공아이핀 2차 암호화
	String encStr2 = "";
	String reqInfo2      = reqNum+"/"+id2+"/"+srvNo2+"/"+exVar;  // 데이터 암호화
	encStr2              = seed2.getEncPublic(reqInfo2);
	
	//03. 위변조 검증 값 생성
	com.sci.v2.pcc.secu.hmac.SciHmac hmac = new com.sci.v2.pcc.secu.hmac.SciHmac();
	String hmacMsg = hmac.HMacEncriptPublic(encStr);
	String hmacMsg2 = hmac.HMacEncriptPublic(encStr2); //공공아이핀

	//03. 2차 암호화
	reqInfo  = seed.getEncPublic(encStr + "^" + hmacMsg + "^" + "0000000000000000");  //2차암호화
	reqInfo2  = seed.getEncPublic(encStr2 + "/" + hmacMsg2 + "/" + "00000000");  //공공아이핀 2차암호화
	
    request.setAttribute("t_reqInfo", reqInfo);
    request.setAttribute("t_retUrl", retUrl);
	request.setAttribute("t_reqInfo2", reqInfo2);
	request.setAttribute("t_retUrl2", retUrl2);
%>


<%--
RequestParser rParser = null;
try {
	
	if ( !"true".equals( request.getParameter( "gpinOK" ) ) ) {
		session.setAttribute("GPIN_DUP_INFO", null);
	    session.setAttribute("GPIN_VIRTUAL_NO", null);
	    session.setAttribute("GPIN_REAL_NAME", null);
	    session.setAttribute("GPIN_SEX", null);
	    session.setAttribute("GPIN_AGE", null);
	    session.setAttribute("GPIN_BIRTHDATE", null);
	    session.setAttribute("GPIN_NATIONAL_INFO", null);
	    session.setAttribute("GPIN_AUTH_INFO", null);
	    session.setAttribute("GPIN_REAL_VERSION", null);
	}
	session.setAttribute("GPIN_USER_IP", request.getRemoteAddr());
	
	String retUrl = "/minwon/cne/other.jsp?";
	String i_dup_info = "";
	String i_name = "";
	String ipinSrvNo = "005004";
	String pccSrvNo = "005004";
	if ( session.getAttribute( "GPIN_DUP_INFO" ) != null ) {
		i_dup_info = (String)session.getAttribute( "GPIN_DUP_INFO" );
		i_name =  (String)session.getAttribute( "GPIN_REAL_NAME" );
	}
--%>

<%
	String testdiscrHash = "";
	String legacyUserNm = "";
	if (null != session.getAttribute("GPIN_DUP_INFO")) {
		testdiscrHash = (String) session.getAttribute("GPIN_DUP_INFO");
	}
	if (null != session.getAttribute("GPIN_REAL_NAME")) {
		legacyUserNm = (String) session.getAttribute("GPIN_REAL_NAME");
	}
%>
<!DOCTYPE html>
<html lang="ko">
	<head>
		<meta charset="utf-8">
		<meta http-equiv="X-UA-Compatible" content="IE=edge">
		<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">
		<link rel="stylesheet" type="text/css" href="/css/sch/ad/cv/default_new.css" />
		<title>개선요청 :: 통합로그인</title>
		<%-- <%@ include file="/common/include/module_variable.jsp" %> --%>
		<%-- <%@ include file="/common/include/module_script.jsp" %> --%>
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
		<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>
		<script type="text/javascript">
		//<![CDATA[ 어디다 사용하는건지 확인 필요
		toolbar = [
			["ID_FONTNAME","ID_FONTSIZE"],
			["ID_BOLD","ID_ITALIC","ID_UNDERLINE"],
			["ID_FORECOLOR","ID_BACKCOLOR"],
			["ID_JUSTIFYFULL","ID_JUSTIFYLEFT","ID_JUSTIFYCENTER","ID_JUSTIFYRIGHT"],
			["ID_INDENT","ID_OUTDENT"],
			["ID_INSERTORDEREDLIST","ID_INSERTUNORDEREDLIST"]
		];
		//]]>
		function fn_save() {
			var regId = $("#regId").val();
			
			if (!!!regId) {
				alert("아이디를 입력하세요.");
				$("#regId").focus();
				return false;
			}
			
			if (!/([a-z0-9]{4,20})$/.test(regId)) {
				alert("아이디는 4~20자의 영문 소문자 및 숫자를 입력하세요.");
				$("#regId").focus();
				return false;
			}
			
			if (!$("input:radio[name='ntcnSeCode']").is(":checked")) {
				alert("처리결과 알림 신청을 선택하세요.");
				return false;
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
					return false;
				}
				
				var mbtlnum2 = $("#mbtlnum2").val();
				if (!!!mbtlnum2 || isNaN(mbtlnum2)) {
					alert("휴대전화 끝자리 번호를 입력하세요.");
					$("#mbtlnum2").focus();
					return false;
				}
				
				var mbtlnum0 = $("#mbtlnum0").val();
				if (mbtlnum0 == "010") {
					if (mbtlnum1.length != 4) {
						alert("휴대전화 가운데 번호를 숫자 4자리로 입력하세요.");
						$("#mbtlnum1").focus();
						return false;
					}
				} else {
					if (mbtlnum1.length != 3) {
						alert("휴대전화 가운데 번호를 숫자 3자리로 입력하세요.");
						$("#mbtlnum1").focus();
						return false;
					}
				}
				
				if (mbtlnum2.length != 4) {
					alert("휴대전화 끝자리 번호를 숫자 4자리로 입력하세요.");
					$("#mbtlnum2").focus();
					return false;
				}
				
				var mbtlnum = mbtlnum0 + "-" + mbtlnum1 + "-" + mbtlnum2;
				$("#mbtlnum").val(mbtlnum);
			} else if (ntcnSeCode == "2") {
				var email0 = $("#email0").val();
				if (!!!email0.trim()) {
					alert("이메일 아이디를 입력하세요.");
					$("#email0").focus();
					return false;
				}

				var email1 = $("#email1").val();
				if (!!!email1.trim()) {
					alert("이메일 도메인을 입력하세요.");
					$("#email1").focus();
					return false;
				}
				var email = email0 + "@" + email1;
				$("#email").val(email);
			}
			
			if (!$("#agree").is(":checked")) {
				alert("개인정보 수집 및 이용에 대한 동의를 해주세요. ");
				$("#agree").focus();
				return false;
			}
			
			var isCheck = confirm("개선사항 요청을 등록 하시겠습니까?");

			$('#cvplCn').val(bbsEdit.outputBodyHTML());
			
			if (isCheck) {
				$("#btn_before").css("display", "none");
				$("#btn_after").css("display", "block");
				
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
		

		<script language="javascript">
		window.name ="Login_window";
		
		function openPCCWindow(){ 
		
		    var PCC_window = window.open('', 'PCCV3Window', 'width=430, height=560, resizable=1, scrollbars=no, status=0, titlebar=0, toolbar=0, left=300, top=200' );
		
		    if(PCC_window == null){ 
				 alert(" ※ 윈도우 XP SP2 또는 인터넷 익스플로러 7 사용자일 경우에는 \n    화면 상단에 있는 팝업 차단 알림줄을 클릭하여 팝업을 허용해 주시기 바랍니다. \n\n※ MSN,야후,구글 팝업 차단 툴바가 설치된 경우 팝업허용을 해주시기 바랍니다.");
		    }
		
		    document.reqPCCForm.action = 'https://pcc.siren24.com/pcc_V3/jsp/pcc_V3_j10.jsp';
		    document.reqPCCForm.target = 'PCCV3Window';
		    document.reqPCCForm.submit();
		
		}
		
		function openGIPNWindow(){ 
		    var CBA_window = window.open('', 'IPINWindow', 'width=450, height=500, resizable=0, scrollbars=no, status=0, titlebar=0, toolbar=0, left=300, top=200' );

		    if(CBA_window == null){ 
				alert(" ※ 윈도우 XP SP2 또는 인터넷 익스플로러 7 사용자일 경우에는 \n    화면 상단에 있는 팝업 차단 알림줄을 클릭하여 팝업을 허용해 주시기 바랍니다. \n\n※ MSN,야후,구글 팝업 차단 툴바가 설치된 경우 팝업허용을 해주시기 바랍니다.");
		    }

			document.reqCBAForm.action = 'https://ipin.siren24.com/i-PIN/jsp/ipin_j10.jsp';
		    document.reqCBAForm.target = 'IPINWindow';
		    document.reqCBAForm.submit();
		}		
		
		</script>
		
	</head>
	<body id="ft15">
	
<form name="reqPCCForm" method="post" action = "" onsubmit="return openPCCWindow()">
    <input type="hidden" name="reqInfo"     value = "<c:out value='${t_reqInfo}' />">
    <input type="hidden" name="retUrl"      value = "<c:out value='${t_retUrl}' />">
    <input type="hidden" name="verSion"		value = "1">				 <!--모듈 버전정보-->
</form>

<form name="reqCBAForm" method="post" action="">  
	<input type="hidden" name="reqInfo" value = "<c:out value='${t_reqInfo2}' />">                 <!--실명확인 회원사 아이디-->
	<input type="hidden" name="retUrl"  value = "<c:out value='${t_retUrl2}' />">					<!--실명확인 결과수신 URL-->                                                
    <input type="hidden" name="verSion" value = "1">							<!--모듈 버전정보-->
</form>
	
		<div class="tit">통합로그인 개선요청</div>
		<div id="s_wrap">
			<%-- <%@ include file="/common/real_name/cne/minwon.jsp" %> --%>
			<form name="forms" method="post" enctype="multipart/form-data" accept-charset="UTF-8">
				<input type="hidden" name="cvplSeCode" value="6" />
				 <% if(!"".equals(testdiscrHash)){ %>
			    	 <input type="hidden" name="gpinDupInfo" value="<%=testdiscrHash%>">
			    	 <input type="hidden" name="legacyUserNm" value="<%=legacyUserNm%>">
			    <%} %>
				<div class="mgt20"></div>
				<table class="other">
				<caption>통합로그인 개선요청을 위한 본인인증정보,아이디,내용,처리결과 알림 신청,휴대전화번호,이메일 입력정보를 제공합니다.</caption>
				<tr>
					<th>본인인증 <span class="red">(필수)</span></th>
					<td class="self">
						<% if("".equals(testdiscrHash)){ %>
							<button type="button" onclick="openGIPNWindow();return false" title="아이핀 본인확인(새창)">아이핀 본인확인</button> 
							<button type="button" onclick="openPCCWindow();return false" title="휴대폰 본인인증(새창)">휴대폰 본인인증</button>
							<span id="certifyNote" class="blue bold">※ 본인인증 후 진행하세요.</span>
						<%}else{ %>		
							<span id="certifyNote" class="blue bold">본인인증이 완료되었습니다.</span>
						<%} %>
					</tdS>
				</tr>
				
				<tr>
					<td colspan="2"><div class="line_row"></div></td>
				</tr>
				
				<tr>
					<th><label for="regId">아이디 <span class="red">(필수)</span></label></th>
					<td><input type="text" id="regId" name="regId" title="아이디"/><br />통합로그인 아이디를 입력하세요. (4~20자의 영문소문자 및 숫자)</td>
				</tr>
				<tr>
					<td colspan="2"><br /><div class="line_row"></div></td>
				</tr>
				<tr>
					<th><label for="i_content">내용 <span class="red">(필수)</span></label></th>
					<% if(!"".equals(testdiscrHash)){ %>
						<td colspan="2">
							<textarea name="cvplCn" class="write_txt setKorea" id="cvplCn" title="내용" ></textarea>
							<script type="text/javascript">
							var bbsEdit = new cheditor();              
							bbsEdit.config.editorHeight = '300px';     
							bbsEdit.config.editorWidth = '630px';       
							bbsEdit.inputForm = 'cvplCn';            
							bbsEdit.run();                             
							</script>
						</td>
					<%}else{ %>
						<td><span class="red bold">본인인증 후 작성할 수 있습니다.</span></td>
					<%} %>	
				</tr>
			</table>
	
			<div class="line2"></div>
	
				<table class="pro_result">
				<caption>통합로그인 개선요청에 대한 처리결과를 휴대전화번호,이메일로 제공받을 수 있도록 신청정보를 제공합니다.</caption>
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
							<input type="tel" id="mbtlnum1" size="4" maxlength="4" style="width:45px; letter-spacing : 0px;" disabled title="휴대전화번호 가운데자리"/>&nbsp;&nbsp;-&nbsp;
							<input type="tel" id="mbtlnum2" size="4" maxlength="4" style="width:45px; letter-spacing : 0px;" disabled title="휴대전화번호 뒷자리"/>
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
											<td>인증정보</td>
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
											<td>인증정보</td>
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
</html>
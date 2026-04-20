<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page import="javax.servlet.http.HttpSession, com.bcqre.lib.CQJava"  %>
<%
		HttpSession m_session = request.getSession();
		String SessionID = m_session.getId();
%>
<script src="/NX_TPKIENT/SettingForClient/NX_TPKIENT.js"></script>
<script src="/NX_TPKIENT/SettingForClient/NX_TPKIENT_CALLBACK.js"></script>
<script language='javascript' src='/NX_TPKIENT/SettingForClient/sockManager.js'></script>
<script>
CheckClient(false);

var bSmartAuth = "OFF";

// WebSocket OnMessage 이벤트 발생시 호출 되는 함수 정의.
function OnMessage(funcName, returnValue, errNum, errMsg)
{
	if(funcName == "System")
	{
		if(lpad(errNum.toString(16).toUpperCase(), 8, "0") == "00002005") // 인증서 창 취소했을 시 알림창 미표시
		{
			alert("에이전트와 통신이 실패하였습니다. F5 혹은 새로고침 후 다시 시도하여주세요."+ "\n" + "funcName == System" + "\n" + "오류코드 : [0x" + lpad(errNum.toString(16).toUpperCase(), 8, "0") + "]");
		}
		else
		{
			alert("TrustWeb 모듈에서 오류가 발생하였습니다.\nfuncName == System \n오류정보 : [0x" + lpad(errNum.toString(16).toUpperCase(), 8, "0") + "] - " + errMsg);
		}
	}
	else if(funcName == "StartAgent")
	{
		// 초기화 함수, WebSocket이 지원되는 브라우저는 첫번째 실행 해야 하는 함수인 CQWIGetEnvironment 함수가 호출.
		// 그 이후의 작업은 OnMessage 함수를 정의하여 사용.
		Init();
	}
	else if(funcName == "CQWIInit")
	{
		if(returnValue == 0)
		{
			if(SET_MPSTORECONF == "ON")
			{
				SetMobileCertService();
			}
		}
		else
		{
			//Error Msg 출력
			alert("2TrustWeb 모듈에서 오류가 발생하였습니다.\n오류정보 : [0x" + lpad(errNum.toString(16).toUpperCase(), 8, "0") + "] - " + errMsg);
			ShowErrorMsg(errNum, errMsg);
		}
	}
	else if(funcName == "CQWISessionRequestWithSignature")
	{
		var theForm = document.send_form;

		if(returnValue == "")
		{
			//Error Msg 출력
			if(lpad(errNum.toString(16).toUpperCase(), 8, "0") == "11990000") // 인증서 창 취소했을 시 알림창 미표시
			{
				return;
			}
			alert("TrustWeb 모듈에서 오류가 발생하였습니다.\n오류정보 : [0x" + lpad(errNum.toString(16).toUpperCase(), 8, "0") + "] - " + errMsg);
		}
		else
		{
			//전자서명 데이터 다음 페이지로 이동
			theForm.SignedMsg.value = returnValue;
			theForm.submit();
		}
	}
	else if(funcName == "SetParam")
	{
		if(returnValue != 0)
		{
			ShowErrorMsg(errNum, errMsg);
		}
		else
		{
			if(bSmartAuth == "OFF")
			{
				//스마트인증 서비스 사용 설정
				SetSmartAuth();
				bSmartAuth = "ON";
			}
		}
	}
	else if(funcName == "SetUpdateManager")
	{
		if(returnValue == "none")
		{
			alert("5TrustWeb 모듈에서 오류가 발생하였습니다.\n오류정보 : [0x" + lpad(errNum.toString(16).toUpperCase(), 8, "0") + "] - " + errMsg);
			location.href = TPKIENT_INSTALL_PAGE;
		}
		else
		{
			if (TPKIENT_NX_VERSION > returnValue)
			{
				location.href = TPKIENT_INSTALL_PAGE;
			}
			StartAgent();
		}
	}
}
</script>
									<form id="sbscrbInsertForm" name="sbscrbInsertForm"> 
									<input type="hidden" id = "sys_id" name ="sys_id" value="<c:out value="${ctx}"/>">
									<input type="hidden" id="certiType" name="certiType" value="" />
									<input type="hidden" id = "certiKey" name ="certiKey" value="">
									<input type="hidden" id = "ciKey" name ="ciKey" value="">
									
										<!-- 02 회원가입 : 본인확인 -->
								<div class="joinCont">
									<!-- 회원가입단계 -->
									<div class="memjoin_steps">
										<ul>
											<li class="step1"><span><em>STEP 01</em>약관동의</span></li>
											<li class="step2 on"><span><em>STEP 02</em>본인확인</span></li>
											<li class="step3"><span><em>STEP 03</em>회원정보입력</span></li>
											<li class="step4"><span><em>STEP 04</em>가입완료</span></li>
										</ul>
									</div>
									<!--//회원가입단계 --> 

									<div class="join2">
										<div class="user_iden1">
											<h3>교직원인증</h3>
											<p class="txt">현직 교직원은 교육부 인증서를 등록하여 주시기 바랍니다.</p>
											<!-- <dl>
												<dt>교육부 전자서명인증 및 자바 관련 문의</dt>
												<dd>Tel : 053-714-0755</dd>
											</dl> -->
											<p class="btn_join2 certiKey"><a href="#" onClick="cikeyEvent('1')">교육부 인증서</a></p>
										</div>
										<%--
										<div class="user_iden2">
											<h3>퇴직/타시도 교직원 인증</h3>
											<p class="txt">퇴직/타시도 교직원은 휴대폰 인증후 가입해 주시기 바랍니다.</p>
											<dl>
												<dt>휴대폰 인증 관련 문의 : 서울신용평가정보</dt>
												<dd>Tel : 1577-1006</dd>
											</dl>
											<p class="btn_join2 ciKey"><a href="#" onClick="cikeyEvent('2')">휴대폰 본인 인증</a></p>
										</div>
										 --%>
									</div>
								</div>
								<!-- //02 회원가입 : 본인확인 -->
								</form>

<!-- 본인인증 FORM -->
<form name="joinForm" id="joinForm" method="post" action="/<c:out value="${ctx}"/>/sb/sbscrb/insertSbscrbInfo03.do">
<input type="hidden" name="ci_Key" value="<c:out value="${sbscrbInfo.ci_Key }"/>" />
<input type="hidden" name="certiKey" />
<input type="hidden" name="mber_nm" value="<c:out value="${sbscrbInfo.mber_nm }"/>"/>
<input type="hidden" id = "sklstf_ty" name ="sklstf_ty" value="1">
</form>
<form name="send_form" action="/NX_TPKIENT/pkiCertiResult.jsp" method="post" target="certi_iframe">
	<input type="hidden" name="SignedMsg"/>
</form>
<script type="text/javascript">
	//본인인증
	function cikeyEvent(sklstfTy){
 		var sys_id = $("#sys_id").val();
 		$("#certiType").val('safe');
 		

		var strDNFilter = "GPKI";
		var strCAFilter = "";
		var strResult = "";
		var theForm = document.forms.send_form;
		
		strResult = SessionRequestWithSignature("", 1, strDNFilter, strCAFilter, "<%=SessionID%>", CQWEBALG_SEED, -1);

		if(parent.WEBSOCKET == null)
		{
			if(strResult == "")
			{
				TCTErrorInfo();
			}
			else
			{
				theForm.SignedMsg.value = strResult;
				theForm.submit();
			}
		}
		
	};
		

	</script>
<iframe name="certi_iframe" src="" title="교직원 인증" width="0" height="0" marginwidth="0" marginheight="0" frameborder="no" ></iframe>
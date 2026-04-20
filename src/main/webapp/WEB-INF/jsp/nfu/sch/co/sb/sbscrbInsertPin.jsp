<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

								<form id="sbscrbForm" name="sbscrbForm" action="/<c:out value="${sys_id}"/>/sb/sbscrb/insertSbscrbPin.do"> 
									<input type="hidden" name="certiType" id="certiType" />
										<!-- 02 회원가입 : 본인확인 -->
								<div class="joinCont">

									<div class="join2" >
										<div class="user_iden2" style="float:initial !important; margin:0 auto;">
											<h3>본인인증 및 등록</h3>
											<p class="txt">본인인증이 등록되지 않은 회원은 최초1회 인증이 필요합니다.</p>
											<dl>
												<dt>휴대폰 인증 관련 문의 : 서울신용평가정보</dt>
												<dd>Tel : 1577-1006</dd>
											</dl>
											<p class="btn_join2 ciKey"><a href="#" onClick="cikeyEvent()">휴대폰 본인 인증</a></p>
										</div>
									</div>
								</div>
								<!-- //02 회원가입 : 본인확인 -->
								</form>
								<form id="joinForm" name="joinForm" action="/<c:out value="${sys_id}"/>/sb/sbscrb/insertSbscrbPin.do"> 
									<input type="hidden" id = "sys_id" name ="sys_id" value="<c:out value="${ctx }"/>">
									<input type="hidden" name="ci_Key" />
									<input type="hidden" name="mber_nm" />
									<input type="hidden" name="checkStr" value="<c:out value="${retMap.checkStr }"/>"/>
								</form>

	<!-- 본인인증 FORM -->
	<script type="text/javascript">
		//본인인증
		function cikeyEvent(){
	 		var sys_id = $("#sys_id").val();
	 		$('#certiType').val('safe');
	 		// 본인인증 서비스
	 		window.open('', 'safeCertiPop', 'width=500, height=550, top=100, left=100, fullscreen=no, menubar=no, status=no, toolbar=no, titlebar=yes, location=no, scrollbar=no');
	 		document.sbscrbForm.action = "/"+sys_id+"/lo/login/certiPage.do";
	 		document.sbscrbForm.target = "safeCertiPop";
	 		document.sbscrbForm.submit();
	
		};
	</script>

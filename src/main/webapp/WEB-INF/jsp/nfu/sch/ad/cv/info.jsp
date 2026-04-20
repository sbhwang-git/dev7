<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!-- synap 뷰어 로직 -->
<c:import url="/WEB-INF/jsp/nfu/sch/co/na/synapView.jsp" />

<!-- 콘텐츠 -->
<c:set var="title" value="" />
<c:set var="confirm" value="" />
<c:choose>
	<c:when test="${cvplInfo.cvplSeCode eq '1'}">
		<c:set var="title" value="비밀번호 변경" />
		<c:set var="confirm" value="비밀번호가 아이디와 동일하게 변경됩니다.\n비밀번호를 변경 하시겠습니까?" />
	</c:when>
	<c:when test="${cvplInfo.cvplSeCode eq '2'}">
		<c:set var="title" value="이름 변경" />
		<c:set var="confirm" value="성명이 [name] (으)로 변경됩니다.\n성명을 변경 하시겠습니까?" />
	</c:when>
	<c:when test="${cvplInfo.cvplSeCode eq '3'}">
		<c:set var="title" value="생년월일 변경" />
		<c:set var="confirm" value="생년월일이 [birthday (양력)] 으로 변경됩니다.\n생년월일을 변경 하시겠습니까?" />
	</c:when>
	<c:when test="${cvplInfo.cvplSeCode eq '4'}">
		<c:set var="title" value="본인인증 변경" />
		<c:set var="confirm" value="본인인증 정보를 변경 하시겠습니까?" />
	</c:when>
	<c:when test="${cvplInfo.cvplSeCode eq '5'}">
		<c:set var="title" value="기관아이디 비밀번호 변경" />
		<c:set var="confirm" value="비밀번호가 기관아이디와 동일하게 변경됩니다.\n\n기관비밀번호를 변경 하시겠습니까?" />
	</c:when>
	<c:when test="${cvplInfo.cvplSeCode eq '6'}">
		<c:set var="title" value="개선요청" />
	</c:when>
</c:choose>
<form id="srchForm" name="srchForm" method="post">
	<input type="hidden" name="cvplSeq" id="cvplSeq" value="<c:out value="${cvplInfo.cvplSeq}"/>" />
	<input type="hidden" name="srchYear" value="<c:out value="${srchYear}" />" />
	<input type="hidden" name="srchMonth" value="<c:out value="${srchMonth}" />" />
	<input type="hidden" name="srchSeCode" value="<c:out value="${srchSeCode}" />" />
	<input type="hidden" name="srchSttusCode" value="<c:out value="${srchSttusCode}" />" />
	<input type="hidden" name="srchText" value="<c:out value="${srchText}" />" />
</form>

<h2 id="pageTitle">민원관리 상세보기(<c:out value="${title}" />)</h2>
<form id="saveForm" name="saveForm" method="post">
	<input type="hidden" name="cvplSeq" id="cvplSeq" value="<c:out value="${cvplInfo.cvplSeq}"/>" />
	<input type="hidden" name="type" id="type" value="<c:out value="${cvplInfo.cvplSeq}"/>" />
	<div>
		<div class="cntBody">
			<div class="colTbl">
				<h1 class="tit"><c:out value="${title}" /></h1>
				
				<c:import url="../../ad/cv/info/reqstInfo.jsp" />
			<c:if test="${cvplInfo.cvplSeCode ne '6'}">
				<c:import url="../../ad/cv/info/acntInfo.jsp" />
				<c:import url="../../ad/cv/info/changeInfo.jsp" />
			</c:if>
			</div>
			<div class="colTbl mgt20">
				<table class="mgt20">
					<caption>관리자 메모</caption>
					<thead>
						<tr>
							<th class="al"colspan="2">관리자 메모 - 민원을 정상적으로 처리 할 수 없는 내용 등을 입력(관리자만 확인 가능)</th>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td class="al" colspan="2">
								<textarea id="memoCn" name="memoCn" rows="3" cols="80" style="width: 95%;"><c:out value="${cvplInfo.memoCn}" /></textarea>
							</td>
						</tr>
					</tbody>
				</table>
				<table class="mgt20">
					<caption>
					접수 및 처리상태 변경
					</caption>
					<thead>
						<tr>
							<th class="al" colspan="2">접수 및 처리상태 변경 - 상태 변경 시 안내되는 문구로 알림 메시지 발송됨(내용이 없을 시 메시지 발송없음) </th>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td class="al" colspan="2">
								<div class="sta mgb10">
									<select id="cvplSttusCode" name="cvplSttusCode" title="접수 및 처리상태를 선택하세요." <c:out value="${disabled}" />>
										<option value="9">상태선택</option>
										<option value="1" <c:if test="${cvplInfo.cvplSttusCode eq '1'}">selected</c:if>>접수</option>
										<option value="2" <c:if test="${cvplInfo.cvplSttusCode eq '2'}">selected</c:if>>완료</option>
										<option value="3" <c:if test="${cvplInfo.cvplSttusCode eq '3'}">selected</c:if>>미접수</option>
										<option value="4" <c:if test="${cvplInfo.cvplSttusCode eq '4'}">selected</c:if>>미처리</option>
									</select>
								</div>
								<textarea id="sndngCn" name="sndngCn" class="sndngCnClass" rows="3" style="width: 95%;" <c:out value="${disabled}" />></textarea>
								<c:choose>
									<c:when test="${not empty cvplInfo.mbtlnum }">
								<p>(<span id="sndngCnLength">0</span> / * Byte) <span id="sndngCnError" style="color: red;"></span></p>
									</c:when>
									<c:when test="${not empty cvplInfo.email }">
								<p>(<span id="sndngCnLength">0</span> / *) </p>
									</c:when>
								</c:choose>
								<div class="btnGrp">
									<a href="#btn" id="sendMblMsgBtn" class="btn-blue"><span>메모저장 상태변경</span></a>
								</div>
							</td>
						</tr>
					</tbody>
				</table>
				
				<c:if test="${not empty acntInfo  and cvplInfo.stateYn ne 'Y' and  (not empty cvplInfo.mbtlnum or not empty cvplInfo.email) and (cvplInfo.cvplSttusCode eq '0' or cvplInfo.cvplSttusCode eq '1' or cvplInfo.cvplSttusCode eq '2' or cvplInfo.cvplSttusCode eq '9')}">
				<table class="mgt20">
					<thead>
						<tr>
							<c:choose>
								<c:when test="${not empty cvplInfo.mbtlnum }">
							<th class="al" colspan="2">[문자메시지(SMS) 추가 발송] - 발송 시 메시지 앞에 [통합로그인] 이 자동으로 입력됩니다.</th>
								</c:when>
								<c:when test="${not empty cvplInfo.email }">
							<th class="al" colspan="2">[이메일 추가 발송]</th>
								</c:when>
							</c:choose>
							
						</tr>
					</thead>
					<tbody>
						<tr>
							<td class="al" colspan="2">
								<textarea id="sndngCn2" name="sndngCn2" class="sndngCnClass" rows="3" style="width: 95%;" <c:out value="${disabled}" />>[통합로그인]</textarea>
								<c:choose>
									<c:when test="${not empty cvplInfo.mbtlnum }">
								<p>(<span id="sndngCnLength2">0</span> / * Byte) <span id="sndngCnError2" style="color: red;"></span></p>
									</c:when>
									<c:when test="${not empty cvplInfo.email }">
								<p>(<span id="sndngCnLength2">0</span> / *) </p>
									</c:when>
								</c:choose>
								<div class="btnGrp">
									<a href="#btn" id="sendMblMsgBtn2" class="btn-blue"><span>추가발송</span></a>
								</div>
							</td>
						</tr>
					</tbody>
				</table>
				</c:if>



				<c:import url="../../ad/cv/info/histMsg.jsp" />					
			</div>
		</div>
	</div>
<!-- 디테일Table --> 
</form>

<c:if test="${not empty cvplPage}">
<nav class="listNavi">
	<ul>
	<c:choose>
		<c:when test="${cvplPage[0].cvplSeq < cvplInfo.cvplSeq}">
		<li class="prev"><a href="#prev" onclick="javascript:fn_move('<c:out value="${cvplPage[0].cvplSeq}" />')"><strong>이전글</strong> <span>(<c:out value="${cvplPage[0].cvplSeNm}" />)&nbsp;<c:out  value="${cvplPage[0].legacyUserNm}" /></span></a></li>
			<c:if test="${not empty cvplPage[1]}">
		<li class="next"><a href="#next" onclick="javascript:fn_move('<c:out value="${cvplPage[1].cvplSeq}" />')"><strong>다음글</strong> <span>(<c:out value="${cvplPage[1].cvplSeNm}" />)&nbsp;<c:out  value="${cvplPage[1].legacyUserNm}" /></span></a></li>
			</c:if>
		</c:when>
		<c:when  test="${cvplPage[0].cvplSeq > cvplInfo.cvplSeq}">
		<li class="next"><a href="#next" onclick="javascript:fn_move('<c:out value="${cvplPage[0].cvplSeq}" />')"><strong>다음글</strong> <span>(<c:out value="${cvplPage[1].cvplSeNm}" />)&nbsp;<c:out  value="${cvplPage[0].legacyUserNm}" /></span></a></li>
		</c:when>	
	</c:choose>
	</ul>
</nav>
</c:if>

<div class="btnGrp">
	<c:if test="${not empty acntInfo  and cvplInfo.stateYn ne 'Y' and  (not empty cvplInfo.mbtlnum or not empty cvplInfo.email) and (cvplInfo.cvplSttusCode eq '0' or cvplInfo.cvplSttusCode eq '1' or cvplInfo.cvplSttusCode eq '2' or cvplInfo.cvplSttusCode ne '9')}">
		<c:choose>
			<c:when test="${cvplInfo.cvplSeCode eq '1' and fn:replace(acntInfo.SSO_NAME, ' ', '') eq fn:replace(cvplInfo.legacyUserNm, ' ', '')}">
				<a id="saveBtn" class="btn-blue" href="#btn"><span>비밀번호변경</span></a>
			</c:when>
			<c:when test="${cvplInfo.cvplSeCode eq '2' and fn:replace(acntInfo.SSO_NAME, ' ', '') eq fn:replace(cvplInfo.legacyUserNm, ' ', '')}">
				<a id="saveBtn" class="btn-blue" href="#btn"><span>이름변경</span></a>
			</c:when>
			<c:when test="${cvplInfo.cvplSeCode eq '3' and fn:replace(acntInfo.SSO_NAME, ' ', '') eq fn:replace(cvplInfo.legacyUserNm, ' ', '')}">
				<a id="saveBtn" class="btn-blue" href="#btn"><span>생년월일변경</span></a>
			</c:when>
			<c:when test="${cvplInfo.cvplSeCode eq '4' and fn:replace(acntInfo.SSO_NAME, ' ', '') eq fn:replace(cvplInfo.legacyUserNm, ' ', '')}">
				<a id="saveBtn" class="btn-blue" href="#btn"><span>본인인증변경</span></a>
			</c:when>
			<%-- <c:when test="${cvplInfo.cvplSeCode eq '5' and acntInfo.SSO_NAME eq fn:replace(cvplInfo.legacyUserNm, ' ', '')}">
				<a id="saveBtn" class="btn-blue" href="#btn"><span>기관계정변경</span></a>
			</c:when> --%>
			<c:when test="${cvplInfo.cvplSeCode eq '5'}">
				<a id="saveBtn" class="btn-blue" href="#btn"><span>기관계정변경</span></a>
			</c:when>
		</c:choose>
	</c:if>
	
	<%--<c:if test="${cvplInfo.cvplSttusCode eq '2' or cvplInfo.cvplSttusCode eq '3' or cvplInfo.cvplSttusCode eq '4'}">
		<c:if test="${cvplInfo.flpth != '개인정보삭제'}">
			<a href="#btn" id="removeBtn" class=" btn"><span>개인정보삭제</span></a>
		</c:if>
	</c:if>
	--%>
	<c:if test="${cvplInfo.flpth != '개인정보삭제'}">
		<a href="#btn" id="removeBtn" class=" btn"><span>개인정보삭제</span></a>
	</c:if>
	<a href="#btn" id="cancelBtn" class="btn-blue"><span>목록</span></a>
</div>

<script type="text/javascript">
$().ready(function() {
	var checklen = function (event) {
		var id = $(event.target).attr('id');
		var msgtext;
		if(id === 'sndngCn'){
			msgtext = $("#sndngCn").val();
		}
		if(id === 'sndngCn2'){
			msgtext = $("#sndngCn2").val();
		}
		
		var i=0,l=0;
		var temp;
		
		//길이를 구한다.
		while(i < msgtext.length)
		{
			temp = msgtext.charAt(i);
			
			if (escape(temp).length > 4) {
				l+=2;
			} else if (temp == '\r' && msgtext.charAt(i+1) == '\n'){
				l+=1;
				i++;
			} else if (temp!='\n') {
				l++;
			} else if (temp === '\n') {
			    l += 1;
			}
			i++;
		}
		if(id === 'sndngCn'){
			$("#sndngCnLength").html(l);
			<c:if test="${not empty cvplInfo.mbtlnum}">
			if ( l > 90 ) {
				$( "#sndngCnError").html("90Byte 초과 시 LMS로 발송됩니다(알림톡 송신 실패 시).");
			} else {
				$( "#sndngCnError").html("");
			}
			</c:if>
		}
		
		if(id === 'sndngCn2'){
			$("#sndngCnLength2").html(l);
			<c:if test="${not empty cvplInfo.mbtlnum}">
			if ( l > 90 ) {
				$( "#sndngCnError2").html("90Byte 초과 시 LMS로 발송됩니다(알림톡 송신 실패 시).");
			} else {
				$( "#sndngCnError2").html("");
			}
			</c:if>
		}
	}
	
	
	$(".sndngCnClass").on('keyup change', checklen);
	
	<c:if test="${not empty cvplInfo.mbtlnum or not empty cvplInfo.email}">
	$("#cvplSttusCode").change(function() {
		var status = $(this).val();
		if (!!status) {
			var message = "<c:if test="${cvplInfo.ntcnSeCode eq '1'}">[통합로그인]</c:if> ";
			
			if (status == 1) {
				<c:choose>
					<c:when test="${cvplInfo.cvplSeCode eq '1'}">
				message += "비밀번호 변경 건이 접수되었습니다. 3일(업무일 기준) 이내 처리됩니다.";
					</c:when>
					<c:when test="${cvplInfo.cvplSeCode eq '2'}">
				message += "성명 변경 건이 접수되었습니다. 3일(업무일 기준) 이내 처리됩니다.";
					</c:when>
					<c:when test="${cvplInfo.cvplSeCode eq '3'}">
				message += "생년월일 변경 건이 접수되었습니다. 3일(업무일 기준) 이내 처리됩니다.";
					</c:when>
					<c:when test="${cvplInfo.cvplSeCode eq '4'}">
				message += "본인인증 변경 건이 접수되었습니다. 3일(업무일 기준) 이내 처리됩니다.";
					</c:when>
					<c:when test="${cvplInfo.cvplSeCode eq '5'}">
				message += "기관계정 비밀번호 변경 건이 접수되었습니다. 3일(업무일 기준) 이내 처리됩니다.";
					</c:when>
				</c:choose>
			} else if (status == 2) {
				<c:choose>
					<c:when test="${cvplInfo.cvplSeCode eq '1'}">
				message += "비밀번호 변경이 완료되었습니다. 변경된 비밀번호는 아이디와 동일합니다.";
					</c:when>
					<c:when test="${cvplInfo.cvplSeCode eq '2'}">
				message += "신청한 성명 변경 건이 정상적으로 처리되었습니다.";
					</c:when>
					<c:when test="${cvplInfo.cvplSeCode eq '3'}">
				message += "신청한 생년월일 변경 건이 정상적으로 처리되었습니다.";
					</c:when>
					<c:when test="${cvplInfo.cvplSeCode eq '4'}">
				message += "신청한 본인인증 정보로 변경이 완료되었습니다.";
					</c:when>
					<c:when test="${cvplInfo.cvplSeCode eq '5'}">
				message += "비밀번호 변경이 완료되었습니다. 변경된 비밀번호는 아이디와 동일합니다.";
					</c:when>
					<c:when test="${cvplInfo.cvplSeCode eq '6'}">
				message += "요청 민원(개선)은 검토하여 운영 계획에 반영하도록 하겠습니다. 감사합니다.";
					</c:when>
				</c:choose>
			} else if (status == 3) {
				<c:choose>
					<c:when test="${cvplInfo.cvplSeCode eq '1'}">
				message += "신청정보와 일치하는 회원이 없습니다. 확인 후 다시 신청하세요.";
					</c:when>
					<c:when test="${cvplInfo.cvplSeCode eq '2'}">
				message += "신청정보와 일치하는 회원이 없습니다. 확인 후 다시 신청하세요.";
					</c:when>
					<c:when test="${cvplInfo.cvplSeCode eq '3'}">
				message += "신청정보와 일치하는 회원이 없습니다. 확인 후 다시 신청하세요.";
					</c:when>
					<c:when test="${cvplInfo.cvplSeCode eq '4'}">
				message += "신청정보와 일치하는 회원이 없습니다. 확인 후 다시 신청하세요.";
					</c:when>
					<c:when test="${cvplInfo.cvplSeCode eq '5'}">
				message += "신청정보와 일치하는 기관계정이 없습니다. 확인 후 다시 신청하세요.";
					</c:when>
				</c:choose>
			} else if (status == 4) {
				<c:choose>
					<c:when test="${cvplInfo.cvplSeCode eq '1'}">
				message += "비밀번호 변경 건이 증빙서류 미비로 취소되었습니다. 확인 후 다시 신청하세요.";
					</c:when>
					<c:when test="${cvplInfo.cvplSeCode eq '2'}">
				message += "성명 변경 건이 증빙서류 미비로 취소되었습니다. 확인 후 다시 신청하세요.";
					</c:when>
					<c:when test="${cvplInfo.cvplSeCode eq '3'}">
				message += "생년월일 변경 건이 증빙서류 미비로 취소되었습니다. 확인 후 다시 신청하세요.";
					</c:when>
					<c:when test="${cvplInfo.cvplSeCode eq '4'}">
				message += "비밀번호 변경 건이 증빙서류 미비로 취소되었습니다. 확인 후 다시 신청하세요.";
					</c:when>
					<c:when test="${cvplInfo.cvplSeCode eq '5'}">
				message += "신청정보와 일치하는 기관계정이 없습니다. 확인 후 다시 신청하세요.";
					</c:when>
				</c:choose>
			}
			$("#sndngCn").val("");
			$("#sndngCn").val(message);
			$("#sndngCn").trigger("change");
		} else {
			$("#sndngCn").val("");
			$("#sndngCn").trigger("change");
		}
	});
	</c:if>
	
	
	$("#sendMblMsgBtn").click(function() {
		var status = $("#cvplSttusCode").val();
		if(!!!status) {
			alert("상태를 선택하세요.");
			$("#cvplSttusCode").focus();
			return;
		}
		
		<c:if test="${not empty cvplInfo.mbtlnum}">
		var length = $("#sndngCnLength").html();
		if (length > 2000) {
			alert("문자메세지는 2000Byte를 초과할 수 없습니다.");
			return;
		}
		</c:if>
		
		var isConfirm = confirm("관리자 메모/상태 변경 및 메세지 발송을 진행하시겠습니까?\n(※ 메세지 미 입력시 메세지는 전송되지 않습니다.)");
		if (!isConfirm) return;
		
		$("[name='saveForm'] #type").val("msg");
		
		$.ajax({
			type	: "post",
			url		: "sendMessage.do",
			data	: $("[name='saveForm']").serialize(),
			dataType: "json",
			success : function(response, status, xhr) {
				var result	= response.result;
				var message = response.message;
				
				if (result == 'fail' || !!message) {
					alert("실패하였습니다.");
				} else {
					alert("저장이 완료되었습니다.");
					$("#srchForm").attr("action", "info.do").submit();
				}
			}
		});
	});



	
	$("#sendMblMsgBtn2").click(function() {
		<c:if test="${not empty cvplInfo.mbtlnum}">
		var length = $("#sndngCnLength").html();
		if (length > 2000) {
			alert("문자메세지는 2000Byte를 초과할 수 없습니다.");
			return;
		}
		</c:if>
		
		var isConfirm = confirm("추가로 메세지를 보내시겠습니까?.)");
		if (!isConfirm) return;
		
		$("[name='saveForm'] #type").val("msg");
		
		$.ajax({
			type	: "post",
			url		: "sendMessage2.do",
			data	: $("[name='saveForm']").serialize(),
			dataType: "json",
			success : function(response, status, xhr) {
				var result	= response.result;
				var message = response.message;
				
				if (result == 'fail' || !!message) {
					alert("실패하였습니다.");
				} else {
					alert("정상적으로 메세지를 보냈습니다.");
					$("#srchForm").attr("action", "info.do").submit();
				}
			}
		});
	});
	
	// 목록
	$("#cancelBtn").click(function() {
		$("#srchForm #cvplSeq").val("");
		$("#srchForm").attr("action","list.do").submit();
	});
	
	<%--<c:if test="${cvplInfo.cvplSttusCode eq '2' or cvplInfo.cvplSttusCode eq '3' or cvplInfo.cvplSttusCode eq '4'}">--%>
	// 개인정보삭제
	$("#removeBtn").click(function() {

		
		var status = $("#cvplSttusCode").val();
		if(status != '2' && status != '3' && status != '4') {
			alert("개인정보 삭제를 할 수 없습니다.\n\n개인정보 삭제는 상태유형이 [완료][미접수][미처리]애만 가능합니다.");
			$("#cvplSttusCode").focus();
			return;
		}
		

		var isConfirm = confirm("해당 민원에 포함된 개인정보를 삭제하시겠습니까?\n삭제항목 : 휴대전화번호, 이메일, 첨부파일, 본인인증");
		if (!isConfirm) {
			return;
		}
		 
		$.ajax({
			type	: "post",
			url		: "remove.do",
			data	: $("[name='srchForm']").serialize(),
			dataType: "json",
			success : function(response, status, xhr) {
				var result	= response.result;
				var message = response.message;
				
				if (result == 'fail' || !!message) {
					alert("실패하였습니다.");
				} else {
					$("#srchForm").attr("action", "info.do").submit();
				}
			}
		});
	});
	<%--</c:if>--%>
	
	<c:if test="${not empty acntInfo  and cvplInfo.stateYn ne 'Y' and  (not empty cvplInfo.mbtlnum or not empty cvplInfo.email) and (cvplInfo.cvplSttusCode eq '0' or cvplInfo.cvplSttusCode eq '1' or cvplInfo.cvplSttusCode eq '2' or cvplInfo.cvplSttusCode ne '9')}">
	// 통합계정 변경
	$("#saveBtn").click(function() {
		/*
		var status = $("#cvplSttusCode").val();
		if(!!!status) {
			alert("상태값을 완료로 선택해주세요.");
			$("#cvplSttusCode").focus();
			return;
		}
		*/

		var message = "<c:out value="${confirm}" />";
		<c:choose>
			<c:when test="${cvplInfo.cvplSeCode eq '2'}">
				var name = $("#changeUserNm").val();
				message = message.replace("name", name);
			</c:when>
			<c:when test="${cvplInfo.cvplSeCode eq '3'}">
				var birthday = $("#birthday0").val()+"-"+$("#birthday1").val()+"-"+$("#birthday2").val();
				$("#changeBrthdy").val(birthday);
				message = message.replace("birthday", birthday);
			</c:when>
		</c:choose>
		
		var isConfirm = confirm(message);
		if (!isConfirm) return;
		
		$("[name='saveForm'] #type").val("sso");
		
		$.ajax({
			type	: "post",
			url		: "/minwon/cv/cvpl/save.do",
			data	: $("[name='saveForm']").serialize(),
			dataType: "json",
			success : function(response, status, xhr) {
				var result	= response.result;
				var message = response.message;
				if (result == 'fail' || !!message) {
					alert("실패하였습니다.");
				} else {
					$("#srchForm").attr("action", "info.do").submit();
				}
				
			}
		});
	});
	</c:if>
});

function fn_move(seq) {
	if (!seq) return;
	
	$("#cvplSeq").val(seq);
	$("[name='srchForm']").attr("action", "info.do");
	$("[name='srchForm']").submit();
}
</script>

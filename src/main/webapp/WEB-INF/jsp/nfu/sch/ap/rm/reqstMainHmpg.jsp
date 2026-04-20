<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:if test="${ctx ne 'apple'}">
<style type="text/css">
.basic_tb {width:100%; border:1px solid #cdd2d9; border-top:3px solid #405467; font-family:"Nanum"; font-size:13px; letter-spacing:0px;}
.basic_tb th {font-size:14px; background:#f5f5f5; font-family:"NanumBold"}
.basic_tb th, 
.basic_tb td {color:#222; padding:10px 15px; border:1px solid #cdd2d9}
.basic_tb td {font-size:13px; font-family:"Nanum";}
.joinCont .box_agree .agrScroll{height: auto;}
.joinCont .box_agree {margin-bottom:20px;}
.basic_tb input{border:1px solid; border-color: grey;}
.w10{width:10%;}
  
</style>
</c:if>

<script type="text/javascript">
// 온라인 신청 등록 페이지
function insertReqstPage(){
	var sysId = $("#sysId").val();
	
	if (sysId == "N") {
		alert("등록할 홈페이지를 선택해주세요.");
		return;
	}
	
	$("#searchForm").attr("action", "/<c:out value='${ctx}'/>/rm/reqst/insertPage.do?mi=<c:out value='${currMenuId}'/>").submit();
}

// 온라인 신청 상세보기
function selectReqstInfo(id){
	$("input[name='reqstNo']").val(id);
	$("#searchForm").attr("action", "/<c:out value='${ctx}'/>/rm/reqst/viewPage.do?mi=<c:out value='${currMenuId}'/>").submit();
}

// 신청
function btnCancel() {
	//초기화
	//$("#reqstUsnm").val("") ;
	$("#reqstPhone").val("") ;
	$("#reqstNo").val("") ; //초기화안됌
	//$("input[name='reqstNo']").val(id);
	$("#onlineInfo").css("display", "none");
	$("#reqstListDiv").css("display", "block");
	
}

function reqstInsertInfo(id, time, name){
	if (time == "N") {
		alert("신청기간이 만료되었습니다.");
		return;
	}
	var userInfo = "<c:out value="${userInfo}"/>";
	if (userInfo == "N") {
		alert("로그인 후 신청해주세요.");
		return;
	}
	$("#reqstNo").val(id) ;
	var authCheck = "N";
	$.ajax({
		type : "post",
		url : "/<c:out value='${ctx}'/>/rm/reqst/insertReqstAuthCheck.do",
		data : $("form[name='searchForm']").serialize(),
		dataType : "json",
		success : function(data){
			if (data.reqstAuth != "Y") {
				alert("신청 권한이 없습니다.");
				return;
			}else {
				if (data.checkValue != "Y") {
					alert("마감되었습니다.");
					return;
				}
			} 
			//권한 체크
			if(data.reqstAuth == "Y" && data.checkValue == "Y"){
				$("#reqstListDiv").css("display", "none");
				$("#onlineInfo h4").text(name+"신청");
				$("#onlineInfo").css("display", "block");
				$("#reqstUsnm").focus();
			}
			
		},
 		error : function(data){
 			authCheck = "N";
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}			 
	}); 
}





function reqstInsert(){

	var userInfo = "<c:out value="${userInfo}"/>";
	
	if (userInfo == "N") {
		alert("로그인 후 신청해주세요.");
		return;
	}
	
	
	if ($("input[name='reqstUsnm']").val() == "") {
		alert("이름을 입력해주세요.");
		$("#reqstUsnm").focus();
		return;
	}
	var iemUseAt2 = "${reqstIemMap.iemUseAt2}";
	var iemUseAt3 = "${reqstIemMap.iemUseAt3}";
	var iemUseAt4 = "${reqstIemMap.iemUseAt4}";
	var iemUseAt5 = "${reqstIemMap.iemUseAt5}";
	
	
	if(iemUseAt2 != "N"){
		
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
	}
	if(iemUseAt3 == "Y"){
		var emailId = $("#emailId").val();
		var postfixEmail = $("#selectEmail").val();
		var emailFullAddress = emailId + "@" + postfixEmail;
		var reg_email = /^([0-9a-zA-Z_\.-]+)@([0-9a-zA-Z_-]+)(\.[0-9a-zA-Z_-]+){1,2}$/;

	   if(!reg_email.test(emailFullAddress)) {     
		   alert("이메일 주소를 다시 확인해주세요.");
	          return;       
		}else{
			$("#reqstEmail").val(emailFullAddress);
		}        
	}
	
	if(iemUseAt4 == "Y"){
		var etc1 = $("#etc1").val();
		var etcNm = "${reqstIemMap.etc1}";
		if(etc1 == ""){
			alert(etcNm+"을 입력해주세요.");
			return;
		}
	}
	
	if(iemUseAt5 == "Y"){
		var etc2 = $("#etc2").val();
		var etcNm2 = "${reqstIemMap.etc2}";
		if(etc2 == ""){
			alert(etcNm2+"을 입력해주세요.");
			return;
		}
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
		url : "/<c:out value='${ctx}'/>/rm/reqst/insertReqstMberInfo.do",
		data : $("form[name='searchForm']").serialize(),
		dataType : "json",
		success : function(data){
			if (data.reqstAuth == "N") {
				alert("신청 권한이 없습니다.");
			} else {
				if (data.queryCount > 0) {
					alert("신청되었습니다.");
				} else {
					if (data.checkValue == "N") {
						alert("마감되었습니다.");
					} else {
						alert("신청에 실패하였습니다.");
					}
				}
			}
			
			location.href = "/<c:out value='${ctx}'/>/rm/reqst/main.do?mi=<c:out value='${currMenuId}'/>";
		},
 		error : function(data){
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}			 
	}); 
}

// 취소
function reqstDelete(id, time){
	if (time == "N") {
		alert("신청기간이 만료되었습니다.");
		return;
	}
	
	var userInfo = "<c:out value="${userInfo}"/>";
	
	if (userInfo == "N") {
		alert("로그인 후 취소해주세요.");
		return;
	}
	
	if (!confirm("취소하시겠습니까?"))
		return;	
	
	$("input[name='nmprNo']").val(id);
	
	$.ajax({
		type : "post",
		url : "/<c:out value='${ctx}'/>/rm/reqst/deleteReqstMberInfo.do",
		data : $("form[name='searchForm']").serialize(),
		dataType : "json",
		success : function(data){
			if (data > 0) {
				alert("취소되었습니다.");
			} else {
				alert("취소에 실패하였습니다.");
			}
			
			location.href = "/<c:out value='${ctx}'/>/rm/reqst/main.do?mi=<c:out value='${currMenuId}'/>";
		},
		error : function(data){
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}			
	});
}
$(function () {
	

$(".basic").on("change",function(){
	var emailVal = $(this).val();
	if(emailVal == "custom"){
		$("#selectEmail").val("");
	}else{
		$("#selectEmail").val(emailVal);
	}
	
});
});
</script>

<form id="searchForm" name="searchForm" method="post">
	<input type="hidden" name="sysId" value="<c:out value="${ctx}"/>" />
	<input type="hidden" id="reqstNo" name="reqstNo" value="">
	<input type="hidden" id="nmprNo" name="nmprNo" value="">
	
<div id="reqstListDiv">
	<c:choose>
		<c:when test="${ctx eq 'help' }">
			<h4 class="tit1 mgt30">학교홈페이지 관리자교육 신청</h4>
		</c:when>
		<c:otherwise>
			<c:choose>
				<c:when test="${getMap.reqstGroupId ne null }">
				<h4 class="tit1 mgt30"><c:out value="${reqstIemMap.reqstGroupTitle}"/></h4>
				</c:when>
				<c:otherwise>
					<h4 class="tit1 mgt30">온라인 신청 리스트</h4>
				</c:otherwise>
			</c:choose>
			
		</c:otherwise>
	</c:choose>
	<div class="ar mgt10">
	<%-- 	<c:if test="${reqstInsertBtn eq 'Y'}">
			<button class="btn btn_blue" onclick="javascript:insertReqstPage();" type="button" title="신청등록">신청등록</button>
		</c:if> --%>
		<c:if test="${ctx eq 'help'}">
			<span class="colred"><b class="common_mr_px_5">※</b>중복신청 불가</span>
		</c:if>
		<c:if test="${userInfo eq 'Y'}">
			<button class="btn btn_green" onclick="location.href='/<c:out value="${ctx}"/>/rm/reqst/sttusPage.do?mi=<c:out value='${currMenuId}'/>&reqstGroupId=${getMap.reqstGroupId }'" type="button" title="나의 신청현황">나의 신청현황</button>
		</c:if>		
	</div>
	<table class="basic_tb">
		<colgroup>
			<col style="width: 8.8%;">
			<col style="width: 8.8%;">
			<col style="width: *%;">
			<col style="width: 11.5%;">
			<col style="width: 14%;">
			<col style="width: 16%;">
			<col style="width: 13.5%;">
		</colgroup>
		<tbody>
			<tr>
				<th scope="col">번호</th>
				<th scope="col">타입</th>
				<th scope="col">신청제목</th>
				<th scope="col">현/정원</th>
				<th scope="col">신청대상</th>
				<th scope="col">신청기간</th>
				<th scope="col">신청상태</th>
			</tr>
			<c:forEach items="${reqstList}" var="reqstList" varStatus="status">
				<tr class="ac">
					<td scope="col"><c:out value="${status.count}"/></td>			
					<td scope="col">
						<c:if test="${reqstList.reqstTy eq '1'}">수강</c:if>
						<c:if test="${reqstList.reqstTy eq '2'}">기타활동</c:if>
					</td>
					<td scope="col">
						<a href="#info" onclick="javascript:selectReqstInfo('<c:out value="${reqstList.reqstNo}"/>'); return;"><c:out value="${reqstList.reqstSj}"/></a>
	<%-- 					<c:choose>
							<c:when test="${reqstList.reqstConfmSttus eq 'C'}">[승인]</c:when>
							<c:when test="${reqstList.reqstConfmSttus eq 'R'}">[승인취소]</c:when>
							<c:otherwise>[승인대기]</c:otherwise>
						</c:choose>	 --%>
					</td>
					<td scope="col">
						<c:if test="${empty reqstList.nowReqstNmpr}">0/</c:if>
						<c:if test="${!empty reqstList.nowReqstNmpr}"><c:out value="${reqstList.nowReqstNmpr}"/>/</c:if>
						<c:out value="${reqstList.reqstNmpr}"/>
					</td>
					<td scope="col">
						<c:out value="${reqstList.reqstTrget}"/>
					</td>				
					<td scope="col">
						<c:choose>
							<c:when test="${reqstList.reqstPdUseAt eq 'Y'}">
								<c:out value="${reqstList.reqstBgnde}"/><br/>~ <c:out value="${reqstList.reqstEndde}"/>
							</c:when>
							<c:otherwise>무기한</c:otherwise>
						</c:choose>
					</td>
					<td scope="col">
						<c:if test="${reqstList.reqstConfmSttus eq 'C'}">
							<c:choose>
								<c:when test="${reqstList.nmprNo eq 0 || empty reqstList.nmprNo}">
									<c:if test="${!empty reqstList.nowReqstNmpr}">
			 							<c:choose>
											<c:when test="${reqstList.timeCheck eq 'H' }">
<!-- 												<button class="btn_S btn_green" type="button" title="대기">대기</button> -->
												대기
											</c:when>
											<c:when test="${reqstList.nowReqstNmpr eq reqstList.reqstNmpr || reqstList.timeCheck eq 'N'}">
<!-- 												<button class="btn_S btn_dark" type="button" title="마감">마감</button>																 -->
												마감															
											</c:when>
											<%-- 중복체크 관련--%>
											<c:when test="${reqstIemMap.reqstMulit eq 'N'}">
												<c:choose>
													<c:when test="${reqstInsertHelpCheck eq 'Y'}">
														미신청<br/>
														<button class="btn_S btn_blue" onclick="javascript:reqstInsertInfo('<c:out value="${reqstList.reqstNo}"/>', '<c:out value="${reqstList.timeCheck}"/>', '<c:out value="${reqstList.reqstSj}"/>' ); return;" type="button" title="신청">신청</button>	
													</c:when>
													<c:otherwise>
<!-- 														<button class="btn_S btn_red" type="button" title="마감">신청불가</button> -->
														신청불가
													</c:otherwise>
												</c:choose>
												
											</c:when>
											<c:otherwise>
												미신청<br/>
												<button class="btn_S btn_blue" onclick="javascript:reqstInsertInfo('<c:out value="${reqstList.reqstNo}"/>', '<c:out value="${reqstList.timeCheck}"/>','<c:out value="${reqstList.reqstSj}"/>'); return;" type="button" title="신청">신청</button>	
											</c:otherwise>
										</c:choose>
									</c:if>
									<c:if test="${empty reqstList.nowReqstNmpr}">
										미신청<br/>
										<button class="btn_S btn_blue" onclick="javascript:reqstInsertInfo('<c:out value="${reqstList.reqstNo}"/>', '<c:out value="${reqstList.timeCheck}"/>','<c:out value="${reqstList.reqstSj}"/>'); return;" type="button" title="신청">신청</button>
									</c:if>
								</c:when>
								<c:otherwise>
<!-- 									신청완료<br/> -->
									<button class="btn_S btn_green" type="button" title="신청완료">신청완료</button><br/>
									<%-- <button class="btn_S btn_red" onclick="javascript:reqstDelete('<c:out value="${reqstList.nmprNo}"/>', '<c:out value="${reqstList.timeCheck}"/>'); return;" type="button" title="취소">취소</button> --%>						
								</c:otherwise>
							</c:choose>
						</c:if>
						<c:if test="${reqstList.reqstConfmSttus ne 'C'}">미승인</c:if>					
					</td>
					<c:set var="currIdx" value="${currIdx-1}" />
				</tr>		
			</c:forEach>
		</tbody>
	</table>
 </div>
 <div id="onlineInfo" style="display:none">
<h4 class="tit1 mgt30">온라인 신청</h4>
<div class="joinCont">
	<div class="box_agree">
		<div class="agrScroll">
		
		<c:choose>
		<c:when test="${ctx eq 'help'}">
		<br>
		
		<span>학교통합홈페이지를 통한 온라인 신청을 위하여 아래와 같이 개인정보를 수집‧이용하고 있습니다. 내용을 자세히 읽으신 후 동의 여부를 결정하여 주십시오.</span>
			<ul>
				<li style="font-size:13px;"><span>1.수집 목적 :온라인 신청자 현황 관리 및 온라인 신청관련 안내</span></li>
				<li style="font-size:13px;"><span>2.수집 항목 : 이름, 연락처 </span></li>
				<li style="font-size:16px;" ><span><b>3.보유 및 이용기간 : 신청 강의 종료시까지</b></span></li>
				<li style="font-size:13px;"><span>4. 동의를 거부할 권리가 있으나 동의 거부 시 온라인 신청에 제한을 받을 수 있습니다.</span></li>
				
			</ul>
		</c:when>
		<c:otherwise>
		<br>
		<span>학교통합홈페이지를 통한 온라인 신청을 위하여 아래와 같이 개인정보를 수집‧이용하고 있습니다. 내용을 자세히 읽으신 후 동의 여부를 결정하여 주십시오.</span>
			<ul>
				<li style="font-size:13px;"><span>1.수집 목적 :
					<c:choose>
					<c:when test="${reqstIemMap.colctPuprs ne null &&  reqstIemMap.iemUseAt1 eq 'Y'}"> 
						<c:out value="${reqstIemMap.colctPuprs}"/>
					</c:when>
					<c:otherwise>
						온라인 신청자 현황 관리 및 온라인 신청관련 안내
					</c:otherwise>
					</c:choose>
				</span></li>
				<c:set var="item" value="이름,아이디"/>
				<c:if test="${reqstIemMap.iemUseAt2 eq 'Y'}">
					<c:set var="item" value="${item },연락처"/>
				</c:if>
				<c:if test="${reqstIemMap.iemUseAt3 eq 'Y'}">
					<c:set var="item" value="${item },이메일"/>
				</c:if>
				<c:if test="${reqstIemMap.iemUseAt4 eq 'Y'}">
					<c:set var="item" value="${item },${reqstIemMap.etc1 }"/>
				</c:if>
				<c:if test="${reqstIemMap.iemUseAt5 eq 'Y'}">
					<c:set var="item" value="${item },${reqstIemMap.etc2 }"/>
				</c:if>
				<li style="font-size:13px;" ><span>2.수집 항목 : <c:out value="${item}"/> </span>
				<li style="font-size:16px;" ><span><b>3.보유 및 이용기간 :
					<c:choose>
						<c:when test="${reqstIemMap.holdPd ne null &&  reqstIemMap.iemUseAt1 eq 'Y'}"> 
							<c:out value="${reqstIemMap.holdPd}"/>
						</c:when>
						<c:otherwise>
							 온라인 신청 종료시까지 
						</c:otherwise>
					</c:choose>
					</b></span>
				<li style="font-size:13px;" ><span>4. 동의를 거부할 권리가 있으나 동의 거부 시 온라인 신청에 제한을 받을 수 있습니다.</span></li>
				</li>
			</ul>
		</c:otherwise>
	</c:choose>
			
		</div>
		<p class="ta_r"><input type="checkbox" name="agr1" id="agr1" class="agr_chk"> <label for="agr1">개인정보 수집·이용에 동의합니다.</label></p>
	</div>

</div>
<input type="hidden" id="reqstPhone" name="reqstPhone" value="" />
<table class="basic_tb">
	<colgroup>
		<col style="width: 20%;">
		<col style="width: 80%;">
<%-- 		<col style="width: 15%;"> --%>
<%-- 		<col style="width: 25%;"> --%>
	</colgroup>
	<tbody>
		<tr>
			<th scope="col">이름</th>
			<td scope="col">
		
			<input type="text" id="reqstUsnm" name="reqstUsnm" value="<c:out value="${memInfo.mberNm}"/>" readonly="readonly" class="txt common_lh_px_20 common_height_px_21"/>
			
			</td>
			<tr>
				<th scope="col">아이디</th>
			<td scope="col">
		
			<input type="text" id="reqstUsId" name="reqstUsId" value="<c:out value="${memInfo.mberId}"/>" readonly="readonly" class="txt common_lh_px_20 common_height_px_21"/>
			
			</td>
				</tr>
		</tr>
			<c:if test="${reqstIemMap.iemUseAt2 eq 'Y' || reqstIemMap.iemUseAt2 eq null}">
		<tr>
	
			<th scope="col">연락처</th>
			<td>
			<input type="text" name="phone1" id="phone1" value="" class="frm_input w10" title="휴대폰전화 앞자리">
<!-- 				<select name="phone1" id="phone1" title="휴대폰전화 앞자리"> -->
<!-- 					<option value="">선택</option> -->
<!-- 					<option value="010">010</option> -->
<!-- 					<option value="011">011</option> -->
<!-- 					<option value="016">016</option> -->
<!-- 					<option value="017">017</option> -->
<!-- 					<option value="018">018</option> -->
<!-- 					<option value="019">019</option> -->
<!-- 				</select> -->
				-
				<input type="text" name="phone2" id="phone2" value="" class="frm_input w10" title="휴대폰전화 중간자리">
				-
				<input type="text" name="phone3" id="phone3" value="" class="frm_input w10" title="휴대폰전화 뒷자리">
			</td>
		</tr>
		</c:if>
		<c:if test="${reqstIemMap.iemUseAt3 eq 'Y'}">
		<tr>
			<th scope="col">이메일</th>
			<td scope="col">
			<input type="text" class="input email_box" maxlength="25" id="emailId" name="emailId" title="이메일 아이디"/>
										<span class="email_dash">@</span>
										<input type="text" id="selectEmail" class="input email_box mgr10" maxlength="25" name="postfixEmail" title="이메일 주소">
										<select id="" class="basic" data-custom-class="custom email_custom">
											<option value="naver.com">naver.com</option>
											<option value="daum.net">daum.net</option>
											<option value="hanmail.net">hanmail.net</option>
											<option value="nate.com">nate.com</option>
											<option value="gmail.com">gmail.com</option>
											<option value="paran.com">paran.com</option>
											<option value="yahoo.com">yahoo.com</option>
											<option value="lycos.co.kr">lycos.co.kr</option>
											<option value="hotmail.com">hotmail.com</option>
											<option value="custom"  selected="selected">직접입력</option>
										</select>
 			<input type="hidden" id="reqstEmail" name="reqstEmail" value="" class="txt common_lh_px_20 common_height_px_21"/>
 			</td>
		</tr>
		</c:if>
		<script>
		         
		
		
		</script>
		<c:if test="${reqstIemMap.iemUseAt4 eq 'Y' && reqstIemMap.etc1 ne null}">
		<tr>
			<th scope="col"><c:out value="${reqstIemMap.etc1}"/></th>
			<td scope="col">
			<input type="text" class="input" style="width:430px;" id="etc1" name="etc1" title="기타항목1"/>
		</tr>
		</c:if>
		<c:if test="${reqstIemMap.iemUseAt5 eq 'Y'  && reqstIemMap.etc2 ne null}">
		<tr>
			<th scope="col"><c:out value="${reqstIemMap.etc2}"/></th>
			<td scope="col">
			<input type="text" class="input" id="etc2" style="width:430px;" name="etc2" title="기타항목2"/>
		</tr>
		</c:if>
	</tbody>
</table>

<div class="ar mgt10">
	<a href="javascript:reqstInsert()">
		<span class="btn btn_blue" id="btnInsertReqst" type="button" title="등록">등록</span>
	</a>
	<a href="javascript:btnCancel()">
		<span class="btn btn_dark" id="btnInsertReqst" type="button" title="취소">취소</span>
	</a>
	
</div>	
</div>		
</form>



		
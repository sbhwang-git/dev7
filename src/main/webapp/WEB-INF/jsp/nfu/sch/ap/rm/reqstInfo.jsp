<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link href="/css/sch/com/jquery/jquery-confirm.min.css" rel="stylesheet">
<script src="/js/sch/jquery-confirm.min.js"></script>

<% String mi = (String) request.getAttribute("currMenuId"); %>

<c:if test="${ctx ne 'apple'}">
<style type="text/css">
.detail_tb { width:100%; border:1px solid #cdd2d9; font-family:"Nanum"; font-size:13px; letter-spacing:-1px;}
.detail_tb th { font-size:14px; background:#e8ebf0; font-family:"NanumBold"}
.detail_tb th, 
.detail_tb td { color:#222; line-height:20px; padding:15px; border:1px solid #cdd2d9}
.detail_tb td { font-size:13px; font-family:"Nanum";}
.detail_tb td button.btn, .detail_tb td button.btn_default { margin:0 !important}

.basic_tb {width:100%; border:1px solid #cdd2d9; border-top:3px solid #405467; font-family:"Nanum"; font-size:13px; letter-spacing:-1px;}
.basic_tb th {font-size:14px; background:#f5f5f5; font-family:"NanumBold"}
.basic_tb th, 
.basic_tb td {color:#222; padding:10px 15px; border:1px solid #cdd2d9}
.basic_tb td {font-size:13px; font-family:"Nanum";}
</style>
</c:if>
<c:set var="appleInfo" value="${ssId }_SSmberInfo_apple_sch" />
<script type="text/javascript">
// 수정
$(document).on("click", "#btnUpdateReqst", function(){
	$("form[name='selectReqstForm']").attr("action", "/<c:out value='${ctx}'/>/rm/reqst/updatePage.do").submit();
});

//삭제 및 미사용 
function deleteReqst (value){
	
	var url = "/<c:out value='${ctx}'/>/rm/reqst/reqstDelete.do";
	
	if(value == "Y"){
		if (!confirm("사용하시겠습니까?"))
			return;
		url = "/<c:out value='${ctx}'/>/rm/reqst/reqstUseUpdate.do";
	}else if(value == "D"){
		if (!confirm("삭제하시겠습니까?"))
			return;
	}else{
		if (!confirm("미사용하시겠습니까?"))
			return;
	}
	
	$("#reqstUseCheck").val(value);
	
	
	
	
	$.ajax({
		type : "post",
		url : "/<c:out value='${ctx}'/>/rm/reqst/reqstDelete.do",
		data : $("form[name='selectReqstForm']").serialize(),
		dataType : "json",
		success : function(data) {
			if (data == 1){
				if(value == "Y"){
					alert("사용 변경 하였습니다.");
				}else if(value == "D"){
					alert("삭제되었습니다.");
				}else{
					alert("미사용되었습니다.");
				}
				selectReqstMain();
			} else {
				if(value == "Y"){
					alert("사용 변경 실패하였습니다.");
				}else if(value == "D"){
					alert("삭제를 실패하였습니다.");
				}else{
					alert("미사용처리를 실패하였습니다.");
				}
			}
			
		},
		error : function(data) {
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}		
	});	
}

// 메인
function selectReqstMain(){
	var sysId = "<c:out value='${ctx}'/>";
	var action = "/" + sysId + "/rm/reqst/main.do";
	
	if (sysId != "apple")
		action += "?mi=<%=mi%>";
	
	$("form[name='selectReqstForm']").attr("action", action).submit();	
}

// 승인
$(document).on("click", ".updateConfm", function(){
	var sttus = $(this).attr("data-val");
	var reqstNo = $("input[name='reqstNo']").val();
	var sysId = $("#sysId").val();
		
	if (sttus == "C") {
		if (!confirm("승인하시겠습니까?"))
			return;
	} else {
		if (!confirm("승인 거부하시겠습니까?"))
			return;
	}
	
	$.ajax({
		type : "post",
		url : "/apple/rm/reqst/updateReqstConfmSttus.do",
		data : {
			reqstConfmSttus : sttus,
			reqstNo : reqstNo,
			sysId : sysId
		},
		dataType : "json",
		success : function(data) {
			if (data == 1) {
				if (sttus == "C") {
					alert("승인되었습니다.");
				} else {
					alert("승인 거부되었습니다.");
				}
			}
			
			selectReqstMain();
		},
		error : function(data) {
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}		
	});		
});

// 엑셀 다운로드
$(document).on("click", ".reqstExcel", function(){
	// 다운로드 목적 등록
	$.ajax({
		type : "post",
		url : "/<c:out value='${ctx}'/>/rm/reqst/excelDownResnPage.do",
		success : function(data) {
			$.confirm({
				title : '<h3 class="tit1">엑셀파일 다운로드 사유 입력<h3>',
				boxWidth : '50%',
				useBootstrap : false,
				content : data,
 				buttons : {
 					formSubmit : {
						text : '사유등록 및 다운로드',
						btnClass : 'btn-blue',
						action : function () {
							var downPurpose = $("input[name='downPurpose']").val();
							if (downPurpose.trim() == "") {
								alert("엑셀 파일 다운로드 사유를 입력해주세요.");
								return false;
							} else if (downPurpose.trim().length < 2) {
								alert("엑셀 파일 다운로드 사유를 정확히 입력해주세요.");
								return false;
							}
							
							loadingStart();
							$("form[name='selectReqstForm']").attr("action", "/<c:out value='${ctx}'/>/rm/reqst/reqstExcelDownload.do?downPurpose=" + downPurpose).submit();
							loadingEnd()
						}
					},
					close : {
						text: '닫기',
						btnClass: 'btn-dark popClose'
					}
				},
			})
		},
		error : function(data) {
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}		
	});
});

// 신청 복구
$(document).on("click", ".insertReqst", function(){
	if (!confirm("신청을 복구하시겠습니까?"))
		return;
	
	var noData = $(this).attr("data-val");
	$("input[name='nmprNo']").val(noData);
	
	var idData = $(this).attr("data-id");
	$("input[name='reqstUsid']").val(idData);	
	
	var check = $("#timeCheck").val();
	
	if (check == "N") {
		alert("신청이 종료되었습니다.");
		return;
	}
	
	var sysId = "<c:out value='${ctx}'/>";
	var action = "/" + sysId + "/rm/reqst/viewPage.do";
	
	if (sysId != "apple")
		action += "?mi=<%=mi%>";	
	
	$.ajax({
		type : "post",
		url : "/<c:out value='${ctx}'/>/rm/reqst/mberInsert.do",
		data : $("form[name='selectReqstForm']").serialize(),
		dataType : "json",
		success : function(data){
			if (data > 0) {
				alert("복구되었습니다.");
				$("form[name='selectReqstForm']").attr("action", action).submit();
			} else {
				alert("복구에 실패하였습니다.");
			}
		},
 		error : function(data){
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}			 
	});
});

// 취소
$(document).on("click", ".deleteReqst", function(){
	if (!confirm("신청을 취소하시겠습니까?"))
		return;	
	
	var noData = $(this).attr("data-val");
	$("input[name='nmprNo']").val(noData);
	
	var idData = $(this).attr("data-id");
	$("input[name='reqstUsid']").val(idData);	
	
	var check = $("#timeCheck").val();
	
	if (check == "N") {
		alert("신청이 종료되었습니다.");
		return;
	}	
	
	var sysId = "<c:out value='${ctx}'/>";
	var action = "/" + sysId + "/rm/reqst/viewPage.do";
	
	if (sysId != "apple")
		action += "?mi=<%=mi%>";	
	
	$.ajax({
		type : "post",
		url : "/<c:out value='${ctx}'/>/rm/reqst/mberDelete.do",
		data : $("form[name='selectReqstForm']").serialize(),
		dataType : "json",
		success : function(data){
			if (data > 0) {
				alert("취소되었습니다.");
				$("form[name='selectReqstForm']").attr("action", action).submit();
			} else {
				alert("취소에 실패하였습니다.");
			}
		},
		error : function(data){
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}			
	});
});
</script>
 
<form name="selectReqstForm" method="post">
<h4 class="tit1 mgt30">온라인 신청 정보</h4>
<input type="hidden" name="sysId" id="sysId" value="<c:out value="${sysId}"/>">
<input type="hidden" name="reqstNo" value="<c:out value="${reqstInfo.reqstNo}"/>">
<input type="hidden" name="reqstSj" value="<c:out value="${reqstInfo.reqstSj}"/>">
<input type="hidden" name="reqstUsid" value="">
<input type="hidden" name="nmprNo" value="">
<input type="hidden" id="timeCheck" value="<c:out value="${reqstInfo.timeCheck}"/>">
<input type="hidden" name="reqstUseCheck" id="reqstUseCheck" value="">
<input type="hidden" name="reqstGroupId" id="reqstGroupId" value="${reqstGroupIem.reqstGroupId}" />
<table class="detail_tb">
	<colgroup>
		<col style="width: 20%">
		<col style="width: 80%">
	</colgroup>
	<tbody>
		<tr>
			<th scope="row">신청제목</th>
			<td class="font_b"><c:out value="${reqstInfo.reqstSj}"/></td>
		</tr>
<!-- 		<tr> -->
<!-- 			<th scope="row">신청타입</th> -->
<!-- 			<td class="font_b"> -->
<%-- 				<c:if test="${reqstInfo.reqstTy eq '1'}">수강</c:if> --%>
<%-- 				<c:if test="${reqstInfo.reqstTy eq '2'}">기타활동</c:if> --%>
<!-- 			</td> -->
<!-- 		</tr>	 -->
		<tr>
			<th scope="row">신청인원</th>
			<td class="font_b"><c:out value="${reqstInfo.reqstNmpr}"/></td>
		</tr>
		<tr>
			<th scope="row">신청대상</th>
			<td class="font_b"><c:out value="${reqstInfo.reqstTrget}"/></td>			
		</tr>
		<c:if test="${ctx eq 'apple'}">
			<tr>
				<th scope="row">신청권한</th>
				<td class="font_b">
					<c:set var="reqstAuthor" value=",${reqstInfo.reqstAuthor}," />
					<input type="checkbox" name="reqstAuthor" value="common=0" <c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">checked</c:if> title="전체" disabled="disabled" />&nbsp;전체&nbsp;&nbsp;&nbsp;&nbsp;
					<input type="checkbox" name="reqstAuthor" value="common=5" <c:if test="${fn:indexOf(reqstAuthor,',common=5,') > -1}">checked</c:if> 
					<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">checked</c:if> title="학생" disabled="disabled" />&nbsp;학생&nbsp;&nbsp;&nbsp;&nbsp;
					<input type="checkbox" name="reqstAuthor" value="common=6" <c:if test="${fn:indexOf(reqstAuthor,',common=6,') > -1}">checked</c:if> 
					<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">checked</c:if> title="학부모" disabled="disabled" />&nbsp;학부모&nbsp;&nbsp;&nbsp;&nbsp;
					<input type="checkbox" name="reqstAuthor" value="common=8" <c:if test="${fn:indexOf(reqstAuthor,',common=8,') > -1}">checked</c:if> 
					<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">checked</c:if> title="교사" disabled="disabled" />&nbsp;교사&nbsp;&nbsp;&nbsp;&nbsp;
					<input type="checkbox" name="reqstAuthor" value="common=3" <c:if test="${fn:indexOf(reqstAuthor,',common=3,') > -1}">checked</c:if> 
					<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">checked</c:if> title="직원" disabled="disabled" />&nbsp;직원&nbsp;&nbsp;&nbsp;&nbsp;
					<input type="checkbox" name="reqstAuthor" value="common=2" <c:if test="${fn:indexOf(reqstAuthor,',common=2,') > -1}">checked</c:if> 
					<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">checked</c:if> title="일반" disabled="disabled" />&nbsp;일반&nbsp;&nbsp;&nbsp;&nbsp;
					<input type="checkbox" name="reqstAuthor" value="common=1" <c:if test="${fn:indexOf(reqstAuthor,',common=1,') > -1}">checked</c:if> 
					<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">checked</c:if> title="비회원" disabled="disabled" />&nbsp;비회원&nbsp;&nbsp;&nbsp;&nbsp;
<%-- 				<input type="checkbox" name="reqstAuthor" value="common=4" <c:if test="${fn:indexOf(reqstAuthor,',common=4,') > -1}">checked</c:if> disabled="disabled" class="chkEtc" />&nbsp;기타권한 --%>
					<input type="checkbox" name="reqstAuthor" value="common=19" <c:if test="${fn:indexOf(reqstAuthor,',common=19,') > -1}">checked</c:if> disabled="disabled" class="chkGroup" />&nbsp;그룹
				
					 <b id="reqstAuthorEtc" style='display:<c:if test="${fn:indexOf(reqstAuthor,',common=4,') == -1}">none</c:if> '> <br>
						<br> 
						<span class="bul mgt10">기타권한 선택</span>&nbsp;&nbsp;&nbsp;&nbsp;
							<select name="reqstAuthorEtc" id="reqstAuthorEtc" class="setEtc">
								<option value="" title="선택">선택</option>
								<c:forEach var="author" items="${authorList}">
						 		 	<option value="<c:out value="${author.authorCode}"/>" title="<c:out value="${author.authorNm}" />"><c:out value="${author.authorNm}" /></option> 
								 </c:forEach>
						    </select>&nbsp;
						    <a href="javascript:" class="btn_S btn_yellow etcSetBtn" data-id="reqstAuthor">선택</a><br><br>
						    
						<span id="reqstAuthorEtcList">
						  <c:forEach var="author" items="${authorList}">
						  	<c:set var='authorCode' value=',${author.authorCode },'/>
							<c:if test="${fn:indexOf(reqstAuthor, authorCode) > -1}"> 
								<b id='reqstAuthor<c:out value="${author.authorCode}"/>' class='reqstAuthor_etc'>
								 <span class='btn_S btn_white'><c:out value="${author.authorNm}" />
								 <input type='hidden' name='reqstAuthor' id='reqstAuthor<c:out value="${author.authorCode}"/>' value='<c:out value="${author.authorCode}"/>'  class='reqstAuthorAuthorInput' /></span>&nbsp;&nbsp;
								 <a href='javascript:' class='etcDelBtn' data-id='<c:out value="${author.authorCode}"/>' data-ty='reqstAuthor'>
								 <img id='etcDelBtn' src='/images/sch/ap/delete.png' class ='deteBtn_m' style='width:10px' /></a>&nbsp;&nbsp;
								</b>
							</c:if>
						  </c:forEach>
						</span>
				  	  </b>
				  	  
					
					   <b id="reqstAuthorGroup" style='display:<c:if test="${fn:indexOf(reqstAuthor,',common=19,') == -1}">none</c:if> '> <br>
						<br> 
						<span class="bul mgt10">그룹 선택</span>&nbsp;&nbsp;&nbsp;&nbsp;
						    
						<span id="reqstAuthorGroupList">
						  <c:forEach var="group" items="${groupList}">
						  	<c:set var='groupCode' value=',${group.groupCode },'/>
							<c:if test="${fn:indexOf(reqstAuthor, groupCode) > -1}"> 
								<b id='reqstAuthor<c:out value="${group.groupCode}"/>' class='reqstAuthor_group'>
								 <span class='btn_S btn_white'><c:out value="${group.groupNm}" />
								 <input type='hidden' name='reqstAuthor' id='reqstAuthor<c:out value="${group.groupCode}"/>' value='<c:out value="${group.groupCode}"/>' class='reqstAuthorGroupInput' /></span>&nbsp;&nbsp;
								</b>
							</c:if>
						  </c:forEach>
						</span>
				  	  </b>
				</td>
			</tr>
		</c:if>
		<c:if test="${reqstInfo.reqstPdUseAt eq 'Y'}">
			<tr>
				<th scope="row">신청기간</th>
				<td class="font_b">
					<c:out value="${reqstInfo.reqstBgnde}"/> 
					&nbsp;&nbsp;&nbsp;&nbsp; 
					<c:if test="${not empty reqstInfo.reqstBgndeTime}">
					<c:set var="stimeSplit" value="${fn:split(reqstInfo.reqstBgndeTime,':') }" />
					${stimeSplit[0]}
					&nbsp;시&nbsp;&nbsp; 
					${stimeSplit[1]}
					&nbsp;분&nbsp;&nbsp;~&nbsp;&nbsp; 
					</c:if>
					<c:out value="${reqstInfo.reqstEndde}"/> 
					&nbsp;&nbsp;
					<c:if test="${not empty reqstInfo.reqstEnddeTime }">
					<c:set var="etimeSplit" value="${fn:split(reqstInfo.reqstEnddeTime,':') }" />
					${etimeSplit[0]}
					 &nbsp;시&nbsp;&nbsp;
					${etimeSplit[1]}
					&nbsp;분
					</c:if>
				</td>
			</tr>
		</c:if>
		<c:if test="${reqstInfo.operPdUseAt eq 'Y'}">
			<tr>
				<th scope="row">운영기간</th>
				<td class="font_b">
					<c:out value="${reqstInfo.operBgnde}"/> 
					&nbsp;&nbsp;&nbsp;&nbsp; 
					<c:set var="operBgndeTime" value="${fn:split(reqstInfo.operBgndeTime,':') }" />
					${operBgndeTime[0]}
					&nbsp;시&nbsp;&nbsp; 
					${operBgndeTime[1]}
					&nbsp;분&nbsp;&nbsp;~&nbsp;&nbsp; 
					<c:out value="${reqstInfo.operEndde}"/>
					&nbsp;&nbsp;&nbsp;&nbsp; 
					<c:set var="operEnddeTime" value="${fn:split(reqstInfo.operEnddeTime,':') }" />
					${operEnddeTime[0]}
					&nbsp;시&nbsp;&nbsp; 
					${operEnddeTime[1]}
					&nbsp;분&nbsp;&nbsp;
					
					 			
				</td>
			</tr>
		</c:if>	
		<c:if test="${ctx eq 'apple'}">	
			<tr>
				<th scope="row">사용여부</th>
				<td class="font_b">
					<c:if test="${reqstInfo.useAt eq 'Y'}">사용</c:if>
					<c:if test="${reqstInfo.useAt eq 'N'}">미사용</c:if>				
				</td>
			</tr>
		</c:if>
		<tr>
			<td colspan="2"><c:out value="${reqstInfo.reqstCn}" escapeXml="false"/></td>
		</tr>
<!-- 		<tr> -->
<!-- 			<th scope="row">비고</th> -->
<%-- 			<td class="font_b"><c:out value="${reqstInfo.etc}"/></td> --%>
<!-- 		</tr>															 -->
	</tbody>
</table>


<c:if test="${ctx eq 'apple'}">
<br/>
<h6 class="tit2 mgt20">신청 리스트</h6>
<div class="ar mgt10">
	<button class="btn btn_green reqstExcel" type="button" title="엑셀 다운로드">엑셀 다운로드</button>
</div>
<table class="basic_tb mgt20">
	<colgroup>
		<col style="width: 5%">
		<col style="width: 15%">
		<col style="width: 15%">
		<col style="width: 25%">
		<col style="width: 22%">
		<col style="width: 18%">
		
	</colgroup>
	<thead>
		<tr>
			<th scope="col"></th>
			<th scope="col">신청자</th>
			<th scope="col">신청자 이름</th>
			 <c:if test="${reqstGroupIem.iemUseAt2 eq 'Y'}">
			<th scope="col">연락처(휴대폰)</th>
			</c:if>
			<c:if test="${reqstGroupIem.iemUseAt3 eq 'Y'}">
			<th scope="col">이메일</th>
			</c:if>
			<c:if test="${reqstGroupIem.iemUseAt4 eq 'Y'}">
			<th scope="col">${reqstGroupIem.etc1 }</th>
			</c:if>
			<c:if test="${reqstGroupIem.iemUseAt5 eq 'Y'}">
			<th scope="col">${reqstGroupIem.etc2}</th>
			</c:if>
			<th scope="col">신청일</th>
			<th scope="col">신청상태</th>
			
		</tr>
	</thead>
	<tbody>
		<c:forEach items="${memberList}" var="memberList" varStatus="status">
			<tr class="ac">
				<th scope="row"><c:out value="${status.index + 1}"/></th>
				<td>
					<c:if test="${!empty memberList.mberNm}"><c:out value="${memberList.mberNm}"/></c:if>
					<c:if test="${empty memberList.mberNm}">비회원</c:if>
					<c:out value="(${memberList.reqstUsid})"/>
				</td>
				<td><c:out value="${memberList.reqstUsnm}"/></td>
				<c:if test="${reqstGroupIem.iemUseAt2 eq 'Y'}">
				<td><c:out value="${memberList.reqstPhone}"/></td>
				</c:if>
				<c:if test="${reqstGroupIem.iemUseAt3 eq 'Y'}">
					<td>${memberList.reqstEmail}</td>
				</c:if>
				<c:if test="${reqstGroupIem.iemUseAt4 eq 'Y'}">
					<td>${memberList.reqstEtc1 }</td>
				</c:if>
				<c:if test="${reqstGroupIem.iemUseAt5 eq 'Y'}">
					<td>${memberList.reqstEtc2}</td>
				</c:if>
				<td><c:out value="${memberList.reqstDt}"/></td>
				<td>
					<c:if test="${memberList.reqstAt eq 'Y'}">신청완료&nbsp;&nbsp;&nbsp;<button class="btn_S btn_red deleteReqst" data-val="<c:out value="${memberList.nmprNo}"/>" data-id="<c:out value="${memberList.reqstUsid}"/>" type="button" title="신청취소">신청취소</button></c:if>
					<c:if test="${memberList.reqstAt eq 'N'}">신청취소&nbsp;&nbsp;&nbsp;<button class="btn_S btn_blue insertReqst" data-val="<c:out value="${memberList.nmprNo}"/>" data-id="<c:out value="${memberList.reqstUsid}"/>" type="button" title="신청복구">신청복구</button></c:if>
				</td>
			</tr>
		</c:forEach>
	</tbody>
</table>
</c:if>

</form>
<div class="ac mgt10">
	<c:if test="${ctx eq 'apple' || reqstAuth eq 'Y'}">
<%-- 	<c:if test="${ctx eq 'apple' || not empty sessionScope[appleInfo]}"> --%>
		<c:if test="${reqstInfo.reqstConfmSttus eq 'W'}">
			<button class="btn btn_yellow updateConfm" data-val="C" type="button" title="승인">승인</button>
			<button class="btn btn_yellow updateConfm" data-val="R" type="button" title="승인거부">승인거부</button>
		</c:if>
		<c:if test="${reqstInfo.reqstConfmSttus eq 'R'}">
			<button class="btn btn_yellow updateConfm" data-val="C" type="button" title="승인">승인</button>
		</c:if>		
		<button class="btn btn_yellow" id="btnUpdateReqst" type="button" title="수정">수정</button>
		<c:choose>
			<c:when test="${reqstInfo.useAt eq 'N'}">
				<button class="btn btn_blue" onclick="javascript:deleteReqst('Y');" type="button" title="사용">사용</button>
			</c:when>
			<c:otherwise>
				<button class="btn btn_green" onclick="javascript:deleteReqst('N');" type="button" title="미사용">미사용</button>
			</c:otherwise>
		</c:choose>
		<button class="btn btn_red" onclick="javascript:deleteReqst('D');" type="button" title="삭제">삭제</button>
	</c:if>
	<button class="btn btn_dark" onclick="javascript:selectReqstMain();" type="button" title="목록">목록</button>
</div>
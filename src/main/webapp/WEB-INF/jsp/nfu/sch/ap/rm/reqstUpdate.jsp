<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<% String mi = (String) request.getAttribute("currMenuId"); %>

<c:if test="${ctx ne 'apple'}">
<style type="text/css">
.detail_tb { width:100%; border:1px solid #cdd2d9; font-family:"Nanum"; font-size:13px; letter-spacing:-1px;}
.detail_tb th { font-size:14px; background:#e8ebf0; font-family:"NanumBold"}
.detail_tb th, 
.detail_tb td { color:#222; line-height:20px; padding:15px; border:1px solid #cdd2d9}
.detail_tb td { font-size:13px; font-family:"Nanum";}
.detail_tb td button.btn, .detail_tb td button.btn_default { margin:0 !important}
</style>
</c:if>

<link href="/css/sch/com/jquery/select2.css" rel="stylesheet" />
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>
<script type="text/javascript" src="/js/sch/calendar.js"></script>
<script src="/js/sch/select2.js"></script> 
<script type="text/javascript">
// 운영기간 달력
$(function(){
	$("#operBeginDt, #operEndDt").datepicker({
		dateFormat: 'yy/mm/dd',
		closeText: '닫기',
		prevText: '이전 달',
		nextText: '다음 달',
		currentText: '오늘',
		yearRange: 'c-100:c+10',
		monthNames: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
		monthNamesShort: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
		dayNames: ['일','월','화','수','목','금','토'],
		dayNamesShort: ['일','월','화','수','목','금','토'],
		dayNamesMin: ['일','월','화','수','목','금','토'],
		weekHeader: 'Wk',
		firstDay: 0,
		isRTL: false,
		buttonImageOnly: true, //이미지표시
		showMonthAfterYear: true,
		showButtonPanel: true, 
		changeMonth: true, 
		changeYear: true,
	});		
	
	
	
	//그룹 select2
	$(".setGroup").select2({
		 width : '50%'
	});

	//기타 select2
	$(".setEtc").select2({
		 width : '50%'
	});

	
});

// 온라인 신청 정보 수정
$(document).on('click', '#btnUpdateReqst', function(){
	if (!confirm("수정하시겠습니까?"))
		return;
	
	if ($("input[name='reqstSj']").val() == "") {
		alert("신청제목을 입력해주세요.");
		return;
	}
	
	if ($("input[name='reqstTrget']").val() == "") {
		alert("신청대상을 입력해주세요.");
		return;
	}	
	
	if ($("input:checkbox[name='reqstAuthor']:checked").length == 0) {
		alert("신청권한을 선택해주세요.");
		return;
	}	
	if($("[name='reqstMenuId']").val() == ""){
		alert("메뉴를 선택해주세요");
		return;
	}
	
	
	if($("input[name='reqstPdUseAt']:checked").val() == "Y"){
		
		//신청시간 설정
		var beginTime = $("#reqstBgndeTime1").val() +":" +$("#reqstBgndeTime2").val();
		var endTime	 = $("#reqstEnddeTime1").val() +":" +$("#reqstEnddeTime2").val();
		$("#reqstBgndeTime").val(beginTime); 
		$("#reqstEnddeTime").val(endTime); 
	
		var beginDtCheck = $("#beginDt").val()+$("#reqstBgndeTime1").val()+$("#reqstBgndeTime2").val()
		var endDtCheck = $("#endDt").val()+$("#reqstEnddeTime1").val()+$("#reqstEnddeTime2").val()
		if(beginDtCheck >= endDtCheck){
			 alert("신청기간을 잘못설정하셨습니다.");
			 return;
		}
		
		//신청기간 체크
		var compareVal1 = $("#beginDt").val() + $("#reqstBgndeTime").val();
		var compareVal2 = $("#endDt").val() + $("#reqstBgndeTime").val();

	}
	
	if($("input[name='operPdUseAt']:checked").val() == "Y"){
		//운영시간 설정
		var beginTime = $("#operBgndeTime1").val() +":" +$("#operBgndeTime2").val();
		var endTime	 = $("#operEnddeTime1").val() +":" +$("#operEnddeTime2").val();
		$("#operBgndeTime").val(beginTime); 
		$("#operEnddeTime").val(endTime); 
		
		var operBeginDt = $("#operBeginDt").val()+$("#operBgndeTime1").val()+$("#operBgndeTime2").val()
		var operEndDt = $("#operEndDt").val()+$("#operEnddeTime1").val()+$("#operEnddeTime2").val()
		if(operBeginDt >= operEndDt){
			 alert("운영기간을 잘못설정하셨습니다.");
			 return;
		}
		
		//운영기간 체크
		var operVal1 = $("#operBeginDt").val() + $("#operBgndeTime").val();
		var operVal2 = $("#operEndDt").val() + $("#operBgndeTime").val();

	}
	
	var chkGroupLength = $(".chkGroup").length;
	var chkAt = "";
	var chkAuth = "";
	
	//체크 여부
	for(var i=0; i<chkGroupLength; i++){
 		if($(".chkGroup").eq(i).prop("checked")){
				//체크 여부
	    		chkAt = $(".chkGroup").eq(i).prop("checked");
	    		chkAuth = $(".chkGroup").eq(i).attr("name");
	    		if ( chkAt == true ) {
    				if( $("."+chkAuth+"_group").length == 0 ) {
    					alert("그룹을 선택해주세요.");
    					return;
    				}
	    		} 
		}
	}
	
	$("#reqstCn").val(reqstEdit.outputBodyHTML());
	$.ajax({
		type : "post",
		url : "/<c:out value='${ctx}'/>/rm/reqst/reqstUpdate.do",
		data : $("form[name='updateReqstForm']").serialize(),
		dataType : "json",
		success : function(data) {
			if (data == 1){
				alert("수정되었습니다.");
				selectReqstMain();
			} else {
				alert("수정에 실패하였습니다.");
			}
			
		},
		error : function(data) {
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}		
	});		
});

// 메인
function selectReqstMain(){
	var sysId = "<c:out value='${ctx}'/>";
	var action = "/" + sysId + "/rm/reqst/main.do";
	
	if (sysId != "apple")
		action += "?mi=<%=mi%>";
	
	$("form[name='updateReqstForm']").attr("action", action).submit();	
}

// 신청기간
$(document).on("click", "input[name='reqstPdUseAt']", function(){
	var reqstPdVal = $(this).val();
	
	if (reqstPdVal == 'Y') {
		$("#reqstPd").css("display", "");
	} else {
		$("#reqstPd").css("display", "none");
	}
});

// 운영기간
$(document).on("click", "input[name='operPdUseAt']", function(){
	var operPdVal = $(this).val();
	
	if (operPdVal == 'Y') {
		$("#operPd").css("display", "");
	} else {
		$("#operPd").css("display", "none");
	}
});

// 신청대상 - 전체
$(document).on("click", "#reqstAuthorAll", function(){
	var authName = $(this).attr("name");
	var trgetLen = $("input:checkbox[name='"+authName+"']").length;
	
	if ($(this).is(":checked") == true) {
		for (var i = 0; i < trgetLen; i++) {
			if(i+1 != trgetLen){
				$("input:checkbox[name='"+authName+"']:eq(" + i + ")").prop("checked", true);
			}else{
				$("input:checkbox[name='"+authName+"']:eq(" + i + ")").prop("checked", false);
			}
			if (i != 0) {
				$("input:checkbox[name='"+authName+"']:eq(" + i + ")").prop("disabled", true);
			}
		}
	} else {
		for (var i = 0; i < trgetLen; i++) {
			$("input:checkbox[name='"+authName+"']:eq(" + i + ")").prop("checked", false);
			
			if (i != 0) {
				$("input:checkbox[name='"+authName+"']:eq(" + i + ")").prop("disabled", false);
			}
		}		
	}
	$("#"+authName+"Etc").hide();
	$("."+authName+"EtcInput").attr('name', '');
	$("#"+authName+"Group").hide();
	$("."+authName+"GroupInput").attr('name', '');
});

// 게시판 권한 기타 체크
$(document).on("click",".chkEtc", function() {
	//체크 여부
	var chkAt = $(this).prop("checked");
	var chkAuth = $(this).attr("name");
	if ( chkAt == false ) {
		$("#"+chkAuth+"Etc").hide();
		$("."+chkAuth+"EtcInput").attr('name', '');
		
	} else {
		$("#"+chkAuth+"Etc").show();
		$("."+chkAuth+"EtcInput").attr('name', chkAuth);
	}
	
});

// 게시판 권한 그룹 체크
$(document).on("click",".chkGroup", function() {
	//체크 여부
	var chkAt = $(this).prop("checked");
	var chkAuth = $(this).attr("name");
	if ( chkAt == false ) {
		$("#"+chkAuth+"Group").hide();
		$("."+chkAuth+"GroupInput").attr('name', '');
		
	} else {
		$("#"+chkAuth+"Group").show();
		$("."+chkAuth+"GroupInput").attr('name', chkAuth);
	}
	
});


//기타권한 선택
$(document).on("click",".etcSetBtn", function() {
	
	//권한 타입 
	var authTy = $(this).attr("data-id");
	//권한 코드
	var authorCode = $("#"+authTy+"Etc option:checked").val();
	//권한 명
	var authorCodeNm = $("#"+authTy+"Etc option:checked").attr('title');
	
	//권한 선택 유무 체크
	if ( authorCode == "" ) {
		 alert("권한을 선택해주세요.");
		 return;
		 
	//권한 중복 유무 체크				
	} else if ( $("#"+authTy+authorCode).length > 0) {
		alert("이미 선택한 권한입니다.");
		return;
				
	} else {
		
		var addEtc  = "";
			addEtc += "<b id='"+authTy+authorCode+"' class='"+authTy+"_etc'>";
			addEtc += " <span class='btn_S btn_white'>"+authorCodeNm;
			addEtc += " <input type='hidden' name='"+authTy+"' id='"+authTy+authorCode+"' value='"+authorCode+"' class='"+authTy+"EtcInput'  /></span>&nbsp;&nbsp;";
			addEtc += " <a href='javascript:' class='etcDelBtn' data-id='"+authorCode+"' data-ty='"+authTy+"'>";
			addEtc += " <img id='etcDelBtn' src='/images/sch/ap/delete.png' class ='deteBtn_m' style='width:10px' /></a>&nbsp;&nbsp;"; 
			addEtc += "</b>";
			$("#"+authTy+"EtcList").append(addEtc);
	}
});

// 기타권한 선택 제거
$(document).on("click",".etcDelBtn", function() {
	var authorCode = $(this).attr('data-id');
	var authTy = $(this).attr('data-ty');
	$("#"+authTy+authorCode).remove();
});

// 그룹 선택
$(document).on("click",".groupSetBtn", function() {
	
	//권한 타입 
	var authTy = $(this).attr("data-id");
	//그룹 코드
	var groupCode = $("#"+authTy+"Group option:checked").val();
	//그룹 명
	var groupCodeNm = $("#"+authTy+"Group option:checked").attr('title');
	
	//그룹 선택 유무 체크
	if ( groupCode == "" ) {
		 alert("그룹을 선택해주세요.");
		 return;
		 
	//그룹 중복 유무 체크				
	} else if ( $("#"+authTy+groupCode).length > 0) {
		alert("이미 선택한 그룹입니다.");
		return;
				
	} else {
		
		var addGroup  = "";
			addGroup += "<b id='"+authTy+groupCode+"' class='"+authTy+"_group'>";
			addGroup += " <span class='btn_S btn_white'>"+groupCodeNm;
			addGroup += " <input type='hidden' name='"+authTy+"' id='"+authTy+groupCode+"' value='"+groupCode+"' class='"+authTy+"GroupInput' /></span>&nbsp;&nbsp;";
			addGroup += " <a href='javascript:' class='grpDelBtn' data-id='"+groupCode+"' data-ty='"+authTy+"'>";
			addGroup += " <img id='grpDelBtn' src='/images/sch/ap/delete.png' class ='deteBtn_m' style='width:10px' /></a>&nbsp;&nbsp;"; 
			addGroup += "</b>";
			$("#"+authTy+"GroupList").append(addGroup);
	}
});


// 그룹 선택 제거
$(document).on("click",".grpDelBtn", function() {
	var groupCode = $(this).attr('data-id');
	var authTy = $(this).attr('data-ty');
	$("#"+authTy+groupCode).remove();
});

</script>

<form name="updateReqstForm" method="post">
<h4 class="tit1 mgt30">온라인 신청 수정</h4>
<input type="hidden" name="reqstGroupId" id="reqstGroupId" value="${reqstInfo.reqstGroupId }" />
<input type="hidden" name="sysId" value="<c:out value="${sysId}"/>">
<input type="hidden" name="reqstNo" value="<c:out value="${reqstInfo.reqstNo}"/>">
<input type="hidden" name="reqstBgndeTime" id="reqstBgndeTime" value="" /> 
<input type="hidden" name="reqstEnddeTime" id="reqstEnddeTime" value="" />
<input type="hidden" name="operBgndeTime" id="operBgndeTime" value="" /> 
<input type="hidden" name="operEnddeTime" id="operEnddeTime" value="" />
<table class="detail_tb">
	<colgroup>
		<col style="width: 10%">
		<col style="width: 90%">
	</colgroup>
	<tbody>
		<input type="hidden" name="reqstTy" value="1" title="수강"  >
		<tr>
			<th scope="row">신청제목</th>
			<td class="font_b"><input type="text" name="reqstSj" value="<c:out value="${reqstInfo.reqstSj}"/>" title="신청제목" style="width: 100%;"></td>
		</tr>
		<tr>
			<th scope="row">신청내용</th>
			<td>
				<textarea rows="30" cols="100" id="reqstCn" name="reqstCn" title="신청내용"><c:out value="${reqstInfo.reqstCn}" escapeXml="false"/></textarea>
				<script type="text/javascript">
					var reqstEdit = new cheditor();              
					reqstEdit.config.editorHeight = '300px';     
					reqstEdit.config.editorWidth = '100%';       
					reqstEdit.inputForm = 'reqstCn';            
					reqstEdit.run();
				</script>				
			</td>
		</tr>		
		<tr>
			<th scope="row">신청인원</th>
			<td class="font_b"><input type="number" name="reqstNmpr" value="<c:out value="${reqstInfo.reqstNmpr}"/>" min="0" title="신청인원"></td>
		</tr>
		<tr>
		
			<th scope="row">그룹 목록</th>
			<td class="font_b"><select name ="selreqstGroupId">
			<option value="">선택</option>
			<c:forEach items="${reqstGroupList }" var="group">
			<option <c:if test="${reqstInfo.reqstGroupId eq group.reqstGroupId }"> selected </c:if> value="${group.reqstGroupId }"><c:out value="${group.reqstGroupTitle }"/></option>
			</c:forEach>
			</select>
			</td>
		</tr>
		<tr>
			<th scope="row">신청권한</th>
			<td class="font_b">
				<c:set var="reqstAuthor" value=",${reqstInfo.reqstAuthor}," />
				<input type="checkbox" name="reqstAuthor" id="reqstAuthorAll" value="common=0" <c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">checked="checked"</c:if> title="전체" />&nbsp;전체&nbsp;&nbsp;&nbsp;
				<input type="checkbox" name="reqstAuthor" value="common=5" <c:if test="${fn:indexOf(reqstAuthor,',common=5,') > -1}">checked="checked"</c:if> 
				<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}"> disabled="disabled" checked="checked"</c:if> title="학생" />&nbsp;학생&nbsp;&nbsp;&nbsp;
				<input type="checkbox" name="reqstAuthor" value="common=6" <c:if test="${fn:indexOf(reqstAuthor,',common=6,') > -1}">checked="checked"</c:if> 
				<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}"> disabled="disabled" checked="checked"</c:if> title="학부모" />&nbsp;학부모&nbsp;&nbsp;&nbsp;
				<input type="checkbox" name="reqstAuthor" value="common=8" <c:if test="${fn:indexOf(reqstAuthor,',common=8,') > -1}">checked="checked"</c:if> 
				<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}"> disabled="disabled" checked="checked"</c:if> title="교사" />&nbsp;교사&nbsp;&nbsp;&nbsp;
				<input type="checkbox" name="reqstAuthor" value="common=3" <c:if test="${fn:indexOf(reqstAuthor,',common=3,') > -1}">checked="checked"</c:if> 
				<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}"> disabled="disabled" checked="checked"</c:if> title="직원" />&nbsp;직원&nbsp;&nbsp;&nbsp;
				<input type="checkbox" name="reqstAuthor" value="common=2" <c:if test="${fn:indexOf(reqstAuthor,',common=2,') > -1}">checked="checked"</c:if> 
				<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}"> disabled="disabled" checked="checked"</c:if> title="일반" />&nbsp;일반&nbsp;&nbsp;&nbsp;
				<input type="checkbox" name="reqstAuthor" value="common=1" <c:if test="${fn:indexOf(reqstAuthor,',common=1,') > -1}">checked="checked"</c:if> 
				<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}"> disabled="disabled" checked="checked"</c:if> title="비회원" />&nbsp;비회원&nbsp;&nbsp;&nbsp;
				<%--<input type="checkbox" name="reqstAuthor" value="common=4" <c:if test="${fn:indexOf(reqstAuthor,',common=4,') > -1}">checked</c:if> class="chkEtc" 
				<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}"> disabled="disabled" checked="checked"</c:if> title="기타권한" />&nbsp;기타권한&nbsp;&nbsp;&nbsp;--%>
				<input type="checkbox" name="reqstAuthor" value="common=19" <c:if test="${fn:indexOf(reqstAuthor,',common=19,') > -1}">checked</c:if> class="chkGroup" 
				<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}"> disabled="disabled"</c:if> title="그룹" />&nbsp;그룹
			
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
							 <input type='hidden' name='reqstAuthor' id='reqstAuthor<c:out value="${author.authorCode}"/>' value='<c:out value="${author.authorCode}"/>'  class='reqstAuthorInput' /></span>&nbsp;&nbsp;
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
						<select name="reqstAuthorGroup" id="reqstAuthorGroup" class="setGroup">
							<option value="" title="선택">선택</option>
							<c:forEach var="group" items="${groupList}">
					 		 	<option value="<c:out value="${group.groupCode}"/>" title="<c:out value="${group.groupNm}" />"><c:out value="${group.groupNm}" /></option> 
							 </c:forEach>
					    </select>&nbsp;
					    <a href="javascript:" class="btn_S btn_yellow groupSetBtn" data-id="reqstAuthor">선택</a><br><br>
					    
					<span id="reqstAuthorGroupList">
					  <c:forEach var="group" items="${groupList}">
					  	<c:set var='groupCode' value=',${group.groupCode },'/>
						<c:if test="${fn:indexOf(reqstAuthor, groupCode) > -1}"> 
							<b id='reqstAuthor<c:out value="${group.groupCode}"/>' class='reqstAuthor_group'>
							 <span class='btn_S btn_white'><c:out value="${group.groupNm}" />
							 <input type='hidden' name='reqstAuthor' id='reqstAuthor<c:out value="${group.groupCode}"/>' value='<c:out value="${group.groupCode}"/>'  class='reqstAuthorGroupInput' /></span>&nbsp;&nbsp;
							 <a href='javascript:' class='grpDelBtn' data-id='<c:out value="${group.groupCode}"/>' data-ty='reqstAuthor'>
							 <img id='grpDelBtn' src='/images/sch/ap/delete.png' class ='deteBtn_m' style='width:10px' /></a>&nbsp;&nbsp;
							</b>
						</c:if>
					  </c:forEach>
					</span>
			  	  </b>
			
			</td>
		</tr>

		<tr>
			<th scope="row">신청대상</th>
			<td class="font_b"><input type="text" name="reqstTrget" value="<c:out value="${reqstInfo.reqstTrget}"/>" title="신청대상" style="width: 100%;"></td>
		</tr>
		<tr>
			<th scope="row">신청기간 사용여부</th>
			<td class="font_b">
				<input type="radio" name="reqstPdUseAt" value="Y" title="사용" <c:if test="${reqstInfo.reqstPdUseAt eq 'Y'}">checked="checked"</c:if>>사용&nbsp;&nbsp;
				<input type="radio" name="reqstPdUseAt" value="N" title="미사용" <c:if test="${reqstInfo.reqstPdUseAt eq 'N'}">checked="checked"</c:if>>미사용			
			</td>
		</tr>
		<c:if test="${reqstInfo.reqstPdUseAt eq 'Y'}">
			<tr id="reqstPd">
				<th scope="row">신청기간</th>
				<td class="font_b">
<%-- 					<input type="text" name="reqstBgnde" id="beginDt" value="<c:out value="${RQnoticeSDt}"/>" readonly /> ~  --%>
<%-- 					<input type="text" name="reqstEndde" id="endDt" value="<c:out value="${RQnoticeYear}"/>/12/31" readonly />			 --%>
					<input type="text" name="reqstBgnde" id="beginDt" value="<c:out value="${reqstInfo.reqstBgnde}"/>" readonly />
					
						&nbsp;&nbsp;&nbsp;&nbsp; 
						<c:set var="stimeSplit" value="${fn:split(reqstInfo.reqstBgndeTime,':') }" />
						<select id="reqstBgndeTime1">
							<c:forEach var="stimeVal" begin="0" end="23" varStatus="status">
								<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }" <c:if test="${stimeSplit[0] eq  stimeVal}">selected</c:if> ><c:out value="${stimeVal }" /></option>
							</c:forEach>
						</select>
						&nbsp;시&nbsp;&nbsp; 
						<select id="reqstBgndeTime2">
							<c:forEach var="stimeVal" begin="0" end="59" varStatus="status">
								<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }"
									<c:if test="${stimeSplit[1] eq  stimeVal}">selected</c:if> ><c:out value="${stimeVal }" /></option>
							</c:forEach>
					</select> 
					&nbsp;분&nbsp;&nbsp;~&nbsp;&nbsp; 
						<input type="text" name="reqstEndde" id="endDt" value="<c:out value="${reqstInfo.reqstEndde}"/>" readonly />	
						
					&nbsp;&nbsp;
					<c:set var="etimeSplit" value="${fn:split(reqstInfo.reqstEnddeTime,':') }" />
					 <select id="reqstEnddeTime1">						
							<c:forEach var="etimeVal" begin="0" end="23" varStatus="status">
								<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }"
									<c:if test="${etimeSplit[0] eq  etimeVal}">selected</c:if>><c:out value="${etimeVal }" /></option>
							</c:forEach>
					</select>
					 &nbsp;시&nbsp;&nbsp;
					 <select id="reqstEnddeTime2">
							<c:forEach var="etimeVal" begin="0" end="59" varStatus="status">
								<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }" <c:if test="${etimeSplit[1] eq  etimeVal}">selected</c:if>><c:out value="${etimeVal }" /></option>
							</c:forEach>
					</select>
					&nbsp;분
				</td>
			</tr>
		</c:if>
		<c:if test="${reqstInfo.reqstPdUseAt eq 'N'}">
			<tr id="reqstPd" style="display:none">
				<th scope="row">신청기간</th>
				<td class="font_b">
<%-- 					<input type="text" name="reqstBgnde" id="beginDt" value="<c:out value="${RQnoticeSDt}"/>" readonly /> ~  --%>
<%-- 					<input type="text" name="reqstEndde" id="endDt" value="<c:out value="${RQnoticeYear}"/>/12/31" readonly />			 --%>
					<input type="text" name="reqstBgnde" id="beginDt" value="<c:out value="${reqstInfo.reqstBgnde}"/>" readonly />
					
					&nbsp;&nbsp;&nbsp;&nbsp; 
					<c:set var="stimeSplit" value="${fn:split(reqstInfo.reqstBgndeTime,':') }" />
					<select id="reqstBgndeTime1">
						<c:forEach var="stimeVal" begin="0" end="23" varStatus="status">
							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }" <c:if test="${stimeSplit[0] eq  stimeVal}">selected</c:if> ><c:out value="${stimeVal }" /></option>
						</c:forEach>
					</select>
					&nbsp;시&nbsp;&nbsp; 
					<select id="reqstBgndeTime2">
						<c:forEach var="stimeVal" begin="0" end="59" varStatus="status">
							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }"
								<c:if test="${stimeSplit[1] eq  stimeVal}">selected</c:if> ><c:out value="${stimeVal }" /></option>
						</c:forEach>
				</select> 
				&nbsp;분&nbsp;&nbsp;~&nbsp;&nbsp; 
					 ~ 
					<input type="text" name="reqstEndde" id="endDt" value="<c:out value="${reqstInfo.reqstEndde}"/>" readonly />	
					
				&nbsp;&nbsp;
				<c:set var="etimeSplit" value="${fn:split(reqstInfo.reqstEnddeTime,':') }" />
				 <select id="reqstEnddeTime1">						
						<c:forEach var="etimeVal" begin="0" end="23" varStatus="status">
							<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }"
								<c:if test="${etimeSplit[0] eq  etimeVal}">selected</c:if>><c:out value="${etimeVal }" /></option>
						</c:forEach>
				</select>
				 &nbsp;시&nbsp;&nbsp;
				 <select id="reqstEnddeTime2">
						<c:forEach var="etimeVal" begin="0" end="59" varStatus="status">
							<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }" <c:if test="${etimeSplit[1] eq  etimeVal}">selected</c:if>><c:out value="${etimeVal }" /></option>
						</c:forEach>
				</select>
				&nbsp;분
						
				</td>
			</tr>		
		</c:if>
		<tr>
			<th scope="row">운영기간 사용여부</th>
			<td class="font_b">
				<input type="radio" name="operPdUseAt" value="Y" title="사용" <c:if test="${reqstInfo.operPdUseAt eq 'Y'}">checked="checked"</c:if>>사용&nbsp;&nbsp;
				<input type="radio" name="operPdUseAt" value="N" title="미사용" <c:if test="${reqstInfo.operPdUseAt eq 'N'}">checked="checked"</c:if>>미사용			
			</td>
		</tr>		
		<c:if test="${reqstInfo.operPdUseAt eq 'Y'}">
			<tr id="operPd">
				<th scope="row">운영기간</th>
				<td class="font_b">
					<input type="text" name="operBgnde" id="operBeginDt" value="<c:out value="${reqstInfo.operBgnde}"/>" readonly /> 
					
					&nbsp;&nbsp;&nbsp;&nbsp; 
					<c:set var="stimeSplit" value="${fn:split(reqstInfo.operBgndeTime,':') }" />
					<select id="operBgndeTime1">
						<c:forEach var="stimeVal" begin="0" end="23" varStatus="status">
							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }" <c:if test="${stimeSplit[0] eq  stimeVal}">selected</c:if> ><c:out value="${stimeVal }" /></option>
						</c:forEach>
					</select>
					&nbsp;시&nbsp;&nbsp; 
					<select id="operBgndeTime2">
						<c:forEach var="stimeVal" begin="0" end="59" varStatus="status">
							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }"
								<c:if test="${stimeSplit[1] eq  stimeVal}">selected</c:if> ><c:out value="${stimeVal }" /></option>
						</c:forEach>
					</select> 
					&nbsp;분&nbsp;&nbsp;~&nbsp;&nbsp; 
					
					~ 
					<input type="text" name="operEndde" id="operEndDt" value="<c:out value="${reqstInfo.operEndde}"/>" readonly />	
					
					&nbsp;&nbsp;
					<c:set var="etimeSplit" value="${fn:split(reqstInfo.operEnddeTime,':') }" />
					 <select id="operEnddeTime1">						
							<c:forEach var="etimeVal" begin="0" end="23" varStatus="status">
								<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }"
									<c:if test="${etimeSplit[0] eq  etimeVal}">selected</c:if>><c:out value="${etimeVal }" /></option>
							</c:forEach>
					</select>
					 &nbsp;시&nbsp;&nbsp;
					 <select id="operEnddeTime2">
							<c:forEach var="etimeVal" begin="0" end="59" varStatus="status">
								<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }" <c:if test="${etimeSplit[1] eq  etimeVal}">selected</c:if>><c:out value="${etimeVal }" /></option>
							</c:forEach>
					</select>
					&nbsp;분
						
				</td>
			</tr>		
		</c:if>		
		<c:if test="${reqstInfo.operPdUseAt eq 'N'}">
			<tr id="operPd" style="display:none">
				<th scope="row">운영기간</th>
				<td class="font_b">
					<input type="text" name="operBgnde" id="operBeginDt" value="<c:out value="${reqstInfo.operBgnde}"/>" readonly /> 
					&nbsp;&nbsp;&nbsp;&nbsp; 
					<c:set var="stimeSplit" value="${fn:split(reqstInfo.operBgndeTime,':') }" />
					<select id="beginTime1">
						<c:forEach var="stimeVal" begin="0" end="23" varStatus="status">
							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }" <c:if test="${stimeSplit[0] eq  stimeVal}">selected</c:if> ><c:out value="${stimeVal }" /></option>
						</c:forEach>
					</select>
					&nbsp;시&nbsp;&nbsp; 
					<select id="beginTime2">
						<c:forEach var="stimeVal" begin="0" end="59" varStatus="status">
							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }"
								<c:if test="${stimeSplit[1] eq  stimeVal}">selected</c:if> ><c:out value="${stimeVal }" /></option>
						</c:forEach>
					</select> 
					&nbsp;분&nbsp;&nbsp;~&nbsp;&nbsp; 
					~ 
					<input type="text" name="operEndde" id="operEndDt" value="<c:out value="${reqstInfo.operEndde}"/>" readonly />	
					&nbsp;&nbsp;
					<c:set var="etimeSplit" value="${fn:split(reqstInfo.operEnddeTime,':') }" />
					 <select id="endTime1">						
							<c:forEach var="etimeVal" begin="0" end="23" varStatus="status">
								<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }"
									<c:if test="${etimeSplit[0] eq  etimeVal}">selected</c:if>><c:out value="${etimeVal }" /></option>
							</c:forEach>
					</select>
					 &nbsp;시&nbsp;&nbsp;
					 <select id="endTime2">
							<c:forEach var="etimeVal" begin="0" end="59" varStatus="status">
								<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }" <c:if test="${etimeSplit[1] eq  etimeVal}">selected</c:if>><c:out value="${etimeVal }" /></option>
							</c:forEach>
					</select>
					&nbsp;분
							
				</td>
			</tr>		
		</c:if>
		<tr>
	
			<th scope="row">사용여부</th>
			<td class="font_b">
				<input type="radio" name="useAt" value="Y" title="사용" <c:if test="${reqstInfo.useAt eq 'Y'}">checked="checked"</c:if>>사용&nbsp;&nbsp;
				<input type="radio" name="useAt" value="N" title="미사용" <c:if test="${reqstInfo.useAt eq 'N'}">checked="checked"</c:if>>미사용
			</td>
		</tr>
<!-- 		<tr> -->
<!-- 			<th scope="row">비고</th> -->
<%-- 			<td class="font_b"><input type="text" name="etc" value="<c:out value="${reqstInfo.etc}"/>" title="비고" style="width: 100%;"></td> --%>
<!-- 		</tr>												 -->
	</tbody>
</table>
</form>

<div class="ac mgt10">
	<button class="btn btn_yellow" id="btnUpdateReqst" type="button" title="수정">수정</button>
	<button class="btn btn_dark" onclick="javascript:selectReqstMain();" type="button" title="취소">취소</button>
</div>
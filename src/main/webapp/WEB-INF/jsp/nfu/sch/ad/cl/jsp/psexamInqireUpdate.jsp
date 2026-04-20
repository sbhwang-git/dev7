<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<form id="psexamInsertForm" name="psexamInsertForm" enctype="multipart/form-data" method="post">
	<input type="hidden" name="selSysId" id="selSysId" value="${selSysId}"/>
	<input type="hidden" name="psexamInqireSn" id="psexamInqireSn" value="${psexamMap.psexamInqireSn}"/>
	<input type="hidden" name="beginTime" id="beginTime" value="" /> 
	<input type="hidden" name="endTime" id="endTime" value="" />
	<input type="hidden" name="regUpdateAt" id="regUpdateAt" value="N"/>
		<h6 class="tit2 mgt20">합격자발표 수정</h6>
	<div class="BD_table">
		<table>
			<colgroup>
				<col style="width: 20%">
				<col style="width: 80%">
			</colgroup>
			<tbody>
				<tr>
					<th scope="row"><label for="nttSj">제목</label></th>
					<td><input type="text" name="nttSj" id="nttSj" class="input_txt" value="${psexamMap.nttSj }"/></td>
				</tr>
<th scope="row"><span class="ess_itm">*</span>게시기간</th>
				<td>
					<input name="bgnde" title="시작일" id="beginDt" type="text" maxlength="10" value="<c:out value="${psexamMap.bgnde }"/>" readonly>
					&nbsp;&nbsp;&nbsp;&nbsp; 	
					<select id="beginTime1">
				
						<c:forEach var="stimeVal" begin="0" end="23" varStatus="status">
							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }" <c:if test="${fn:substring(psexamMap.beginTime,0,2) eq stimeVal }">selected</c:if>> <c:out value="${stimeVal }" /></option>
						</c:forEach>
				    </select>
				     &nbsp;시&nbsp;&nbsp;
				     <select id="beginTime2">
						<c:forEach var="stimeVal" begin="0" end="59" varStatus="status">
							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }" <c:if test="${fn:substring(psexamMap.beginTime,3,5) eq stimeVal }">selected</c:if>> <c:out value="${stimeVal }" /></option>
						</c:forEach>
					</select>
				 	&nbsp;분&nbsp;&nbsp;~&nbsp;&nbsp;
				 	<input name="endde" title="종료일" id="endDt" type="text" maxlength="10" value="<c:out value="${psexamMap.endde }"/>" readonly>
					&nbsp;&nbsp; 
					<select id="endTime1">
						<c:forEach var="etimeVal" begin="0" end="23" varStatus="status">
							<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }" <c:if test="${fn:substring(psexamMap.endTime,0,2) eq etimeVal }">selected</c:if>> <c:out value="${etimeVal }" /></option>
						</c:forEach>
					</select> &nbsp;시&nbsp;&nbsp; <select id="endTime2">
						<c:forEach var="etimeVal" begin="0" end="59" varStatus="status">
							<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }" <c:if test="${fn:substring(psexamMap.endTime,3,5) eq etimeVal }">selected</c:if>> <c:out value="${etimeVal }" /></option>
						</c:forEach>
				</select> &nbsp;분</td>
			</tr>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>사용여부</th>
				<td class="font_b">
				<input type="radio" name="useAt" value="Y" <c:if test="${psexamMap.useAt eq 'Y' }">checked</c:if>/>사용&nbsp;&nbsp;
				<input type="radio" name="useAt" value="N" <c:if test="${psexamMap.useAt eq 'N' }">checked</c:if> />미사용
				</td>
			</tr>			
			
				<tr>
					<td colspan="2" style="text-align:left;"><b style="color:red;">※파일은 엑셀 파일만 업로드 가능 합니다.</b><br> 엑셀 파일의 열은 <b style="color:red;">접수번호, 이름, 성적, 기타</b> 순으로 입력하여 작성 하십시오.(샘플파일 참고)
						<br>데이터의 순서가 올바르게 입력되지 않은 경우 데이터가 조회되지 않을 수 있습니다. <br><br>
						<a class="btn btn_green" href="/common/nttFileDownload.do?fileKey=5ed56b9f9686b243ea95df112a88bf96">샘플파일 다운로드</a>
					</td>
				</tr>
				<tr class="fileUploadTr" id="fileUploadTr">
					<td colspan="2">
						<c:import url="/common/coFileUpload.do">
							<c:param name="fileSavePath" value="${selSysId}" />
							<c:param name="fileAllowExt" value="excel" />
							<c:param name="mfileSavePath" value="${selSysId}" />
						</c:import>
				        <div class="progress">
							<div class="bar"></div>
							<div class="percent">0%</div>
						</div>
					</td>
				</tr>
			</tbody>
		</table>
	</div>
</form>
<div class="btn_st ar mgt20">
	<a href="javascript:" title="글쓰기" class="blue" id="btnInt" >수정</a>
	<a href="/apple/ad/selectClPsexamInqireList.do?selSysId=${selSysId}" title="취소" id="btnCancel" >취소</a>
</div>

<script>
$("#btnInt").click(function(){
	if($("#nttSj").val() == ""){
		alert("제목을 입력해주세요.");
		return;
	}
	

	//html5 지원 여부 파악
	var formData = "";
	var formDataSize = 0;
	if (fn_html5Support() && fn_FormDataSupport("psexamInsertForm")) {
		 // 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
		 //게시시간 설정
		var beginTime = $("#beginTime1").val() +":" +$("#beginTime2").val();
		var endTime	 = $("#endTime1").val() +":" +$("#endTime2").val();
		$("#beginTime").val(beginTime); 
		$("#endTime").val(endTime);
		
		formData = new FormData($("#psexamInsertForm")[0]);
		 
		for (key in coformDataObj) {
			formData.append("file", coformDataObj[key]);
			formDataSize += 1;
		}
	} else {
		formData = $("#psexamInsertForm").serialize();
	}
	
	if(formDataSize == 0){
		formData = null;
	}
	
	
	

	// 게시기간 체크
	var compareVal1 = $("#beginDt").val() + $("#beginTime").val();
	var compareVal2 = $("#endDt").val() + $("#endTime").val();
	
	if ( compareVal1 >= compareVal2){
		 alert("기간을 잘못설정하셨습니다.");
		 return;
	}
	
	// 등록체크
	var regUpdateAt = $("#regUpdateAt").val();
	if(regUpdateAt == "Y"){
		alert("수정진행중입니다.");
		return;
	}
	
	if(!confirm("수정하시겠습니까?")){
		return;
	}
	
	$("#regUpdateAt").val("Y");
    
    if (fn_html5Support() && fn_FormDataSupport("psexamInsertForm")) {
		$("#psexamInsertForm").ajaxSubmit({
			type : "post",
			formData : formData,
			url : "/apple/ad/updateClPsexamInqire.do",
			dataType: "json",
			cache: false,
            contentType: false,
            processData: false,
            forceSync: false,
			success : function(data){
				if(data == "Y"){
					alert("수정되었습니다");
					location.href = "/apple/ad/selectClPsexamInqireList.do?selSysId=${selSysId}";
				}else if(data == "X"){
					alert("엑셀형식이 맞지 않습니다.");
					$("#regUpdateAt").val("N");
				}else{
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					$("#regUpdateAt").val("N");
				}
			},
			error : function(data){
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				$("#regUpdateAt").val("N");
			}
		});
	}else{
		$("#psexamInsertForm").ajaxForm({
			type : "post",
			formData : formData,
			url : "/apple/ad/updateClPsexamInqire.do",
			dataType: "json",
			cache: false,
            contentType: false,
            processData: false,
            forceSync: false,
			success : function(data){
				if(data == "Y"){
					alert("수정되었습니다");
					location.href = "/apple/ad/selectClPsexamInqireList.do?selSysId=${selSysId}";
				}else if(data == "X"){
					alert("엑셀형식이 맞지 않습니다.");
					$("#regUpdateAt").val("N");
				}else{
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					$("#regUpdateAt").val("N");
				}
			},
			error : function(data){
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				$("#regUpdateAt").val("N");
			}
		}).submit();
	}
    
});
</script>


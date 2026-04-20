<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="egovframework.nfu.utlsch.CommonUtil"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link href="/css/sch/ad/rf/rentfclts.css" rel="stylesheet">
<link rel="stylesheet" href="/css/sch/com/calendar/jquery-ui.css" type="text/css">
<script src="/js/sch/jquery-ui.min.js"></script>
<script src="/js/sch/calendar.js"></script>
	<!-- 디테일Table -->
	<form method="post"  name="rentFcltsInsertForm" id = "rentFcltsInsertForm">
		<input type="hidden" id = "sys_id" name = "sys_id" value = "${Map.sys_id}">
		<input type="hidden" id = "sch_month" name = "sch_month" value = "${Map.sch_month}">
		<input type="hidden" id = "sch_date" name = "sch_date" value = "${Map.sch_date}">
		<input type="hidden" id = "fcltSeq" name = "fcltSeq" value = "${Map.fclts_seq}">
		<input type="hidden" id = "fclts_seq" name = "fclts_seq" value = "${Map.fclts_seq}">
		<input type = "hidden" name = "bgnde" id ="bgnDt" value ="">
		<input type = "hidden" name = "endde" id ="endDt" value ="">
		<input type = "hidden" name = "bgndeTime" id ="bgndeTime" value ="">
		<input type = "hidden" name = "enddeTime" id ="enddeTime" value ="">	
		
		<h1 class="tit1">${Map.fclts_nm}</h1>
		<p class="txtbasic1 common_text_align_right">${Map.sch_date}</p>		
		<div class='rentFcltsAddView BD_table'>
			<table summary="시설물 사용 신청">
				<colgroup>
					<col style="width:20%">
					<col style="width:80%">
				</colgroup>
	               <tbody>
	                   <tr>
						<th scope="row"><span class="ess_itm">*</span>사용자 성명 </th>
						<td class="font_b">
							<input type="text"  name="rentTitle" id = "rentTitle" size="40"/>
						</td>
					</tr> 
					<tr>
						<th scope="row"><span class="ess_itm">*</span>전화번호</th>
						<td class="font_b">
							<input type="text" name = "tlphon" id = "tlphon" value="" size="40" maxlength="20">
							<span class="mgl20">※ 000-0000-0000 형태로 입력해주세요</span>
						</td>
					</tr>
					<tr>
						<th scope="row"><span class="ess_itm">*</span>휴대폰번호</th>
						<td class="font_b">
							<input type="text" name = "moblphon" id = "moblphon" value="" size="40" maxlength="20">
							<span class="mgl20">※ 000-0000-0000 형태로 입력해주세요</span>
						</td>
					</tr>		
					<tr>
						<th scope="row"><span class="ess_itm">*</span>소속(부서명)</th>
						<td class="font_b">
							<input type="text" name = "dept" id = "dept" value="" size="40">
						</td>
					</tr>													
					<tr>	                                	                               	
						<th scope="row"><span class="ess_itm">*</span>사용목적 </th>
						<td class="font_b">
							<textarea  name="rentCn" id = "rentCn" cols="45" rows="6" /></textarea>
						</td>
					</tr>					
					<tr>
						<th scope="row"><span class="ess_itm">*</span>승인여부</th>
						<td class="font_b">
							<select name="confmAt" id="confmAt" class="confmAt" title="승인여부를 선택해주세요" style="width:200px;float: left;">
								<option value="Y">승인</option>	
								<option value="N">미승인</option>
							</select>
						</td>
					</tr>
					<tr>
						<th scope="row">예약일</th>
						<td class="font_b"><fmt:parseDate value="${Map.sch_date}" var="sch_date" pattern="yyyy/MM/dd"/>
							<fmt:formatDate value="${sch_date}" pattern="yyyy년 MM월 dd일"/>
						</td>
					</tr>											                      
					<tr class = "time">
						<th scope="row"><span class="ess_itm">*</span>시간</th>
						<td class="font_b">
						<div class="time">				
							<ul>
							<c:forEach var="list" items="${timeList}" varStatus="status">
								<li><span>${list.time}</span></li>
							</c:forEach>				
							</ul>			
						</div>			
						<div class="check">				
						<ul>
						<c:forEach var="list" items="${timeList}" varStatus="status" begin="0" end="${fn:length(timeList)-2}">
							<li><input type="checkbox" id="tm${list.time}" name="rfTm" value="${list.time}" <c:if test='${list.chk eq 1}'>disabled="disabled"</c:if>><label for="tm${list.time}">${list.time}</label></li>
						</c:forEach>
						 </ul>			
						</div>					
						<div class="cate">				
						<ul>	
							<li class="m1"><i class="ic1"></i><span>선택가능</span></li>				
							<li class="m2"><i class="ic1"></i><span>선택</span></li>													
							<li class="m3"><i class="ic1"></i><span>선택불가</span></li> 				
						</ul> 
						<p class="mgt10">※ 예약은 최대 2시간만 등록가능합니다</p> 			
						</div> 		
						</td>
					</tr>
				</tbody>
			</table>
			<p class="btn_st ar mgt20">
				<a href="#" onClick ="javascript:schdulCancle()" class="btn dark" title="돌아가기" >돌아가기</a>
				<a href="#" onClick ="javascript:schdulInsert()" class="btn blue" title="일정등록하기" >일정등록</a>
			</p>
		</div>
	</form>

<script type="text/javascript">
// 돌아가기 
function schdulCancle(){
	if(!confirm("취소하시겠습니까?"))return;
	$('#at_sys_id').val($('#sys_id').val());
   	$('#at_fclts_seq').val($('#fcltSeq').val());
   	$('#at_sch_date').val($('#beginDt').val());
   	$('#actionForm').attr('action',"/apple/rf/rentfclts/rentFcltsManage.do").submit();		
}
//일정 입력
function schdulInsert(){
	var sys_id = $('#sys_id').val();
	$('#at_sys_id').val($('#sys_id').val());
	$('#bgnDt').val($('#sch_date').val());
	$('#endDt').val($('#sch_date').val());
	$('#bgndeTime').val("");
	$('#enddeTime').val("");	

	if($("#rentTitle").val()==""){
		alert("사용자 성명을 입력하세요."); $("#rentTitle").focus(); return;
	}
	var tlphon = $("#tlphon").val();
	var tRegExp = /^\d{2,3}-\d{3,4}-\d{4}$/;
	if(tlphon==""){
		alert("전화번호를 입력하세요."); $("#tlphon").focus(); return;
	}
	if(tlphon.length > 20) {
		alert("전화번호를 확인하세요."); $("#tlphon").focus(); return;
	}
	if ( !tRegExp.test(tlphon) ) {
		alert("잘못된 전화번호입니다. 숫자, - 를 포함한 숫자만 입력하세요.");
		$("#tlphon").focus(); return;
	}
	var moblphon = $("#moblphon").val();
	var mRegExp = /^01([0|1|6|7|8|9]?)-?([0-9]{3,4})-?([0-9]{4})$/;
	if(moblphon == ""){
		alert("휴대폰번호을 입력하세요."); $("#moblphon").focus(); return;
	}
	if(moblphon.length > 20) {
		alert("휴대폰번호를 확인하세요."); $("#tlphon").focus(); return;
	}
	if ( !mRegExp.test(moblphon) ) {
		alert("잘못된 휴대폰번호입니다. 숫자, - 를 포함한 숫자만 입력하세요.");
		$("#moblphon").focus(); return;
	}
	if($("#dept").val()==""){
		alert("소속(부서명)을 입력하세요."); $("#dept").focus(); return;
	}
	if($("#rentCn").val()==""){
		alert("사용목적을 입력하세요."); $("#rentCn").focus(); return;
	}	
	if($("#confmAt").val()==""){
		alert("승인여부를 선택하세요."); $("#confmAt").focus(); return;
	}	
	
	var checkpoint = 1;
	var checksum = 0;
	var timesum = 0;
	var checkCnt = $("input:checkbox[name=rfTm]:checked").length;
	var checkNum = 0;
	if(checkCnt <=0){
		alert("예약시간을 선택하세요."); $("input:checkbox[name=rfTm]").focus(); return;
	}
    $("input:checkbox[name=rfTm]").each(function(idx){   
		// 체크값 연속 여부 확인
		if(!this.checked) {
			checkpoint = 1;
		}
		if(this.checked) {
			checksum += checkpoint;
			checkpoint = 0;
			timesum += 1;
		}       
		if($("input:checkbox[name=rfTm]:eq(" + idx + ")").is(":checked") ==  true){
			var eqValue = $("input:checkbox[name=rfTm]:eq(" + idx + ")").val();
			var num = parseInt(eqValue)+1;
			str = "0" + num;
			var enddeTime = str.slice(-2);
			if(checkNum == 0){
				$('#bgndeTime').val(eqValue);
			}
			if(checkCnt > 1){
				if(checkNum == checkCnt-1){
					$('#enddeTime').val(enddeTime);
				}
			}else{
				$('#enddeTime').val(enddeTime);
			}
			checkNum++;
		}
    });

	if(checksum > 1) {
		alert('예약은 연속시간 단위만 가능합니다.');
		return;
	}
<%--if(timesum > 2){
		alert('예약은 최대 2시간만 등록이 가능합니다.');
		return;		
	}--%>
	$('#bgndeTime').val($('#bgndeTime').val()+":00:00");
	$('#enddeTime').val($('#enddeTime').val()+":00:00");
	var data = $("#rentFcltsInsertForm").serialize();
	if(!confirm("일정을 등록하시겠습니까?"))return;
	//입력
	$.ajax({
		type: "POST",
		datatype:"json",
		data: data,
		url: "/apple/rf/rentfclts/insertRentFcltsInfo.do",
		success:function(data){ 
			if(data !=0){
				alert("등록되었습니다.");
				$('#at_sys_id').val($('#sys_id').val());
			   	$('#at_fclts_seq').val($('#fcltSeq').val());
			   	$('#at_sch_date').val($('#beginDt').val());
			   	$('#actionForm').attr('action',"/apple/rf/rentfclts/rentFcltsManage.do").submit();		
			}else{
				alert("예약가능한 시간이 아닙니다.");
			}
   		}
	});
}
</script>

<form name="actionForm" id="actionForm" method="post">
	<input type="hidden" name="sys_id" id="at_sys_id" >
	<input type="hidden" name="fclts_seq" id="at_fclts_seq" >
	<input type="hidden" name ="sch_month" id ="at_sch_month">
	<input type="hidden" name ="sch_date" id ="at_sch_date">
	<input type="hidden" name ="beginDt" id ="at_begin_dt" value="${Map.beginDt}">
	<input type="hidden" name ="endDt" id ="at_end_dt" value="${Map.endDt}">	
</form>	
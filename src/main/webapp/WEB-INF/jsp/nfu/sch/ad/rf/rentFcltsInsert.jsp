<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="egovframework.nfu.utlsch.CommonUtil"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
		<input type="hidden" id = "fclts_seq" name = "fclts_seq" value = "${Map.fclts_seq}">
		<input type = "hidden" name = "bgnde" id ="bgnDt" value ="${Map.sch_date }">
		<input type = "hidden" name = "endde" id ="endDt" value ="${Map.sch_date }">
		<input type = "hidden" name = "bgndeTime" id ="bgndeTime" value ="">
		<input type = "hidden" name = "enddeTime" id ="enddeTime" value ="">
		<c:set var="bgntm" value="${fn:split(fcltsInfo.wkdyBgntm,':') }"/>
		<c:set var="endtm" value="${fn:split(fcltsInfo.wkdyEndtm,':') }"/>
		<input type = "hidden" name = "bgntm1" id ="bgntm1" value ="${bgntm[0] }">
		<input type = "hidden" name = "bgntm1" id ="bgntm2" value ="${bgntm[1] }">
		<input type = "hidden" name = "endtm1" id ="endtm1" value ="${endtm[0] }">
		<input type = "hidden" name = "endtm2" id ="endtm2" value ="${endtm[1] }">
		
		
		
		
		
		<h1 class="tit1">${Map.fclts_nm} 시설 예약   </h1>
		<div class='rentFcltsAddView BD_table'>
			<table summary="시설물 사용 신청">
				<colgroup>
					<col style="width:20%">
					<col style="width:80%">
				</colgroup>
	               <tbody>
	             
	               <tr>
						<th scope="row">예약날짜 </th>
						<td class="font_b">
							<input type="text"  name="rentDate" id = "rentDate" size="20" value="${Map.sch_date }" readonly="readonly"/>
						</td>
					</tr> 
					<tr>
	               <tr>
						<th scope="row">예약시간 </th>
						<td class="font_b">
							<select id="beginTime1">
							
						<c:forEach var="stimeVal" begin="${bgntm[0]}" end="${endtm[0]}" varStatus="status">
							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }"> <c:out value="${stimeVal }" /></option>
						</c:forEach>
				    </select> &nbsp;:&nbsp;
				     <select id="beginTime2">
<%-- 						<c:forEach var="stimeVal"  begin="0" end="50" varStatus="status"> --%>
<%-- 							<c:if test="${stimeVal % 10 eq 0 }"> --%>
<%-- 							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }"> <c:out value="${stimeVal }" /></option> --%>
<%-- 							</c:if> --%>
<%-- 						</c:forEach> --%>
				    </select>
				    
<!-- 				     <select id="beginTime2" disabled="disabled" style="background-color: #e2e2e2;"> -->
<%-- 							<option value="00"> <c:out value="00" /></option> --%>
<!-- 					</select> -->
					 &nbsp;~&nbsp;
							<select id="endTime1">
						<c:forEach var="stimeVal"  begin="${bgntm[0]  }" end="${endtm[0] }" varStatus="status">
							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }"> <c:out value="${stimeVal }" /></option>
						</c:forEach>
				    </select>     &nbsp;:&nbsp;
				    <select id="endTime2">
						<c:forEach var="stimeVal"  begin="0" end="50" varStatus="status">
							<c:if test="${stimeVal % 10 eq 0 }">
							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }"> <c:out value="${stimeVal }" /></option>
							</c:if>
						</c:forEach>
				    </select>
				
<!-- 				     <select id="endTime2"  disabled="disabled" style="background-color: #e2e2e2;"> -->
<%-- 						<option value="00"> <c:out value="00" /></option> --%>
<!-- 					</select> -->
						</td>
					</tr> 
	                   <tr>
						<th scope="row">예약자명 </th>
						<td class="font_b">
							<input type="text"  name="rentTitle" id = "rentTitle" size="20" value="${memInfo.mberNm}" readonly="readonly"/>
						</td>
					</tr> 
					<tr>
						<th scope="row">참석인원 </th>
						<td class="font_b">
							<input type="text"  name="rentNmpr" id = "rentNmpr" size="20" value="" />
							&nbsp;&nbsp;시설 수용인원 : ${fcltsInfo.aceptncNmpr}명
						</td>
					</tr> 
					<tr>	                                	                               	
						<th scope="row">이용목적 </th>
						<td class="font_b">
						<input type="text" name ="rentCn" id = "rentCn" value="" size="40"  maxlength="20">
						</td>
					</tr>	
					<tr>	                                	                               	
						<th scope="row">소속부서 </th>
						<td class="font_b">
						<input type="text" name ="rentDept" id = "rentDept" value="">
						</td>
					</tr>	
					<tr>	                                	                               	
						<th scope="row">비고 </th>
						<td class="font_b">
						<input type="text" name ="rentRm" id = "rentRm" value="" style="width: 100%;">
						</td>
					</tr>	
								                      
				</tbody>
			</table>
			<p class="btn_st ta_r mgt20" style="text-align: right;">
				<a href="#" onClick ="javascript:schdulCancle()" class="btn dark" title="돌아가기" >돌아가기</a>
				<a href="#" id="schdulInsert" class="btn blue" title="일정등록하기" >예약하기</a>
			</p>
		</div>
	</form>
	<script type="text/javascript">

// 돌아가기 
function schdulCancle(){
	if(!confirm("취소하시겠습니까?"))return;
	$('#at_sys_id').val($('#sys_id').val());
   	$('#at_sch_date').val($('#sch_date').val());
   	$('#actionForm').attr('action',"/<c:out value="${Map.sys_id}"/>/rf/rentfclts/rentFcltsView.do").submit();		
}


function timeSet(ty) {
	
	var start= 0;
	var end = 50
	var addHtml ="";
	if($("#"+ty+"1").val() == $("#bgntm1").val()){
		start =$("#bgntm2").val();
	}else if ($("#"+ty+"1").val() == $("#endtm1").val()){
		end = $("#endtm2").val();
	}
	for (var i =start; i<=end; i++){
		if((i % 10) == 0){
			if(i === 0){
			addHtml += "<option value=0"+i+">0"+i+"</option>";
			}else{
				addHtml += "<option value="+i+">"+i+"</option>";
			}
		}
		} 	
	$("#"+ty+"2").html(addHtml);
}



//일정 입력
$(function () {
	
	timeSet('beginTime');
	timeSet('endTime');
	$("#beginTime1").change(function () {
		timeSet('beginTime');
	});
	
	$("#endTime1").change(function () {
		timeSet('endTime');
	})
	
	
	
	
	 $("#schdulInsert").click(function () {
		
	
	var forms = document.schdulInsertForm;
	var sys_id = $('#sys_id').val();
	$('#at_sys_id').val($('#sys_id').val());
	$('#bgnDt').val($('#sch_date').val());
	$('#endDt').val($('#sch_date').val());
	$('#bgndeTime').val("");
	$('#enddeTime').val("");	

	if($("#rentTitle").val()==""){
		alert("사용자 성명을 입력하세요."); $("#rentTitle").focus(); return;
	}
	
	if($("#rentNmpr").val()==""){
		alert("참석인원을 입력하세요."); $("#rentNmpr").focus(); return;
	}
	if($("#rentCn").val()==""){
		alert("이용목적을 입력하세요."); $("#rentCn").focus(); return;
	}
	if($("#rentDept").val()==""){
		alert("소속부서를 입력하세요."); $("#rentDept").focus(); return;
	}
	
	var beginTime = $("#beginTime1").val() +":" +$("#beginTime2").val();
	var endTime	 = $("#endTime1").val() +":" +$("#endTime2").val();
	$("#bgndeTime").val(beginTime); 
	$("#enddeTime").val(endTime);   
	
	
	if ( beginTime >= endTime){
		 alert("예약시간을  잘못설정하셨습니다.");
		 return;
	}	
	
	
	var data = $("#rentFcltsInsertForm").serialize();
	if(!confirm("일정을 등록하시겠습니까?"))return;
	//입력
	$.ajax({
		type: "POST",
		datatype:"json",
		data: data,
		url: "/<c:out value="${Map.sys_id}"/>/rf/rentfclts/insertRentFcltsInfo.do",
		success:function(result){ 
			if(result == 1){
				alert("등록되었습니다.");
				$('#at_sys_id').val($('#sys_id').val());
			   	$('#at_sch_date').val($('#beginDt').val());
			   	$('#actionForm').attr('action',"/<c:out value="${Map.sys_id}"/>/rf/rentfclts/rentFcltsView.do").submit();	
			}else if (result == 2){
				alert("해당날짜의 예약자가 있습니다.");
			}else{
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
   		},error : function(result){   
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
		}		
	});
});
});
</script>

<form name="actionForm" id="actionForm" method="post">
	<input type="hidden" name="schdul_seq" id="at_schdul_seq" >
	<input type="hidden" name="sys_id" id="at_sys_id" >
	<input type="hidden" name ="sch_month" id ="at_sch_month">
	<input type="hidden" name ="sch_date" id ="at_sch_date">	
</form>	
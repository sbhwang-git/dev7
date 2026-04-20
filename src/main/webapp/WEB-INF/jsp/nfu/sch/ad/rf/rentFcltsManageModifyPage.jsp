<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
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
	<form method="post"  name="rentFcltsManageModifyForm" id = "rentFcltsManageModifyForm" enctype="multipart/form-data">
		<input type="hidden" id = "sys_id" name = "sys_id" value = "${Map.sys_id}">
		<input type="hidden" id = "fclts_seq" name = "fclts_seq" value = "${fcltsInfo.fcltsSeq}">
		<input type="hidden" id = "fcltsImg" name = "fcltsImg" value = "${fcltsInfo.fcltsImg}">
		<input type="hidden" id = "imgAllowExt" name = "imgAllowExt" value = "${imgAllowExt}">
		<input type="hidden" id = "wkdy_bgntm" name = "wkdy_bgntm" value = "">
		<input type="hidden" id = "wkdy_endtm" name = "wkdy_endtm" value = "">
		<h1 class="tit1">시설물 수정</h1>
		<div class='rentFcltsAddView BD_table'>
			<table summary="시설물 사용 신청">
				<colgroup>
					<col style="width:25%">
					<col style="width:25%">
					<col style="width:25%">
					<col style="width:25%">
				</colgroup>
				
	               <tbody>
	                   <tr>
							<th scope="row"><span class="ess_itm">*</span>시설명 </th>
							<td class="font_b">
								<input type="text"  name="fclts_nm" id = "fclts_nm" size="40" value="${fcltsInfo.fcltsNm }"/>
							</td>
							
							<th scope="row"><span class="ess_itm">*</span>이미지 첨부</th>
							<td class="font_b">
							<c:if test="${fcltsInfo.fcltsImg ne null}">
							<span class="imgFile">
							<a href="#" id="downloadImg" >${fcltsInfo.orignlFileNm}</a> <a id="deleteFile" class="btn_S btn_red">삭제</a>
							</span>
							</c:if>
								<input type="file" name="file" id="fcltsImgFile" value="" <c:if test="${fcltsInfo.fcltsImg ne null}"> style="display:none;"</c:if>>
								<input type="hidden" name="fileCk" id="fileCk" <c:if test="${fcltsInfo.fcltsImg eq null}">value="Y"</c:if> />
 							</td>
						</tr> 
	                   <tr>
							<th scope="row"><span class="ess_itm">*</span>운영시간 </th>
							<td class="font_b">
							<c:set var="bgntm" value="${fn:split(fcltsInfo.wkdyBgntm,':') }"/>
							<c:set var="endtm" value="${fn:split(fcltsInfo.wkdyEndtm,':') }"/>
								<select name="wkdy_bgntm1" id="wkdy_bgntm1" class="common_width_percent_20">
									<c:forEach var="time" begin="0" end="23" varStatus="status">
										<option value="<c:if test='${time lt 10}'>0</c:if>${time}" <c:if test="${bgntm[0] eq time }">selected </c:if> >${time}시</option>
									</c:forEach>
								</select> ~
								<select name="wkdy_bgntm2" id="wkdy_bgntm2" class="common_width_percent_20">
									<c:forEach var="time" begin="0" end="50" varStatus="status">
										<c:if test="${time % 10 eq 0}">
											<option value="<c:if test='${time lt 10}'>0</c:if>${time}" <c:if test="${bgntm[1] eq time }">selected </c:if> >${time}분</option>
										</c:if>
								</c:forEach>
								</select> ~
								<select name="wkdy_endtm1" id="wkdy_endtm1" class="common_width_percent_20">
									<c:forEach var="time" begin="0" end="24" varStatus="status">
										<option value="<c:if test='${time le 10}'>0</c:if>${time}" <c:if test="${endtm[0] eq time }">selected </c:if> >${time}시</option>
									</c:forEach>
								</select>
								<select name="wkdy_endtm2" id="wkdy_endtm2" class="common_width_percent_20">
									<c:forEach var="time" begin="0" end="50" varStatus="status">
										<c:if test="${time % 10 eq 0}">
											<option value="<c:if test='${time le 10}'>0</c:if>${time}" <c:if test="${endtm[1] eq time }">selected </c:if> >${time}분</option>
										</c:if>
									</c:forEach>
								</select>
							</td>
							<th scope="row"><span class="ess_itm">*</span>수용인원</th>
							<td class="font_b">
								<input type="text" name="aceptncNmpr" id="aceptncNmpr" value="${fcltsInfo.aceptncNmpr }" >
							</td>
						</tr> 
						<tr>
						<th>
						신청대상
						</th>
						<td>
						  			<c:set var="reqstAuthor" value=",${fcltsInfo.reqstAuthor }," />
							<input type="checkbox" name="reqstAuthor" value="common=5"  <c:if test="${fn:indexOf(reqstAuthor,',common=5,') > -1}">checked</c:if> <c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}"> disabled="disabled" checked="checked"</c:if>   />&nbsp;학생&nbsp;&nbsp;
							<input type="checkbox"  name="reqstAuthor" value="common=6" <c:if test="${fn:indexOf(reqstAuthor,',common=6,') > -1}">checked</c:if> <c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}"> disabled="disabled" checked="checked"</c:if>/>&nbsp;학부모&nbsp;&nbsp;
							<input type="checkbox"  name="reqstAuthor" value="common=8" <c:if test="${fn:indexOf(reqstAuthor,',common=8,') > -1}">checked</c:if> <c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}"> disabled="disabled" checked="checked"</c:if>/>&nbsp;교사&nbsp;&nbsp;
							<input type="checkbox"  name="reqstAuthor" value="common=3" <c:if test="${fn:indexOf(reqstAuthor,',common=3,') > -1}">checked</c:if> <c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}"> disabled="disabled" checked="checked"</c:if>/>&nbsp;직원&nbsp;&nbsp;
							<input type="checkbox"  name="reqstAuthor" value="common=2" <c:if test="${fn:indexOf(reqstAuthor,',common=2,') > -1}">checked</c:if> <c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}"> disabled="disabled" checked="checked"</c:if>/>&nbsp;일반&nbsp;&nbsp;
							<input type="checkbox"  name="reqstAuthor" value="common=0"   <c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">  checked="checked"</c:if>  class="authorAll"/>&nbsp;전체
						</td>
						<th>
						운영요일
						</th>
						<td>
						<c:set var="reqstDay" value="${fcltsInfo.reqstDay}" />
							<input type="checkbox" name = "day"  value="월" class="day" <c:if test="${fn:indexOf(reqstDay,'월') > -1}">checked</c:if>  />월
	                       	<input type="checkbox" name = "day"  value="화" class="day"  <c:if test="${fn:indexOf(reqstDay,'화') > -1}">checked</c:if> />화
	                       	<input type="checkbox" name = "day"   value="수"class="day"   <c:if test="${fn:indexOf(reqstDay,'수') > -1}">checked</c:if> />수
	                       	<input type="checkbox" name = "day"   value="목"class="day"   <c:if test="${fn:indexOf(reqstDay,'목') > -1}">checked</c:if> />목
	                       	<input type="checkbox" name = "day"  value="금" class="day"  <c:if test="${fn:indexOf(reqstDay,'금') > -1}">checked</c:if> />금
	                       	<input type="checkbox"  name = "day"  value="토" class="day"  <c:if test="${fn:indexOf(reqstDay,'토') > -1}">checked</c:if> />토
	                       	<input type="checkbox" name = "day"  value="일" class="day"  <c:if test="${fn:indexOf(reqstDay,'일') > -1}">checked</c:if> />일
	                       	<input type="hidden" id="sumDay" name ="sumDay" class="sumDay" value="" />
						</td>
						</tr>
	                  
						
	                   <!-- <tr>
							<th scope="row"><span class="ess_itm">*</span>신청기간(일) </th>
							<td class="font_b">
								<input type="text"  name="reqst_pd" id = "reqst_pd" size="40"/>
							</td>
						</tr> --> 
				</tbody>
			</table>
			<p class="btn_st ar mgt20">
				<a href="#" onClick ="javascript:schdulupdate()" class="btn blue" title="시설물 등록" >시설물 수정</a>
				<a href="#" onClick ="javascript:rentfcltsInfoCancle()" class="btn dark" title="돌아가기" >돌아가기</a>
			</p>
		</div>
	</form>

<script type="text/javascript">
$(function () {
	
	
	$("#wkdy_endtm1").change(function () {
		var addHtml ="";
		if($(this).val()=="24"){
			addHtml += "<option value=00>0분</option>";
			$("#wkdy_endtm2").html()
			
		}else{
			for(var i=0;i<=50;i++){
				if(i%10 == 0){
					if(i==0){
						addHtml += "<option value=0"+i+">"+i+"분</option>";
					}else{
						addHtml += "<option value="+i+">"+i+"분</option>";	
					}
				}
			}
		}
		$("#wkdy_endtm2").html(addHtml);
	})
	
	
	
	
$(document).on("click", ".authorAll", function(){
	//권한 체크
	if ($(this).is(":checked") == true) {
		$("input:checkbox[name='reqstAuthor']").each(function () {
			
				$(this).prop("checked", true);
				
			if($(this).val()=="common=0"){
				$(this).prop("disabled", false);
			}else{
				$(this).prop("disabled", true);	
			}
		});
		
	} else {
		$("input:checkbox[name='reqstAuthor']").each(function () {
			$(this).prop("checked", false);
			$(this).prop("disabled", false);
		});	
	}
});

//파일 확장자 체크
$("#fcltsImgFile").on("change", function () {

    var file = this.files[0];
    var fileName = file.name;
    var imgAllowExt = $("#imgAllowExt").val();
    filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);
    filesExt= filesExt.toLowerCase();
    if ( imgAllowExt.indexOf(filesExt) < 0 ) {
    	 alert("이미지 파일을 올려주세요.");
	    	 $("#fcltsImgFile").val("");
    }
});

$("#downloadImg").click(function () {
 	$('#rentFcltsManageModifyForm').attr('action',"/apple/rf/rentfclts/downloadImg.do").submit();		
});


$("#deleteFile").click(function () {
	   if(!confirm("파일을 삭제 하시겠습니까?")) return;
	   $.ajax({
        type : "post",
        url : "/apple/rf/rentfclts/deleteImgFile.do",
        data :$("#rentFcltsManageModifyForm").serialize(),
        dataType : "json",
        success : function(data) {
        	alert("삭제되었습니다.");
        	$("#fcltsImgFile").show();
        	$("#fileCk").val("Y");
        	$("#fcltsImg").val("");
        	$(".imgFile").remove();
        	},
        error : function(data) {
           alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
        }    
     });   
	
});
});

// 돌아가기 
function rentfcltsInfoCancle(){
	if(!confirm("취소하시겠습니까?"))return;
   	$('#rentFcltsManageModifyForm').attr('action',"/apple/rf/rentfclts/rentFcltsManage.do").submit();		
}


//시설물 등록
function schdulupdate(){

	var fclts_nm = $("#fclts_nm").val();
	var wkdy_bgntm = $("#wkdy_bgntm1 option:selected").val();
	var wkdy_bgntm2 = $("#wkdy_bgntm2 option:selected").val();
	var wkdy_endtm = $("#wkdy_endtm1 option:selected").val();
	var wkdy_endtm2 = $("#wkdy_endtm2 option:selected").val();
	var hldy_bgntm = $("#hldy_bgntm option:selected").val();
	var hldy_endtm = $("#hldy_endtm option:selected").val();
	
	if(fclts_nm == ""){
		alert("시설명을 입력해주세요.");
		$("#fclts_nm").focus();
		return;
	}
	if(parseInt(wkdy_bgntm) > parseInt(wkdy_endtm)){
		alert("운영시간 설정이 잘못설정되었습니다.");
		$("#wkdy_endtm").focus();
		return;
	}else if (parseInt(wkdy_bgntm) == parseInt(wkdy_endtm)){
		if(parseInt(wkdy_bgntm2) >= parseInt(wkdy_endtm2)){
			alert("운영시간 설정이 잘못설정되었습니다.");
			$("#wkdy_endtm").focus();
			return;
		}
	}
	
	$("#wkdy_bgntm").val(wkdy_bgntm+":"+wkdy_bgntm2);
	$("#wkdy_endtm").val(wkdy_endtm+":"+wkdy_endtm2);
	var authLen = $("input:checkbox[name='reqstAuthor']:checked").length;
	var dayLen = $("input:checkbox[name='day']:checked" ).length;
	if(authLen <= 0){
		alert("신청대상을 선택해주세요.");
		return;
	}
	if(dayLen <= 0){
		alert("요일 선택해주세요.");
		return;
	}
	var aceptncNmpr = $("#aceptncNmpr").val();
	if(aceptncNmpr ==""){
		alert("수용인원을 입력해주세요");
		return;
	}
	var fcltsImg = $("#fcltsImgFile").val();
	var fileCk = $("#fileCk").val();
	
	if(fcltsImg =="" && fileCk == 'Y'){
		alert("시설 이미지를 첨부해주세요");
		return;
	}
	
	var pattern_eng = /[a-zA-Z]/;	// 문자 

	var pattern_spc = /[~!@#$%^&*()_+|<>?:{}]/; // 특수문자

	var pattern_kor = /[ㄱ-ㅎ|ㅏ-ㅣ|가-힣]/; // 한글체크

	if((pattern_eng.test(aceptncNmpr)) || (pattern_spc.test(aceptncNmpr)) || (pattern_kor.test(aceptncNmpr)) ){
		alert("수용인원은 숫자만 입력해주세요");
		return;

	}
	
	var data = $("#rentFcltsManageModifyForm").serialize();
	if(!confirm("시설물을 수정하시겠습니까?"))return;
	//입력
	$("#rentFcltsManageModifyForm").ajaxSubmit({
		type: "POST",
		datatype:"json",
		url: "/apple/rf/rentfclts/rentFcltsManageModifyInfo.do",
		success:function(data){
			if(data !=0){
				alert("수정되었습니다.");
				$('#rentFcltsManageModifyForm').attr('action',"/apple/rf/rentfclts/rentFcltsManage.do").submit();		
			}else{
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
			}
   		}
	});
}
</script>

<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.Random"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">
<title>알림장</title>
<link href="/css/sch/web/common/common.css" rel="stylesheet"/>
<link href="/css/sch/co/cv/anncmt.css" rel="stylesheet"/>
<link href="/css/sch/co/cv/ntt.css" rel="stylesheet"/>
<link href="/css/sch/com/jquery/jquery-ui.min.css" rel="stylesheet" />
<link href="/css/sch/web/common/common_style.css" rel="stylesheet"/>
<script type="text/javascript" src="/js/sch/co/cv/template/jquery.min.js"></script>
<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
<script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
<script type="text/javascript" src="/js/sch/common.js"></script>
<script src="/js/sch/fileUpload.js"></script>
<script type="text/javascript" src="/js/sch/calendar.js"></script>
<script type="text/javascript" src="/editor/sch/x_free/js/xfe_main.js"></script>
  
<style>
.BD_table td{border-left:0px;border-bottom:0px; }
</style>

<script>
$(document).ready(function() {	
	
	

	$('#editUse2').on('click',function(){
		var nttCn = $('#nttCn').val(); 
		nttCn = nttCn.replace(/\n/ig, "<p>");
		$('.nttCnText').empty();
		$('.nttCnText').append('<textarea name="nttCn" class="write_txt setKorea" title="내용 입력" style="display:none;"></textarea>'
					            +'<div id="nttCn" style="display:inline-block"></div>');
		$('.nttCnText').append($('<script/>',{
			type :'text/javascript',
			text :'xfe = new XFE({basePath : "/editor/sch/x_free",height:"550px",initFontSize : "37pt"	});	xfe.render("nttCn");xfe.setBodyValue(nttInsForm.nttCn.value);'
		}));
		
		xfe.setBodyValue(nttCn);
		 
	});
	$('#editUse1').on('click',function(){
		var nttCn = xfe.getBodyValue();
		nttCn = nttCn.replace(/<\/p>/ig, "\n");
		nttCn = nttCn.replace(/<\/div>/ig, "\n");
		nttCn = nttCn.replace(/&nbsp;/ig, " "); // 공백   
		nttCn=nttCn.replace(/(<([^>]+)>)/ig,"");
		
		$('.nttCnText').empty();
		$('.nttCnText').append('<textarea name="nttCn" id="nttCn" class="i_memo" title="내용 입력"></textarea>');
		$('#nttCn').text(nttCn); 
	});
	
	
	//등록
	$('.nttInsert').click(function(){
		
		if($("#nttSj").valueEmpty()) {
	        alert("제목을 입력해주세요.");
	        $("#nttSj").focus();
	        return;
	    }	
			<c:if test="${RQbbsInfo.editrUseAt eq 'Y'}">
			if($("#editUse2").is(":checked")){
			 $('textarea[name=nttCn]').val(xfe.getBodyValue());
			 </c:if>
			}	
			
		
		
		
		<%--공지설정 --%>
		var noticeVal = "<c:out value="${noticeAt}"/>";
		if (noticeVal=='N') {
			 $('#beginDt').val("");
			 $('#endDt').val("");
		} else {
			if($("#beginDt").valueEmpty()) {
	            alert("공지시작일을 입력해주세요.");
	            $("#beginDt").focus();
	            return;
	        }
			if($("#endDt").valueEmpty()) {
	            alert("공지종료일을 입력해주세요.");
	            $("#endDt").focus();
	            return;
	        }
		}
		
		var cmmnBbsCode = $('#cmmnBbsCode').val();
		var cmmnBbsCodeNm = $('#cmmnBbsCodeNm').val();
		
		var fileSizeSum = $('#fileSizeSum').val();
		var fileTotSize= $('#fileTotSize').val();
		var fileTotSize_MB =Number(fileTotSize);
		var fileSizeSum_MB= Number(fileSizeSum)/(1*1024*1024);
		var fileTotMssage=$('#fileTotMssage').val();
		var fileTotNtcn =$('#fileTotNtcn').val();
		
	 	var fileLmttSize =$('#fileLmttSize').val();
	 	var fileLmttSize_MB =Number(fileLmttSize);
	 	var fileLmttNtcn = $('#fileLmttNtcn').val();
	 	var fileLmttMssage = $('#fileLmttMssage').val();
	 	
	 	if(fileTotSize==null || fileTotSize =="" || fileLmttSize==null || fileLmttSize==""){
			//기본 100MB로 잡기
			if (fileSizeSum_MB >= 100){
				alert("[업로드 용량 제한]\n제한된 파일의 총 용량은  100 메가바이트(MB)이며,\n현재 업로드된 파일의 총 용량은 약 "+ Math.round(fileSizeSum_MB)+" 메가바이트(MB)입니다.\n \n관리자 알림말:\n");
				return;
			}
			//기본 50MB로 잡기
			if (fileSizeSum_MB >= 50){
				alert("파일의 총 권장 용량은 50 MB 이며, 현재 업로드된 파일의 총 용량은 약 "+ Math.round(fileSizeSum_MB)+" 메가바이트(MB)입니다.\n권장 용량을 초과한 경우 업로드 시간이 지연될 수 있습니다.");
			}
		}else{
		 	if(fileSizeSum_MB >= fileLmttSize_MB){
				if(fileSizeSum_MB >= fileTotSize_MB){
					if(fileTotNtcn=='Y'){
						alert("[업로드 용량 제한]\n제한된 파일의 용량은"+fileTotSize_MB+" 메가바이트(MB)이며,\n현재 업로드된 파일의 총 용량은 약 "+ Math.round(fileSizeSum_MB)+" 메가바이트(MB)입니다.\n \n관리자 알림말:\n"+fileTotMssage);					
					}else{
						alert("[업로드 용량 제한]\n제한된 파일의 용량은"+fileTotSize_MB+" 메가바이트(MB)이며,\n현재 업로드된 파일의 총 용량은 약 "+ Math.round(fileSizeSum_MB)+" 메가바이트(MB)입니다.")
					}
					return;
				}
				
			 	if(fileLmttNtcn =='Y'){
		 			alert("파일의 총 권장 용량은 "+fileLmttSize+"MB 입니다.\n권장 용량을 초과한 경우 업로드 시간이 지연될 수 있습니다. \n\n관리자 알림말:\n"+fileLmttMssage);
		 		}else{
		 			alert("파일의 총 권장 용량은 "+fileLmttSize+"MB 입니다.\n권장 용량을 초과한 경우 업로드 시간이 지연될 수 있습니다.");
		 		}
				
		 	}	
		}
	 	
		if($("#nttInsertAt").val() == "Y"){
			alert("게시물이 등록중입니다.");
			return;
		}
		
		//승인 게시판 체크
		var noticeUseAt = $("input[name=noticeAt]:checked").val();
		var noticeAt = "<c:out value="${noticeAt}"/>";
		if ( noticeAt == "N") {
				noticeUseAt = "N";
		} else {
			noticeUseAt = $("input[name=noticeAt]:checked").val();
		}
		var alertTxt = "";
			
				if ( noticeUseAt == "N") {
					alertTxt = "등록하시겠습니까?";
					
					if ($("#confmBeginDt").val() == "" ) {
						 alert("시작일을 설정해주세요.");
						 $("#confmBeginDt").focus();
						 return;
						
					}
					if ($("#confmEndDt").val() =="" ) {
						alert("종료일을 설정해주세요.");
						 $("#confmEndDt").focus();
						 return;					
					} 
					
					if ( $("#confmBeginDt").val() >= $("#confmEndDt").val() ){
						 alert("게시기간을 잘못설정하셨습니다.\n다시 확인해주세요.");
						 $("#confmBeginDt").focus();
						 return;
					}
				} else {
					alertTxt = "등록하시겠습니까?";
				}
		
		if (!confirm(alertTxt)){
			return;
		}
		
		// 등록체크
	    $("#nttInsertAt").val("Y");
		
		//html5 지원 여부 파악
		var formData = "";
		var formDataSize = 0;
		if (fn_html5Support() && fn_FormDataSupport("nttInsForm")) {
			// 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
			formData = new FormData($("#nttInsForm")[0]);
			for (key in formDataObj) {
				formData.append("file", formDataObj[key]);
				formDataSize += 1;
			}
		}else{
			formData = $("#nttInsForm").serialize();
		}

		if(formDataSize == 0){
			formData = null;
		}
		
		if (fn_html5Support() && fn_FormDataSupport("nttInsForm")) {
			$("#nttInsForm").ajaxSubmit({
				formData : formData,
	            url: "/${ctx}/na/ntt/insertNttInfo.do",
	            dataType: "json",
	            async: true,
	            beforeSend: function() {
	                var percentVal = '0%';
	                bar.width(percentVal)
	                percent.html(percentVal);
	            },
	            uploadProgress: function(event, position, total, percentComplete) {
	                var percentVal = percentComplete + '%';
	                bar.width(percentVal)
	                percent.html(percentVal);
	            },
	            success: function(responseText, statusText){
	                var percentVal = '100%';
	                bar.width(percentVal)
	                percent.html(percentVal);
	                var temp = responseText[0];
	                alert("등록되었습니다.");
	                
	                //현재탭에서 여는 경우 해당 부부분 에러 발생 opener 객체 존재시에만 실행되도록 수정
	                if(opener?.parent){
                		opener.parent.location.href = "/${ctx}/na/ntt/selectNttList.do?clasHmpgId=${clasHmpgId}&clasTmplatId=${clasTmplatId}&bbsId=${RQbbsId}&Arim=Y";	                	
	                	location.href="javascript:window.close();"
	                }else{
	                	location.href = "/${ctx}/na/ntt/selectNttList.do?clasHmpgId=${clasHmpgId}&clasTmplatId=${clasTmplatId}&bbsId=${RQbbsId}&Arim=Y";
	                }
	                
	                // 초기화
	                formDataObj = new Object();
	                formDataKeyindex = 0;
	            },
				error : function(responseText){
					msg = "게시물 등록이 일시적으로 원활하지 않아 처리되지 않았습니다."
						+"\n다시 한번 등록해주시기 바랍니다.";
					privateInfoLimit(responseText.resultAt,msg);
				    $("#nttInsertAt").val("N");
				}	
	        });
			
		}else {
	        $("#nttInsForm").ajaxForm({
	        	     url : "/${ctx}/na/ntt/updateNttInfo.do",
	            dataType : "json",
	            async: true,
	            beforeSend: function() {
	                var percentVal = '0%';
	                bar.width(percentVal)
	                percent.html(percentVal);
	            },
	            uploadProgress: function(event, position, total, percentComplete) {
	                var percentVal = percentComplete + '%';
	                bar.width(percentVal)
	                percent.html(percentVal);
	            },
	             success : function(responseText, statusText){
						 var percentVal = '100%';
			                bar.width(percentVal)
			                percent.html(percentVal);
			                var temp = responseText[0];
			                alert("등록되었습니다.");
		                	opener.parent.location.href = "/${ctx}/na/ntt/selectNttList.do?clasHmpgId=${clasHmpgId}&clasTmplatId=${clasTmplatId}&bbsId=${RQbbsId}&Arim=Y";
			                location.href="javascript:window.close();"
			                
		                	opener.parent.location.href = reload
			                // 초기화
			                formDataObj = new Object();
			                formDataKeyindex = 0;
	            },error : function(responseText, statusText){
	            	msg = "게시물 등록이 일시적으로 원활하지 않아 처리되지 않았습니다."
			    		+"\n다시 한번 등록해주시기 바랍니다.";
	            	privateInfoLimit(responseText.resultAt,msg);
				    $("#nttInsertAt").val("N");
				}
	            
	        }).submit();
		}
		
	})
	
	<!-- 				이미지파일 게시글에서 보여질지 체크 start	 -->
	<c:if test="${RQbbsInfo.bbsTy eq 'NORMAL'}">
	$('input:radio[name=imgflAt]').change(function() {
	   	if($('input:radio[name=imgflAt]:checked').val()=="Y") {
			$(".imgflLcInfo").css("display", "block");
		} else {
			$(".imgflLcInfo").css("display", "none"); 	
		}
	});
	</c:if>												
	<!-- 				이미지파일 게시글에서 보여질지 체크 end -->
	
	//공지설정
	$('.noticeSelect').click(function(){
		if ($(this).val() == 'Y'){
			$('#noticeDtDiv').show();
			$(".confmUseDt").hide();
		} else {
			$('#noticeDtDiv').hide();
			$(".confmUseDt").show();
		}
	});
	
});
$(function () {

	var week = new Array('일요일', '월요일', '화요일', '수요일', '목요일', '금요일', '토요일');
    var today = new Date();
	var dd = today.getDate();
	var mm = today.getMonth()+1; //January is 0!
	var yyyy = today.getFullYear();
	var day = week[today.getDay()];
	

	if(dd<10) {
	    dd='0'+dd
	} 

	if(mm<10) {
	    mm='0'+mm
	} 
	$("#nttSj").val(mm+"월 "+ dd + "일 "+ day + " 알림장");
});

//취소
function goBack(){
	location.href="javascript:window.close();"
}

</script>

</head>
<body>
<div id="wrap">
	<form name="nttInsForm" id="nttInsForm" method="post" enctype="multipart/form-data">
		<input type="hidden" name="clasHmpgId" value="<c:out value="${clasHmpgId}"/>" />
		<input type="hidden" name="bbsId" value="<c:out value="${RQbbsId }"/>" />
		<input type="hidden" name="bbsPrpos" value="<c:out value="${RQbbsInfo.bbsPrpos }"/>" />
		<input type="hidden" name="bbsTy" id="bbsTy" value="<c:out value="${RQbbsInfo.bbsTy }"/>" />
		<input type="hidden" name="nttSn" value="<c:out value="${RQnttInfo.nttSn }"/>" />
		<input type="hidden" name="smsAt" value="N" />
		<input type="hidden" name="emailAt" value="N" />
		<input type="hidden" id="nttInsertAt" value="N" />
		<input type="hidden" name="cvplAt" value="<c:out value="${RQbbsInfo.cvplAt }"/>" />
		<input type="hidden" name="upperNttSn" value="<c:out value="${RQnttInfo.upperNttSn }"/>" />
		<input type="hidden" name="confmUseAt" value="<c:out value="${RQbbsInfo.confmUseAt }"/>" />
		<input type="hidden" name="nttAnnymtyUseAt" value="<c:out value="${RQbbsInfo.annymtyUseAt }"/>" />
	<input type="hidden" name="secretAt" value="N" />
			<c:if test="${RQbbsInfo.confmUseAt eq 'Y'}">
			<input type="hidden" name="confmAt" value="<c:out value="${RQnttInfo.confmAt }"/>" />
		</c:if>
		<c:if test="${noticeAt eq 'N'}">
		 <input type="hidden" name="noticeAt" value="N" />
		</c:if>
		<c:set var="real_clsdrAt" value="N"/>
		<c:if test="${RQbbsInfo.clsdrUseAt eq 'Y'}">
			<c:set var="real_clsdrAt" value="Y"/>
		</c:if>
		<c:set var="real_secretAt" value="N"/>
		<c:if test="${RQbbsInfo.secretUseAt eq 'Y'}">
			<c:set var="real_secretAt" value="Y"/>
		</c:if>
		<c:choose>
			<c:when test="${RQbbsInfo.bbsTy ne 'FAQ'}">
				<c:if test="${RQbbsInfo.clsdrUseAt ne 'Y'}">
					<input type="hidden" name="clsdrAt" value="N" />
				</c:if>										
				<c:choose>
					<c:when test="${RQbbsInfo.cvplAt eq 'N'}">
						<c:if test="${RQbbsInfo.secretUseAt ne 'Y'}">
						</c:if>
					</c:when>
					<c:otherwise>
					</c:otherwise>
				</c:choose>
		  	</c:when>
		  	<c:otherwise>
		  		<input type="hidden" name="clsdrAt" value="<c:out value="${real_clsdrAt}"/>" />
		  	</c:otherwise>
	  	</c:choose>										
		<div class="container">
        <div class="con_box modify"> 
            <!-- 알림판 칠판-->
            <fieldset>
            <div class="blackboard">
                <div class="board_box modify_box">
                    <dl class="modify">
						 <dt><span><label for="title">제목</label>&nbsp;</span><input name="nttSj" id="nttSj" type="text" value="" class="input_txt tbox1"></dt>
						 <dd class="textarea_box">
							
							<div class="nttCnText">
								<textarea name="nttCn" id="nttCn" class="i_memo" title="내용 입력"></textarea>
							</div>
							</dd>
								
                    </dl>
                    <img class="img" src="/images/sch/co/cv/com/img_blackboard.png"> </div>
            </div>
        	</fieldset>
        	
        	<!--// 알림판 칠판--> 
		
        <p class="line"></p>
        <table class="BD_table">
						 	<c:if test="${noticeAt eq 'Y'}">
						 		<tr>
						 			<th scope="row"><label for="nttSj">공지설정</label></th>
						 			<td style="background: #fff;">
										<input name="noticeAt" id="noticeAt1" type="radio" value="N" class="noticeSelect" checked/>설정안함
										<input name="noticeAt" id="noticeAt2" type="radio" value="Y" class="noticeSelect" />공지설정 ( ※ 공지설정시 게시물 목록의 제일 상단에 표시됩니다. )
										<div id="noticeDtDiv" style="display:none;">
										<p class="bu_st1 mgl10 mgt10">기간설정 : 
											<input name="noticeBeginDt" id="beginDt" type="text" value="<c:out value="${RQnoticeSDt}"/>"  readonly /> ~ 
											<input name="noticeEndDt" id="endDt" type="text" value="<c:out value="${RQnoticeYear}"/>/12/31" readonly />
										</p>
										</div>
									</td>
						 		</tr>
					 		</c:if>
					 		
								<tr>
									<th scope="row"><label for="nttSj">에디터 사용유무</label></th>
									<td style="background: #fff;">
										<input name="editUse" id="editUse1" type="radio" value="N" checked />미사용
										<input name="editUse" id="editUse2" type="radio" value="Y" />사용 
									</td>
								</tr>
							
									<input name="imgflAt" id="imgflAt1" type="hidden" value="N" checked />
					 				<input name="imgflLc" id="imgflLc1" type="hidden" value="U" checked/>
							
							<tr class="fileUploadTr" id="fileUploadTr">
								<td colspan="2">
								<c:import url="/common/nttFileUpload.do">
				                    <c:param name="fileLmttSize" value="${RQbbsInfo.fileLmttSize}"/>
				                    <c:param name="atchmnflExtsn" value="${RQbbsInfo.atchmnflExtsn}"/>
				                    <c:param name="fileMxmCo" value="${RQbbsInfo.fileMxmCo}"/> 
				                    <c:param name="bbsTy" value="${RQbbsInfo.bbsTy}"/> 
				                    </c:import>
				                    <div class="progress">
									<div class="bar"></div>
									<div class="percent">0%</div>
								</div>
							</tr>
						 	</table>
        	<!-- 버튼 -->
		<div class="btn_st ar mgt20">
			<a href="javascript:" title="등록" class="blue nttInsert">등록</a>
			<a href="javascript:" title="목록" class="black" onClick ="goBack()">취소</a>
		</div>
		<!-- //버튼 -->
		</div>
    </div>
    </form>
</div>
</body>
</html>


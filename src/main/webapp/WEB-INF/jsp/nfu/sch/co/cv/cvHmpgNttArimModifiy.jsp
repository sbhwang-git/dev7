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
		var nttCn = $('#nttCn').text(); 
		
		nttCn = nttCn.replace(/\n/ig, "<p>");
		$('.nttCnText').empty();
		$('.nttCnText').append('<textarea name="nttCn" class="write_txt setKorea" title="내용 입력" style="display:none;"></textarea>'
					            +'<div id="nttCn" style="display:inline-block"></div>');
		$('.nttCnText').append($('<script/>',{
			type :'text/javascript',
			text :'xfe = new XFE({basePath : "/editor/sch/x_free",height:"550px",initFontSize : "37pt"	});	xfe.render("nttCn");xfe.setBodyValue(nttUpdate.nttCn.value);'
		}));
		
		xfe.setBodyValue(nttCn);
		 
	});
	$('#editUse1').on('click',function(){
		var nttCn = xfe.getBodyValue();
		nttCn = nttCn.replace(/<\/p>/ig, "\n");
		nttCn = nttCn.replace(/<div>/ig, "\n");
		nttCn = nttCn.replace(/&nbsp;/ig, " "); // 공백   
		nttCn=nttCn.replace(/(<([^>]+)>)/ig,"");
		
		$('.nttCnText').empty();
		$('.nttCnText').append('<textarea name="nttCn" id="nttCn" class="i_memo" title="내용 입력"></textarea>');
		$('#nttCn').text(nttCn); 
	});
	
	//수정
	$('.nttUpdate').click(function(){
		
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
		
		var fileSizeSum = $('#fileSizeSum').val();
		var fileTotSize= $('#fileTotSize').val();
		var fileTotSize_MB =Number(fileTotSize);
		

		//기존에 있는 파일의 크기
		var sumFileSize = ${sumFileSize};			
		var fileSizeSum_MB= (Number(fileSizeSum)+Number(sumFileSize))/(1*1024*1024);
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
	 	
		if($("#nttUpdateAt").val() == "Y"){
			alert("게시물이 수정중입니다.");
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
					alertTxt = "수정하시겠습니까?";
					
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
					alertTxt = "수정하시겠습니까?";
				}
		
		if (!confirm(alertTxt)){
			return;
		}
		
		// 수정체크
	    $("#nttUpdateAt").val("Y");
		
		//html5 지원 여부 파악
		var formData = "";
		var formDataSize = 0;
		if (fn_html5Support() && fn_FormDataSupport("nttUpdate")) {
			// 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
			formData = new FormData($("#nttUpdate")[0]);
			for (key in formDataObj) {
				formData.append("file", formDataObj[key]);
				formDataSize += 1;
			}
		}else{
			formData = $("#nttUpdate").serialize();
		}

		if(formDataSize == 0){
			formData = null;
		}
		
		if (fn_html5Support() && fn_FormDataSupport("nttUpdate")) {
			$("#nttUpdate").ajaxSubmit({
				formData : formData,
	            url: "/${ctx}/na/ntt/updateNttInfo.do",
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
	                alert("수정되었습니다.");
	                $("#nttUpdate").attr('action',"/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do").submit();	
	                // 초기화
	                formDataObj = new Object();
	                formDataKeyindex = 0;
	            },
				error : function(responseText){
					msg = "게시물 수정이 일시적으로 원활하지 않아 처리되지 않았습니다."
						+"\n다시 한번 수정해주시기 바랍니다.";
					privateInfoLimit(responseText.resultAt,msg);
				    $("#nttUpdateAt").val("N");
				}	
	        });
			
		}else {
	        $("#nttUpdate").ajaxForm({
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
			                alert("수정되었습니다.");
			                $("#nttUpdate").attr('action',"/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do").submit();	
			                // 초기화
			                formDataObj = new Object();
			                formDataKeyindex = 0;
	            },error : function(responseText, statusText){
	            	msg = "게시물 수정이 일시적으로 원활하지 않아 처리되지 않았습니다."
			    		+"\n다시 한번 수정해주시기 바랍니다.";
	            	privateInfoLimit(responseText.resultAt,msg);
				    $("#nttUpdateAt").val("N");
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
	

	//삭제
	$('.nttDelete').click(function(){
		  <%--var nttDtrn = $("#nttDtrn").val();--%>
		
	  	  if($("#nttDeleteAt").val() == "Y"){
			alert("게시물이 삭제중입니다.");
			return;
		 }
	 	  
		if(!confirm('게시물을 삭제하시겠습니까?')){
			return;
		}
		
	    // 삭제체크
	    $("#nttDeleteAt").val("Y");
		//html지원여부파악
		var formData = "";
		if (fn_html5Support() && fn_FormDataSupport("nttUpdate")) {
			// 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
			formData = new FormData($("#nttUpdate")[0]);
		}else{
			formData = $("#nttUpdate").serialize();
		}
		
		if (fn_html5Support() && fn_FormDataSupport("nttUpdate")) {
			$("#nttUpdate").ajaxSubmit({
				formData : formData,
	          url: "/<c:out value="${ctx}"/>/na/ntt/deleteNttInfo.do",
	          dataType: "json",
	          async: true,
	          success: function(responseText, statusText){
	        	  opener.parent.location.href = "/${ctx}/na/ntt/selectNttList.do?clasHmpgId=${clasHmpgId}&clasTmplatId=${clasTmplatId}&bbsId=${RQbbsId}&Arim=Y";
	           	  location.href="javascript:window.close();";
	          },error : function(responseText, statusText){
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					$("#nttDeleteAt").val("N");
				}
	      });
		}else{
			$("#nttUpdate").ajaxForm({
				formData : formData,
	          url: "/<c:out value="${ctx}"/>/na/ntt/deleteNttInfo.do",
	          dataType: "json",
	          async: true,
	           success : function(responseText, statusText){
	          	 alert('게시물이 삭제되었습니다.');
	          	 opener.parent.location.href = "/${ctx}/na/ntt/selectNttList.do?clasHmpgId=${clasHmpgId}&clasTmplatId=${clasTmplatId}&bbsId=${RQbbsId}&Arim=Y";
	          	 location.href="javascript:window.close();";
	          },error : function(responseText, statusText){
					 alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
					 $("#nttDeleteAt").val("N");
				}
	          
			});
		} 
	})

});

//취소
function goBack(){
	$("#nttUpdate").attr('action',"/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do").submit();	
}
</script>

</head>
<body>
<div id="wrap">
	<form name="nttUpdate" id="nttUpdate" method="post" enctype="multipart/form-data">
		<input type="hidden" name="clasHmpgId" value="${clasHmpgId}" />
		<input type="hidden" name="bbsId" value="<c:out value="${RQbbsId }"/>" />
		<input type="hidden" name="bbsPrpos" value="<c:out value="${RQbbsInfo.bbsPrpos }"/>" />
		<input type="hidden" name="bbsTy" id="bbsTy" value="<c:out value="${RQbbsInfo.bbsTy }"/>" />
		<input type="hidden" name="nttSn" value="<c:out value="${RQnttInfo.nttSn }"/>" />
		<input type="hidden" name="smsAt" value="N" />
		<input type="hidden" name="emailAt" value="N" />
		<input type="hidden" id="nttUpdateAt" value="N" />
		<input type="hidden" id="nttDeleteAt" value="N" />
		<input type="hidden" name="cvplAt" value="<c:out value="${RQbbsInfo.cvplAt }"/>" />
		<input type="hidden" name="upperNttSn" value="<c:out value="${RQnttInfo.upperNttSn }"/>" />
		<input type="hidden" name="confmUseAt" value="<c:out value="${RQbbsInfo.confmUseAt }"/>" />
		<input name="secretAt" id="secretAt" type="hidden" value="N"  />
		<input name="imgflAt" id="imgflAt1" type="hidden" value="N"  />
		<input name="imgflLc" id="imgflLc1" type="hidden" value="U" />
		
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
		  		<input type="hidden" name="clsdrAt" value="${real_clsdrAt}" />
		  	</c:otherwise>
	  	</c:choose>										
		<div class="container">
        <div class="con_box modify"> 
            <!-- 알림판 칠판-->
            <fieldset>
            <div class="blackboard">
                <div class="board_box modify_box">
                    <dl class="modify">
						 <dt><span><label for="title">제목</label>&nbsp;</span><input name="nttSj" id="nttSj" type="text" value="<c:out value="${RQnttInfo.nttSj }"/>" class="input_txt tbox1"></dt>
						 <dd class="textarea_box">
<!-- 							<textarea name="nttCn" id="nttCn" class="i_memo" title="내용 입력" rows="8"> -->
							
<%-- 							 ${RQnttInfo.nttCn } --%>
							 
<!-- 							 </textarea> -->
							
							 <div class="nttCnText">
							<c:if test="${RQnttInfo.editUseAt eq 'Y' || RQnttInfo.editUseAt eq null}">
							<textarea name="nttCn" class="write_txt setKorea" title="내용 입력" style='display:none;'>${RQnttInfo.nttCn }</textarea>
							<div id='nttCn' style="display:inline-block"></div>
							<script type='text/javascript'>
								xfe = new XFE({
								basePath : '/editor/sch/x_free', 
								height:'400px',
								initFontSize : '30pt'
							});
							xfe.render('nttCn');
							xfe.setBodyValue(nttUpdate.nttCn.value);
							</script>
							</c:if>
							<c:if test="${RQnttInfo.editUseAt eq 'N'}">
							<textarea name="nttCn" id="nttCn" class="i_memo" title="내용 입력">${RQnttInfo.nttCn }</textarea>
							</c:if>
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
										<input name="noticeAt" id="noticeAt1" type="radio" value="N" class="noticeSelect" <c:if test="${RQnttInfo.noticeAt eq 'N' }">checked</c:if> readonly/>설정안함
										<input name="noticeAt" id="noticeAt2" type="radio" value="Y" class="noticeSelect" <c:if test="${RQnttInfo.noticeAt eq 'Y' }">checked</c:if> readonly/>공지설정 ( ※ 공지설정시 게시물 목록의 제일 상단에 표시됩니다. )
										<div id="noticeDtDiv" <c:if test="${RQnttInfo.noticeAt eq 'N' }">style="display:none;"</c:if>>
										<p class="bu_st1 mgl10 mgt10">기간설정 : 
											<c:set var="noticeBeginDt" value="${RQnttInfo.noticeBeginDt} "/>
											<c:if test="${fn:length(noticeBeginDt) >= 10 }">
												<c:set var="noticeBeginDt" value="${fn:substring(noticeBeginDt,0,10)}"/>
											</c:if>
											<c:set var="noticeEndDt" value="${RQnttInfo.noticeEndDt} "/>
											<c:if test="${fn:length(noticeEndDt) >= 10 }">
												<c:set var="noticeEndDt" value="${fn:substring(noticeEndDt,0,10)}"/>
											</c:if>
											<input name="noticeBeginDt" id="beginDt" type="text" value="<c:out value="${RQnoticeSDt}"/>"  readonly /> ~ 
											<input name="noticeEndDt" id="endDt" type="text" value="<c:out value="${RQnoticeEDt}"/>" readonly />
										</p>
										</div>
									</td>
						 		</tr>
					 		</c:if>
					 		<tr>
									<th scope="row"><label for="nttSj">에디터 사용유무</label></th>
									<td style="background: #fff;">
										<input name="editUse" id="editUse1" type="radio" value="N"  <c:if test="${RQnttInfo.editUseAt eq 'N'}">checked</c:if>/>미사용
										<input name="editUse" id="editUse2" type="radio" value="Y" <c:if test="${RQnttInfo.editUseAt eq 'Y' || RQnttInfo.editUseAt eq null}">checked</c:if>/>사용 
									</td>
								</tr>
									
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
			<a href="javascript:" title="수정" class="blue nttUpdate">수정</a>
			<a href="javascript:" title="삭제" class="red nttDelete">삭제</a>
			<a href="javascript:" title="목록" class="black" onClick ="goBack()">취소</a>
		</div>
		<!-- //버튼 -->
		</div>
    </div>
    </form>
</div>
</body>
</html>


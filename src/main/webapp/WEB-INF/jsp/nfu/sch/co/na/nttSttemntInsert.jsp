<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<link href="/css/sch/calendar/jquery-ui.css" rel="stylesheet">
<script type="text/javascript" src="/editor/sch/x_free/js/xfe_main.js"></script>
<script type="text/javascript" src="/js/sch/calendar.js"></script>
<link rel="stylesheet" href="/css/sch/com/loading.css" media="all">
<script type="text/javascript" src="/js/sch/co/na/loading.js"></script>
<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
<script>
$(function(){

	var manageYn = "${manageYn}";
	if(manageYn == 'Y'){
		$(".sttemntList").text("결과확인(관리자)");
	}
	$("#noticeAt1").click(function () {
		$(".secretAtCk").show();
	});
	$("#noticeAt2").click(function () {
		$("#secretAt1").prop("checked",true);
		$(".secretAtCk").hide();
	});
	$("#secretAt1").click(function () {
		$(".noticeAtCk").show();
	});
	$("#secretAt2").click(function () {
		$("#noticeAt1").prop("checked",true);
		$(".noticeAtCk").hide();
	});
	// 첨부파일 옵션 
	var fileMxmCo = "<c:out value="${RQbbsInfo.fileMxmCo}"/>";
	
	if (fileMxmCo == 0)
		$(".fileUploadTr").hide();
	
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
	
	$('.xfeDesignFrame').attr('title','내용 입력');
	$('.xfeHtmlFrame').attr('title','HTML 내용 입력 ');
	$('.xfePreviewFrame').attr('title','미리보기 화면');
	
	$('.nttInsert').click(function(){
		
		<%--개인정보수집 동의 --%>
		<c:if test="${RQbbsInfo.indvdlinfoColctAgreUseAt eq 'Y'}">
		if(!fnIndvdlinfoColctAgre()){
			alert("개인정보수집에 동의 후 등록이 가능합니다.");
			$("#indvdlinfoColctAgreUseAt2").focus();
			return;
		}
 		</c:if>
 		<%--제3자 정보제공 동의 --%>
 		<c:if test="${RQbbsInfo.infoProvdAgreUseAt eq 'Y'}">
		if(!fnInfoProvdAgreUseAt()){
			alert("제3자 정보제공에 동의 후 등록이 가능합니다.");
			$("#infoProvdAgreUseAt2").focus();
			return;
		}
		</c:if>
		
		<%-- 디자인신청 예외체크 --%>
		<c:if test="${(RQbbsInfo.bbsId eq '901' || RQbbsInfo.bbsId eq '916' || 
					RQbbsInfo.bbsId eq '917')}">
			if(!essntlAt5Check()){
				alert("슬로건문구를 입력해주세요.");
				$("#aditCol6").focus();
				return;
			}
			if(!essntlAt71Check()){
				alert("학교도메인명(현재)을 입력해주세요.");
				$("#aditCol8").focus();
				return;
			}
			if(!essntlAt72Check()){
				alert("학교도메인명(변경)을 입력해주세요.");
				$("#aditCol9").focus();
				return;
			}
			if(!essntlAt3Check()){
				alert("전경사진을 업로드해주세요.");
				$("#file").focus();
				return;
			}
		</c:if>
		
		<c:choose>
			<c:when test="${empty RQbbsAdit }">
			
		if ($("#nttSj").valueEmpty()) {
             alert("제목을 입력해주세요.");
             $("#nttSj").focus();
             return;
        }	
			
		 // 체크
 			 var obj = $("#nttSj");
			 var maxLength = 400;
		     if(Number(valueLengthCheck(obj)) > Number(maxLength)) {
		         alert("${adit.aditNm}"+ "이(가) 입력가능문자수(400byte)를 초과하였습니다.");
		         obj.focus();
		         return;
		     } 
		
			</c:when>
			<c:otherwise>
			
		<c:forEach var="adit" items="${RQbbsAdit }">
		<c:choose>
			<c:when test="${adit.essntlAt eq 'Y'}">
				<c:if test="${adit.aditTy eq 'DEFAULT' && adit.aditValue eq 'Y'}">
				
		if ($("#${adit.colNm}").valueEmpty()) {
             alert("${adit.aditNm}을 입력해주세요.");
             $("#${adit.colNm}").focus();
             return;
        }
		
		 var obj = $("#${adit.colNm}");
		 var maxLength = 400;
 	     if(Number(valueLengthCheck(obj)) > Number(maxLength)) {
	         alert("${adit.aditNm}"+ "이(가) 입력가능문자수(400byte)를 초과하였습니다.");
	         obj.focus();
	         return;
	     }
		
				</c:if>
				<c:if test="${adit.aditTy ne 'DEFAULT'}">
				<c:choose>
					<c:when test="${adit.aditTy eq 'PERIOD' }">
					if( $("#aditCol${adit.colNm}_1").valueEmpty() || $("#aditCol${adit.colNm}_2").valueEmpty()) {												
						if($("#aditCol${adit.colNm}_1").valueEmpty()) {
				            alert("시작기간을 입력해주세요.");
				            $("#aditCol${adit.colNm}_1").focus();
				            return;
				        }
						if($("#aditCol${adit.colNm}_2").valueEmpty()) {
				            alert("종료기간을 입력해주세요.");
				            $("#aditCol${adit.colNm}_2").focus();
				            return;
				        }
					}else{
						var startDate = $("#aditCol${adit.colNm}_1").val().split('/').join('');
						var endDate = $("#aditCol${adit.colNm}_2").val().split('/').join('');						
						if(startDate > endDate){						
						  	alert("종료기간보다 시작기간은 먼저 시작되어야 합니다.\n시작기간을 올바르게 선택해주세요");
							$("#aditCol${adit.colNm}_1").focus();
					        return;
						}else{
							$("#aditCol${adit.colNm}").val($("#aditCol${adit.colNm}_1").val()+";"+$("#aditCol${adit.colNm}_2").val());
						}						
					}
					</c:when>
					<c:when test="${adit.aditTy eq 'ZIPCODE' }">
					if( $("#aditCol${adit.colNm}_2").valueEmpty() || $("#aditCol${adit.colNm}_3").valueEmpty()) {
						if($("#aditCol${adit.colNm}_2").valueEmpty()) {
				            alert("주소를 입력해주세요.");
				            $("#aditCol${adit.colNm}_2").focus();
				            return;
				        }
						if($("#aditCol${adit.colNm}_3").valueEmpty()) {
				            alert("상세주소를 입력해주세요.");
				            $("#aditCol${adit.colNm}_3").focus();
				            return;
				        }
			        }else{
			        	$("#aditCol${adit.colNm}").val($("#aditCol${adit.colNm}_1").val()+";"+$("#aditCol${adit.colNm}_2").val()+";"+$("#aditCol${adit.colNm}_3").val());
			        }
					</c:when>
					<c:when test="${adit.aditTy eq 'EMAIL' }">
					if(!CheckEMail($("#aditCol${adit.colNm}").val())){
						$("#aditCol${adit.colNm}").focus();
			            return;
					}
					</c:when>			
					<c:when test="${adit.aditTy eq 'TELNO' }">
					if( $("#aditCol${adit.colNm}_1").valueEmpty() || $("#aditCol${adit.colNm}_2").valueEmpty() || $("#aditCol${adit.colNm}_3").valueEmpty()) {
						if($("#aditCol${adit.colNm}_1").valueEmpty()) {
				            alert("${adit.aditNm}을 입력해주세요.");
				            $("#aditCol${adit.colNm}_1").focus();
				            return;
				        }
						if($("#aditCol${adit.colNm}_2").valueEmpty()) {
				            alert("${adit.aditNm}을 입력해주세요.");
				            $("#aditCol${adit.colNm}_2").focus();
				            return;
				        }
						if($("#aditCol${adit.colNm}_3").valueEmpty()) {
				            alert("${adit.aditNm}을 입력해주세요.");
				            $("#aditCol${adit.colNm}_3").focus();
				            return;
				        }
			        }else{
			        	$("#aditCol${adit.colNm}").val($("#aditCol${adit.colNm}_1").val()+"-"+$("#aditCol${adit.colNm}_2").val()+"-"+$("#aditCol${adit.colNm}_3").val());
			        }
					</c:when>
					<c:when test="${adit.aditTy eq 'LINK' }">
					if( $("#aditCol${adit.colNm}_1").valueEmpty() || $("#aditCol${adit.colNm}_2").valueEmpty()) {
						if($("#aditCol${adit.colNm}_1").valueEmpty()) {
				            alert("사이트명을 입력해주세요.");
				            $("#aditCol${adit.colNm}_1").focus();
				            return;
				        }
						if($("#aditCol${adit.colNm}_2").valueEmpty()) {
				            alert("사이트주소을 입력해주세요.");
				            $("#aditCol${adit.colNm}_2").focus();
				            return;
				        }
			        }else{
			        	if(!$("#aditCol${adit.colNm}_2").val().startsWith("http") && !$("#aditCol${adit.colNm}_2").val().startsWith("/") ){
			        		$("#aditCol${adit.colNm}").val($("#aditCol${adit.colNm}_1").val()+";http://"+$("#aditCol${adit.colNm}_2").val()+";"+$("#aditCol${adit.colNm}_3").val());					        
			        	}else{
			        		$("#aditCol${adit.colNm}").val($("#aditCol${adit.colNm}_1").val()+";"+$("#aditCol${adit.colNm}_2").val()+";"+$("#aditCol${adit.colNm}_3").val());					        
			        	}		        }
					</c:when>
					<c:when test="${adit.aditTy eq 'CHECKBOX' }">
						var CheckNum = $("input[id^='aditCol${adit.colNm}_']").length;
						var tempCheckVal = "";
						for(var i = 1; i<CheckNum+1; i++){
							if ($("#aditCol${adit.colNm}_"+i).is(":checked")) {
								tempCheckVal += $("#aditCol${adit.colNm}_"+i).val();							
							}else{
								tempCheckVal += " ";
							}
							if(i <CheckNum) tempCheckVal += ";";
						}
						$("#aditCol${adit.colNm}").val(tempCheckVal);
					</c:when>
					<c:otherwise>
					if($("#aditCol${adit.colNm}").valueEmpty()) {
			            alert("${adit.aditNm}을 입력해주세요.");
			            $("#aditCol${adit.colNm}").focus();
			            return;
			        }
					
 					 var obj =$("#aditCol${adit.colNm}");
	 				 var maxLength = 400;
	 			     if(Number(valueLengthCheck(obj)) > Number(maxLength)) {
	 			         alert("${adit.aditNm}"+ "이(가) 입력가능문자수(400byte)를 초과하였습니다.");
	 			         obj.focus();
	 			         return;
	 			     } 
					</c:otherwise>
				</c:choose>
						</c:if>
					</c:when>
					<c:otherwise>
					<c:if test="${adit.aditTy ne 'DEFAULT'}">
						<c:if test="${adit.aditTy ne 'PERIOD' || adit.aditTy ne 'ZIPCODE' || adit.aditTy ne 'EMAIL' || adit.aditTy ne 'TELNO' || adit.aditTy ne 'LINK' || adit.aditTy ne 'CHECKBOX'}">
		 					var obj = $("#aditCol${adit.colNm}");
				 				 var maxLength = 400;
				 			     if(Number(valueLengthCheck(obj)) > Number(maxLength)) {
				 			         alert("${adit.aditNm}"+ "이(가) 입력가능문자수(400byte)를 초과하였습니다.");
				 			         obj.focus();
				 			         return;
				 			     }  
						</c:if>
					</c:if>
					</c:otherwise>
				</c:choose>
				</c:forEach>	
			</c:otherwise>
		</c:choose>
		
		<c:if test="${RQbbsInfo.editrUseAt eq 'Y'}">
			$('textarea[name=nttCn]').val(xfe.getBodyValue()); 
		</c:if>	
		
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
		
		<%--
		<c:if test="${RQbbsInfo.editrUseAt eq 'Y'}">
		$('#nttCn').val(bbsEdit.outputBodyHTML());
		var nttCnChk = bbsEdit.outputBodyHTML();
		nttCnChk = nttCnChk.replace(/(<([^>]+)>)/gi, "");
		if(nttCnChk.trim().length < 1) {
            alert("내용을 입력해주세요.");
            return;
        }
		</c:if>
		if($("#nttCn").valueEmpty()) {
            alert("내용을 입력해주세요.");
            return;
        }
		</c:if>
		<c:if test="${RQbbsInfo.editrUseAt eq 'Y'}">
		$('#nttCn').val(bbsEdit.outputBodyHTML());
		</c:if>
		--%>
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
				alert("[업로드 용량 제한]\n제한된 파일의 총 용량은  100 메가바이트(MB)이며,\n현재 업로드된 파일의 총 용량은 약 "+ Math.round(fileSizeSum_MB)+" 메가바이트(MB)입니다.\n");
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
						if(fileTotMssage !=""){
							alert("[업로드 용량 제한]\n제한된 파일의 총 용량은"+fileTotSize_MB+" 메가바이트(MB)이며,\n현재 업로드된 파일의 총 용량은 약 "+ Math.round(fileSizeSum_MB)+" 메가바이트(MB)입니다.\n \n관리자 알림말:\n"+fileTotMssage);
						}else{
							alert("[업로드 용량 제한]\n제한된 파일의 총 용량은"+fileTotSize_MB+" 메가바이트(MB)이며,\n현재 업로드된 파일의 총 용량은 약 "+ Math.round(fileSizeSum_MB)+" 메가바이트(MB)입니다.\n");
						}
					}else{
						alert("[업로드 용량 제한]\n제한된 파일의 총 용량은"+fileTotSize_MB+" 메가바이트(MB)이며,\n현재 업로드된 파일의 총 용량은 약 "+ Math.round(fileSizeSum_MB)+" 메가바이트(MB)입니다.")
					}
					return;
				}
				
			 	if(fileLmttNtcn =='Y'){
		 			if(fileLmttMssage != ""){
				 		alert("파일의 총 권장 용량은 "+fileLmttSize+"MB 입니다.\n권장 용량을 초과한 경우 업로드 시간이 지연될 수 있습니다. \n\n알림말:\n"+fileLmttMssage);
		 			}else{
				 		alert("파일의 총 권장 용량은 "+fileLmttSize+"MB 입니다.\n권장 용량을 초과한 경우 업로드 시간이 지연될 수 있습니다. \n");
		 			}
		 		}else{
		 			alert("파일의 총 권장 용량은 "+fileLmttSize+"MB 입니다.\n권장 용량을 초과한 경우 업로드 시간이 지연될 수 있습니다.");
		 		}
		 		
		 	}			
		}
	 	
	 	<c:if test="${RQbbsId eq '3000350' }">
		
	 	//공통공지사항 적용학교 체크		
		var noticeTrgetSe = $('input[name=noticeTrgetSe]:checked').is(":checked");
		if ( noticeTrgetSe == false ) {
			alert("공지사항 적용 학교을 선택해주세요.");
			$('input[name=noticeTrgetSe]').focus();
			return
		}
		
		var applcArea = $('.applcArea').is(":checked");
		var applcAreaAll = $('.nttCheckAll').is(":checked");
		if(applcArea == false && applcAreaAll == false){
			alert("공통 공지사항 적용 지역을 선택해주세요.");
			$('.nttCheckAll').focus();
			return
		}
		
		//공통공지사항 적용기관 체크		
		var popFond = $('input[name=noticeSysFond]:checked').is(":checked");
		if ( popFond == false ) {
			alert("공통공지사항 적용 설립구분을 선택해주세요.");
			$('.noticeSysFondAllCheck').focus();
			return
		}
		
		
		//대상 지역 길이
		var length = $(".applcArea").length;
		var applcArea = "";
		var applcAreaCheck = 0;
		if($(".nttCheckAll").is(":checked")){
			for(var i=0;i<length;i++){
				if(i==0){
					applcArea = applcArea + $(".applcArea").eq(i).val();
				}else{
					applcArea = applcArea+"," + $(".applcArea").eq(i).val();
				}
			}
		}else{
			 $('.applcArea').each(function() {
			      if(this.checked){//checked 처리된 항목의 값
			    	  if(applcArea == ""){
				    	  applcArea = applcArea + $(this).val();
			    	  }else{
				    	  applcArea = applcArea+"," + $(this).val();
			    	  }
			      }else{
			    	  applcAreaCheck = applcAreaCheck +1;
			      }
			 });
		}
		$("#noticeApplcArea").val(applcArea);
		
		</c:if>
	 	
		if($("#nttUpdateAt").val() == "Y"){
			alert("게시물이 등록중입니다.");
			return;
		}
		
		//승인 게시판 체크
		var confmUseAt = $("input[name=confmUseAt]").val();
		var noticeUseAt = $("input[name=noticeAt]:checked").val();
		var noticeAt = "<c:out value="${noticeAt}"/>";
		if ( noticeAt == "N") {
				noticeUseAt = "N";
		} else {
			noticeUseAt = $("input[name=noticeAt]:checked").val();
		}
		var alertTxt = "";
			
				if ( noticeUseAt == "N") {
					if ( confmUseAt == 'Y') {
						alertTxt = "관리자 승인 후, 게시물이 등록됩니다.\n등록하시겠습니까?";
						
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
					
					
				} else {
					alertTxt = "등록하시겠습니까?";
				}
		
		if (!confirm(alertTxt)){
			return;
		}

		
		//게시물 크기 전달
		$('#fileSize').val(fileSizeSum);
		
		// 등록체크
		$("#nttUpdateAt").val("Y");
		
		
		if($('#file-list li span').hasClass('file_excel'))
		{
			alertTxt = "잠깐 !!\n탑재 파일 중 엑셀파일(.xls, .xlsx)이 포함되어 있습니다.\n"
				+"엑셀파일은 육안으로 확인되지 않는 숨겨진 데이터에 개인정보가 포함된 채 탑재될\n가능성이 있어, 한글파일이나 PDF 등으로 변환하여 탑재하는 것을 권장합니다."
				+"\n\n엑셀파일을 그대로 탑재하시겠습니까??";
			if(confirm(alertTxt)){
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
				} else {
					formData = $("#nttInsForm").serialize();
				}
				
				if(formDataSize == 0){
					formData = null;
				}

				loadingStart();
				if (fn_html5Support() && fn_FormDataSupport("nttInsForm")) {
					$("#nttInsForm").ajaxSubmit({
						formData : formData,
			            url: "/${ctx}/na/ntt/insertNttInfo.do?1=1selHmpgId",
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
			                fn_saveSuccess(responseText); // <-- DB 처리
			                // 초기화
			                formDataObj = new Object();
			                formDataKeyindex = 0;
			            },
						error : function(responseText){
			            	loadingEnd();
			            	if(responseText.responseJSON != undefined && responseText.responseJSON.resultAt == "UP") {
			            		msg = responseText.responseJSON.resultMsg;
			            		privateInfoLimit(responseText.responseJSON.resultAt,msg);
			            	}else{
			            		msg = "오류가 발생하였습니다.\n관리자에게 문의하세요.";
			            		privateInfoLimit(responseText.resultAt,msg);
			            	}
			            	
						    $("#nttUpdateAt").val("N");
						}	
			        });
				} else {
					$("#nttInsForm").ajaxForm({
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
			             success : function(responseText, statusText){
			            	var percentVal = '100%';
			                bar.width(percentVal)
			                percent.html(percentVal);
			                var temp = responseText[0];
			                fn_saveSuccess(responseText); // <-- DB 처리
			                // 초기화
			                formDataObj = new Object();
			                formDataKeyindex = 0;
			            },
			            error : function(responseText, statusText){
			            	loadingEnd();
			            	if(responseText.responseJSON != undefined && responseText.responseJSON.resultAt == "UP") {
			            		msg = responseText.responseJSON.resultMsg;
			            		privateInfoLimit(responseText.responseJSON.resultAt,msg);
			            	}else{
			            		msg = "오류가 발생하였습니다.\n관리자에게 문의하세요.";
			            		privateInfoLimit(responseText.resultAt,msg);
			            	}
			            	
						    $("#nttUpdateAt").val("N");
						}
			            
					}).submit();
				}
				
			}else{
				
			
				//html5 지원 여부 파악
				var formData = "";
				var formDataSize = 0;
				if (fn_html5Support() && fn_FormDataSupport("nttInsForm")) {
					 // 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
					 var formDataObj1 = new Object();
					 var fileCk="";
					 $("[name=file]").each(function (index) {
						 var file = $(this)[0].files;
							$(this).remove();
							for(var i=0; i<file.length;i++){
								var fileNm = file[i].name;
								var filesExt = fileNm.substring(fileNm.lastIndexOf(".") + 1);
								if (filesExt != "xlsx" && filesExt != "xls"){
									formDataObj1["file" + index+i] = file[i];
								    fileCk = true;							
								}
							}
						 
					});
					 
					formData = new FormData($("#nttInsForm")[0]);
					if (fileCk){
						for (key in formDataObj1) {
						formData.append("file", formDataObj1[key]);
						formDataSize += 1;
						} 
					}
					$('.file_excel').parent().each(function (index) {
						var fileDelKey = $(this).find('img').attr("class");
					    delete formDataObj[fileDelKey];
					});
					
					for (key in formDataObj) {
						formData.append("file", formDataObj[key]);
						formDataSize += 1;
					}
				} else {
					formData = $("#nttInsForm").serialize();
				}
				
				if(formDataSize == 0){
					formData = null;
				}

				
				loadingStart();
				if (fn_html5Support() && fn_FormDataSupport("nttInsForm")) {
					$("#nttInsForm").ajaxSubmit({
						formData : formData,
			            url: "/${ctx}/na/ntt/insertNttInfo.do?1=1selHmpgId",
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
			                fn_saveSuccess(responseText); // <-- DB 처리
			                // 초기화
			                formDataObj = new Object();
			                formDataKeyindex = 0;
			            },
						error : function(responseText){
			            	loadingEnd();
			            	if(responseText.responseJSON != undefined && responseText.responseJSON.resultAt == "UP") {
			            		msg = responseText.responseJSON.resultMsg;
			            		privateInfoLimit(responseText.responseJSON.resultAt,msg);
			            	}else{
			            		msg = "오류가 발생하였습니다.\n관리자에게 문의하세요.";
			            		privateInfoLimit(responseText.resultAt,msg);
			            	}
			            	
						    $("#nttUpdateAt").val("N");
						}	
			        });
				} else {
					$("#nttInsForm").ajaxForm({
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
			             success : function(responseText, statusText){
			            	 var percentVal = '100%';
				                bar.width(percentVal)
				                percent.html(percentVal);
				                var temp = responseText[0];
				                fn_saveSuccess(responseText); // <-- DB 처리
				                // 초기화
				                formDataObj = new Object();
				                formDataKeyindex = 0;
			            },error : function(responseText, statusText){
			            	loadingEnd();
						    $("#nttUpdateAt").val("N");
						}
			            
					}).submit();
				}
				
                
				
			}
		}else{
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
			} else {
				formData = $("#nttInsForm").serialize();
			}
			
			if(formDataSize == 0){
				formData = null;
			}

			loadingStart();
			if (fn_html5Support() && fn_FormDataSupport("nttInsForm")) {
				$("#nttInsForm").ajaxSubmit({
					formData : formData,
		            url: "/${ctx}/na/ntt/insertNttInfo.do?1=1selHmpgId",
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
		                fn_saveSuccess(responseText); // <-- DB 처리
		                // 초기화
		                formDataObj = new Object();
		                formDataKeyindex = 0;
		            },
					error : function(responseText){
		            	loadingEnd();
		            	if(responseText.responseJSON != undefined && responseText.responseJSON.resultAt == "UP") {
		            		msg = responseText.responseJSON.resultMsg;
		            		privateInfoLimit(responseText.responseJSON.resultAt,msg);
		            	}else{
		            		msg = "오류가 발생하였습니다.\n관리자에게 문의하세요.";
		            		privateInfoLimit(responseText.resultAt,msg);
		            	}
		            	
					    $("#nttUpdateAt").val("N");
					}	
		        });
			} else {
				$("#nttInsForm").ajaxForm({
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
		             success : function(responseText, statusText){
		            	 var percentVal = '100%';
			                bar.width(percentVal)
			                percent.html(percentVal);
			                var temp = responseText[0];
			                fn_saveSuccess(responseText); // <-- DB 처리
			                // 초기화
			                formDataObj = new Object();
			                formDataKeyindex = 0;
		            },error : function(responseText, statusText){
		            	loadingEnd();
		            	if(responseText.responseJSON != undefined && responseText.responseJSON.resultAt == "UP") {
		            		msg = responseText.responseJSON.resultMsg;
		            		privateInfoLimit(responseText.responseJSON.resultAt,msg);
		            	}else{
		            		msg = "오류가 발생하였습니다.\n관리자에게 문의하세요.";
		            		privateInfoLimit(responseText.resultAt,msg);
		            	}
		            	
					    $("#nttUpdateAt").val("N");
					}
		            
				}).submit();
			}
		}
		
	});
})

function fn_saveSuccess(result) {
	if (result.resultAt == "Y") {
		alert("등록이 완료되었습니다.");
		location.href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?bbsId="+result.bbsId+"${selHmpgId}";
	}else{
		if(result.resultAt == "S"){
			alert("유효하지 않은 요청입니다.");
		}else if(result.resultAt == "E"){
			alert("해당게시판이 존재하지 않습니다.");
		}else if(result.resultAt == "M"){
			alert("메뉴정보가 맞지 않습니다.");
		}else {
			alert("유효하지 않은 요청입니다.");
		}
		
	}
}

$(document).ready(function() {
	$("#confmBeginDt, #confmEndDt").datepicker({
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
	
	var idValues = "";
	<c:forEach var="adit" items="${RQbbsAdit }">
		<c:if test="${adit.aditTy eq 'DATE'}">
	 $("#aditCol${adit.colNm}").datepicker({
        dateFormat: 'yy/mm/dd',
 	    closeText: '닫기',
        prevText: '이전 달',
        nextText: '다음 달',
        currentText: '오늘',
        monthNames: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
        monthNamesShort: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
        dayNames: ['일','월','화','수','목','금','토'],
        dayNamesShort: ['일','월','화','수','목','금','토'],
        dayNamesMin: ['일','월','화','수','목','금','토'],
        weekHeader: 'Wk',
        firstDay: 0,
        isRTL: false,
        showMonthAfterYear: true,
        showButtonPanel: true, 
        changeMonth: true, 
        changeYear: true,
        showOn: "button",
        buttonImage: "/images/sch/ad/rs/calendar_icon.gif",
        buttonImageOnly: true
	 });				
		</c:if>
		<c:if test="${adit.aditTy eq 'PERIOD'}">
		 $("#aditCol${adit.colNm}_1, #aditCol${adit.colNm}_2").datepicker({
	    	 dateFormat: 'yy/mm/dd',
	 	     closeText: '닫기',
	        prevText: '이전 달',
	        nextText: '다음 달',
	        currentText: '오늘',
	        monthNames: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
	        monthNamesShort: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
	        dayNames: ['일','월','화','수','목','금','토'],
	        dayNamesShort: ['일','월','화','수','목','금','토'],
	        dayNamesMin: ['일','월','화','수','목','금','토'],
	        weekHeader: 'Wk',
	        firstDay: 0,
	        isRTL: false,
	        showMonthAfterYear: true,
	        showButtonPanel: true, 
	        changeMonth: true, 
	        changeYear: true,
	        showOn: "button",
	        buttonImage: "/images/sch/ad/rs/calendar_icon.gif",
	        buttonImageOnly: true
		 });				
		</c:if>					
	</c:forEach>
});

function zipcodePopup(colNm){
	var pop = window.open("/common/api/zipcode.do?zipCode="+colNm+"_1&addr="+colNm+"_2","pop","width=570,height=420, scrollbars=yes, resizable=yes"); 
}	
function numkeyCheck(obj) {
	$(obj).keyup(function() {
		$(this).val($(this).val().replace(/[^0-9]/g, ""));
	});
}


function valueLengthCheck(value){
    var codeByte = 0;
    for (var idx = 0; idx < value.val().length; idx++) {
        var oneChar = escape(value.val().charAt(idx));
        if ( oneChar.length == 1 ) {
            codeByte ++;
        } else if (oneChar.indexOf("%u") != -1) {
            codeByte += 2;
        } else if (oneChar.indexOf("%") != -1) {
            codeByte ++;
        }
    }
    return codeByte;
}

</script>

<c:if test="${RQbbsId eq '3000350' }">
<script>
$(document).on('click','input[name=applcArea]',function(){
	
	$(".nttCheckAll").prop("checked",false);
	
});
$(document).on("click",".nttCheckAll",function(){
	$("input[name=applcArea]").prop("checked",false);
})

$(document).on('click','input[name=noticeTrgetSe]',function(){
	//해당 인덱스
	var value = $(this).val();
	if(value == "all"){
		$(this).nextAll("input[name=noticeTrgetSe]").prop("checked",false);
	}else{
		$("input[name=noticeTrgetSe]:eq(0)").prop("checked",false);
	}
	
});

$(document).on('click','input[name=noticeSysFond]',function(){
	$(".noticeSysFondAllCheck").prop("checked",false);
	
});
$(document).on("click",".noticeSysFondAllCheck",function(){
	$("input[name=noticeSysFond]").prop("checked",false);
	$(".noticeSysFondAllCheck").prop("checked",true);
})

</script>
</c:if>
<ul class="tab_st">
	<li ><a href="/<c:out value='${ctx }'/>/na/ntt/selectNttList.do?bbsId=<c:out value='${RQbbsInfo.bbsId}'/>">${menuTitle }안내</a></li>
	<li class="on"><a href='/<c:out value="${ctx}"/>/na/ntt/insertNttPage.do?mi=${mi}&bbsId=<c:out value="${RQbbsInfo.bbsId}"/>'">글쓰기</a></li>
	<li ><a href="/<c:out value='${ctx }'/>/na/ntt/selectNttList.do?bbsId=<c:out value='${RQbbsInfo.bbsId}'/>&list=Y" class="sttemntList">결과확인</a></li>
</ul>

							<form name="nttInsForm" id="nttInsForm" method="post" enctype="multipart/form-data">
								<input type="hidden" name="bbsId" value="<c:out value="${RQbbsId }"/>" />
								<input type="hidden" name="thumbnailTy" value="<c:out value="${RQbbsInfo.thumbnailTy }"/>" />
								<input type="hidden" name="bbsPrpos" value="<c:out value="${RQbbsInfo.bbsPrpos }"/>"/>
								<input type="hidden" name="smsAt" value="N" />
								<input type="hidden" name="emailAt" value="N" />
								<input type="hidden" name="clasHmpgId" value="${clasHmpgId}" />
								<input type="hidden" name="clubHmpgId" value="${clubHmpgId}" />
								<input type="hidden" id="nttUpdateAt" value="N" />
								<c:if test="${RQbbsInfo.annymtyUseAt eq 'N'}">
								<input type="hidden" name="annymty" value="<c:out value="${RQbbsInfo.annymtyUseAt }"/>" />
								</c:if>
								<input type="hidden" name="bbsTy" id="bbsTy" value="<c:out value="${RQbbsInfo.bbsTy }"/>" />
								<input type="hidden" name="cvplAt" value="<c:out value="${RQbbsInfo.cvplAt }"/>" />
								<input type="hidden" name="fileSize" id="fileSize" value="<c:out value="${RQbbsInfo.fileSize }"/>" />
								<input type="hidden" name="confmUseAt" value="<c:out value="${RQbbsInfo.confmUseAt }"/>" />
								<input type="hidden" name="nttAnnymtyUseAt" value="${RQbbsInfo.annymtyUseAt }" />
								<c:if test="${RQbbsInfo.confmUseAt eq 'Y'}">
									<input type="hidden" name="confmAt" value="N" />
								</c:if>
								

								<c:if test="${subjectBbsId != null}">
									<input type="hidden" name="subjectBbsId" value="<c:out value="${subjectBbsId }"/>" />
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
													<input type="hidden" name="secretAt" value="N" />
												</c:if>
											</c:when>
											<c:otherwise>
												<input type="hidden" name="secretAt" value="${real_secretAt}" />
											</c:otherwise>
										</c:choose>
								  	</c:when>
								  	<c:otherwise>
								  		<input type="hidden" name="clsdrAt" value="${real_clsdrAt}" />
								  		<input type="hidden" name="secretAt" value="${real_secretAt}" />
								  	</c:otherwise>
							  	</c:choose>
							  	
								<c:if test="${RQbbsInfo.replyAt eq 'N'}">
							 	 <input type="hidden" name="replyAt" value="N" />
							 	 <input type="hidden" name="orginlNttSn" value="0" />
								</c:if>
								<c:if test="${empty upperNttSn }">
								 <c:set var="upperSn" value="0" />
								</c:if>
								<c:if test="${!empty upperNttSn }">
								  <c:set var="upperSn" value="${upperNttSn }" />
								</c:if>
								<input type="hidden" name="upperNttSn" value="<c:out value="${upperSn }"/>" />
								
									<div class="BD_table">
										<table>
											<caption><c:out value="${RQbbsInfo.bbsSj}"/> 글쓰기</caption>
											<colgroup>
												<col style="width: 15%;">
												<col>
											</colgroup>
											<tbody>
											<c:choose>
												<c:when test="${empty RQbbsAdit }">
												<c:set var="nttSjSetting" value=""/>
												
												<!-- 공통공지사항  -->
												<c:if test="${RQbbsId eq '3000350'}">
												<tr>
													<th scope="row"><span class="ess_itm">*</span>공지사항 적용 학교</th>
													<td class="font_b">
														<input type="checkbox" name="noticeTrgetSe" value="all" checked />&nbsp;전체&nbsp;&nbsp;&nbsp;&nbsp;
														<!-- <input type="checkbox" name="noticeTrgetSe" value="dtnt" />&nbsp;직속기관&nbsp;&nbsp;&nbsp;&nbsp; -->
														<input type="checkbox" name="noticeTrgetSe" value="kndrgr" />&nbsp;유치원&nbsp;&nbsp;&nbsp;&nbsp;
														<input type="checkbox" name="noticeTrgetSe" value="elesch" />&nbsp;초등학교&nbsp;&nbsp;&nbsp;&nbsp;
														<input type="checkbox" name="noticeTrgetSe" value="mskul" />&nbsp;중학교&nbsp;&nbsp;&nbsp;&nbsp;
														<input type="checkbox" name="noticeTrgetSe" value="hgschl" />&nbsp;고등학교&nbsp;&nbsp;&nbsp;&nbsp;
														<input type="checkbox" name="noticeTrgetSe" value="spclschl" />&nbsp;특수/기타
													</td>
												</tr>
												<tr>
												<th scope="row"><span class="ess_itm">*</span>공지사항 적용 지역</th>
												<td class="font_b">
														<input type="checkbox" class="nttCheckAll" value="all" checked="checked"/>&nbsp;전체&nbsp;&nbsp;&nbsp;
													<c:forEach var="insttList" items="${insttList}"> 
														<input type="checkbox" name="applcArea" class="applcArea" value="${insttList.insttCode}"/>&nbsp;${insttList.insttNm}&nbsp;&nbsp;&nbsp;
													</c:forEach>
													<input type="hidden" name="noticeApplcArea" id="noticeApplcArea" value="">
												</td>
												</tr>
												<tr>
												<th scope="row"><span class="ess_itm">*</span>공지사항 적용 설립구분</th>
												<td>
													<input type="checkbox" name="noticeSysFond" class="noticeSysFondAllCheck" value="${noticeSysFondAll}" checked="checked"/>&nbsp;전체&nbsp;&nbsp;&nbsp;
												<c:forEach var="fondList" items="${fondList}">
													<input type="checkbox" name="noticeSysFond" value="${fondList.fond}" />&nbsp;${fondList.fond}&nbsp;&nbsp;&nbsp;
												</c:forEach>
												</td>
												</tr>
												<tr>
												<th scope="row"><span class="ess_itm">*</span>공지사항 기간설정</th>
												<td>
													<input name="noticeAt" type="hidden" value="N">
													<input name="noticeBeginDt" type="text" id="beginDt" value="<c:out value="${RQnoticeSDt }"/>" readonly /> ~ 
													<input name	="noticeEndDt" type="text" id="endDt" value="<c:out value="${RQnoticeYear }"/>/12/31" readonly />
												</td>
												</tr>
												
												</c:if>
												<!-- 공통공지사항  -->
												<tr>
													<th scope="row"><label for="nttSj">제목</label></th>
													<td>
														<input name="nttSj" id="nttSj" type="text" class="input_txt"/>
													</td>
												</tr>
												<tr>
													<td colspan="2">
															<c:if test="${RQbbsInfo.editrUseAt eq 'Y'}">
															<textarea name="nttCn" class="write_txt setKorea" title="내용 입력" style='display:none;'></textarea>
															<div id='nttCn' style="display:inline-block"></div>
															<script type='text/javascript'>
																xfe = new XFE({
																basePath : '/editor/sch/x_free', 
																height:'600px'
															});
															xfe.render('nttCn');
															xfe.setBodyValue(nttInsForm.nttCn.value);
															</script>
															</c:if>
															<c:if test="${empty RQbbsInfo.editrUseAt || RQbbsInfo.editrUseAt eq 'N'}">
															<textarea name="nttCn" id='nttCn' class="write_txt setKorea" title="내용 입력"></textarea>
															</c:if>
													</td>
												</tr>
												</c:when>
												<c:otherwise>
												<c:forEach var="adit" items="${RQbbsAdit }" varStatus="status">
														<c:set var="essntlAtCheck" value=""/>
														<c:if test="${adit.essntlAt eq 'Y'}">
															<c:set var="essntlAtCheck" value="<span class='common_color_red'> *</span>"/>
														</c:if>
														<c:if test="${adit.colNm ne 'nttCn' }">
															<c:if test="${ ( adit.aditTy eq 'DEFAULT' && adit.aditValue eq 'Y' ) || adit.aditTy ne 'DEFAULT' }">
														<tr id="tr_aditCol${adit.colNm }">
															<th scope="row"><label for="<c:out value="${adit.colNm }"/>" ><c:out value="${adit.aditNm }"/>${essntlAtCheck}</label></th>													
															<td>
															<c:choose>
																<c:when test="${adit.aditTy eq 'DEFAULT' }">
																	<c:set var="colNm" value="${adit.colNm }" />
																</c:when>
																<c:otherwise>
																	<c:set var="colNm" value="aditCol${adit.colNm }" />
																</c:otherwise>
															</c:choose>
															<c:choose>
																<c:when test="${adit.aditTy eq 'NUMBER' }">
																<input name="${colNm }" id="${colNm }" type="number" class="input_txt">
																</c:when>
																<c:when test="${adit.aditTy eq 'DATE' }">
																<input name="${colNm }" id="${colNm }" type="text"  readonly >
																</c:when>
																<c:when test="${adit.aditTy eq 'PERIOD' }">
																	<input name="${colNm }" id="${colNm }" type="hidden" class="input_txt" value="${RQnttInfo[colNm] }">
																	<input name="${colNm }_1" id="${colNm }_1" type="text" value="${fn:split(RQnttInfo[colNm],';')[0]}" readonly >
																	&nbsp;~&nbsp;
																	<input name="${colNm }_2" id="${colNm }_2" type="text" value="${fn:split(RQnttInfo[colNm],';')[1]}" readonly >
																</c:when>														
																<c:when test="${adit.aditTy eq 'SELECT' || adit.aditTy eq 'YEAR'}">
																<c:set var="onChangeInfo" value=""/>
																<c:if test="${(RQbbsInfo.bbsId eq '901' || RQbbsInfo.bbsId eq '916' || 
																				RQbbsInfo.bbsId eq '917')}">
																	<c:choose>
																		<c:when test="${colNm eq 'aditCol5'}">
																			<c:set var="onChangeInfo" value=" onChange='aditCol5Control()' "/>
																		</c:when>
																		<c:when test="${colNm eq 'aditCol7'}">
																			<c:set var="onChangeInfo" value=" onChange='aditCol7Control()' "/>
																		</c:when>
																		<c:when test="${colNm eq 'aditCol3'}">
																			<c:set var="onChangeInfo" value=" onChange='aditCol3Control()' "/>
																		</c:when>
																	</c:choose>
																</c:if>
																<c:if test="${adit.aditTy eq 'YEAR'}">
																	<jsp:useBean id="toDay" class="java.util.Date" /><fmt:formatDate var="year" value="${toDay}" pattern="yyyy" /> 	
																</c:if>
																<select title="${colNm }" name="${colNm }" id="${colNm }" class="input_w30 input_txt"${onChangeInfo}>															
																<c:forEach var="adit" items="${adit.aditColSelest }">
																	<option value="${adit.Key}" tooltip="${adit.Value}"<c:if test="${adit.Key == year}"> selected</c:if>>${adit.Value}</option>
																</c:forEach>
																</select>
																<c:if test="${(RQbbsInfo.bbsId eq '901' || RQbbsInfo.bbsId eq '916' || 
                                                            RQbbsInfo.bbsId eq '917') && colNm eq 'aditCol3'}">
                                                   &nbsp;&nbsp;예) 전경사진, 활동사진 등
                                                </c:if>
																</c:when>
																<c:when test="${adit.aditTy eq 'ZIPCODE' }">
																<input name="${colNm }" id="${colNm }" type="hidden" class="input_txt" value="">
																<ul>
																<li class="pd5">
																	<input name="${colNm }_1" id="${colNm }_1" type="text" class="input_txt input_50" maxlength="6" value="" readonly>
																	<span class="btn_st" style="vertical-align: middle;"><a href="javascript:zipcodePopup('${colNm }');" title="도로명주소" class="blue gojusopop" style="line-height: 13px;">주소찾기</a></span>
																</li>			
																<li class="pd5"><input name="${colNm }_2" id="${colNm }_2" type="text" class="input_txt" value="" readonly></li>
																<li class="pd5"><input name="${colNm }_3" id="${colNm }_3" type="text" class="input_txt" value=""></li>
																</ul>												
																</c:when>  
																<c:when test="${adit.aditTy eq 'EMAIL' }">
																<input name="${colNm }" id="${colNm }" type="text" class="input_txt">														
																</c:when> 														  
																<c:when test="${adit.aditTy eq 'TELNO' }">
																<input name="${colNm }" id="${colNm }" type="hidden" class="input_txt">
																<input name="${colNm }_1" id="${colNm }_1" type="number" class="input_50 input_txt" maxlength="3" onkeydown="numkeyCheck(this);"> - <input name="${colNm }_2" id="${colNm }_2" type="number" class="input_50 input_txt" maxlength="4" onkeydown="numkeyCheck(this);"> - <input name="${colNm }_3" id="${colNm }_3" type="number" class="input_50 input_txt" maxlength="4" onkeydown="numkeyCheck(this);">
																</c:when> 
																<c:when test="${adit.aditTy eq 'LINK' }">
																<input name="${colNm }" id="${colNm }" type="hidden" class="input_txt" value="${RQnttInfo[colNm] }">
																<ul>
																<li class="pd5"><label for="${colNm }_1" class="mgr10">사이트명</label><input name="${colNm }_1" id="${colNm }_1" type="text" value="" class="input_txt input_w50 common_ml_px_12"></li>
																<li class="pd5 mgt10"><label for="${colNm }_2" class="mgr10">사이트주소</label><input name="${colNm }_2" id="${colNm }_2" type="text" value="" class="input_txt input_w50"></li>
																<li class="pd5"><label for="${colNm }_3" class="mgr10">새창여부</label><input type="checkbox" name="${colNm }_3" id="${colNm }_3" value="Y">새창여부 체크시  클릭시 새창으로 링크가 연결됩니다.</li>							
																</ul>
																</c:when> 		
																<c:when test="${adit.aditTy eq 'CHECKBOX' }">
																	<input name="${colNm }" id="${colNm }" type="hidden" class="input_txt">
																	<c:forEach items="${fn:split(adit.aditValue,';')}" var="item" varStatus="status">															
																		<input name="${colNm }_${status.index+1}" id="${colNm }_${status.index+1}" type="checkbox" value="${fn:split(item,'=')[0]}">${fn:split(item,'=')[1]}  
																	</c:forEach>
																</c:when>												                    
																<c:otherwise>
																	<c:choose>
																		<c:when test="${(RQbbsInfo.bbsId eq '901' && colNm eq 'aditCol10')
																						|| RQbbsInfo.bbsId eq '961' && colNm eq 'aditCol1'}">
																			<c:set var="colNmReadOnly" value=" readOnly "/>
																			<c:if test="${empty sessionScope[loginInfo].info3 || empty sessionScope[loginInfo].info7}">
																				<c:set var="colNmReadOnly" value=""/>
																			</c:if>
																			<input name="${colNm }" id="${colNm }" type="text" class="input_txt" value="${sessionScope[loginInfo].info3} / ${sessionScope[loginInfo].info7}"${colNmReadOnly}/>
																		</c:when>
																		<c:when test="${(RQbbsInfo.bbsId eq '901' || RQbbsInfo.bbsId eq '916' || 
																						RQbbsInfo.bbsId eq '917' || RQbbsInfo.bbsId eq '961') && colNm eq 'nttSj'}">
																			<c:set var="nttSjSetting" value="${RQbbsInfo.bbsSj}"/>
																			<c:set var="info7" value="${sessionScope[loginInfo].info7}"/>
																			<c:if test="${info7 ne ''}">
																				<c:set var="info7" value="${info7} "/>
																			</c:if>
																			<input name="${colNm}" id="${colNm}" type="text" class="input_txt" value="${info7}${nttSjSetting}"/>
																		</c:when>
																		<c:otherwise>
																			<input name="${colNm}" id="${colNm}" type="text" class="input_txt"/>
																		</c:otherwise>
																	</c:choose>
																</c:otherwise>
															</c:choose>
															</td>
														</tr>
															</c:if>
														</c:if>	
														<c:if test="${adit.colNm eq 'nttCn'}">
														<tr>
															<td colspan="2">
																	<c:if test="${RQbbsInfo.editrUseAt eq 'Y'}">
																	<textarea name="nttCn" class="write_txt setKorea" title="내용 입력" style='display:none;'></textarea>
																	<div id='nttCn' style="display:inline-block"></div>
																	<script type='text/javascript'>
																		xfe = new XFE({
																		basePath : '/editor/sch/x_free', 
																		height:'600px'
																	});
																	xfe.render('nttCn');
																	xfe.setBodyValue(nttInsForm.nttCn.value);
																	</script>
																	</c:if>
																	<c:if test="${empty RQbbsInfo.editrUseAt || RQbbsInfo.editrUseAt eq 'N'}">
																	<textarea name="nttCn" id="nttCn" class="write_txt setKorea" title="내용 입력"></textarea>
																	</c:if>
															</td>
														</tr>
														</c:if>
														
														
<%-- 													</c:otherwise> --%>
<%-- 												</c:choose> --%>
												</c:forEach>
												</c:otherwise>
												
<%-- 												<c:otherwise>
												<c:forEach var="adit" items="${RQbbsAdit }">
												<c:if test="${adit.colNm ne 'nttCn' }">
													<c:if test="${ ( adit.aditTy eq 'DEFAULT' && adit.aditValue eq 'Y' ) || adit.aditTy ne 'DEFAULT' }">
												<tr>
													<th scope="row"><label for="<c:out value="${adit.colNm }"/>" ><c:out value="${adit.aditNm }"/></label></th>													<td>
													<c:choose>
														<c:when test="${adit.aditTy eq 'DEFAULT' }">
															<c:set var="colNm" value="${adit.colNm }" />
														</c:when>
														<c:otherwise>
															<c:set var="colNm" value="aditCol${adit.colNm }" />
														</c:otherwise>
													</c:choose>
													<c:choose>
														<c:when test="${adit.aditTy eq 'NUMBER' }">
														<input name="<c:out value="${colNm }"/>" id="<c:out value="${colNm }"/>" type="number" class="input_txt">
														</c:when>
														<c:when test="${adit.aditTy eq 'DATE' }">
														<input name="<c:out value="${colNm }"/>" id="<c:out value="${colNm }"/>" type="text"  readonly >
														</c:when>
														<c:otherwise>
														<input name="${colNm }" id="${colNm }" type="text" class="input_txt">
														</c:otherwise>
													</c:choose>
													</td>
												</tr>
													</c:if>
												</c:if>	
												<c:if test="${adit.colNm eq 'nttCn'}">
												<tr>
													<td colspan="2">
														<textarea name="nttCn" class="write_txt" id="nttCn" title="내용 입력"></textarea>
														<c:if test="${RQbbsInfo.editrUseAt eq 'Y'}">
														<script type="text/javascript">
														var bbsEdit = new cheditor();              
														bbsEdit.config.editorHeight = '300px';     
														bbsEdit.config.editorWidth = '100%';       
														bbsEdit.inputForm = 'nttCn';            
														bbsEdit.run();                             
														</script>
														</c:if>
													</td>
												</tr>
												</c:if>
												</c:forEach>
												</c:otherwise> --%>
												
												
											</c:choose>
												<c:if test="${noticeAt eq 'Y' && RQbbsInfo.bbsId ne '3000350'}">
												<tr>
													<th scope="row"><label for="nttSj">공지설정</label></th>
													<td>
														<input name="noticeAt" id="noticeAt1" type="radio" value="N" class="noticeSelect" checked/>설정안함
<span class="noticeAtCk">
														<input name="noticeAt" id="noticeAt2" type="radio" value="Y" class="noticeSelect"/>공지설정 ( ※ 공지설정시 게시물 목록의 제일 상단에 표시됩니다. )
														<div id="noticeDtDiv" style="display:none;">
														<p class="bu_st1 mgl10 mgt10">기간설정 : 
															<input name="noticeBeginDt" type="text" id="beginDt" value="<c:out value="${RQnoticeSDt }"/>" readonly /> ~ 
															<input name="noticeEndDt" type="text" id="endDt" value="<c:out value="${RQnoticeYear }"/>/12/31" readonly />
														</p>
														</div>
														</span>
													</td>
												</tr>
												</c:if>
												
												<c:if test="${RQbbsInfo.bbsTy ne 'FAQ'}">
													<c:if test="${RQbbsInfo.clsdrUseAt eq 'Y'}">
													<tr>
														<th scope="row"><label for="nttSj">비공개 설정</label></th>
														<td>
															<input name="clsdrAt" id="clsdrAt1" type="radio" value="N" checked/>설정안함
															<input name="clsdrAt" id="clsdrAt2" type="radio" value="Y" />비공개설정 ( ※  비공개 설정시 게시글을 관리자 및 본인만 볼 수 있습니다. )
														</td>
													</tr>
													</c:if>												
													<c:if test="${RQbbsInfo.cvplAt eq 'N'}">
														<c:if test="${RQbbsInfo.secretUseAt eq 'Y' && (RQbbsInfo.secretTy eq 'Y' || RQbbsInfo.secretTy eq null) }">
														<tr>
															<th scope="row"><label for="nttSj">비밀글설정  </label></th>
															<td>
															<input name="secretAt" id="secretAt1" type="radio" value="N" title="설정안함" checked/>설정안함
															<span class="secretAtCk">
															<input name="secretAt" id="secretAt2" type="radio" value="Y" title="비밀글설정 ( ※ 비밀글 설정시 관리자 및 본인만 게시글을 열람할 수 있습니다. )"/>비밀글설정 ( ※ 비밀글 설정시 관리자 및 본인만 게시글을 열람할 수 있습니다. )
															</span>
															</td>
														</tr>
														</c:if>
														<c:if test="${RQbbsInfo.secretUseAt eq 'Y' && RQbbsInfo.secretTy eq 'N' }">
														<tr>
															<th scope="row"><label for="nttSj">비밀글설정  </label></th>
															<td>
																<input name="secretAt" id="secretAt2" checked="checked" type="radio" value="Y" title="비밀글설정 ( ※ 비밀글 설정시 관리자 및 본인만 게시글을 열람할 수 있습니다. )"/>비밀글설정 ( ※ 비밀글 설정시 관리자 및 본인만 게시글을 열람할 수 있습니다. )
															</td>
														</tr>
														</c:if>
													</c:if>
											  	</c:if>
											  	
											  <c:if test="${RQbbsInfo.confmUseAt eq 'Y'}">
											  		<tr class="confmUseDt">
														<th scope="row"><label for="nttSj">게시기간 설정</label></th>
														<td>
															<input name="confmBeginDt" id="confmBeginDt" type="text" value="" placeHolder=" 시작일 설정 클릭" readOnly/>&nbsp;<strong>~</strong>&nbsp;
															<input name="confmEndDt" id="confmEndDt" type="text" value="" placeHolder=" 종료일 설정 클릭" readOnly/>
														</td>
													</tr>
											  	</c:if>
											  	<%-- 이미지파일 게시글에서 보여질지 체크 start --%>
											  	<c:if test="${RQbbsInfo.bbsTy eq 'NORMAL'}">
												<tr>
													<th scope="row"><label for="secretAt1">이미지파일<br>노출여부</label></th>
													<td>
														<input name="imgflAt" id="imgflAt1" type="radio" value="N" checked/><label for="imgflAt1">설정안함</label>
														<input name="imgflAt" id="imgflAt2" type="radio" value="Y"/><label for="imgflAt2">설정</label> ( ※게시글 상세화면에서 이미지파일이 표시됩니다.)
														<div class="imgflLcInfo" style="display: none"><br/>
														<input name="imgflLc" id="imgflLc1" type="radio" value="U" checked/><label for="imgflLc1">상단</label>
														<input name="imgflLc" id="imgflLc2" type="radio" value="D"/><label for="imgflLc2">하단</label> (이미지 위치)
														</div>
													</td>
												</tr>
												
												<script>
												$('input:radio[name=imgflAt]').change(function() {
												   	if($('input:radio[name=imgflAt]:checked').val()=="Y") {
														$(".imgflLcInfo").css("display", "block");
													} else {
														$(".imgflLcInfo").css("display", "none"); 	
													}
												});
											  	</script>
												</c:if>	
												<%-- 이미지파일 게시글에서 보여질지 체크 end --%>
												<tr class="fileUploadTr" id="fileUploadTr">
													<td colspan="2">
														<c:import url="/common/nttFileUpload.do">
					                                    	<c:param name="nttIns" value="Y"/> 
					                                    	<c:param name="fileLmttSize" value="${RQbbsInfo.fileLmttSize}"/> 
					                                    	<c:param name="bbsTy" value="${RQbbsInfo.bbsTy}"/> 
					                                    	<c:param name="atchmnflExtsn" value="${RQbbsInfo.atchmnflExtsn}"/>
					                                    	<c:param name="fileMxmCo" value="${RQbbsInfo.fileMxmCo}"/>
					                                    </c:import>
					                                    <div class="progress">
															<div class="bar"></div>
															<div class="percent">0%</div>
														</div>
													</td>
												</tr>
												<jsp:include page="./inc/ntcePd.jsp"></jsp:include>
											</tbody>
										</table>
									</div>
									
									<!-- 버튼 -->
									<div class="btn_st ar mgt20">
									 <c:if test = "${empty upperNttSn }"> 
									   <a href="javascript:" title="등록" class="blue nttInsert">등록</a>
									 </c:if>
									 <c:if test ="${!empty upperNttSn && RQbbsInfo.replyAt == 'Y' }">
									  <a href="javascript:" title="답변 작성" class="blue nttInsert">답변 작성</a>
									 </c:if>
									 <a href="/<c:out value="${ctx }"/>/na/ntt/selectNttList.do?bbsId=<c:out value="${RQbbsId }"/>${selHmpgId}" title="취소" class="black">취소</a>
									 
									</div>
									<!-- //버튼 -->
								</form>

								

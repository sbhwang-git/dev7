<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript" src="/js/sch/ap/ss/combine.js"></script>
<script type="text/javascript" src="/js/sch/ap/ss/schulSymbol.js"></script>
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>
<style>
.Pstyle {
	opacity:0;
	display:none;
	position:relative;
	width:auto;
	border:5px solid #fff;
	padding:20px;
	margin-top:30px;
	background-color:#fff;
}
</style>
<!-- 컨테이너 -->
<div class="sub_content">
<div class="warning mgt30"><p>이미지 또는 이미지에 사용된 폰트 등 저작권을 무단으로 사용할 경우,  <br>
    <span class="pc_red">저작권법에 의해 법적 조치</span> 저작권을 확인하고 업로드 하시길 바랍니다.</p>
</div>
	<!-- 서브콘텐츠 -->
		<h4 class="tit1 mgt30">학교상징 수정</h4>
		<form name="symbolUpdateForm" id="symbolUpdateForm" enctype="multipart/form-data" method="post">
		<input type="hidden" name="sysId" value="<c:out value="${schulSymbolMap.sysId}"/>" >
		<input type="hidden" name="sysNm" value="<c:out value="${schulSymbolMap.sysNm}"/>" >
		<input type="hidden" id="imgAllowExt" value="<c:out value="${schulSymbolMap.imgAllowExt}"/>" >
		<input type= "hidden" id = "symbolTbCnt" name="symbolTbCnt" value=""/>
		<input type="hidden" id="schulSymbolSn" name="schulSymbolSn" value="<c:out value="${schulSymbolInfo.schulSymbolSn}"/>">
		<input type="hidden" id="fileId" name="fileId" value="">

			<table class="detail_tb">
				<colgroup>
					<col style="width: 15%">
					<col style="width: 85%">
				</colgroup>
				<tbody>
					<tr>
						<th scope="row" class="ac">템플릿</th>
						<td class="font_b">
						<ul class="symbol_tem_sel">
							<li class="tem_01">
								<input type="radio" name="symbolTmplat" value="A" <c:if test="${schulSymbolInfo.tmplatId eq 'A' }">checked</c:if> /><label for="grt_sel_01">A</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('A')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_02">
								<input type="radio" name="symbolTmplat" value="B" <c:if test="${schulSymbolInfo.tmplatId eq 'B' }">checked</c:if> /><label for="grt_sel_02">B</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('B')" class='btn_M btn_green'>미리보기</a>
							</li>
						</ul>
					</tr>
					<tr>
						<th scope="row" class="ac"><span class="ess_itm">*</span>교육 철학</th>
						<td class="font_b">
						<input type='text' name="symbolLes" id="symbolLes" value='<c:out value='${schulSymbolInfo.schulLesson}' />' maxlength='128' class='input_w90' />
						</td>
					</tr>
					<tr>
						<th scope="row" class="ac">상징 추가</th>
						<td class="font_b"><a href="javascript:" class="btn btn_sky" id = "add" onclick="javascipt:addSymbol()">상징추가하기</a></td>
					</tr>
				</tbody>
			</table>
			
			<div class='optionDiv'>
				<c:forEach var="sList" items="${symbolInfo}" varStatus="varStatus">
					<div id='sDiv<c:out value='${sList.symbolDetailSn}' />' class='sDiv'>
						<h4 class='tit2 mgt20' id ='symbolTit<c:out value='${sList.symbolDetailSn}' />'>상징&nbsp;&nbsp;
						<input type="hidden" name="symbolDetailSn${sList.symbolDetailSn}"  class= "symbolDetailSn" id="symbolDetailSn${sList.symbolDetailSn}" value="${sList.symbolDetailSn}">
						<a href='javascript:' class='btn_S btn_red' id='cancelQesitmBtn' onClick='javascript:deleteSymbolEvent(<c:out value="${sList.symbolDetailSn}" />)'>상징삭제</a></h4>
						<table class='detail_tb symbolTb' id = 'symbolTb<c:out value='${sList.symbolDetailSn}' />' data-sn="<c:out value='${sList.symbolDetailSn}' />">
							<colgroup>
								<col style='width: 15%'>
								<col style='width: 85%'>
							</colgroup>
							<tbody>
								<tr>
									<th>상징 제목</th>
									<td><input type='text' name='symbolTitle<c:out value='${sList.symbolDetailSn}' />'  id ='symbolTitle<c:out value='${sList.symbolDetailSn}' />' 
											value='<c:out value='${sList.symbolTitle}' />' maxlength='128' class='input_w90 symbolTitle' /></td>
								</tr>
								<tr>
									<th>상징 내용</th>
									<td>
									<textarea name='symbolCn<c:out value='${sList.symbolDetailSn}' />'data-id="${varStatus.count}" id ='symbolCn<c:out value='${sList.symbolDetailSn}' />' 
										class="symbolCn" cols='45' rows='6' maxlength='1300' style='width: 100%'><c:out value='${sList.symbolCn}' escapeXml="false" /></textarea>
										
							
                  	<script type="text/javascript">
					var symbolCn${varStatus.count} = new cheditor();              
					symbolCn${varStatus.count}.config.editorHeight = '150px';     
					symbolCn${varStatus.count}.config.editorWidth = '100%';       
				        symbolCn${varStatus.count}.config.usePrint            = false;
				        symbolCn${varStatus.count}.config.useBackColor        = false;
				        symbolCn${varStatus.count}.config.useClearTag         = false;
				        symbolCn${varStatus.count}.config.useSymbol           = false;
				        symbolCn${varStatus.count}.config.useLink             = false;
				        symbolCn${varStatus.count}.config.useUnLink           = false;
				        symbolCn${varStatus.count}.config.useImage            = false;
				        symbolCn${varStatus.count}.config.useHR               = false;
				        symbolCn${varStatus.count}.config.useTable            = false;
				        symbolCn${varStatus.count}.config.useModifyTable      = false;
				        symbolCn${varStatus.count}.config.useTextBlock        = false;
				        symbolCn${varStatus.count}.config.useFullScreen       = false;
					symbolCn${varStatus.count}.inputForm = "symbolCn<c:out value='${sList.symbolDetailSn }'/>";
			       
					symbolCn${varStatus.count}.run();                             
					</script>
									</td>
								</tr>
								<tr>
									<th>상징 이미지</th>
									<td>
										<input type="hidden" class="schulImgId"  name="schulImgId/<c:out value='${sList.symbolDetailSn}' />" value="<c:out value="${sList.imageId}"/>">
										<input type="hidden" class="schulImgChk"  name="schulImgChk/<c:out value='${sList.symbolDetailSn}' />" id = 'schulImgChk<c:out value='${sList.symbolDetailSn}' />'  value="N">
										<a href="javascript:" id = 'fileDownBtn' onclick="fileDownload('<c:out value="${sList.imageId}" escapeXml='false'/>')">
											<c:out value="${sList.orignlFileNm}" escapeXml='false'/></a><br><br>
											<img src="${sList.fileStreCours }" style="width:150px;"><br>
											<br>
										<input type='file' id='imgFile<c:out value='${sList.symbolDetailSn}' />' class="input_w90 file" name='file' 
											onChange='javascript:getFilesExt(this,"<c:out value='${sList.symbolDetailSn}' />")' value=""/>
									</td>
								</tr>
							</tbody>
						</table>
					</div>
				</c:forEach>
			</div>
		</form>
		
		
		<div class="ar mgt20">
			<a href="javascript:void(0);" title="수정" class="btn btn_yellow updateBtn">수정</a> 
			<jsp:include page="../inc/incListBtn.jsp" >
				<jsp:param name="is_cancel_avail" value="${schulSymbolMap.isCombine}" />
				<jsp:param name="form_name" value="symbolUpdateForm" />
				<jsp:param name="form_action" value="/apple/ss/schulSymbol/selectSchulSymbolSmList.do" />
				<jsp:param name="btn_name" value="목록" />
			</jsp:include>
		</div>
		<!-- 하단 포커스용 -->
		<jsp:include page="./inc/schulSymbolBottom.jsp"/>
		<!--템플릿 미리보기 -->  
        <div class ="viewTmplatDiv Pstyle" style="display:none; width:65%; height:80%;">
        	<div class ="viewTmplatDivCnt" ></div>
        </div>
</div>

<script type="text/javascript">
	var schulSymbolUpdate = {};
	
	(function() {
		'use strict';
		
		$(function() {
			combine.hideBackBtn($(".backBtn"), '${schulSymbolMap.isCombine}');
		});
	} () );
	//취소
	$(document).on("click", ".backBtn", function() {
		if (!confirm("취소하시겠습니까?")) return;
		$("#symbolUpdateForm").attr('action', '/apple/ss/schulSymbol/selectSchulSymbolList.do').submit();
	});
	
	//파일 다운로드
	function fileDownload(fileId){ 
		$("#fileId").val(fileId);
		$("#symbolUpdateForm").attr('action','/apple/ss/schulSymbol/downloadSchulSymbolFile.do').submit();
	}
	
	//문항 카운트
	var addSymbolCount = 0;
	//상징 추가
	function addSymbol(){
		addSymbolCount++;
		var itemCnt = $(".symbolTb").length;
		
		if(itemCnt > 4){
			alert("상징은 5개까지 추가 가능합니다.");
			return;
		}
		itemCnt++;
		var essHtml = schulSymbol.getEssHtml();
		var viewList = "";
			viewList += "<h6 class='qesitmClass tit2 mgt20' id ='symbolTit"+addSymbolCount+"'>상징&nbsp;&nbsp;<a href='javascript:' class='btn_S btn_red' id='cancelQesitmBtn' onClick='javascript:cancelSymbolEvent("+addSymbolCount+")'>상징삭제</a></h4>";
			viewList += "<input type='hidden' name='symbolDetailSn"+addSymbolCount+"' id='symbolDetailSn"+addSymbolCount+"' class='symbolDetailSn' value='NEW'>";
			viewList += "<table class='detail_tb symbolTb' id = 'symbolTb"+addSymbolCount+"' data-sn="+addSymbolCount+">";
			viewList += "  <colgroup>";
			viewList += "    <col style='width: 15%'>";
			viewList += "    <col style='width: 85%'>";
			viewList += "  </colgroup>";
			viewList += "  <tbody>";
			viewList += "    <tr>";
			viewList += "     <th>" + essHtml + "상징 제목</th>";
			viewList += "     <td><input type='text' name='symbolTitle"+addSymbolCount+"'  id ='symbolTitle"+addSymbolCount+"' value='' maxlength='128' class=\"input_w90 symbolTitle\" /></td>";
			viewList += "    </tr>";
			viewList += "    <tr>";
			viewList += "     <th>" + essHtml + "상징 내용</th>";
			viewList += "     <td><textarea name='symbolCn"+addSymbolCount+"' id ='symbolCn"+addSymbolCount+"' data-id='"+itemCnt+"' class=\"symbolCn\" cols='45' rows='6' maxlength='1300' style='width: 100%'></textarea></td>";
			viewList += "	<script type='text/javascript'>var symbolCn"+itemCnt+" = new cheditor(); symbolCn"+itemCnt+".config.editorHeight = '150px';";    
			viewList += "	symbolCn"+itemCnt+".config.editorWidth = '100%';";
			
			viewList +="symbolCn"+itemCnt+".config.useBackColor        = false;";
			viewList +="symbolCn"+itemCnt+".config.useClearTag         = false;";
			viewList +="symbolCn"+itemCnt+".config.useSymbol           = false;";
	        viewList +="symbolCn"+itemCnt+".config.useLink             = false;";
	        viewList +="symbolCn"+itemCnt+".config.useUnLink           = false;";
	        viewList +="symbolCn"+itemCnt+".config.useImage            = false;";
	        viewList +="symbolCn"+itemCnt+".config.useHR               = false;";
	        viewList +="symbolCn"+itemCnt+".config.useTable            = false;";
	        viewList +="symbolCn"+itemCnt+".config.useModifyTable      = false;";
	        viewList +="symbolCn"+itemCnt+".config.useTextBlock        = false;";
	        viewList +="symbolCn"+itemCnt+".config.useFullScreen       = false;";			
			viewList +="symbolCn"+itemCnt+".inputForm = 'symbolCn"+addSymbolCount+"';";            
			viewList += "   symbolCn"+itemCnt+".run();<\/script>";                             
			viewList += "     </td>";
			viewList += "    </tr>";
			viewList += "    <tr>";
			viewList += "     <th>" + essHtml + "상징 이미지</th>";
			viewList += "     <td><input type='file' id='imgFile"+addSymbolCount+"' class=\"input_w90 file\" name='file' onChange='javascript:getFilesExt(this,"+addSymbolCount+")'/>";
			viewList += "     <input type='hidden' name='schulImgId"+addSymbolCount+"' id = 'schulImgId"+addSymbolCount+"' class=\"schulImgId\" > ";
			viewList += "     <input type='hidden' id = 'chk"+addSymbolCount+"' value='N' > ";
			viewList += "     <input type='hidden' name='schulImgChk"+addSymbolCount+"' id = 'schulImgChk"+addSymbolCount+"'  value='N' class=\"schulImgChk\" ></td>";
			viewList += "    </tr>";
			viewList += "  </tbody>";
			viewList += "</table>";
			$(".optionDiv").append(viewList);
		// 메시지 추가
		schulSymbolBottom.focusBottom(); 
		alert("상징을 추가했습니다.");
	};
	
	//문항 추가 취소하기
	function cancelSymbolEvent(addSymbolCount){
		$("#symbolTit"+addSymbolCount).remove();	
		$("#symbolTb"+addSymbolCount).remove();	
	};
	
	//파일 확장자 체크
	function getFilesExt(obj,id) 
    { 
			var file = obj.files[0];
			var fileName = file.name;
		    var imgAllowExt = $("#imgAllowExt").val();
		    filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);
		    if ( imgAllowExt.indexOf(filesExt) < 0 ) {
		    	 alert("이미지 파일을 올려주세요.");
		    	 $("#imgFile"+id).val("");
		    	 $("#imgFile"+id).focus();
		    } else {
		    	$("#schulImgChk"+id).val("Y");
		    	$("#chk"+id).val("Y");
		    }
    } 

	
	//미리보기
	function viewTmplat( tmplatSn ) {
		
		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  {
		    		  tmplatId : tmplatSn
		    },
		     url : "/apple/ss/schulSymbol/selectSchulSymbolTmplatView.do",
		 success : function(result){
			 		
			 	   setPopup(result);
		  },
		  error  : function(data) {   
				   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	 });	
		
	}
	
	//템플릿 미리보기
	function setPopup(paraData) {
		
		var windowWidth = $( window ).width();
		
		//모바일
		if( windowWidth < 500) {
		
		//윈도우
		} else {
			
			$('.viewTmplatDivCnt').html(paraData);
			
			$('.viewTmplatDiv').bPopup({
				modalClose : false,
				opacity : 0.5,
				positionStyle :'fixed'
				
			});
			
	   }
		
	};
		
	//수정
	$(document).on(	"click", ".updateBtn", function() {
		
		var imgFile = $("#imgFile").val();
		
		//교육 철학 체크
		switch (schulSymbol.chckEssential("symbolLes") ) {
		case false:
			return;
		default:
		}
		
// 		//상징체크
// 		var symbolData = "";
// 		$('.symbolTb').each(function(idx) {

// 			if (idx == 0) {
// 				symbolData = $(this).attr('data-sn');
// 			} else {
// 				symbolData += ":" + $(this).attr('data-sn');
// 			}
// 		});

// 		//상징 값 체크
// 		switch (schulSymbol.chckSyms(symbolData) ) {
// 		case false: 
// 			return;
// 		default:
// 		}
		var symbolCk = false;
		$(".symbolCn").each(function () {
			var symBolId= $(this).attr("data-id");
			symbolCn = window["symbolCn"+symBolId];
			var symboldata = symbolCn.outputBodyHTML();
			if(symboldata == null){
				symbolCk = false;
				   return false;
				   
			}else{
				symbolCk = true;
			}
			$(this).val(symbolCn.outputBodyHTML());
			
		});
// 		if(!symbolCk){
// 			alert("상징 내용을 입력해주세요");
// 			return;
// 		}

		//문항 name태그의 이름을 다시 설정해줌(테이블 길이만큼 반복하여)
		itemCnt = $(".symbolTb").length;	
		$("#symbolTbCnt").val(itemCnt);
		
		var leng = 0;
		for (var i = 0; i < itemCnt; i++) {
			var symbolTitle = document.getElementsByClassName('symbolTitle')[i].getAttribute('name');
			symbolTitle = document.getElementsByClassName('symbolTitle')[i].name = 'symbolTitle/'+i;
			
			var symbolCn = document.getElementsByClassName('symbolCn')[i].getAttribute('name');
			symbolCn = document.getElementsByClassName('symbolCn')[i].name = 'symbolCn/'+i;
			
			var schulImgId = document.getElementsByClassName('schulImgId')[i].getAttribute('name');
			schulImgId = document.getElementsByClassName('schulImgId')[i].name = 'schulImgId/'+i;
				
			var schulImgChk = document.getElementsByClassName('schulImgChk')[i].getAttribute('name');
			schulImgChk = document.getElementsByClassName('schulImgChk')[i].name = 'schulImgChk/'+i;
			
			var file = document.getElementsByClassName('file')[i].getAttribute('name');
			file = document.getElementsByClassName('file')[i].name = 'file/'+i;
			
			var symbolDetailSn = document.getElementsByClassName('symbolDetailSn')[i].getAttribute('name');
			symbolDetailSn = document.getElementsByClassName('symbolDetailSn')[i].name = 'symbolDetailSn/'+i;
			
		}
		
		if (!confirm("수정하시겠습니까?")) return;
			
			// 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
			$("#symbolUpdateForm").ajaxSubmit({
					data : $("#symbolUpdateForm").serialize(),
					 url : "/apple/ss/schulSymbol/updateSchulSymbol.do",
				dataType : "json",
				   async : true,
				 success : function(result) {
					 		
			 		if ( result.resultAt == 'Y') {
			 			
						alert("완료되었습니다.");
						$("#symbolUpdateForm").attr('action', '/apple/ss/schulSymbol/selectSchulSymbolList.do').submit();
			 			
			 		} else {
			 			alert("오류발생 관리자에게 문의해주세요");	
			 		}
			 				
					
				},
			   error : function(result) {
					alert("오류발생 관리자에게 문의해주세요");
				}
		});
	});
	
	
	
	function deleteSymbolEvent(symbolDetailSn) {
		
		if (!confirm("삭제하시겠습니까?")) return;	
			$("#symbolUpdateForm").ajaxSubmit({
			data : {
				symbolDetailSn:symbolDetailSn,
			},
			 url : "/apple/ss/schulSymbol/deleteSchulSymbol.do",
		dataType : "json",
		   async : true,
		 success : function(result) {
			 		
	 		if ( result>0) {
	 			
				alert("완료되었습니다.");
				$("#symbolUpdateForm").attr('action', '/apple/ss/schulSymbol/updateSchulSymbolPage.do').submit();
	 			
	 		} else {
	 			alert("오류발생 관리자에게 문의해주세요");	
	 		}
	 				
			
		},
	   error : function(result) {
			alert("오류발생 관리자에게 문의해주세요");
		}
});
	}
</script>

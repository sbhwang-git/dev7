<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>
<script src="/js/sch/fileUpload.js"></script>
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

<div class="sub_content">
<div class="warning mgt30"><p>이미지 또는 이미지에 사용된 폰트 등 저작권을 무단으로 사용할 경우,  <br>
    <span class="pc_red">저작권법에 의해 법적 조치</span> 저작권을 확인하고 업로드 하시길 바랍니다.</p>
</div>

		<h4 class="tit1">인사말 수정</h4>
		<form name="grtUpdateForm" id="grtUpdateForm" enctype="multipart/form-data" method="post">
		<input type="hidden" id="nttUpdateAt" value="N" />
			<input type="hidden" id="sysId" name="sysId" value="<c:out value="${grtInfo.sysId}"/>">
			<input type="hidden" id="grtSn" name="grtSn" value="<c:out value="${grtInfo.grtSn}"/>">
			<input type="hidden" name="grtFileId" value="<c:out value="${grtInfo.fileId}"/>">
			<input type="hidden" id="newFileAt" name="newFileAt" value="N">
			<input type="hidden" id="imgAllowExt" value="<c:out value="${gtMap.imgAllowExt}"/>" >
			
			<table class="detail_tb">
				<colgroup>
					<col style="width: 15%">
					<col style="width: 85%">
				</colgroup>
				<tbody>
				<tr>
					<tr>
						<th scope="row" class="ac" ><span class="ess_itm">*</span>제목</th>
						<td class="font_b"><input type="text" name="grtTitle" id="grtTitle" class='input_350' value='<c:out value="${grtInfo.grtTitle }" />' maxlength="60"/></td>
					</tr>
					<tr>
						<th scope="row" class="ac" >부제목</th>
						<td class="font_b"><input type="text" name="grtSubtitl" id="grtSubtitl" class='input_350'  value='<c:out value="${grtInfo.grtSubtitl }" />' maxlength="120"/> </td>
					</tr>
					<tr>
						<th scope="row" class="ac"><span class="ess_itm">*</span>템플릿</th>
						<td class="font_b">
						<ul class="grt_tem_sel">
							<li class="tem_01">
								<input type="radio" name="grtTmplat" value="A" <c:if test="${grtInfo.grtTmplat eq 'A' }">checked</c:if> /><label for="grt_sel_01">A</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('A')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_02">
							  	<input type="radio" name="grtTmplat" value="B" <c:if test="${grtInfo.grtTmplat eq 'B' }">checked</c:if> /><label for="grt_sel_02">B</label>
							  	<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('B')" class='btn_M btn_green'>미리보기</a>
							 </li>
							<li class="tem_03">
								<input type="radio" name="grtTmplat" value="C" <c:if test="${grtInfo.grtTmplat eq 'C' }">checked</c:if> /><label for="grt_sel_03">C</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('C')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_04">
								<input type="radio" name="grtTmplat" value="D" <c:if test="${grtInfo.grtTmplat eq 'D' }">checked</c:if> /><label for="grt_sel_04">D</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('D')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_06">
								<input type="radio" name="grtTmplat" value="F" <c:if test="${grtInfo.grtTmplat eq 'F' }">checked</c:if> /><label for="grt_sel_06">F</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('F')" class='btn_M btn_green'>미리보기</a>
							</li>
							<li class="tem_05">
								<input type="radio" name="grtTmplat"  value="E" <c:if test="${grtInfo.grtTmplat eq 'E' }">checked</c:if> /><label for="grt_sel_05">E</label>
								<a href="javascript:" id='viewTmplatBtn' onClick="viewTmplat('E')" class='btn_M btn_green'>미리보기</a>
							</li>
							
						</ul>
					</tr>
					<tr>
						<th scope="row" class="ac"><span class="ess_itm">*</span>내용</th>
						<td class="font_b">
						<textarea name="grtCn" id="grtCn" cols="45" rows="6" maxlength="500" style="width: 100%"><c:out value="${grtInfo.grtCn}" escapeXml="false"/></textarea>
							<script type="text/javascript">
							var grtCnEdit = new cheditor();              
								grtCnEdit.config.editorHeight = '300px';     
							    grtCnEdit.config.editorWidth = '100%';       
							    grtCnEdit.inputForm = 'grtCn';            
							    grtCnEdit.run();                             
							</script>
						</td>
					</tr>
					<tr>
						<th scope="row" class="ac"><span class="ess_itm">*</span>직위</th>
						<td class="font_b">
						<input type="text" name="grtOfcps" id="grtOfcps" class="input_150" value="<c:out value="${grtInfo.grtOfcps}" />" maxlength="120"/> 
						
						</td>
					</tr>
					<tr>
						<th scope="row" class="ac"><span class="ess_itm">*</span>서명</th>
						<td class="font_b">
						<input type="text" name="grtSign" id="grtSign" class="input_150" value="<c:out value="${grtInfo.grtSign}" />"  maxlength="120"  />
						</td>
					</tr>
					<tr class="temF">
						<th scope="row" class="ac "><span class="ess_itm">*</span>대표 이미지</th>
						<td>
						 <img src="<c:out value="${imgInfo.filePath}"/>" width="200px" height="200px" alt="<c:out value="${imgInfo.orignlFileNm  }"/>" /><br>&nbsp;
						 <a href="javascript:" id = 'fileDownBtn' onclick="fileDownload()" ><c:out value="${imgInfo.orignlFileNm}" /></a>	
						</td>
					</tr>
					<tr class="temF">
						<th scope="row" class="ac">이미지 변경</th>
						<td>
							<input type='file' id='grtFile' name='file' style='margin-top:15px;'/>&nbsp;
						</td>
					</tr>
				</tbody>
			</table>
			
			<div class="ar mgt20">
				<a href="javascript:" title="수정" class="btn btn_yellow updateBtn">수정</a> 
				<jsp:include page="./inc/grtIncListBtn.jsp">
					<jsp:param name="is_cancel_avail" value="${isCancelAvail }"/>
					<jsp:param name="form_name" value="grtUpdateForm"/>
					<jsp:param name="btn_name" value="목록"/>
				</jsp:include>
				<a href="/${grtInfo.sysId}/gt/grt/selectGrtSaveView.do" target="_blank" title="적용화면보기" class="btn btn_green saveViewBtn">적용화면보기</a> 
			</div>
		</form>
		
		<!--템플릿 미리보기 -->
        <div class ="viewTmplatDiv Pstyle" style="display:none; width:75%; height:75%;">
        	<div class ="viewTmplatDivCnt" ></div>
        </div>
</div>
<script type="text/javascript">
	var grtUpdate = {};
	grtUpdate.isCancelAvail = ('true' == '${isCancelAvail}');
	//취소
	$(document).on("click", ".backBtn", function() {
		$("#grtUpdateForm").attr('action', '/apple/gt/grt/selectGrtList.do').submit();
	});
	
	
	
	$(function() {
    var template = "${grtInfo.grtTmplat }";
    if(template == "F"){
    	$(".temF").hide();
    }else{
		$(".temF").show();
	}
   
		$("[name='grtTmplat']").click(function () {
			var grtTmplat = $(this).val();
			if(grtTmplat == "F"){
				$(".temF").hide();
			}else{
				$(".temF").show();
			}
			
		})
		
		//파일 확장자 체크
		$("#grtFile").on("change", function () {
			
		    var file = this.files[0];
		    var fileName = file.name;
		    var imgAllowExt = $("#imgAllowExt").val();
		    filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);
		    if ( imgAllowExt.indexOf(filesExt) < 0 ) {
		    	 alert("이미지 파일을 올려주세요.");
		    	 $("#grtFile").val("");
		    	 
		    } else {
		    	$("#newFileAt").val("Y");
		    }

		});
		// 취소 버튼 표시 처리 
		if (!grtUpdate.isCancelAvail) {
			$(".backBtn").hide();
		}
	});
	
	//파일 다운로드
	function fileDownload(){ 
		  $("#grtUpdateForm").attr('action','/apple/gt/grt/downloadGrtFile.do').submit();
	}
	
	//미리보기
	function viewTmplat( tmplatSn ) {
		
		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  {
		    	tmplatId : tmplatSn
		    },
		     url : "/apple/ap/grt/selectGrtTmplatView.do",
		 success : function(result){
			 		
			 	   setPopup(result);
		  },
		  error  : function(data) {   
				   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	 });	
		
	}
	
	//팝업호출
	function setPopup(paraData) {
		
		var windowWidth = $( window ).width();
		
		//모바일
		if(windowWidth < 500) {
			
		
		//윈도우
		} else {
			
			$('.viewTmplatDivCnt').html(paraData);
			
			$('.viewTmplatDiv').bPopup({
				modalClose : false,
				opacity : 0.5,
				positionStyle:'fixed'
				
			});
			
	   }
		
	};

	//수정
	$(document).on(	"click", ".updateBtn", 	function() {
		
		var grtTitle = $("#grtTitle").val();
		var grtOfcps = $("#grtOfcps").val();
		var grtSign = $("#grtSign").val();
		
		//제목 체크
		if (grtTitle == "") {
			alert("제목을 입력해주세요");
			$("#grtTitle").focus();
			return;
			
		}
		
		//내용 체크
		if (grtCnEdit.outputBodyHTML() == "") {
			alert("내용을 입력해주세요");
			return;
			
		} else {
			$("#grtCn").val(grtCnEdit.outputBodyHTML());			
		}
		
		//직위 체크
		if (grtOfcps == "") {
			alert("직위을 입력해주세요");
			$("#grtOfcps").focus();
			return;
		}
		
		//서명 체크
		if (grtSign == "") {
			alert("서명을 입력해주세요");
			$("#grtSign").focus();
			return;
		}
		
		if($("#nttUpdateAt").val() == "Y"){
			alert("수정중입니다.");
			return;
		}
		
		if (!confirm("수정하시겠습니까?")) return;
		var formDataObj = new Object();
		
		//html5 지원 여부 파악
		var formData = "";
		var formDataSize = 0;
		if (fn_html5Support() && fn_FormDataSupport("grtUpdateForm")) {
			 // 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
			formData = new FormData($("#grtUpdateForm")[0]);
			 
			for (key in formDataObj) {
				formData.append("file", formDataObj[key]);
				formDataSize += 1;
			}
		} else {
			formData = $("#grtUpdateForm").serialize();
		}
		
		if(formDataSize == 0){
			formData = null;
		}
		
		// 수정체크
	 	$("#nttUpdateAt").val("Y");
	 	if (fn_html5Support() && fn_FormDataSupport("grtUpdateForm")) {
		// 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
		$("#grtUpdateForm").ajaxSubmit({
			formData : formData,
			 url : "/apple/gt/grt/updateGrtInfo.do",
			dataType: "json",
			cache: false,
            contentType: false,
            processData: false,
            forceSync: false,
			 success : function(result) {
				 		
				 		if ( result >= 1) {
				 			
							alert("완료되었습니다.");
							$("#grtUpdateForm").attr('action', '/apple/gt/grt/selectGrtList.do').submit();
				 			
				 		} else {
				 			alert("게시물 수정이 일시적으로 원활하지 않아 처리되지 않았습니다."
						    		+"\n다시 한번 수정해주시기 바랍니다.");
						    $("#nttUpdateAt").val("N");
				 		}
				 				
						
					},
			   error : function(result) {
				   alert("게시물 수정이 일시적으로 원활하지 않아 처리되지 않았습니다."
				    		+"\n다시 한번 수정해주시기 바랍니다.");
				    $("#nttUpdateAt").val("N");
			}
		});
	 	}else{
	 		$("#grtUpdateForm").ajaxForm({
				type : "post",
				formData : formData,
				url : "/apple/gt/grt/updateGrtInfo.do",
				dataType: "json",
				cache: false,
	            contentType: false,
	            processData: false,
	            forceSync: false,
 				success : function(result) {
			 		if ( result >= 1) {
						alert("완료되었습니다.");
						$("#grtUpdateForm").attr('action', '/apple/gt/grt/selectGrtList.do').submit();
			 			
			 		} else {
			 			alert("게시물 수정이 일시적으로 원활하지 않아 처리되지 않았습니다."
					    		+"\n다시 한번 수정해주시기 바랍니다.");
					    $("#nttUpdateAt").val("N");
			 		}
				},
				 error : function(result) {
					   alert("게시물 수정이 일시적으로 원활하지 않아 처리되지 않았습니다."
					    		+"\n다시 한번 수정해주시기 바랍니다.");
					    $("#nttUpdateAt").val("N");
	    		}
			}).submit();
			
// 	 		$("#grtUpdateForm").ajaxForm({
				
// 				data : $("#grtUpdateForm").serialize(),
// 				 url : "/apple/gt/grt/updateGrtInfo.do",
// 			dataType : "json",
// 			   async : true,
// 			   success : function(result) {
			 		
// 			 		if ( result >= 1) {
			 			
// 						alert("완료되었습니다.");
// 						$("#grtUpdateForm").attr('action', '/apple/gt/grt/selectGrtList.do').submit();
			 			
// 			 		} else {
// 			 			alert("게시물 수정이 일시적으로 원활하지 않아 처리되지 않았습니다."
// 					    		+"\n다시 한번 수정해주시기 바랍니다.");
// 					    $("#nttUpdateAt").val("N");
// 			 		}
			 				
					
// 				},
// 		   error : function(result) {
// 			   alert("게시물 수정이 일시적으로 원활하지 않아 처리되지 않았습니다."
// 			    		+"\n다시 한번 수정해주시기 바랍니다.");
// 			    $("#nttUpdateAt").val("N");
// 		}
// 	});
		
		}
	});
</script>

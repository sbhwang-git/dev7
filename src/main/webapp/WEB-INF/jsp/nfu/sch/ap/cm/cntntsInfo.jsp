<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script src="/js/sch/fileUpload.js"></script>
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>

<h4 class="tit1">콘텐츠 상세보기</h4>
<div class="warning mgt30"><p>이미지 또는 이미지에 사용된 폰트 등 저작권을 무단으로 사용할 경우,  <br>
    <span class="pc_red">저작권법에 의해 법적 조치</span> 저작권을 확인하고 업로드 하시길 바랍니다.</p>
</div>
<form id="cntntsInfoForm" method="post" enctype="multipart/form-data">
<input type="hidden" name="sysId" id= "sysId" value="<c:out value="${cntntsInfo.sysId}"/>" />
<input type="hidden" name="cntntsId" id="cntntsId" value="<c:out value="${cntntsInfo.cntntsId}"/>">
<input type="hidden" id="imgAllowExt" value="<c:out value="${imgAllowExt}"/>" >

<table class="basic_tb mgt20">
	<colgroup>
		<col style="width: 20%;">
		<col style="width: *%;">
	</colgroup>
	<tbody>
		<tr>
			<th>홈페이지</th>
			<td><c:out value="${sysNm}"/></td>
		</tr>	
		<tr>
			<th>콘텐츠 명</th>
			<td><input type="text" id="cntntsInfoNm" name="cntntsNm" value="<c:out value="${cntntsInfo.cntntsNm}" />" class="input_w80" /></td>
		</tr>
		<tr>
			<th>이미지 표시</th>
			<td>
				<input type="radio" id="cntntsInfoImgYN1" name="cntntsImgYn" value="N" <c:if test="${empty cntntsInfo.cntntsImgYn || cntntsInfo.cntntsImgYn eq 'N'}">checked</c:if>/>미사용&nbsp;&nbsp;&nbsp;
				<input type="radio" id="cntntsInfoImgYN2" name="cntntsImgYn" value="Y" <c:if test="${cntntsInfo.cntntsImgYn eq 'Y'}">checked</c:if>/>사용
			</td>
		</tr>
		<tr id="tr_cntntsImg" <c:if test="${cntntsInfo.cntntsImgYn eq 'N'}">class="common_display_none"</c:if>>
			<th>파일 첨부</th>
			<td>
				<input type="file" id="cntntsInfoImg"  name="file" value="" />
			</td>		
		</tr>
		<tr id="tr_cntntsImgTitle" <c:if test="${cntntsInfo.cntntsImgYn eq 'N'}">class="common_display_none"</c:if>>
			<th>파일내용</th>
			<td>
				<input type="text" id="cntntsImgTitle" name="cntntsImgTitle" class="input_w80" value="${cntntsInfo.cntntsImgTitle}">
			</td>
			
		</tr>
	
		<tr id="tr_cntntsImg" <c:if test="${cntntsInfo.cntntsImgYn ne 'Y'}">class="common_display_none"</c:if>>
		<th>콘텐츠 이미지</th>
			<td>
				<img src="${cntntsInfo.cntntsImgPath }" style="height:30%;">
			</td>
		</tr>
		<tr id="tr_cntntsImg" <c:if test="${cntntsInfo.cntntsImgYn ne 'Y'}">class="common_display_none"</c:if>>
		<th>콘텐츠 이미지  다운로드</th>
			<td>
				<a class="btn_S btn_green"  href="/common/cntntsFileDownload.do?fileKey=${cntntsInfo.fileId }">다운로드</a>
				
			</td>
		</tr>
		<tr>
			<th>콘텐츠 내용</th>
			<td>
				<textarea id="cntntsInfoCn" name="cntntsCn"><c:out value="${cntntsInfo.cntntsCn}" escapeXml="false"/></textarea>
				<script type="text/javascript">
					var cntnts = new cheditor();              
					cntnts.config.editorHeight = '600px';     
					cntnts.config.editorWidth = '100%';       
					cntnts.inputForm = 'cntntsInfoCn';            
					cntnts.run();
				</script>				
			</td>
		</tr>
	</tbody>
</table>
</form>

<div class="ac mgt10" id="cntntsInfoBtnDiv">
	<button class="btn btn_yellow" id="btnModCntnts" data-id="<c:out value="${cntntsInfo.cntntsId}"/>" data-type="M" type="button">수정</button>
	<button class="btn btn_red" id="btnDelCntnts" data-id="<c:out value="${cntntsInfo.cntntsId}"/>" data-type="D" type="button">삭제</button>
	<button class="btn btn_dark" id="btnCntntsList" type="button">목록</button>
</div>

<script type="text/javascript">
// 목록
$(document).on('click', '#btnCntntsList', function(){	
	$("#cntntsInfoForm").attr("action", "/apple/cm/cntnts/selectCntntsList.do").submit();
});

// 수정, 삭제
$(document).on('click', '#btnModCntnts, #btnDelCntnts', function(){
	var status = $(this).attr("data-type");
	var cntntsId = $(this).attr("data-id");
	var cntntsNm = $("#cntntsInfoNm").val();
	var cntntsCn = cntnts.outputBodyHTML();
	var sysId = $("#sysId").val();
	var url = "";
	var msg = "";
	
	
	var cntntsInfoNm = $('#cntntsInfoNm').val();
	if(cntntsInfoNm==null || cntntsInfoNm ==""){
		alert("콘텐츠 명을 입력해주세요");
		return;
	}
	
	var cntntsCn = cntnts.outputBodyHTML();
	$("#cntntsInfoCn").val(cntntsCn);
	
	
	if (status == "M") {
		if(!confirm("수정하시겠습니까?")){
			return;
		}
		url = "/apple/cm/cntnts/updateCntntsInfo.do";
		msg = "수정되었습니다.";
	} else if (status == "D") {
		if (!confirm("해당 콘텐츠를 삭제하시겠습니까?")) {
			return null;
		}
		url = "/apple/cm/cntnts/deleteCntntsInfo.do";
		msg = "삭제되었습니다.";
	} else {
		alert("예외사항 발생");
		return null;
	}
	
var formDataObj = new Object();
	
	//html5 지원 여부 파악
	var formData = "";
	var formDataSize = 0;
	if (fn_html5Support() && fn_FormDataSupport("cntntsInfoForm")) {
		 // 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
		formData = new FormData($("#cntntsInfoForm")[0]);
		 
		for (key in formDataObj) {
			formData.append("file", formDataObj[key]);
			formDataSize += 1;
		}
	} else {
		formData = $("#cntntsInfoForm").serialize();
	}
	
	if(formDataSize == 0){
		formData = null;
	}
	
	
    if (fn_html5Support() && fn_FormDataSupport("cntntsInfoForm")) {
		$("#cntntsInfoForm").ajaxSubmit({
			formData : formData,
			url : url,
			dataType: "json",
			cache: false,
            contentType: false,
            processData: false,
            forceSync: false,
            success : function(data){
    			if (data > 0) {
    				alert(msg);
    			} else {
    				if (status == "M") {
    					alert("수정 실패하였습니다.");
    				} else {
    					alert("삭제 실패하였습니다.");
    				}
    			}
    			
    			$("#cntntsInfoForm").attr("action", "/apple/cm/cntnts/selectCntntsList.do").submit();		
    		},
    		error : function(data){
    			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
    		}
		});
	}else{
		$("#cntntsInfoForm").ajaxForm({
			formData : formData,
			url : url,
			dataType: "json",
			cache: false,
            contentType: false,
            processData: false,
            forceSync: false,
            success : function(data){
    			if (data > 0) {
    				alert(msg);
    			} else {
    				if (status == "M") {
    					alert("수정 실패하였습니다.");
    				} else {
    					alert("삭제 실패하였습니다.");
    				}
    			}
    			
    			$("#cntntsInfoForm").attr("action", "/apple/cm/cntnts/selectCntntsList.do").submit();		
    		},
    		error : function(data){
    			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
    		}
		}).submit();
	}
	
	
});


$(function(){
	
	$('input:radio[name=cntntsImgYn]').click(function() {
		  var value = $('input:radio[name=cntntsImgYn]:checked').val();
		  if(value == "Y"){
			 $("#tr_cntntsImgTitle").removeClass("common_display_none");
			 $("#tr_cntntsImg").removeClass("common_display_none");
		  }else{
			 $("#tr_cntntsImgTitle").addClass("common_display_none");
			 $("#tr_cntntsImg").addClass("common_display_none");
			  
		  }	
		});
	
	//파일 확장자 체크
	 $("#cntntsInfoImg").on("change", function () {

		    var file = this.files[0];
		    var fileName = file.name;
		    var imgAllowExt = $("#imgAllowExt").val();
		    filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);
		    if ( imgAllowExt.indexOf(filesExt) < 0 ) {
		    	 alert("이미지 파일을 올려주세요.");
		    	 $("#cntntsInfoImg").val("");
		    } 

	  });
	
})

</script>
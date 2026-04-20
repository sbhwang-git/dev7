<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>
<script src="/js/sch/fileUpload.js"></script>

<h4 class="tit1">콘텐츠 등록</h4>
<div class="warning mgt30"><p>이미지 또는 이미지에 사용된 폰트 등 저작권을 무단으로 사용할 경우,  <br>
    <span class="pc_red">저작권법에 의해 법적 조치</span> 저작권을 확인하고 업로드 하시길 바랍니다.</p>
</div>
<form name="cntntsInsertForm" id="cntntsInsertForm" method="post" enctype="multipart/form-data">
<input type="hidden" name="sysId" value="<c:out value="${sysId}"/>" />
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
			<td><input type="text" id="cntntsInsertNm" name="cntntsNm" value="" class="input_w80" /></td>
		</tr>
		<tr>
			<th>이미지 표시</th>
			<td>
				<input type="radio" id="cntntsInsertImgYN1" name="cntntsImgYn" value="N" checked/>미사용&nbsp;&nbsp;&nbsp;
				<input type="radio" id="cntntsInsertImgYN2" name="cntntsImgYn" value="Y" />사용
			</td>
		</tr>
		<tr id="tr_cntntsImgTitle" class="common_display_none">
			<th>이미지 타이틀</th>
			<td>
				<input type="text" id="cntntsImgTitle" name="cntntsImgTitle" class="input_w80" value="">
			</td>
		</tr>
		<tr id="tr_cntntsImg" class="common_display_none">
			<th>파일 첨부</th>
			<td>
				<input type="file" id="cntntsInsertImg"  name="file" value="" />
			</td>		
		</tr>
		<tr>
			<th>콘텐츠 내용</th>
			<td>
				<textarea id="cntntsInsertCn" name="cntntsCn"></textarea>
				<script type="text/javascript">
					var cntnts = new cheditor();              
					cntnts.config.editorHeight = '600px';     
					cntnts.config.editorWidth = '100%';       
					cntnts.inputForm = 'cntntsInsertCn';            
					cntnts.run();
				</script>				
			</td>
		</tr>
	</tbody>
</table>
</form>

<div class="ac mgt10" id="cntntsInsertBtnDiv">
	<button class="btn btn_blue" id="btnInsertCntnts" type="button">등록</button>
	<button class="btn btn_dark" id="btnCntntsList" type="button">목록</button>
</div>

<script type="text/javascript">
// 목록
$(document).on('click', '#btnCntntsList', function(){	
	var sysId = $("input[name='sysId']").val();
	$("#cntntsInsertForm").attr("action", "/apple/cm/cntnts/selectCntntsList.do").submit();
});

// 등록
$(document).on('click', '#btnInsertCntnts', function(){
	
	var cntntsInsertNm = $('#cntntsInsertNm').val();
	if(cntntsInsertNm==null || cntntsInsertNm ==""){
		alert("콘텐츠 명을 입력해주세요");
		return;
	}
/* 	var cntntsNm = $("#cntntsInsertNm").val();
	var cntntsCn = cntnts.outputBodyHTML();
	$("#cntntsInsertCn").val();
	var sysId = $("input[name='sysId']").val();  */
	
	var cntntsCn = cntnts.outputBodyHTML();
	$("#cntntsInsertCn").val(cntntsCn);
	
	if (!confirm("콘텐츠를 등록하시겠습니까?")) {
		return;
	}
	
var formDataObj = new Object();
	
	//html5 지원 여부 파악
	var formData = "";
	var formDataSize = 0;
	if (fn_html5Support() && fn_FormDataSupport("cntntsInsertForm")) {
		 // 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
		formData = new FormData($("#cntntsInsertForm")[0]);
		 
		for (key in formDataObj) {
			formData.append("file", formDataObj[key]);
			formDataSize += 1;
		}
	} else {
		formData = $("#cntntsInsertForm").serialize();
	}
	
	if(formDataSize == 0){
		formData = null;
	}
	
	
	
    if (fn_html5Support() && fn_FormDataSupport("cntntsInsertForm")) {
		$("#cntntsInsertForm").ajaxSubmit({
			type : "post",
			formData : formData,
			url : "/apple/cm/cntnts/insertCntntsInfo.do",
			dataType: "json",
			cache: false,
            contentType: false,
            processData: false,
            forceSync: false,
    		success : function(data){
    			if (data > 0) {
    				alert("등록이 완료되었습니다.");
    			} else {
    				alert("등록에 실패하였습니다.");
    			}
    			
    			$("#cntntsInsertForm").attr("action", "/apple/cm/cntnts/selectCntntsList.do").submit();
    		},
    		error : function(data){
    			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
    		}
		});
	}else{
		$("#cntntsInsertForm").ajaxForm({
			type : "post",
			formData : formData,
			url : "/apple/cm/cntnts/insertCntntsInfo.do",
			dataType: "json",
			cache: false,
            contentType: false,
            processData: false,
            forceSync: false,
    		success : function(data){
    			if (data > 0) {
    				alert("등록이 완료되었습니다.");
    			} else {
    				alert("등록에 실패하였습니다.");
    			}
    			
    			$("#cntntsInsertForm").attr("action", "/apple/cm/cntnts/selectCntntsList.do").submit();
    		},
    		error : function(data){
    			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
    		}
		}).submit();
	}
});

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

$(function(){
	
	//파일 확장자 체크
	 $("#cntntsInsertImg").on("change", function () {

		    var file = this.files[0];
		    var fileName = file.name;
		    var imgAllowExt = $("#imgAllowExt").val();
		    filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);
		    if ( imgAllowExt.indexOf(filesExt) < 0 ) {
		    	 alert("이미지 파일을 올려주세요.");
		    	 $("#cntntsInsertImg").val("");
		    } 

	  });
	
})

</script>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link href="/css/sch/com/jquery/select2.css" rel="stylesheet" />
<script type="text/javascript" src="/js/sch/calendar.js"></script>
<script src="/js/sch/select2.js"></script>
<script src="/js/sch/fileUpload.js"></script>
<script type="text/javascript">
$(function () {
	

	
	//파일 확장자 체크
	 $("#imgCk").on("change", function () {
		    var file = this.files[0];
		    var fileName = file.name;
		    var imgAllowExt = $("#imgAllowExt").val();
		    filesExt = fileName.substring(fileName.lastIndexOf(".") + 1);
		    if ( imgAllowExt.indexOf(filesExt) < 0 ) {
		    	 alert("이미지 파일을 올려주세요.");
		    	 $("#imgCk").val("");
		    } 

	  });
	

	$("#btnSysList").click(function () {
		$("#introUpdateForm").attr("action","/apple/co/intro/selectSysIntroList.do").submit();
	});
	

	$("#updateIntro").click(function () {
		var formDataObj = new Object();
		//html5 지원 여부 파악
		var formData = "";
		var formDataSize = 0;
		if (fn_html5Support() && fn_FormDataSupport("introUpdateForm")) {
			 // 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
			formData = new FormData($("#introUpdateForm")[0]);
			 
			for (key in formDataObj) {
				formData.append("file", formDataObj[key]);
				formDataSize += 1;
			}
		} else {
			formData = $("#introUpdateForm").serialize();
		}
		
		if(formDataSize == 0){
			formData = null;
		}
	    if (fn_html5Support() && fn_FormDataSupport("introUpdateForm")) {
			$("#introUpdateForm").ajaxSubmit({
				type : "post",
				formData : formData,
				url : "/apple/co/intro/updateIntroInfo.do",
				dataType: "json",
				cache: false,
	            contentType: false,
	            processData: false,
	            forceSync: false,
	    		success : function(result){
	    			if (result == "Y") {
			 			alert("완료되었습니다.");
				 		$("#introUpdateForm").attr("action","/apple/co/intro/selectIntroManage.do").submit();
				 		
			 		} else {
			 			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
			 		}
	    		},
	    		error : function(data){
	    			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	    		}
			});
		}else{
			$("#introUpdateForm").ajaxForm({
				type : "post",
				formData : formData,
				url : "/apple/co/intro/updateIntroInfo.do",
				dataType: "json",
				cache: false,
	            contentType: false,
	            processData: false,
	            forceSync: false,
	    		success : function(result){
	    			if (result == "Y") {
			 			alert("완료되었습니다.");
				 		$("#introUpdateForm").attr("action","/apple/co/intro/selectIntroManage.do").submit();
				 		
			 		} else {
			 			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
			 		}
	    		},
	    		error : function(data){
	    			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	    		}
			}).submit();
		}
	});

});


function fileDownload(fileId){ 
	$("#fileId").val(fileId);
	$("#introUpdateForm").attr('action','/apple/co/intro/downloadFile.do').submit();
}

</script>
<style>
.inputTxt{width:100%};
</style>
 <div class="warning mgt30"><p>이미지 또는 이미지에 사용된 폰트 등 저작권을 무단으로 사용할 경우,  <br>
    <span class="pc_red">저작권법에 의해 법적 조치</span> 저작권을 확인하고 업로드 하시길 바랍니다.</p>
</div>
<form name="introUpdateForm" id="introUpdateForm" method="post" enctype="multipart/form-data">
<input type="hidden" name="sysId" value="<c:out value="${introInfo.sysId}"/>">
<input type="hidden" name="imgAllowExt" id="imgAllowExt" value="<c:out value="${imgAllowExt}"/>">
<input type="hidden" name="fileId" id="fileId" value="">


<h4 class="tit1 mgt30">인트로 관리</h4>
<table class="detail_tb">
	<colgroup>
		<col style="width: 20%">
		<col style="width: 30%">
	</colgroup>
	<tbody>
	<tr >
			<th scope="row">메인 이미지  <span style="color:red">* 권장사이즈 640px*380px</span> </th>
			<td colspan="3">
			<c:if test="${introInfo.fileNm ne '' }">
			<a href="javascript:" onclick="fileDownload('<c:out value="${introInfo.imgId}')"/>"><c:out value="${introInfo.fileNm }"/></a> &nbsp;&nbsp;
			&nbsp;
			</c:if>
				 <input type="file" name="file" id="imgCk" value="">
			</td>
			
		</tr>	
		<tr >
			<th scope="row">1번 아이콘 타이틀 </th>
			<td>
				 <input  type="text" name="linkTitle1" class="inputTxt" id="linkTitle1" value="<c:out value="${introInfo.linkTitle1 }"/>">
			</td>
			<th scope="row">1번 아이콘 링크</th>
			<td>
				<input  type="text" name="link1" class="inputTxt" id="link1" value="<c:out value="${introInfo.link1}"/>">
			</td>
		</tr>	
		<tr >
			<th scope="row">2번 아이콘 타이틀 </th>
			<td>
				 <input  type="text" name="linkTitle2" class="inputTxt" id="linkTitle2" value="<c:out value="${introInfo.linkTitle2 }"/>">
			</td>
			<th scope="row">2번 아이콘 링크</th>
			<td>
				<input  type="text" name="link2" class="inputTxt" id="link2" value="<c:out value="${introInfo.link2}"/>">
			</td>
		</tr>	
		<tr >
			<th scope="row">3번 아이콘 타이틀 </th>
			<td>
				 <input  type="text" name="linkTitle3" class="inputTxt" id="linkTitle3" value="<c:out value="${introInfo.linkTitle3 }"/>">
			</td>
			<th scope="row">3번 아이콘 링크</th>
			<td>
				<input  type="text" name="link3" class="inputTxt" id="link3" value="<c:out value="${introInfo.link3}"/>">
			</td>
		</tr>	
		<tr >
			<th scope="row">4번 아이콘 타이틀 </th>
			<td>
				 <input  type="text" name="linkTitle4" class="inputTxt" id="linkTitle4" value="<c:out value="${introInfo.linkTitle4 }"/>">
			</td>
			<th scope="row">4번 아이콘 링크</th>
			<td>
				<input  type="text" name="link4" class="inputTxt" id="link4" value="<c:out value="${introInfo.link4}"/>">
			</td>
		</tr>	
		<tr >
			<th scope="row">5번 아이콘 타이틀 </th>
			<td>
				 <input  type="text" name="linkTitle5" class="inputTxt" id="linkTitle5" value="<c:out value="${introInfo.linkTitle5 }"/>">
			</td>
			<th scope="row">5번 아이콘 링크</th>
			<td>
				<input  type="text" name="link5" class="inputTxt" id="link5" value="<c:out value="${introInfo.link5}"/>">
			</td>
		</tr>	
		<tr >
			<th scope="row">6번 아이콘 타이틀 </th>
			<td>
				 <input  type="text" name="linkTitle6" class="inputTxt" id="linkTitle6" value="<c:out value="${introInfo.linkTitle6 }"/>">
			</td>
			<th scope="row">6번 아이콘 링크</th>
			<td>
				<input  type="text" name="link6" class="inputTxt" id="link6" value="<c:out value="${introInfo.link6}"/>">
			</td>
		</tr>	
			
			
		
	</tbody>
</table>
</form>

<div class="ac mgt10">
	<button class="btn btn_blue" id="updateIntro"  type="button" title="수정">수정</button>
</div>
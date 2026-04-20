<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx}" />
<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
</jsp:scriptlet>

<script type="text/javascript" src="/js/sch/sc/jquery.uploadfile.js"></script>
<link type="text/css" rel="stylesheet" href="/js/sch/sc/uploadfile.css"/>
<link type="text/css" rel="stylesheet" href="/js/sch/sc/uploadfile.custom.css"/>
<script type="text/javascript" src="/js/sch/fileUpload.js"></script>
<style>
.filebox input[type="file"] { position: absolute; width: 1px; height: 1px; padding: 0; margin: -1px; overflow: hidden; clip:rect(0,0,0,0); border: 0; } .filebox label { display: inline-block; padding: .5em .75em; color: #999; font-size: inherit; line-height: normal; vertical-align: middle; background-color: #fdfdfd; cursor: pointer; border: 1px solid #ebebeb; border-bottom-color: #e2e2e2; border-radius: .25em; } /* named upload */ .filebox .upload-name { display: inline-block; padding: .5em .75em; /* label의 패딩값과 일치 */ font-size: inherit; font-family: inherit; line-height: normal; vertical-align: middle; background-color: #f5f5f5; border: 1px solid #ebebeb; border-bottom-color: #e2e2e2; border-radius: .25em; -webkit-appearance: none; /* 네이티브 외형 감추기 */ -moz-appearance: none; appearance: none; } 
</style>
<script>

$(document).ready(function(){
  var fileTarget = $('.filebox .upload-hidden');

    fileTarget.on('change', function(){
        if(window.FileReader){
            var filename = $(this)[0].files[0].name;
        } else {
            var filename = $(this).val().split('/').pop().split('\\').pop();
        }

        $(this).siblings('.upload-name').val(filename);
    });
}); 




//댓글등록버튼 액션
function goAnswerIns(){

	var formDataObj = new Object();

	//html5 지원 여부 파악
	var formData = "";
	var formDataSize = 0;
	if (fn_html5Support() && fn_FormDataSupport("dataScForm")) {
		 // 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
		formData = new FormData($("#dataScForm")[0]);
		 
		for (key in formDataObj) {
			formData.append("file", formDataObj[key]);
			formDataSize += 1;
		}
	} else {
		formData = $("#dataScForm").serialize();
	}
	
	if(formDataSize == 0){
		formData = null;
	}

	if ($("#textArea").valueEmpty()) {
		alert("댓글내용을 입력해주세요.");
		$("#textArea").focus();
		return;
	}	
	
	//$("#answerSj").val($("#textArea").val());
	$("#fileUpload").attr("name","file");

	if (!confirm("등록하시겠습니까?")){
		return;
	}
	
	

	if (fn_html5Support() && fn_FormDataSupport("dataScForm")) {
		$("#dataScForm").ajaxSubmit({
			type : "post",
			formData : formData,
			url: "/${ctx}/sc/dataSchdul/AnswerIns.do",
			dataType: "json",
			cache: false,
			contentType: false,
			processData: false,
			forceSync: false,
			success : function(data){
				alert("등록되었습니다");
				window.location.reload();
			},
			error : function(data){
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	}else{
		$("#dataScForm").ajaxForm({
			type : "post",
			formData : formData,
			url: "/${ctx}/sc/dataSchdul/ins.do",
			dataType: "json",
			cache: false,
			contentType: false,
			processData: false,
			forceSync: false,
			success : function(data){
				window.location.reload();
			},
			error : function(data){
				alert("등록되었습니다");
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		}).submit();
	}
}

//댓글 삭제&수정
function goAnswerUpDel(reqType,reqSeq){

	var formDataObj = new Object();

	//html5 지원 여부 파악
	var formData = "";
	var formDataSize = 0;
	if (fn_html5Support() && fn_FormDataSupport("dataScForm")) {
		 // 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
		formData = new FormData($("#dataScForm")[0]);
		 
		for (key in formDataObj) {
			formData.append("file", formDataObj[key]);
			formDataSize += 1;
		}
	} else {
		formData = $("#dataScForm").serialize();
	}
	
	if(formDataSize == 0){
		formData = null;
	}

	//$("#answerSj").val($("#textArea").val());
	$("#fileUpload_"+reqSeq+"").attr("name","file");
	
	var msg = "";
	$("#checkType").val(reqType);
	$("#answerSeq").val(reqSeq);
	if(reqType == "UP"){
		msg = "댓글을 수정하시겠습니까?";
	}else{
		msg = "댓글을 삭제하시겠습니까?";
	}

	if (!confirm(msg)){
		return;
	}

	if (fn_html5Support() && fn_FormDataSupport("dataScForm")) {
		$("#dataScForm").ajaxSubmit({
			type : "post",
			formData : formData,
			url: "/${ctx}/sc/dataSchdul/AnswerUpDel.do",
			dataType: "json",
			cache: false,
			contentType: false,
			processData: false,
			forceSync: false,
			success : function(data){
				window.location.reload();
			},
			error : function(data){
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	}else{
		$("#dataScForm").ajaxForm({
			type : "post",
			formData : formData,
			url: "/${ctx}/sc/dataSchdul/AnswerUpDel.do",
			dataType: "json",
			cache: false,
			contentType: false,
			processData: false,
			forceSync: false,
			success : function(data){
				window.location.reload();
			},
			error : function(data){
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		}).submit();
	}
}


//댓글 파일 삭제
function AnswerFileDel(answerFileSeq){
	

	var form_data = {
		answerFileSeq: answerFileSeq
	};
	$.ajax ({
	  type: 'post', // POST 로 전송
	  dataType: 'json', // JSON 타입이 아닐경우 제거
	  url: '/<c:out value="${ctx}"/>/sc/dataSchdul/AnswerFileDelete.do', // 호출 URL
	  data: form_data, 
	  success:function(data){
	   window.location.reload();
	  },
	  error:function(e) {
		alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	  }
	});
}

//삭제
function goDel(){
	var dataId = $('#dataId').val();
	var dataSeq = $('#dataSeq').val();
	
	var form_data = {
		dataId: dataId,
		dataSeq: dataSeq,
	};

	if (!confirm("삭제하시겠습니까?")){
		return;
	}

	$.ajax ({
	  type: 'post', // POST 로 전송
	  dataType: 'json', // JSON 타입이 아닐경우 제거
	  url: '/<c:out value="${ctx}"/>/sc/dataSchdul/del.do', // 호출 URL
	  data: form_data,
	  success:function(data){
	   alert("삭제되었습니다.");
	   location.href="/${ctx}/sc/dataSchdul/calList.do?dataId="+data.dataId+"&mi="+data.dataId;
	  },
	  error:function(e) {
		alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	  }
	});
}

// 다운로드
function goDownload(){
	$("#dataScForm").attr("action","/<c:out value="${ctx}"/>/sc/dataSchdul/dwldData.do").submit();
}

</script>



<div class="board_box">
<form name="dataScForm" id="dataScForm" method="post" enctype="multipart/form-data">
<input type="hidden" id = "dataId" name = "dataId" value = "<c:out value="${ViewInfo.dataId }"/>" />
<input type="hidden" id = "dataSeq" name = "dataSeq" value = "<c:out value="${ViewInfo.dataSeq }"/>"/>
<input type="hidden" id = "mi" name = "mi" value = "<c:out value="${mi }"/>">
<input type="hidden" id = "checkType" name="checkType" />
<input type="hidden" id = "answerSeq" name="answerSeq" />
			<!-- 게시글 -->
			<div class="board-view">
				<h3 class="board_view_tit"><c:out value="${ViewInfo.dataSj}"/></h3><!-- 공지글일 경우에 icon_noti.png 이미지가 들어갑니다. -->
				<ul class="view_data">
					<li><span>작성자</span><c:out value="${ViewInfo.dataRegNm}"/></li>
					<li><span>등록일</span><c:out value="${ViewInfo.regDt}"/></li>
					<li><span>조회수</span><c:out value="${ViewInfo.dataCount}"/></li>
				</ul>
				<ul class="view_data2">
					<li><span>첨부파일</span>
					<c:forEach var="viewFile" items="${ViewFile }">
					<a href="/<c:out value="${ctx}"/>/sc/dataSchdul/fileDownload.do?fileKey=<c:out value="${viewFile.dataFileSeq}"/>&fileType=A"><c:out value="${viewFile.dataFileNm}"/></a>
					</c:forEach>
					</li>
				</ul>

				<div class="view_con">
					<c:out value="${dataCn }" escapeXml = "false"/>
					<!-- 댓글영역 -->
					<div class="board_reply">
							<p class="reply_info">총 <strong>${fn:length(answeList)}개</strong>의 댓글이 있습니다. <!-- <span>로그인 후 작성이 가능하며 욕설, 상업적인 내용, 특정사안을 비방하는 내용 등은 예고 없이 삭제될 수 있습니다.</span> --></p>
							<!-- 댓글 입력 -->
							<div class="reply_write">
								<textarea name="answerSj" id="textArea" title="댓글 입력" class="txtArea"></textarea>
								<div class="filebox bs3-primary">
									<input class="upload-name" value="파일선택" disabled="disabled">
									<label for="fileUpload">업로드</label> 
								  <input type="file" id="fileUpload" name="fileUpload" class="upload-hidden"> 
								</div>

								<a href="javascript:" onclick="goAnswerIns();">댓글달기</a>
							</div>
							<!-- //댓글 입력 -->

							<ul>
								<c:forEach var="list" items="${answeList }">
								<li>
									<p class="data"><c:out value="${list.answerRegNm}"/> <span><c:out value="${list.answerRegDt}"/></span></p>
									<c:if test="${list.answerFileNm != null}">
										<p>첨부파일 : <a href="/<c:out value="${ctx}"/>/sc/dataSchdul/fileDownload.do?fileKey=<c:out value="${list.answerFileSeq}"/>&fileType=B"><c:out value="${list.answerFileNm}"/>&nbsp;&nbsp;</a>
										<c:if test="${sessionScope[loginInfo].mberId == list.answerRegId}">
										<a href="javascript:" onclick="AnswerFileDel('<c:out value='${list.answerFileSeq}'/>');"><span class="btn_S btn_red">파일삭제</span><a/></p>
										</c:if>
									</c:if>

									<c:if test="${sessionScope[loginInfo].mberId == '' || sessionScope[loginInfo].mberId != list.answerRegId}">
										<div class="reply_con">
										${fn:replace(list.answerSj , crlf, '</br>' )}
										</div>
									</c:if>
									<c:if test="${sessionScope[loginInfo].mberId == list.answerRegId}">
									<div class="reply_write">
										<textarea name="content_<c:out value="${list.answerSeq}"/>" title="댓글 입력" class="txtArea" style="width:114%"><c:out value="${list.answerSj}"/></textarea>
									</div>
									<a href="javascript:" onclick="goAnswerUpDel('UP','<c:out value='${list.answerSeq}'/>');" class="btn_reply re_modi">수정</a><a href="javascript:" onclick="goAnswerUpDel('DEL','<c:out value='${list.answerSeq}'/>');"class="btn_reply re_del">삭제</a>
										
									<c:if test="${list.answerFileNm == null}">
										<div class="filebox bs3-primary">
											<input class="upload-name" value="파일선택" disabled="disabled">
											<label for="fileUpload_<c:out value="${list.answerSeq}"/>">업로드</label> 
										  <input type="file" id="fileUpload_<c:out value="${list.answerSeq}"/>" name="fileUpload_<c:out value="${list.answerSeq}"/>" class="upload-hidden"> 
										</div>
									</c:if>
									</c:if>	
									
								</li>
								</c:forEach>

							</ul>
					</div>
					<!-- //댓글영역 -->
				</div>

				<div class="board_btn ar mgt15 mgb15">
					<%-- <c:if test="${manageYn eq 'Y' }">
						<a href="javascript:" class="green" onclick="goDownload();">다운로드</a>
					</c:if> --%>
					<c:if test="${(not empty userInfo && userInfo.mberId eq ViewInfo.dataRegId) || manageYn eq 'Y'}">
						<a href="javascript:" class="green" onclick="goDownload();">다운로드</a>
						<a href="javascript:" class="red" onclick="goDel();">삭제</a>
						<a href="/<c:out value="${ctx}"/>/sc/dataSchdul/Fmodify.do?dataId=<c:out value="${ViewInfo.dataId }"/>&dataSeq=<c:out value="${ViewInfo.dataSeq }"/>&mi=<c:out value="${mi }"/>" class="blue">수정</a>
					</c:if>
					<a href="/<c:out value="${ctx}"/>/sc/dataSchdul/calList.do?dataId=${ViewInfo.dataId }&mi=<c:out value="${mi }"/>">목록</a>
				</div>

			</div>
			<!-- //게시글 -->
		</div>
</form>
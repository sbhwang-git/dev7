<%@page import="java.util.List"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.Random"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
    pageContext.setAttribute("sp", " ");
</jsp:scriptlet>

<%
Random random = new Random(); 
int num = random.nextInt(10); 
List radmonNumList = new ArrayList();
for(int i=0; i<4;i++){
	num = random.nextInt(10); 
	radmonNumList.add(i,num);
}
request.setAttribute("radmonNumList", radmonNumList);
%>

<!-- synap 뷰어 로직 -->
<c:import url="/WEB-INF/jsp/nfu/sch/co/na/synapView.jsp" />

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
<link href="/css/sch/web/common/common_style.css" rel="stylesheet"/>
<script type="text/javascript" src="/js/sch/co/cv/template/jquery.min.js"></script>
<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
<script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
<script type="text/javascript" src="/js/sch/common.js"></script>
<script src="/js/sch/fileUpload.js"></script>
<style type="text/css">
.fileDiv{bottom:20px;padding-left: 75%;padding-top: 0%; }
.fileDiv p{font-size: 15px;line-height: 25px;}
.fileDiv a {color:#fff;} 
</style>
<script>
$(document).ready(function() {	

    $('.nttUpdatePage').click(function(){
        $('#nttViewForm').attr('action','/<c:out value="${ctx}"/>/na/ntt/updateNttPage.do').submit();
     });
    $("#answerFileUpload").change(function () {
		var fileCk =$(this).val();
		if (fileCk != ""){
			$("#fileCk").val("Y");
		}else{
			$("#fileCk").val("N");
		}
	
	  });
    $(".reply").on("change",".answerFile" ,function () {
  	  
  		var fileCk =$(this).val();
  		var data = $(this).attr("data-id");
  		if (fileCk != ""){
  			$("#fileCk"+data).val("Y");
  		}else{
  			$("#fileCk"+data).val("N");
  		}
  	
  	  });
     
    /* 비밀댓글 추가 */
	var secretAnswerAt = "<span>&nbsp;   비밀댓글 사용    <input type='checkbox' id='secretAnswerAt' name='secretAnswerAt' value='N' /></span>&nbsp; &nbsp;<span> &nbsp;  &nbsp; &nbsp; 첨부파일 : <input type='file' name='file' id='answerFileUpload' class='answerFileUpload' value=''/><input type='hidden' id ='fileCk' name='fileCk' value='N'></span>"
	$("p[class=info]").append(secretAnswerAt);
	 $("input:checkbox[id=secretAnswerAt]").change(function() {
	 	if($("#secretAnswerAt").is(":checked")){
	 		$(this).val("Y");
	 	}else{
	 		$(this).val("N");
	 	}
	 });
	 $("input:checkbox[class=updateSecretAnswerAt]").change(function() {
		 	if($(".updateSecretAnswerAt").is(":checked")){
		 		$(this).val("Y");
		 	}else{
		 		$(this).val("N");
		 	}
		 });
	/*//비밀댓글 추가 */
	
    
    $('.nttDelete').click(function(){
		 <%--var manageYn = "${manageYn}";
		 var nttDtrn = $("#nttDtrn").val();--%>
   	 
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
        if (fn_html5Support() && fn_FormDataSupport("nttViewForm")) {
           // 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
           formData = new FormData($("#nttViewForm")[0]);
        }else{
           formData = $("#nttViewForm").serialize();
        }
        
        if (fn_html5Support() && fn_FormDataSupport("nttViewForm")) {
           $("#nttViewForm").ajaxSubmit({
              formData : formData,
                 url: "/<c:out value="${ctx}"/>/na/ntt/deleteNttInfo.do",
                 dataType: "json",
                 async: true,
                 success: function(responseText, statusText){
                    alert('게시물이 삭제되었습니다.');
                    opener.parent.location.href = "/${ctx}/na/ntt/selectNttList.do?clasHmpgId=${clasHmpgId}&clasTmplatId=${clasTmplatId}&bbsId=${RQbbsId}&Arim=Y";
                	location.href="javascript:window.close();";
                 },error : function(responseText, statusText){
						msg = "게시물 삭제가 일시적으로 원활하지 않아 처리되지 않았습니다."
				    		+"\n다시 한번 삭제해주시기 바랍니다.";
						privateInfoLimit(responseText.resultAt,msg);
					    $("#nttDeleteAt").val("N");
              	} 
             });
        }else{
           $("#nttViewForm").ajaxForm({
              formData : formData,
                 url: "/<c:out value="${ctx}"/>/na/ntt/deleteNttInfo.do",
                 dataType: "json",
                 async: true,
                  success : function(responseText, statusText){
                     alert('게시물이 삭제되었습니다.');
                     opener.parent.location.href = "/${ctx}/na/ntt/selectNttList.do?clasHmpgId=${clasHmpgId}&clasTmplatId=${clasTmplatId}&bbsId=${RQbbsId}&Arim=Y";
                  	 location.href="javascript:window.close();";
                 },error : function(responseText, statusText){
						msg = "게시물 삭제가 일시적으로 원활하지 않아 처리되지 않았습니다."
				    		+"\n다시 한번 삭제해주시기 바랍니다.";
						privateInfoLimit(responseText.resultAt,msg);
					    $("#nttDeleteAt").val("N");
              }
                 
           }).submit();
        }
     })
    
	
	//html5 지원 여부 파악
    var formData = "";
    if (fn_html5Support() && fn_FormDataSupport("answerForm")) {
       // 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
       formData = new FormData($("#answerForm")[0]);
    }else{
       formData = $("#answerForm").serialize();
    }
	
	/* 댓글 등록 */
	$('.insertAnswer').click(function(){
		
		//html5 지원 여부 파악
	    var formData = "";
	    if (fn_html5Support() && fn_FormDataSupport("answerForm")) {
	       // 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
	       formData = new FormData($("#answerForm")[0]);
	    }else{
	       formData = $("#answerForm").serialize();
	    }
 		if($("#captcha").valueEmpty()){
	    	alert("스팸방지용 확인 문자를 입력하여 주십시오.");
	    	$("#captcha").focus();
	    	return;
	    }
		if($("#randomAll").val() != $("#captcha").val()){
	    	alert("스팸방지용 확인 문자가 일치하지 않습니다.");
	    	$("#captcha").focus();
	    	return;
	    }
		
		var fileCk = $("#fileCk").val();
		if(fileCk =="Y"){
    	 var fileSize = document.getElementById("answerFileUpload").files[0].size;
    	 var fileMaxSize = 50 * 1024 * 1024;
	     if(fileSize > fileMaxSize){
	    	  alert("댓글 첨부파일의 용량이 50MB를 초과 했습니다.");
	    	  return;
	      } 
		}
		
		if($("#answerCn").valueEmpty()) {
	          alert("내용을 입력해주세요.");
	          $("#answerCn").focus();
	          return;
	      }
	    if(!confirm('댓글을 등록하시겠습니까?')){
	       return;
	    }
	    $("#answerForm").ajaxSubmit({
	       formData : formData,
	          url: "/<c:out value="${ctx}"/>/na/ntt/insertNttAnswer.do",
	          dataType: "json",
	          async: true,
	          success: function(responseText, statusText){
	        	  if(responseText.resultAt == 'answerFileError') {
               	   alert('첨부 할 수 없는 파일형식입니다.');
                  }else {	        	  
	             alert('댓글이 등록되었습니다.');
	             location.href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${RQnttInfo.nttSn}"/>${selHmpgId}";
                  }
	          }
	      });
	 });
	
	/* 댓글 수정 */
	$(document).on("click",".updateAnswer",function(){
		 var updateform = '#answerUpdtForm'+$(this).attr('data-id');
        if($('#answerCn'+$(this).attr('data-id')).valueEmpty()) {
              alert("내용을 입력해주세요.");
              $('#answerCn'+$(this).attr('data-id')).focus();
              return;
          }
        if(!confirm('댓글을 수정하시겠습니까?')){
           return;
        }
        var data = $(this).attr('data-id');
	      //파일 용량 체크
	      var fileCk = $("#fileCk"+data).val();
	      
	      if(fileCk == "Y"){
	      var fileSize = document.getElementById("answerFileUpload"+$(this).attr('data-id')).files[0].size;
	      var fileMaxSize = 50 * 1024 * 1024;
	      if(fileSize > fileMaxSize){
	    	  
	    	  alert("댓글 첨부파일의 용량이 50MB를 초과 했습니다.");
	    	  return;
	      }
	      }
        $('#answerSn').val($(this).attr('data-id'));
        $('#updtAnswerCn').val($('#answerCn'+$(this).attr('data-id')).val());
        var hiddenType = $('.hiddenType').clone(true);
        
        $(updateform).append(hiddenType);
        $(updateform).ajaxSubmit({
              url: "/<c:out value="${ctx}"/>/na/ntt/updateNttAnswer.do",
              dataType: "json",
              async: true,
              success: function(responseText, statusText){
                 if(responseText.resultAt == 'X'){
                    alert('댓글을 수정할 권한이 없습니다.');
                 } else if(responseText.resultAt == 'answerFileError') {
              	   alert('첨부 할 수 없는 파일형식입니다.');
                 } else {
                    alert('댓글이 수정되었습니다.');
                    location.href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${RQnttInfo.nttSn}"/>${selHmpgId}";
                 }
              }
          });
     });
	
	/* 댓글 삭제 */
    $('.answerDelete').click(function(){
        if(!confirm('댓글을 삭제하시겠습니까?')){
           return;
        }
        $('#answerSn').val($(this).attr('data-id'));
        $("#answerForm").ajaxSubmit({
              url: "/<c:out value="${ctx}"/>/na/ntt/deleteNttAnswer.do",
              dataType: "json",
              async: true,
              success: function(responseText, statusText){
                 alert('댓글이 삭제되었습니다.');
                 location.href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${RQnttInfo.nttSn}"/>${selHmpgId}";
              }
          });
     })
     
     //댓글수정 취소
     $(document).on("click",".answerCancel",function(){
         $('#replyUpdt'+$(this).attr('data-id')).hide();
         $('#replyView'+$(this).attr('data-id')).show();
      });
      
	
	
	
	  //댓글 수정
      $(document).on("click",".answerUpadteMode",function(){
         $('#replyView'+$(this).attr('data-id')).hide();
         $('#replyUpdt'+$(this).attr('data-id')).show();
         if($('#replyUpdt'+$(this).attr('data-id')+' .updateSecretAnswerAt').val() == 'Y'){
        	 $('#replyUpdt'+$(this).attr('data-id')+' input:checkbox[class=updateSecretAnswerAt]').prop("checked", true)
         }
      });
     
      //닫기
      $(document).on("click",".closeAction",function(){
    		opener.parent.location.href = "/${ctx}/na/ntt/selectNttList.do?clasHmpgId=${clasHmpgId}&clasTmplatId=${clasTmplatId}&bbsId=${RQbbsId}&Arim=Y";
    	 	location.href="javascript:window.close();";
      });
     
    
});


function answerFileDelete(answerSn) {
	   var sysId = "<c:out value="${ctx}"/>";
	   if(!confirm("파일을 삭제 하시겠습니까?")) return;
	   $.ajax({
        type : "post",
        url : "/common/answerFileDelete.do",
        data :{
     	   answerSn : answerSn,
     	   sysId : sysId
       },
        dataType : "json",
        success : function(data) {
     	   var fileUpload = "<span> 첨부파일 : <input type='file' name='file' id='answerFileUpload"+answerSn+"' class='answerFileUpload"+answerSn+" answerFile' data-id='"+answerSn+"' value=''/></span>"
     	   $("#fl"+answerSn).empty();
     	   $("#fl"+answerSn).append(fileUpload);
        },
        error : function(data) {
           alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
        }    
     });   
};
 
</script>

</head>
<body>
<div id="wrap">
    <div class="container">
        <div class="con_box"> 
            <!-- 알림판 칠판-->
              <fieldset>
            <div class="blackboard">
                <div class="board_box">
                    <form name="nttViewForm" id="nttViewForm" method="post" >
                    <input type="hidden" id="nttDeleteAt" value="N" />
                    <input type="hidden" name="clasHmpgId" value="${clasHmpgId}" />
                    <input type="hidden" name="clubHmpgId" value="${clubHmpgId}" />
                    <input type="hidden" name="bbsId" value="<c:out value="${RQbbsId }"/>"/>
                    <input type="hidden" name="bbsPrpos" value="<c:out value="${RQbbsInfo.bbsPrpos }"/>"/>
                    <input type="hidden" name="nttSn" value="<c:out value="${RQnttInfo.nttSn }"/>" />
                    <input type="hidden" name="nttSttus" value=""/>
                    <c:if test = "${RQbbsInfo.replyAt == 'Y' }">
                    <input type="hidden" name="upperNttSn" value="<c:out value="${RQnttInfo.nttSn }"/>"/>
                    </c:if>
                    <input type="hidden" name="replyAt" value="<c:out value="${RQnttInfo.replyAt }"/>" />
                        
                    <dl class="boardDl">
                        <span class="googleTranslation"><c:import url="/sub/sch/common/homepageTranslationPage.jsp" /></span>
                        <dt><span class="icon">${RQnttInfo.nttSj }</span></dt>
                        <dd class="nttCnDd">
                            <ul>
                                <li style="line-height:2em">
                                <c:if test="${RQbbsInfo.bbsTy eq 'NORMAL' && RQnttInfo.imgflAt eq 'Y' && RQnttInfo.imgflLc eq 'U'}">
                                    <c:if test="${!empty RQnttFileList}">																									
										<c:forEach var="file" items="${RQnttFileList }">
										<c:if test="${file.fileTy eq 'img'}">
										<div class="pic_box mgb15">	
												<img src="${file.flpth}" alt="${file.fileNm }" onerror="this.src='/images/sch/co/na/noImg.gif'" class="tempimg"/>
										</div>	
										</c:if>
										</c:forEach>	
									</c:if>
                                </c:if>
										<c:if test="${RQnttInfo.editUseAt eq null || RQnttInfo.editUseAt eq 'Y'}">
                                    		<c:out value="${nttInfoCn }" escapeXml = "false"/>
                                    	</c:if>
                                  <c:if test="${RQnttInfo.editUseAt eq 'N'}">
                                <c:set var="nttInfoCn" value="${fn:replace(fn:replace(nttInfoCn , lf, '<br/>'), sp, '&nbsp')}"/>
                                <c:out value="${nttInfoCn }" escapeXml = "false"/>
                                </c:if>
                                
                                
                               
                                <c:if test="${RQbbsInfo.bbsTy eq 'NORMAL' && RQnttInfo.imgflAt eq 'Y' && RQnttInfo.imgflLc eq 'D'}">
						  		<p class="mgt10"/>
                                    <c:if test="${!empty RQnttFileList}">																									
										<c:forEach var="file" items="${RQnttFileList }">
										<c:if test="${file.fileTy eq 'img'}">
										<div class="pic_box mgb15">	
											<img src="${file.flpth}" alt="${file.fileNm }" onerror="this.src='/images/sch/co/na/noImg.gif'" class="tempimg"/>
										</div>	
										</c:if>
										</c:forEach>	
									</c:if>	
                                </c:if>
                                </li>
                            </ul>
                            <div <c:if test="${RQbbsInfo.fileMxmCo eq '0' || empty RQnttFileList}">style="display: none;"</c:if> class="fileDiv">
                            <p>첨부파일&nbsp;&nbsp;&nbsp;</p>
	                                   <c:forEach var="file" items="${RQnttFileList }">
	                                    <p style="margin-left: 10px;">
	                                    	<c:choose>
												<c:when test="${file.extsn=='xls' || file.extsn=='xlsx'}"><img src="/images/sch/co/na/file_excel.gif" alt="파일아이콘"/></c:when>
												<c:when test="${file.extsn=='doc' || file.extsn=='docx'}"><img src="/images/sch/co/na/file_word.gif" alt="파일아이콘"/></c:when>
												<c:when test="${file.extsn=='ppt' || file.extsn=='pptx'}"><img src="/images/sch/co/na/file_ppt.gif" alt="파일아이콘"/></c:when>
												<c:when test="${file.extsn=='hwp'}"><img src="/images/sch/co/na/file_hwp.gif" alt="파일아이콘"/></c:when>
												<c:when test="${file.extsn=='gif' || file.extsn=='GIF'}"><img src="/images/sch/co/na/file_gif.gif" alt="파일아이콘"/></c:when>
												<c:when test="${file.extsn=='jpg' || file.extsn=='JPG'}"><img src="/images/sch/co/na/file_jpg.gif" alt="파일아이콘"/></c:when>
												<c:when test="${file.extsn=='png' || file.extsn=='PNG'}"><img src="/images/sch/co/na/file_png.gif" alt="파일아이콘"/></c:when>
												<c:when test="${file.extsn=='txt'}"><img src="/images/sch/co/na/file_nm.gif" alt="파일아이콘"/></c:when>
												<c:when test="${file.extsn=='pdf'}"><img src="/images/sch/co/na/file_pdf.gif" alt="파일아이콘"/></c:when>
												<c:when test="${file.extsn=='mp4' || file.extsn=='wav' || file.extsn=='wmv'}"><img src="/images/sch/co/na/file_movie.gif" alt="파일아이콘"/></c:when>
												<c:when test="${file.extsn=='zip'}"><img src="/images/sch/co/na/file_zip.gif" alt="파일아이콘"/></c:when>
	                             			    <c:otherwise><img src="/images/sch/co/na/down_icon.gif" alt="파일아이콘"/></c:otherwise>
	                             			</c:choose>
	                             			<a href="/common/nttFileDownload.do?fileKey=<c:out value="${file.dwldUrl }"/>">
											   &nbsp;<c:out value="${file.fileNm }"/>&nbsp;&nbsp;<strong>(다운로드 : <c:out value="${file.dwldCo }"/>회)</strong>
		                                    </a>
                                      		&nbsp;
                                      		<a href="javascript:fileView('<c:out value="${file.dwldUrl}"/>', '<c:out value="${ctx}"/>')" 
                                      		   class=" common_padding_px_0 bgNone common_color_white" 
                                      		   title="${file.fileNm} 바로보기(새창)" 
                                      		   target="_self"
                                   		   	>
                                   		   		<strong>[바로보기]</strong>
                                		   	</a>
	                                    </p>
	                                   </c:forEach>
                            </div>
                        </dd>
                    </dl>
                    </form>
                    <img class="img" src="/images/sch/co/cv/com/img_blackboard.png"> </div>
            </div>
            <p class="line"></p>
            <div class="btn_st fr mgt20"> 
            	<a title="닫기" href="javascript:" class="closeAction">창닫기</a>
         	    <c:if test="${updtYn eq 'Y' && (registPdResultCheck eq 'Y' || authorAt eq 'Y' || manageYn eq 'Y' || timeCheck eq 'Y')}">
                	<a href="javascript:" title="수정" class="blue nttUpdatePage">수정</a>
                </c:if>
                <c:if test="${deleteYn eq 'Y' && (registPdResultCheck eq 'Y' || authorAt eq 'Y' || manageYn eq 'Y')}">
                	<a href="javascript:" title="삭제" class="red nttDelete">삭제</a>
                </c:if>
           	</div>
<!--            	해당 id에 append후 댓글리스트 표시 -->
           	<div class="comment_form_list">
	            <c:if test="${!empty RQanswerList }">
	            <ul id="replyList">
	               <c:forEach var="rep" items="${RQanswerList }" varStatus="status">
	               <li id="replyView<c:out value="${rep.answerSn }"/>">
	                  <dl>
	                  <dt>
	                  
	                  <c:choose>
                                       	<c:when test="${rep.secretAt eq 'Y'}">
                                       	 	<c:choose>
			                                	<c:when test="${superAuth eq 'Y' || homeAdminAuth eq 'Y' || rep.secretAnswerAccessCheck eq 'Y' || bbsAnswerManageCheck eq 'Y' }"><%-- 총관리자 /본인 댓글/게시판관리자 --%>
			                                    	[비밀글]<c:out value="${rep.answerRegNm }"/>
			                                    	 	
			                                    </c:when>
			                                    <c:otherwise>
			                                    	***
			                                    </c:otherwise>
			                             	</c:choose>
                                       ${rep.answerRegDt }
                                       	</c:when>
                                       	<c:otherwise>
                                      <c:out value="${rep.answerRegNm }"/>
                                    ${rep.answerRegDt }
                                       	</c:otherwise>
	                                   </c:choose>
	                  
	                  
	                  <c:if test="${rep.fileNm ne null &&  rep.fileNm ne ''}">
	                                    <c:choose>
					                                   	<c:when test="${rep.secretAt eq 'Y'}">
					                                   	<c:if test="${superAuth eq 'Y' || homeAdminAuth eq 'Y' || rep.secretAnswerAccessCheck eq 'Y' || bbsAnswerManageCheck eq 'Y' }"><%-- 총관리자 /본인 댓글/게시판관리자 --%>
					                                   &nbsp;<a href='/common/answerFileDownload.do?dwldUrl=${rep.dwldUrl}'>첨부파일 : ${rep.fileNm}</a>
					                                   </c:if>
					                                   </c:when>
					                                   <c:otherwise>
					                                   &nbsp;<a href='/common/answerFileDownload.do?dwldUrl=${rep.dwldUrl}'>첨부파일 : ${rep.fileNm}</a>
					                                   </c:otherwise>
					                                   
					                                   </c:choose> 
	                                   </c:if>
	                  
	                  <dd> 
	                  <c:choose>
	                                          	<c:when test="${rep.secretAt eq 'Y'}">
	                                          		<span >
			                                          	<c:choose>
			                                          		<c:when test="${superAuth eq 'Y' || homeAdminAuth eq 'Y'|| rep.secretAnswerAccessCheck eq 'Y' || bbsAnswerManageCheck eq 'Y' }"><%-- 총관리자 /본인 댓글/게시판관리자 --%>
			                                          			[비밀글]${fn:replace(fn:replace(rep.answerCn , lf, "<br/>"), sp, "&nbsp")}
			                                          		</c:when>
			                                          		<c:otherwise>
			                                          			[비밀글입니다.]
			                                          		</c:otherwise>
			                                          	</c:choose>
		                                          	</span>
	                                          	</c:when>
	                                          	<c:otherwise>
	                                            	${fn:replace(fn:replace(rep.answerCn , lf, "<br/>"), sp, "&nbsp")}
	                                          	</c:otherwise>
	                                          </c:choose>
	                  
	                  
	                     <c:if test="${manageYn eq 'Y' || RQmberId eq rep.answerRegId }">
	                     <div class="btn_st fr mgt20">
	                        <a href="#" class="answerUpadteMode mini blue" data-id="<c:out value="${rep.answerSn }"/>">수정</a>
	                        <a href="#" class="answerDelete mini red" data-id="<c:out value="${rep.answerSn }"/>">삭제</a>
	                     </div>
	                     </c:if>
	                  </dd>
	                  </dl>
	               </li>
	               <li class="reply" id="replyUpdt<c:out value="${rep.answerSn }"/>" style="display:none;">
	                <form id="answerUpdtForm<c:out value="${rep.answerSn }"/>" name="answerUpdtForm<c:out value="${rep.answerSn }"/>" enctype="multipart/form-data" method="post">
                                      <dl>
	                  	<dt><c:out value="${rep.answerRegNm }"/><span>"${rep.answerRegDt }"</span></dt>
	                  	<dd>
                                       		&nbsp; 비밀댓글  <input type='checkbox' class='updateSecretAnswerAt' name='updateSecretAnswerAt' value='${rep.secretAt}' />
                                       		<input type="hidden" id ="fileCk${rep.answerSn }" name="fileCk" value="N">
                                       		<c:choose>
                                       			<c:when test="${rep.fileNm eq null && rep.fileNm ne ''}">
                                       				&nbsp; <span> 첨부파일등록 : <input type='file' name='file' id='answerFileUpload<c:out value="${rep.answerSn }"/>' class='answerFileUpload answerFile' value=''/></span>
                                       			</c:when>
                                       			<c:otherwise>
                                       				<span id="fl${rep.answerSn }"> 첨부파일 : ${rep.fileNm} &nbsp;<a id="fldwnld${rep.answerSn }" href="javascript:answerFileDelete(${rep.answerSn })"><img alt="댓글 첨부파일 삭제" src="/images/sch/com/fm/delete.png" style="width:15px;height:15px;"></a></span>
                                       			</c:otherwise>
                                       		</c:choose>
                                       		
                                      <textarea name="answerCn${rep.answerSn }" id="answerCn<c:out value="${rep.answerSn }"/>" style="width: 90%;">${rep.answerCn}</textarea>
		                    <div class="btn_st fr mgt20">
		                        <a href="#" class="updateAnswer mini blue" data-id="<c:out value="${rep.answerSn }"/>">댓글수정</a>
		                        <a href="#" class="answerCancel mini" data-id="<c:out value="${rep.answerSn }"/>">취소</a>
	                     	</div>
	                  	</dd>
	                  </dl>
	               </li>
                                       </form>
	               
	               
	                  
	                  		
	               </c:forEach>
	            </ul>
	            </c:if> 
           	</div>
           	
           	
           	
           	
           	 <c:if test="${RQbbsInfo.answerTy eq 'Y' and answerYn eq 'Y'}">
            <ul class="comment_form_write">
                <li>
                    <dl class="captcha">
                        <dt>
                            <label for="i_captcha">스팸방지용 확인 문자:</label>
                        </dt>
                        <dd>
                            <ul>
                                <li class="num">
                                <c:set var="radmonNumAll" value=""/>
	                                <c:forEach var="radmonNum" items="${radmonNumList }" varStatus="status">
	                                	<p class="num${status.count}">${radmonNum}
	                                	<c:set var="radmonNumAll" value="${radmonNumAll}${radmonNum}"/>
	                                </c:forEach>
	                                <input type="hidden" id="randomAll" value="${radmonNumAll}">
                                </li>
                                <li class="input">
                                    <input style="width:70%;" id="captcha" type="text" value="">
                                </li>
                            </ul>
                        </dd>
                    </dl>
                <form id="answerForm" name="answerForm" method="post"  enctype="multipart/form-data">
                     <div class='hiddenType'>
					<input type="hidden" name="clasHmpgId" value="${clasHmpgId}" />
                    <input type="hidden" name="bbsId" value="<c:out value="${RQbbsId }"/>"/>
                    <input type="hidden" name="bbsPrpos" value="<c:out value="${RQbbsInfo.bbsPrpos }"/>"/>
                    <input type="hidden" name="nttSn" value="<c:out value="${RQnttInfo.nttSn }"/>"/>
                    <input type="hidden" name="answerSj" value="제목없음" />
                    <input type="hidden" name="answerSn" id="answerSn"/>
                    <input type="hidden" name="updtAnswerCn" id="updtAnswerCn"/>
                    </div>
                    <p class="info">
                        </p>
                        <c:if test="${answerYn eq 'Y' }">
                        <li>
                    		<textarea name="answerCn" id="answerCn" class="textarea-comment" title="댓글 입력" class="txtArea"></textarea>
              		    </li>
                         <li style="text-align: right;">
		                    <div class="btn_st fr mgt20"> <a href="#" class="insertAnswer">댓글달기</a> </div>
		                </li>	
                        </c:if>
				</form>
                </li>
             </ul>
             </c:if>
             <%-- 문서변환 전달폼 --%>
             <form name="nttFileViewForm" id="nttFileViewForm" method="post" >
              <input type="hidden" id="flpth" name="flpth" value="N" />
              <input type="hidden" id="bbsId" name="bbsId" value="N" />
              <input type="hidden" id="nttSn" name="nttSn" value="N" />
              <input type="hidden" id="fileSn" name="fileSn" value="N" />
              <input type="hidden" id="fileNm" name="fileNm" value="N" />
              <input type="hidden" id="dwldUrl" name="dwldUrl" value="N" />
             </form>
        </fieldset>
        </div>
        <!--// 알림판 칠판--> 
    </div>
</div>
</body>
</html>


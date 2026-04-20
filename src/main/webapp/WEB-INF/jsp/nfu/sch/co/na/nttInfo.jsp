<%@page import="egovframework.nfu.utlsch.CommonUtil"%>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<% request.setAttribute("sysDate", CommonUtil.getDate()); %>
<style>
.nttCn table{table-layout: auto !important;}


 @media (max-width: 800px) {
 .nttCn img {width:100% !important;}
}
</style>
<script src="/js/sch/fileUpload.js"></script>
<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
    pageContext.setAttribute("sp", " ");
    pageContext.setAttribute("en", "&");
</jsp:scriptlet>

<%
Map RQbbsInfo = (Map) request.getAttribute("RQbbsInfo");
String registPdUseAt = AddonUtil.nvlEmpty((String)RQbbsInfo.get("registPdUseAt"));
String registPdCheck = AddonUtil.nvlEmpty((String)RQbbsInfo.get("registPdCheck"));
if(!registPdUseAt.equals("N") && registPdCheck.equals("Y")){
   request.setAttribute("registPdResultCheck", "Y");
}
%>

<!-- synap 뷰어 로직 -->
<c:import url="/WEB-INF/jsp/nfu/sch/co/na/synapView.jsp" />

<c:set var="appleInfo" value="${ssId }_SSmberInfo_apple_sch" />
<script>
$(document).ready(function() {
	/* 비밀댓글 추가 */
	var sysId="${ctx}";
	 $("input:checkbox[id=secretAnswerAt]").change(function() {
	 	if($("#secretAnswerAt").is(":checked")){
	 		$(this).val("Y");
	 	}else{
	 		$(this).val("N");
	 	}
	 });
	
	
	 $(".secretAnswerAt").change(function() {
	 	if($(".secretAnswerAt").is(":checked")){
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
	 var noticeUseAt = "<c:out value="${RQnttInfo.noticeAt}"/>";
	 if ( noticeUseAt == "Y") {
			$(".confmUseDt").hide();
	 } else {
		 $(".confmUseDt").show();
	 }
});


   $(function(){
	   
		$(".certification").click(function () {
			location.href="/<c:out value="${ctx}"/>/common/certification.do?mi=<c:out value="${mi}"/>"	;
		});
      //html5 지원 여부 파악
      var formData = "";
      if (fn_html5Support() && fn_FormDataSupport("answerForm")) {
         // 자바 스크립트 in -> 명시된 속성이 명시된 객체에 존재하면 true 반환, 속성 in 객체명
         formData = new FormData($("#answerForm")[0]);
      }else{
         formData = $("#answerForm").serialize();
      }
      
      $('.nttUpdatePage').click(function(){
         $('#nttViewForm').attr('action','/<c:out value="${ctx}"/>/na/ntt/updateNttPage.do?mi=${mi}').submit();
      });
      
      $('.nttNoticeWdtb').click(function(){
    	  var noticeUpperSn = $("#noticeUpperSn").val();
    	  var nttSn = $("input[name='nttSn']").val();
    	  var noticeSdt = new Date($('#noticeSdt').val());
    	  var noticeEdt = new Date($('#noticeEdt').val());
    	  var sysDate = new Date("${sysDate}");
//     	  noticeSdt = noticeSdt.replace(/\//gi,'-');
//     	  noticeEdt = noticeEdt.replace(/\//gi,'-');
//     	  if(noticeSdt > sysDate || noticeEdt < sysDate){
//     		  alert('공지사항 기간이 아닙니다.');
//     		  return;  
//     	  }else{
    		
    	  if(noticeUpperSn == ""){
//     		  배포
    		  $("#noticeUpperSn").val(nttSn);
    	  }
    	  loadingStart();

    	  var formData = $("#nttViewForm").serialize();
          $("#nttViewForm").ajaxSubmit({
              formData : formData,
                 url: "/<c:out value="${ctx}"/>/na/ntt/insertNttNoticeWdtb.do",
                 dataType: "json",
                 async: true,
                 success: function(result){
                    
                	if(result.result == 'Y' || result.result == 'R'){
               		  $(".nttNoticeWdtb").text("공지사항 재배포");
            		  $(".nttNoticeWdtb").prop("title","공지사항 재배포");
            		  $(".nttNoticeRtrvl").removeClass("common_display_none");
            		  loadingEnd();
                	}
            		  
                    if(result.result == 'Y'){
                    	alert("공지사항이 배포 되었습니다.");
                    	loadingEnd();
                    }else if(result.result == 'R'){
                    	alert("공지사항이 재배포 되었습니다");
                    	loadingEnd();
                    }else if(result.result == 'N'){
                    	alert("조건에 맞는 게시판이 없습니다.");
                    	loadingEnd();
                    }else{
                    	alert("잘못된 접속정보입니다.");
                    	loadingEnd();
                    }
                 },
                 error : function(data) {   
			       alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			       loadingEnd();
     			}
           });
//     	 }
      });
      
      
      $('.nttNoticeRtrvl').click(function(){
    	  
    	  var formData = $("#nttViewForm").serialize();
    	  loadingStart();
          $("#nttViewForm").ajaxSubmit({
              formData : formData,
                 url: "/<c:out value="${ctx}"/>/na/ntt/NttNoticeRtrvl.do",
                 dataType: "json",
                 async: true,
                 success: function(result){
                    if(result.result == 'Y'){
                    	alert("공지사항이 회수 되었습니다.");
                    	$(".nttNoticeWdtb").text("공지사항 배포");
                 		$(".nttNoticeWdtb").prop("title","공지사항 배포");
                  	  	$(".nttNoticeRtrvl").addClass("common_display_none");
                  	  	loadingEnd();
                    }else{
                    	alert("잘못된 접속정보입니다.");
                    	loadingEnd();
                    }
                 },
                 error : function(data) {   
			       alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			       loadingEnd();
     			}
           });
      });
      
      $('.nttReplyPage').click(function(){
         $('#nttViewForm').attr('action','/<c:out value="${ctx}"/>/na/ntt/insertNttPage.do').submit();
      });
      $("#answerFileUpload").change(function () {
		var fileCk =$(this).val();
		if (fileCk != ""){
			$("#fileCk").val("Y");
		}else{
			$("#fileCk").val("N");
		}
	
	  });
      $('.insertAnswer').click(function(){
    	  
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
               data : $("#answerForm").serialize(),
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
      
      $(".reply").on("change",".answerFile" ,function () {
    	  
  		var fileCk =$(this).val();
  		var data = $(this).attr("data-id");
  		if (fileCk != ""){
  			$("#fileCk"+data).val("Y");
  		}else{
  			$("#fileCk"+data).val("N");
  		}
  	
  	  });
      
      $('.updateAnswer').click(function(){
    	  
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
      $(document).on("click",".answerCancel",function(){
         $('#replyUpdt'+$(this).attr('data-id')).hide();
         $('#replyView'+$(this).attr('data-id')).show();
      });
      $(document).on("click",".replyAnswerCancel",function(){
          $('#reply'+$(this).attr('data-id')).hide();
       });
      
      $(document).on("click",".answerUpadteMode",function(){
         $('#replyView'+$(this).attr('data-id')).hide();
         $('#replyUpdt'+$(this).attr('data-id')).show();
         if($('#replyUpdt'+$(this).attr('data-id')+' .updateSecretAnswerAt').val() == 'Y'){
        	 $('#replyUpdt'+$(this).attr('data-id')+' input:checkbox[class=updateSecretAnswerAt]').prop("checked", true)
         }
         
         
      });
      
      $('.answerDelete').click(function(){
         if(!confirm('댓글을 삭제하시겠습니까?')){
            return;
         }
         $('#answerSn').val($(this).attr('data-id'));
         $.ajax({
        	data : $("#answerForm").serialize(),
               url: "/<c:out value="${ctx}"/>/na/ntt/deleteNttAnswer.do",
               dataType: "json",
               async: true,
               success: function(responseText, statusText){
                  alert('댓글이 삭제되었습니다.');
                  location.href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${RQnttInfo.nttSn}"/>${selHmpgId}";
               }
           });
      });
      
      //선택된 삭제사유 
      $("#selectnttDtrn").change(function(){
    	  $("#nttDtrn").val($(this).val());
    	  if($(this).val() == ""){
    		  $("#nttDtrn").removeClass("common_display_none");
    	  }else{
    		  $("#nttDtrn").addClass("common_display_none");
    	  }
      })
      
      
      $('.nttDelete').click(function(){
		 var manageYn = "${manageYn}";
		 var bbsPrpos = "${RQbbsInfo.bbsPrpos }";
		 var nttDtrn = $("#nttDtrn").val();
    	 
		 <%--관리자 로그인시 삭제 사유 등록--%>
		 if(manageYn == "Y" && (bbsPrpos != "CLASHMPG" && bbsPrpos != "CLUBHMPG")){
			 $("#nttDtrnDiv").removeClass("common_display_none");
			 if(nttDtrn == ""){
				 alert("게시물 삭제사유를 입력해주세요.");
				 $("#selectnttDtrn").focus();
				return;
			 }
		 }
		 
    	  if($("#nttUpdateAt").val() == "Y"){
			alert("게시물이 삭제중입니다.");
			return;
		 }
         if(!confirm('게시물을 삭제하시겠습니까?')){
            return;
         }
         // 삭제체크
         $("#nttUpdateAt").val("Y");
         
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
                     location.href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?bbsId=<c:out value="${RQbbsId}"/>${selHmpgId}";
                  },error : function(responseText, statusText){
						msg = "게시물 삭제가 일시적으로 원활하지 않아 처리되지 않았습니다."
				    		+"\n다시 한번 삭제해주시기 바랍니다.";
						privateInfoLimit(responseText.resultAt,msg);
					    $("#nttUpdateAt").val("N");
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
                      location.href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?bbsId=<c:out value="${RQbbsId}"/>${selHmpgId}";
                  },error : function(responseText, statusText){
						msg = "게시물 삭제가 일시적으로 원활하지 않아 처리되지 않았습니다."
				    		+"\n다시 한번 삭제해주시기 바랍니다.";
						privateInfoLimit(responseText.resultAt,msg);
					    $("#nttUpdateAt").val("N");
               }
                  
            }).submit();
         }
      })
      
      // 게시물 이동
      $(".btnMove").click(function(){
		if(isNttDeNull()){
			var sysId = "<c:out value="${ctx}"/>";
			if(sysId != 'help'){
			alert('게시 설정 기간이 올바르지 않습니다. 수정 후 사용바랍니다.');
			return;
			}
		}
         
         if (!confirm("게시물을 이동하시겠습니까?"))
            return;
         
         var bbsId = $("#selectMove").val();
         var oriBbsId = $("input[name='bbsId']").val();
         var nttSn = $("input[name='nttSn']").val();
         
         $.ajax({
            type : "post",
            url : "/<c:out value="${ctx}"/>/na/ntt/updateBbsId.do",
            data : { 
               bbsId : bbsId,
               oriBbsId : oriBbsId,
               nttSn : nttSn
            },
            dataType : "json",
            success : function(data) {
               if (data == "1") {
                  alert("게시물이 이동되었습니다.");
                  location.href = "/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?bbsId=<c:out value="${RQbbsId}"/>${selHmpgId}";
               }else if(data == "2"){
            	   alert("해당 게시판에 권한이 없습니다");
               }
               
            },
            error : function(data) {
               alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
            }      
         });            
      });
      
      
   // 게시물 복사
      $(".btnCopy").click(function(){
    	  if(isNttDeNull()){
    		  var sysId = "<c:out value="${ctx}"/>";
  			  if(sysId != 'help'){
    		  alert('게시 설정 기간이 올바르지 않습니다. 수정 후 사용바랍니다.');
    		  return;
  			  }
    	  }
         
         if (!confirm("게시물을 복사하시겠습니까?"))
            return;
         
         var answer = "${fn:length(RQanswerList) }";
         if(answer != 0){
        	 alert ("댓글 및 답글에 대한 내용은 복사되지 않습니다");        	 
         }
         
         var bbsId = $("#selectMove").val();
         var oriBbsId = $("input[name='bbsId']").val();
         var nttSn = $("input[name='nttSn']").val();
         var formData = $("#nttViewForm").serialize();
         
         $.ajax({
            type : "post",
            url : "/<c:out value="${ctx}"/>/na/ntt/copyNttSn.do",
            data :{	formData:formData,
               bbsId : bbsId,
               oriBbsId : oriBbsId,
               nttSn : nttSn
           },
            dataType : "json",
            success : function(data) {
               if (data == "1") {
                  alert("게시물이 복사되었습니다.");
                  location.href = "/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?bbsId=<c:out value="${RQbbsId}"/>${selHmpgId}";
               }else if (data=="2"){
            	   alert("해당 게시판에 권한이 없습니다");
               }
               
            },
            error : function(data) {
               alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
            }    
         });            
      });
   
	function isNttDeNull(){		
		const ntceBgnde = '<c:out value="${RQnttInfo.ntceBgnde}"/>';
		const ntceEndde = '<c:out value="${RQnttInfo.ntceEndde}"/>';
		
		if (ntceBgnde?.startsWith('0001-01-01') || ntceEndde?.startsWith('0001-01-01')) {
			return true;
		}
		
		return false;
	} 
      
      
   // 게시물 승인
		$('.confmAtBtn').click(function(){
			var confmTy = $(this).attr("title");
			var confmAt = $(this).attr("data-id");
			var nttSn = $("input[name=nttSn]").val();
			var bbsId = $("input[name=bbsId]").val();
			
			if(!confirm("게시물을 "+confmTy+"하시겠습니까?"))		
				return;
			
			$.ajax({
				type : "post",
				url : "/<c:out value="${ctx}"/>/na/ntt/updateNttConfmAt.do",
				data : {
					confmAt : confmAt,
					nttSn : nttSn,
					bbsId : bbsId
				},
				dataType : "json",
				success : function(data){
					if (data > 0) {
						alert("완료되었습니다.");
					} else {
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
					location.href = "/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?bbsId=<c:out value="${RQbbsId}"/>${selHmpgId}";
				},
				error : function(data){
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}			
			});
			
				
		});
   
   })
   
   function updateNttSttus(act) {
      var returnMsg = "";
      
      if (act == "R") {
         returnMsg = "접수되었습니다.";
         
         if (!confirm("접수하시겠습니까?")) {
            return;
         }
      } else if (act == "C") {
         returnMsg = "완료되었습니다.";
         
         if (!confirm("완료하시겠습니까?")) {
            return;
         }
      } else if (act == "W") {
          returnMsg = "대기상태로 변경되었습니다.";
          
          if (!confirm("대기상태로 변경하시겠습니까?")) {
             return;
          }          
      } else {
         alert("올바른 접근이 아닙니다.");
         return;
      }
      
      $("input[name='nttSttus']").val(act);
      
      $.ajax({
         type : "post",
         url : "/<c:out value="${ctx}"/>/na/ntt/updateNttSttus.do",
         data : $("#nttViewForm").serialize(),
         dataType : "json",
         success : function(data){
            if (data > 0) {
               alert(returnMsg);
            } else {
               alert("실패하였습니다.");
            }
            location.href = "/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${RQnttInfo.nttSn}"/>${selHmpgId}";
         },
         error : function(data){
            alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
         }         
      });
   }
   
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
        	   var answerFileUseAt = "${RQbbsInfo.answerFileUseAt}";
        	   if(answerFileUseAt =='Y'){
        	   var fileUpload = "<span> 첨부파일 : <input type='file' name='file' id='answerFileUpload"+answerSn+"' class='answerFileUpload"+answerSn+" answerFile' data-id='"+answerSn+"' value='' title = '첨부할 파일을 선택하세요'/></span>"
        	   $("p[class=user] #fl"+answerSn).empty();
        	   $("p[class=user] #fl"+answerSn).append(fileUpload);
        	   }else{
        		   $("p[class=user] #fl"+answerSn).empty();
        	   }
           },
           error : function(data) {
              alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
           }    
        });   
   };
	

</script>
<c:if test="${RQbbsId eq '3000350' }">
<h4 class="tit1">게시물 상세보기</h4>
</c:if>

<c:set var="toDay" value="<%=new java.util.Date()%>" />
<c:set var="timeCheck" value="N"/>
<fmt:parseDate value="201808142359" pattern="yyyyMMddHHmm" var="startDate" />
<fmt:parseDate value="201808312359" pattern="yyyyMMddHHmm" var="endDate" />
<c:if test="${toDay > startDate && toDay < endDate}">
	<c:set var="timeCheck" value="Y"/>
</c:if>

<%-- <c:out value="${RQnttInfo.subjectBbsId }"/> --%>
<c:if test="${RQbbsInfo.noticeSe eq 'D'}">
	<c:set var="arim" value="&Arim=Y"/>
</c:if>
                        <form name="nttViewForm" id="nttViewForm" method="post" >
                        <input type="hidden" id="nttUpdateAt" value="N" />
                        <input type="hidden" name="clasHmpgId" value="${clasHmpgId}" />
                        <input type="hidden" name="clubHmpgId" value="${clubHmpgId}" />
                        <input type="hidden" name="bbsId" value="<c:out value="${RQbbsId }"/>"/>
                        <input type="hidden" name="bbsPrpos" value="<c:out value="${RQbbsInfo.bbsPrpos }"/>"/>
                        <input type="hidden" name="nttSn" value="<c:out value="${RQnttInfo.nttSn }"/>" />
                        <input type="hidden" name="nttSttus" value=""/>
                        <input type="hidden" id="nttSj" value="<c:out value="${RQnttInfo.nttSj }"/>" />
                        <c:if test = "${RQbbsInfo.replyAt == 'Y' }">
                         <input type="hidden" name="upperNttSn" value="<c:out value="${RQnttInfo.nttSn }"/>"/>
                        </c:if>
                        <input type="hidden" name="replyAt" value="<c:out value="${RQnttInfo.replyAt }"/>" />
                        <input type="hidden" name="aditCol13" id="aditCol13" value="<c:out value="${RQnttInfo.aditCol13}"/>" />
                           <c:if test="${!empty oriBbsNm}">* 해당 게시물은 '<c:out value="${oriBbsNm}"/>' 게시판에서 이동되었습니다.</c:if>
							<!-- 공통공지사항  -->
							<c:if test="${RQbbsId eq '3000350'}">
                           <div class="BD_table">
                           <table>
                                 <caption><c:out value="${menuTitle}"/> 상세 보기</caption>
                                 <colgroup>
                                    <col style="width: 15%;">
                                    <col>
                                 </colgroup>
                                 <tbody>

									<tr>
										<th scope="row"><span class="ess_itm">*</span>공지사항 적용 학교</th>
										<td class="font_b" colspan="4">
											<input type="checkbox" value="all"<c:if test="${RQnttInfo.noticeTrgetSe eq 'all'}"> checked</c:if> disabled="disabled"/>&nbsp;전체&nbsp;&nbsp;&nbsp;&nbsp;
											<!-- <input type="checkbox" name="noticeTrgetSe" value="dtnt" />&nbsp;직속기관&nbsp;&nbsp;&nbsp;&nbsp; -->
											<input type="checkbox" value="kndrgr"   <c:if test="${fn:contains(RQnttInfo.noticeTrgetSe, 'kndrgr') }">checked</c:if> disabled="disabled"/>&nbsp;유치원&nbsp;&nbsp;&nbsp;&nbsp;
											<input type="checkbox" value="elesch"   <c:if test="${fn:contains(RQnttInfo.noticeTrgetSe, 'elesch') }">checked</c:if> disabled="disabled"/>&nbsp;초등학교&nbsp;&nbsp;&nbsp;&nbsp;
											<input type="checkbox" value="mskul"    <c:if test="${fn:contains(RQnttInfo.noticeTrgetSe, 'mskul') }">checked</c:if> disabled="disabled"/>&nbsp;중학교&nbsp;&nbsp;&nbsp;&nbsp;
											<input type="checkbox" value="hgschl"   <c:if test="${fn:contains(RQnttInfo.noticeTrgetSe, 'hgschl') }">checked</c:if> disabled="disabled"/>&nbsp;고등학교&nbsp;&nbsp;&nbsp;&nbsp;
											<input type="checkbox" value="spclschl" <c:if test="${fn:contains(RQnttInfo.noticeTrgetSe, 'spclschl') }">checked</c:if> disabled="disabled"/>&nbsp;특수/기타
										</td>
									</tr>
									<tr>
									<th scope="row"><span class="ess_itm">*</span>공지사항 적용 지역</th>
									<td class="font_b" colspan="4">
											<c:set var="nttApplcAreaAllCheck" value="${fn:length(insttList) eq noticeApplcAreaYCount}"/>
											<input type="checkbox" class="nttCheckAll" value="all" <c:if test="${nttApplcAreaAllCheck }">checked</c:if> disabled="disabled"/>&nbsp;전체&nbsp;&nbsp;&nbsp;
										<c:forEach var="insttList" items="${insttList}" varStatus="status">
												<input type="checkbox" name="applcArea" class="applcArea" value="${insttList.insttCode }" <c:if test="${fn:indexOf(RQnttInfo.noticeApplcArea, insttList.insttCode) != -1 && !nttApplcAreaAllCheck}">checked="checked" </c:if> disabled="disabled"/>&nbsp;${insttList.insttNm}&nbsp;&nbsp;&nbsp;
										</c:forEach>
									</td>
									</tr>
									<tr>
										<th scope="row"><span class="ess_itm">*</span>공지사항 적용 설립구분</th>
										<td>
											<input type="checkbox" name="noticeSysFond" <c:if test="${RQnttInfo.noticeSysFond eq  noticeSysFondAll}">checked="checked"</c:if> disabled="disabled"/>&nbsp;전체&nbsp;&nbsp;&nbsp;
										<c:forEach var="fondList" items="${fondList}">
											<input type="checkbox" name="noticeSysFond" <c:if test="${fn:contains(RQnttInfo.noticeSysFond,fondList.fond ) && RQnttInfo.noticeSysFond ne  noticeSysFondAll}">checked="checked"</c:if> disabled="disabled"/>&nbsp;${fondList.fond}&nbsp;&nbsp;&nbsp;
										</c:forEach>
										</td>
									</tr>
									<tr class="addInsttTr" <c:if test="${empty addList  }">style="display: none"</c:if>>
												<th scope="row">추가 학교 목록</th>
												<td class="font_b" id="addInsttTd">
												<c:forEach var="addInsttList" items="${addList}" varStatus="status">
													<p class='fl addTr'>${addInsttList.upperInsttNm }_${addInsttList.sysNm }(${addInsttList.sysId })&nbsp;&nbsp;
												</c:forEach>
												</td>
									</tr>
									<tr class="delInsttTr" <c:if test="${empty delList  }">style="display: none"</c:if>>
												<th scope="row">제외 학교 목록</th>
												<td class="font_b" id="delInsttTd">
												<c:forEach var="delInsttList" items="${delList}">
													<p class="fl addTr">${delInsttList.upperInsttNm }_${delInsttList.sysNm }(${delInsttList.sysId })&nbsp;&nbsp;
													</p>
												</c:forEach>
												</td>
											</tr>
									<tr>
										<th scope="row"><span class="ess_itm">*</span>배포일</th>
										<td>
											<input type="text" id="noticeSdt" value="<c:out value="${RQnoticeSDt}"/>"  readonly />  ~
											<input type="text" id="noticeEdt" value="<c:out value="${RQnoticeEDt}"/>" readonly />
										</td>
									</tr>
								</tbody>
								</table>
								<input type="hidden" id="noticeUpperSn" value="${RQnttInfo.noticeUpperSn }" >
                           </div>
							</c:if>
							<!-- 공통공지사항  -->
                           
                           <div class="BD_table" <c:if test="${RQbbsId eq '3000350' }">style="margin-top:-1px;"</c:if>>
                              <table>
                                 <caption><c:out value="${menuTitle}"/> 상세보기</caption>
                                 <colgroup>
                                    <col style="width: 15%;">
                                    <col>
                                 </colgroup>
                                 <tbody>
                                 <c:choose>
                                    <c:when test="${empty RQbbsAdit }">
                                    <tr>
                                       <th scope="col" colspan="4" class="title"><c:out value="${RQnttInfo.nttSj }" escapeXml="false"/></th>
                                    </tr>
                                    <tr>
                                       <th scope="row">작성자</th>
                                       <td><c:out value="${RQnttInfo.regNm }"/></td>
                                       <th scope="row">등록일</th>
                                       <td>
                                       		<c:choose>
												<c:when test="${!empty RQnttInfo.trnsferUpdtDt }"><fmt:formatDate value="${RQnttInfo.trnsferUpdtDt}" pattern="yyyy.MM.dd"/></c:when>
												<c:otherwise><fmt:formatDate value="${RQnttInfo.regDt}" pattern="yyyy.MM.dd"/></c:otherwise>
											</c:choose>
                                       </td>
                                    </tr>
                                    <tr>
                                       <td class="nttCn" colspan="4">
									   		<c:if test="${RQbbsInfo.bbsTy eq 'NORMAL' && RQnttInfo.imgflAt eq 'Y' && RQnttInfo.imgflLc eq 'U'}">
	                                       	   	<c:if test="${!empty RQnttFileList}">																									
															
															<c:forEach var="file" items="${RQnttFileList }">
															<c:if test="${file.fileTy eq 'img'}">
															<div class="pic_box mgb15">	
																<%-- <a href="${file.flpth}" title="${file.fileNm }" data-lightbox="picImg"> --%>
																	<img src="${file.flpth}" alt="${file.fileNm }" onerror="this.src='/images/sch/co/na/noImg.gif'" class="tempimg"/>
																<!-- </a> -->
																
															</div>	
															</c:if>
															</c:forEach>	
												</c:if>
                                       	    </c:if>
                                       	   <c:choose>
                                       	   	 <c:when test="${RQbbsInfo.editrUseAt eq 'Y'}">
                                       	   	 	 <c:out value="${nttInfoCn }" escapeXml = "false"/>
                                       	   	 </c:when>
                                       	   	 <c:otherwise>
 												${fn:replace(fn:replace(fn:replace(nttInfoCn , lf, "<br/>"), sp, "&nbsp"),"&amp;",en)}  
                                       	   	 </c:otherwise>
                                       	   </c:choose>
											  <c:if test="${RQbbsInfo.bbsTy eq 'NORMAL' && RQnttInfo.imgflAt eq 'Y' && RQnttInfo.imgflLc eq 'D'}">
											  		<p class="mgt10"/>
		                                       	   	<c:if test="${!empty RQnttFileList}">																									
																<c:forEach var="file" items="${RQnttFileList }">
																<c:if test="${file.fileTy eq 'img'}">
																<div class="pic_box mgb15">	
																	<%-- <a href="${file.flpth}" title="${file.fileNm }" data-lightbox="picImg"> --%>
																		<img src="${file.flpth}" alt="${file.fileNm }" onerror="this.src='/images/sch/co/na/noImg.gif'" class="tempimg"/>
																	<!-- </a> -->
																	
																</div>	
																</c:if>
																</c:forEach>	
													</c:if>	
	                                       	   </c:if>                                          
                                       </td>
                                    </tr>
                                    
                                    <c:if test="${RQbbsInfo.confmUseAt eq 'Y'}">
										<tr class="confmUseDt">
											<th scope="row"><label for="nttSj">게시기간</label></th>
												<td colspan="4">
													<input name="confmBeginDt" id="bgnde" type="text" value="<c:out value="${RQnttInfo.confmBeginDt }"/>" readOnly/>&nbsp;<strong>~</strong>&nbsp;
													<input name="confmEndDt" id="endde" type="text" value="<c:out value="${RQnttInfo.confmEndDt }"/>" readOnly/>
												</td>
										</tr>
									</c:if>
									
								<c:if test="${RQbbsInfo.nuriUseAt eq 'Y'}">
									<tr>
										<th scope="row"><label for="nuriType">공공누리 타입</label></th>
										<td colspan="3">
										<c:if test="${!empty RQnttInfo.nuriType}">
											<c:choose>
												<c:when test="${RQnttInfo.nuriType eq '1' }">
													<div class="codeView01" style="position:relative;margin:0;padding:0;margin-top:5px;background:#fff;border:1px solid #dbdbdb;padding:25px 15px 30px 190px;font-size:12px;color:#292929;font-weight:bold;"><img src="https://www.kogl.or.kr/open/web/images/images_2014/codetype/new_img_opencode1.jpg" alt="공공누리 1유형" style="position:absolute;left:20px;top:12%;vertical-align:middle;width:149px;height:54px;"> 본 공공저작물은 공공누리 "출처표시" 조건에 따라 이용할 수 있습니다.</div>
												</c:when>
												<c:when test="${RQnttInfo.nuriType eq '2' }">
													<div class="codeView02" style="position:relative;margin:0;padding:0;margin-top:5px;background:#fff;border:1px solid #dbdbdb;padding:25px 15px 30px 225px;font-size:12px;color:#292929;font-weight:bold;"><img src="https://www.kogl.or.kr/open/web/images/images_2014/codetype/new_img_opencode2.jpg" alt="공공누리 2유형" style="position:absolute;left:20px;top:12%;vertical-align:middle;width:183px;height:54px;"> 본 공공저작물은 공공누리 “출처표시+상업적이용금지” 조건에 따라 이용할 수 있습니다.</div>
												</c:when>
												<c:when test="${RQnttInfo.nuriType eq '3' }">
													<div class="codeView03" style="position:relative;margin:0;padding:0;margin-top:5px;background:#fff;border:1px solid #dbdbdb;padding:25px 15px 30px 225px;font-size:12px;color:#292929;font-weight:bold;"><img src="https://www.kogl.or.kr/open/web/images/images_2014/codetype/new_img_opencode3.jpg" alt="공공누리 3유형" style="position:absolute;left:20px;top:12%;vertical-align:middle;width:183px;height:54px;"> 본 공공저작물은 공공누리 “출처표시+변경금지” 조건에 따라 이용할 수 있습니다.</div>
												</c:when>
												<c:when test="${RQnttInfo.nuriType eq '4' }">
													<div class="codeView04" style="position:relative;margin:0;padding:0;margin-top:5px;background:#fff;border:1px solid #dbdbdb;padding:25px 15px 30px 260px;font-size:12px;color:#292929;font-weight:bold;"><img src="https://www.kogl.or.kr/open/web/images/images_2014/codetype/new_img_opencode4.jpg" alt="공공누리 4유형" style="position:absolute;left:20px;top:12%;vertical-align:middle;width:219px;height:54px;"> 본 공공저작물은 공공누리 “출처표시+상업적이용금지+변경금지” 조건에 따라 이용할 수 있습니다.</div>
												</c:when>
												<c:when test="${RQnttInfo.nuriType eq '9' }">
													<div class="codeView09" style="position:relative;margin:0;padding:0;margin-top:5px;background:#fff;border:1px solid #dbdbdb;padding:25px 15px 30px 190px;font-size:12px;color:#292929;font-weight:bold;"><img src="https://www.kogl.or.kr/open/web/images/images_2014/codetype/new_img_opencode09.png" alt="공공누리 이용조건(출처표시 포함) 없음" style="position:absolute;left:20px;top:12%;vertical-align:middle;width:149px;height:54px;"> 본 공공저작물은 공공누리 "자유이용" 조건에 따라 이용할 수 있습니다.</div>
												</c:when>
												<c:when test="${RQnttInfo.nuriType eq '0' }">
													<div class="codeView05" style="position:relative;margin:0;padding:0;margin-top:5px;background:#fff;border:1px solid #dbdbdb;padding:17px 15px 17px 10px;font-size:12px;color:#292929;font-weight:bold;"><img src="https://www.kogl.or.kr/open/web/images/images_2014/codetype/new_img_opencode0.jpg" alt="자유이용 불가" style="position:relative;left:0px;top:25%;vertical-align:middle;width: 190px;height:54px;"> 자유이용이 불가합니다.</div>
												</c:when>
											</c:choose>
										</c:if>
										</td>
									</tr>
								</c:if>					
								 <c:if test="${(RQbbsInfo.atchmnflDwldUseAt eq 'Y' || RQbbsInfo.atchmnflDwldUseAt eq null) || manageYn eq 'Y'}">	  	
                                    <tr <c:if test="${RQbbsInfo.fileMxmCo eq '0'}">style="display: none;"</c:if>>
                                       <th scope="row">첨부파일</th>
                                       <td colspan="3">
                                       
                                          <ul class="fileimg">
                                          <c:forEach var="file" items="${RQnttFileList }">
                                             <li class="common_display_inline_block">
													<c:choose>
														<c:when test="${file.extsn=='xls' || file.extsn=='xlsx'}"><img src="/images/sch/co/na/file_excel.gif" alt="Excel 파일아이콘"/></c:when>
														<c:when test="${file.extsn=='doc' || file.extsn=='docx'}"><img src="/images/sch/co/na/file_word.gif" alt="Word 파일아이콘"/></c:when>
														<c:when test="${file.extsn=='ppt' || file.extsn=='pptx'}"><img src="/images/sch/co/na/file_ppt.gif" alt="PPT 파일아이콘"/></c:when>
														<c:when test="${file.extsn=='hwp'}"><img src="/images/sch/co/na/file_hwp.gif" alt="HWP 파일아이콘"/></c:when>
														<c:when test="${file.extsn=='gif' || file.extsn=='GIF'}"><img src="/images/sch/co/na/file_gif.gif" alt="GIF 파일아이콘"/></c:when>
														<c:when test="${file.extsn=='jpg' || file.extsn=='JPG'}"><img src="/images/sch/co/na/file_jpg.gif" alt="JPG 파일아이콘"/></c:when>
														<c:when test="${file.extsn=='png' || file.extsn=='PNG'}"><img src="/images/sch/co/na/file_png.gif" alt="PNG 파일아이콘"/></c:when>
														<c:when test="${file.extsn=='txt'}"><img src="/images/sch/co/na/file_mm.gif" alt="TXT 파일아이콘"/></c:when>
														<c:when test="${file.extsn=='pdf'}"><img src="/images/sch/co/na/file_pdf.gif" alt="PDF 파일아이콘"/></c:when>
														<c:when test="${file.extsn=='mp4' || file.extsn=='wav' || file.extsn=='wmv'}"><img src="/images/sch/co/na/file_movie.gif" alt="<c:out value='${file.extsn }'/> 파일아이콘"/></c:when>
														<c:when test="${file.extsn=='zip'}"><img src="/images/sch/co/na/file_zip.gif" alt="ZIP 파일아이콘"/></c:when>
                                    			  <c:otherwise>
														<img src="/images/sch/co/na/down_icon.gif" alt="파일다운로드 아이콘"/>
                                    			  </c:otherwise>
                                    			  </c:choose>                                               
                                                <a href="/common/nttFileDownload.do?fileKey=<c:out value="${file.dwldUrl }"/>">
												   &nbsp;<c:out value="${file.fileNm }"/>&nbsp;&nbsp;<strong>(다운로드 : <c:out value="${file.dwldCo }"/>회)</strong>
                                                </a>
                                                &nbsp;
                                                <a href="javascript:fileView('<c:out value="${file.dwldUrl}"/>', '<c:out value="${ctx}"/>')" 
                                                   class=" common_padding_px_0 bgNone common_color_sky" 
                                                   title="${file.fileNm} 바로보기(새창)" 
                                                   target="_self"   
                                                >
                                                	<strong>[바로보기]</strong>
                                               	</a>
                                             </li>
                                          </c:forEach>
                                          </ul>
                                       
                                       </td>
                                    </tr>
                                      </c:if>
                                    <tr id="nttDtrnDiv" class="common_display_none">
                                    	<th>게시글 삭제사유</th>
                                    	<td colspan="3">
                                    	<label for="selectnttDtrn">게시글 삭제사유</label>
                                    		<select id="selectnttDtrn" class="common_width_percent_100">
				                        		<option value="" selected="selected">선택</option>
				                        		<option value="불건전 내용이 포함된 게시물입니다.">불건전 내용이 포함된 게시물입니다.</option>
				                        		<option value="중복 등록된 게시물입니다.">중복 등록된 게시물입니다.</option>
				                        		<option value="개인정보가 포함된 게시물 입니다.">개인정보가 포함된 게시물 입니다.</option>
				                        		<option value="">직접 입력</option>
				                        	</select>
				                        	<br/><br/>
				                        	
				                        	<input type="text" name="nttDtrn" id="nttDtrn" class="common_display_none common_width_percent_100" maxlength="128" title="직접입력" value="">
                                    	</td>
                                    </tr>
                                    </c:when>
                                    <c:otherwise>
                                    <c:forEach var="adit" items="${RQbbsAdit }">
                                       <c:if test="${adit.colNm eq 'nttSj' }">
                                    <tr>
                                       <th scope="col" colspan="4" class="title"><c:out value="${RQnttInfo.nttSj }" escapeXml="false"></c:out></th>
                                    </tr>
                                       </c:if>
                                    </c:forEach>
                                    <c:forEach var="adit" items="${RQbbsAdit }">   
                                    <tr>
                                       <c:if test="${adit.colNm eq 'regNm' }">
                                       <th scope="row">작성자</th>
                                       <td><c:out value="${RQnttInfo.regNm }"/></td>
                                       </c:if>
                                       <c:if test="${adit.colNm eq 'regDt' }">
                                       <th scope="row">등록일</th>
                                       <td>
                                       		<c:choose>
												<c:when test="${!empty RQnttInfo.trnsferUpdtDt }"><fmt:formatDate value="${RQnttInfo.trnsferUpdtDt}" pattern="yyyy.MM.dd"/></c:when>
												<c:otherwise><fmt:formatDate value="${RQnttInfo.regDt}" pattern="yyyy.MM.dd"/></c:otherwise>
									   		</c:choose>
                                       </td>
                                       </c:if>
                                    </tr>
                                    </c:forEach>
                                    
                                    <%-- 공지설정시 추가컬럼 제외 --%>
                                    <c:if test="${RQnttInfo.noticeAt ne 'Y'}">
                                    <c:forEach var="adit" items="${RQbbsAdit }">
                                       <c:if test="${adit.aditTy ne 'DEFAULT' }">                                                                              
                                    <tr>
                                       <th scope="row"><label for="nttSj">${adit.aditNm }</label></th>
                                       <td colspan="3">
                                    <%-- 추가컬럼 숨김여부에 따라 표시 수정 start--%>
                                    <c:choose>
                                       <c:when test="${!empty adit.privacyAt && adit.privacyAt ne 'N' && !(manageYn eq 'Y' || RQmberId eq RQnttInfo.regId)}">      
                                          <c:if test="${adit.privacyAt eq 'H' }"> </c:if>
                                          <c:if test="${adit.privacyAt eq 'S' }">***</c:if>   
                                       </c:when>   
                                       <c:otherwise>
                                    <%-- 추가컬럼 숨김여부에 따라 표시 수정 start--%>                                          
                                       <c:set var="colNm" value="aditCol${adit.colNm }" />
                                       <c:choose>
                                          <c:when test="${adit.aditTy eq 'SELECT'}">   
                                             <c:forEach var="aditColSelest" items="${adit.aditColSelest }">
                                             <c:if test="${aditColSelest.Key == RQnttInfo[colNm]}"> ${aditColSelest.Value}</c:if>
                                             </c:forEach>
                                          </c:when> 
                                          <c:when test="${adit.aditTy eq 'LINK' }">                                          
                                             <a href="${adit.aditColLink[1]}" <c:if test="${adit.aditColLink[2] eq 'Y'}">target="_blank"</c:if> title="${adit.aditColLink[0]}<c:if test="${adit.aditColLink[2] eq 'Y'}">(새창)</c:if>">${adit.aditColLink[0]}</a>
                                          </c:when>  
                                          <c:when test="${adit.aditTy eq 'ZIPCODE' }">                                          
                                             <c:out value="${fn:split(RQnttInfo[colNm],';')[0]} ${fn:split(RQnttInfo[colNm],';')[1]} ${fn:split(RQnttInfo[colNm],';')[2]}"/>                           
                                          </c:when>   
                                          <c:when test="${adit.aditTy eq 'PERIOD' }">                                          
                                             <c:out value="${fn:split(RQnttInfo[colNm],';')[0]} ~ ${fn:split(RQnttInfo[colNm],';')[1]}"/>                           
                                          </c:when>
                                          <c:when test="${adit.aditTy eq 'CHECKBOX' }">
                                          <c:set var="checkCnt" value="0"/>                                          
                                          <c:forEach items="${fn:split(adit.aditValue,';')}" var="item" varStatus="status">                                             
                                             <c:if test="${fn:split(RQnttInfo[colNm],';')[status.index] eq fn:split(item,'=')[0]}"><c:if test="${checkCnt ne 0}">, </c:if>${fn:split(item,'=')[1]}<c:set var="checkCnt" value="${checkCnt+1}"/></c:if>  
                                          </c:forEach>   
                                          </c:when>                                                                              
                                          <c:otherwise>
                                       <c:out value="${RQnttInfo[colNm] }"/>   
                                          </c:otherwise>
                                       </c:choose>
                                          <%-- 추가컬럼 숨김여부에 따라 표시 수정 end--%>                                                                                                            
                                             </c:otherwise>
                                          </c:choose>
                                          <%-- 추가컬럼 숨김여부에 따라 표시 수정 end--%>                                          
                                       </td>
                                    </tr>   
                                       </c:if>
                                    </c:forEach>
                                    </c:if>
                                    <c:forEach var="adit" items="${RQbbsAdit }">
                                       <c:if test="${adit.colNm eq 'nttCn' }">
                                    <tr>
                                       <td colspan="4">
                                       <c:choose>
                                       	   	 <c:when test="${RQbbsInfo.editrUseAt eq 'Y'}">
                                       	   	 	 <c:out value="${nttInfoCn }" escapeXml = "false"/>
                                       	   	 </c:when>
                                       	   	 <c:otherwise>
                                       	   	 	 ${fn:replace(fn:replace(fn:replace(nttInfoCn , lf, "<br/>"), sp, "&nbsp"),"&amp;",en)}  
                                       	   	 </c:otherwise>
                                       	   </c:choose>
                                       </td>
                                    </tr>
                                       </c:if>
                                    </c:forEach>
                                    
                                    <c:if test="${RQbbsInfo.confmUseAt eq 'Y'}">
										<tr class="confmUseDt">
											<th scope="row"><label for="nttSj">게시기간</label></th>
												<td colspan="4">
													<input name="confmBeginDt" id="bgnde" type="text" value="<c:out value="${RQnttInfo.confmBeginDt }"/>" readOnly/>&nbsp;<strong>~</strong>&nbsp;
													<input name="confmEndDt" id="endde" type="text" value="<c:out value="${RQnttInfo.confmEndDt }"/>" readOnly/>
												</td>
										</tr>
									</c:if>
									<c:if test="${RQbbsInfo.nuriUseAt eq 'Y'}">
										<tr>
											<th scope="row"><label for="nuriType">공공누리 타입</label></th>
											<td colspan="3">
											<c:if test="${!empty RQnttInfo.nuriType}">
												<c:choose>
													<c:when test="${RQnttInfo.nuriType eq '1' }">
														<div class="codeView01" style="position:relative;margin:0;padding:0;margin-top:5px;background:#fff;border:1px solid #dbdbdb;padding:25px 15px 30px 190px;font-size:12px;color:#292929;font-weight:bold;"><img src="https://www.kogl.or.kr/open/web/images/images_2014/codetype/new_img_opencode1.jpg" alt="공공누리 1유형" style="position:absolute;left:20px;top:12%;vertical-align:middle;width:149px;height:54px;"> 본 공공저작물은 공공누리 "출처표시" 조건에 따라 이용할 수 있습니다.</div>
													</c:when>
													<c:when test="${RQnttInfo.nuriType eq '2' }">
														<div class="codeView02" style="position:relative;margin:0;padding:0;margin-top:5px;background:#fff;border:1px solid #dbdbdb;padding:25px 15px 30px 225px;font-size:12px;color:#292929;font-weight:bold;"><img src="https://www.kogl.or.kr/open/web/images/images_2014/codetype/new_img_opencode2.jpg" alt="공공누리 2유형" style="position:absolute;left:20px;top:12%;vertical-align:middle;width:183px;height:54px;"> 본 공공저작물은 공공누리 “출처표시+상업적이용금지” 조건에 따라 이용할 수 있습니다.</div>
													</c:when>
													<c:when test="${RQnttInfo.nuriType eq '3' }">
														<div class="codeView03" style="position:relative;margin:0;padding:0;margin-top:5px;background:#fff;border:1px solid #dbdbdb;padding:25px 15px 30px 225px;font-size:12px;color:#292929;font-weight:bold;"><img src="https://www.kogl.or.kr/open/web/images/images_2014/codetype/new_img_opencode3.jpg" alt="공공누리 3유형" style="position:absolute;left:20px;top:12%;vertical-align:middle;width:183px;height:54px;"> 본 공공저작물은 공공누리 “출처표시+변경금지” 조건에 따라 이용할 수 있습니다.</div>
													</c:when>
													<c:when test="${RQnttInfo.nuriType eq '4' }">
														<div class="codeView04" style="position:relative;margin:0;padding:0;margin-top:5px;background:#fff;border:1px solid #dbdbdb;padding:25px 15px 30px 260px;font-size:12px;color:#292929;font-weight:bold;"><img src="https://www.kogl.or.kr/open/web/images/images_2014/codetype/new_img_opencode4.jpg" alt="공공누리 4유형" style="position:absolute;left:20px;top:12%;vertical-align:middle;width:219px;height:54px;"> 본 공공저작물은 공공누리 “출처표시+상업적이용금지+변경금지” 조건에 따라 이용할 수 있습니다.</div>
													</c:when>
													<c:when test="${RQnttInfo.nuriType eq '9' }">
														<div class="codeView09" style="position:relative;margin:0;padding:0;margin-top:5px;background:#fff;border:1px solid #dbdbdb;padding:25px 15px 30px 190px;font-size:12px;color:#292929;font-weight:bold;"><img src="https://www.kogl.or.kr/open/web/images/images_2014/codetype/new_img_opencode09.png" alt="공공누리 이용조건(출처표시 포함) 없음" style="position:absolute;left:20px;top:12%;vertical-align:middle;width:149px;height:54px;"> 본 공공저작물은 공공누리 "자유이용" 조건에 따라 이용할 수 있습니다.</div>
													</c:when>
													<c:when test="${RQnttInfo.nuriType eq '0' }">
														<div class="codeView05" style="position:relative;margin:0;padding:0;margin-top:5px;background:#fff;border:1px solid #dbdbdb;padding:17px 15px 17px 10px;font-size:12px;color:#292929;font-weight:bold;"><img src="https://www.kogl.or.kr/open/web/images/images_2014/codetype/new_img_opencode0.jpg" alt="자유이용 불가" style="position:relative;left:0px;top:25%;vertical-align:middle;width: 190px;height:54px;"> 자유이용이 불가합니다.</div>
													</c:when>
												</c:choose>
											</c:if>
											</td>
										</tr>
									</c:if>		
									<c:if test="${(RQbbsInfo.atchmnflDwldUseAt eq 'Y' || RQbbsInfo.atchmnflDwldUseAt eq null) || manageYn eq 'Y'}">
                                    <tr <c:if test="${RQbbsInfo.fileMxmCo eq '0'}">style="display: none;"</c:if>>
                                       <th scope="row">첨부파일</th>
                                       <td colspan="3">
                                       
                                          <ul class="file">
                                          <c:forEach var="file" items="${RQnttFileList }">
                                          	<li style="margin-bottom: 5px;">
                                             <%-- <a href="/common/nttFileDownload.do?fileKey=<c:out value="${file.dwldUrl }"/>">
                                                   <c:out value="${file.fileNm }"/>&nbsp;
                                                   <strong>&nbsp;(다운로드 : <c:out value="${file.dwldCo }"/>회)</strong>
                                                      </a><br> --%>
                                                <a href="/common/nttFileDownload.do?fileKey=<c:out value="${file.dwldUrl }"/>">
												   &nbsp;<c:out value="${file.fileNm }"/>&nbsp;&nbsp;<strong>(다운로드 : <c:out value="${file.dwldCo }"/>회)</strong>
                                                </a>
                                             	<%-- 문서변환솔루션 파일변환주소 --%>
                                               	<c:if test="${not empty file.realDocPathView && file.realDocPathView}">
                                             		&nbsp;
                                             		<a href="#none" 
                                             		   class="common_padding_px_0 bgNone common_color_sky" 
                                             		   onclick="fileView('<c:out value="${file.dwldUrl}"/>', '<c:out value="${ctx}"/>');" 
                                             		   title="${file.fileNm} 바로보기(새창)"
                                            		>
                                           		 		<strong>[바로보기]</strong>
                                         		 	</a>
                                                </c:if>
                                                <c:if test="${RQbbsInfo.bbsId eq '5306149' || RQbbsInfo.bbsId eq '6000441'}">
                                             		&nbsp;
                                             		<a href="#none" 
                                             		   class="common_padding_px_0 bgNone common_color_sky" 
                                             		   onclick="fileView('<c:out value="${file.dwldUrl}"/>', '<c:out value="${ctx}"/>');" 
                                             		   title="${file.fileNm} 바로보기(새창)"
                                            		>
                                           		 		<strong>[바로보기]</strong>
                                         		 	</a>
                                                </c:if>
                                          	</li>
                                          </c:forEach>
                                          </ul>
                                     
                                       </td>
                                    </tr>
                                       </c:if>
                                    <tr id="nttDtrnDiv" class="common_display_none">
                                    	<th>게시글 삭제사유</th>
                                    	<td colspan="3">
                                    		<select id="selectnttDtrn" class="common_width_percent_100">
				                        		<option value="" selected="selected">선택</option>
				                        		<option value="불건전 내용이 포함된 게시물입니다.">불건전 내용이 포함된 게시물입니다.</option>
				                        		<option value="중복 등록된 게시물입니다.">중복 등록된 게시물입니다.</option>
				                        		<option value="개인정보가 포함된 게시물 입니다.">개인정보가 포함된 게시물 입니다.</option>
				                        		<option value="">직접 입력</option>
				                        	</select>
				                        	<br/><br/>
				                        	<input type="text" name="nttDtrn" id="nttDtrn" class="common_display_none common_width_percent_100" maxlength="128" value="">
                                    	</td>
                                    </tr>
                                    </c:otherwise>
                                 </c:choose>
                                 	<jsp:include page="./inc/ntcePd.jsp">
                                 		<jsp:param name="is_info" value="true"></jsp:param> 
                                 	</jsp:include>
                                 </tbody>
                              </table>
                           </div>
                           </form>
                           	
							
                           <!-- 버튼 -->
                           <div class="btn_st ar mgt20">
                           <c:choose>
								<c:when test="${isApple eq true }">
									
									<c:choose>
										<c:when test="${RQbbsId eq '3000350' && manageYn eq 'Y'}">
											<c:choose>
												<c:when test="${empty RQnttInfo.noticeUpperSn }">
													<a href="javascript:" title="공지사항 회수" class="green nttNoticeRtrvl common_display_none">공지사항 회수</a>
													<a href="javascript:" title="공지사항 배포" class="yellow nttNoticeWdtb">공지사항 배포</a>
												</c:when>
												<c:otherwise>
													<a href="javascript:" title="공지사항 회수" class="green nttNoticeRtrvl">공지사항 회수</a>
													<a href="javascript:" title="공지사항 재배포" class="yellow nttNoticeWdtb">공지사항 재배포</a>
												</c:otherwise>
											</c:choose>
											<a href="javascript:" title="수정" class="blue nttUpdatePage">수정</a>
											<a href="javascript:" title="삭제" class="red nttDelete">삭제</a>
										</c:when>
										<c:otherwise>
<%-- 																	<a href="javascript:" title="수정" class="blue nttUpdatePage">수정</a>
											<a href="javascript:" title="삭제" class="red nttDelete">삭제</a>--%>
											
					<jsp:include page="./inc/nttListBtn.jsp" /> 
										</c:otherwise>
									</c:choose>
								</c:when>
							<c:otherwise>
<!--                            종아요 만족도 -->
<%-- 							<c:if test="${nttStsfdg eq 'Y' }"> --%>
<%-- 								<c:import url="/sub/sch/common/commonLike.jsp" /> --%>
<%-- 							</c:if> --%>
                           <c:if test="${sttusYn eq 'Y'}">
                              <c:if test="${RQnttInfo.nttSttus eq 'W'}">
                                 <a href="javascript:" title="접수" onclick="javascript:updateNttSttus('R')">접수</a>
                              </c:if>
                              <c:if test="${RQnttInfo.nttSttus eq 'R'}">
                                 <a href="javascript:" title="완료" onclick="javascript:updateNttSttus('C')">완료</a>
                              </c:if>
                              <c:if test="${RQnttInfo.nttSttus eq 'C'}">
                                 <a href="javascript:" title="초기화" onclick="javascript:updateNttSttus('W')">초기화</a>
                              </c:if>                              
                           </c:if>   
                           
                           	<c:if test="${RQbbsInfo.confmUseAt eq 'Y'}"	>
								<c:if test="${manageAt eq 'Y' }">
									<c:if test = "${empty RQnttInfo.confmAt || RQnttInfo.confmAt eq 'N'}">
										<a href="javascript:"  data-id = "Y" title="승인" class="confmAtBtn yellow">승인</a>												
										<a href="javascript:"  data-id = "R" title="승인거절" class="confmAtBtn red">승인거절</a>
									</c:if> 
										<c:if test = "${!empty RQnttInfo.confmAt && RQnttInfo.confmAt eq 'Y'}">
											<a href="javascript:"  data-id = "N" title="승인취소" class="red confmAtBtn">승인취소</a>
										</c:if>												
									</c:if>
							</c:if>
							
							<!-- 게시물 스크랩 -->
							<c:if test="${scrpAt eq 'N'}">
								<a href="javascript:" onClick="javascript:nttScrpIns();" title="게시물 스크랩"><span>게시물 스크랩</span></a>
							</c:if>
							<c:if test="${scrpAt eq 'Y'}">
								<a href="javascript:" class="red" onClick="javascript:nttScrpDel();" title="게시물 스크랩 삭제"><span>게시물 스크랩 삭제</span></a>
							</c:if>
							<!-- //게시물 스크랩 -->
							
                           <c:if test="${updtYn eq 'Y' && (registPdResultCheck eq 'Y' || authorAt eq 'Y' || manageYn eq 'Y' || timeCheck eq 'Y')}">
                       			<a href="javascript:" title="수정" class="blue nttUpdatePage">수정</a>
                           </c:if>
                           <c:if test="${updtYn eq 'Y' && RQnttInfo.secretAt ne 'Y' && (writAuthor eq 'Y' && registPdResultCheck eq 'Y' || authorAt eq 'Y' || manageYn eq 'Y' || timeCheck eq 'Y')}">
                       			<a href="/<c:out value="${ctx}"/>/na/ntt/insertNttPage.do?mi=${mi}&bbsId=<c:out value="${RQbbsId}${arim}"/>&copyNttSn=${RQnttInfo.nttSn }<c:if test="${subjectBbsId != null}">&subjectId=<c:out value="${RQnttInfo.subjectBbsId }"/></c:if>${selHmpgId}" title="게시글 복사" class="green">게시글 복사</a>
                           </c:if>
                           
                           <c:if test="${deleteYn eq 'Y' && (registPdResultCheck eq 'Y' || authorAt eq 'Y' || manageYn eq 'Y')}">
                              <a href="javascript:" title="삭제" class="red nttDelete">삭제</a>
                           </c:if>
                           <c:if test="${RQbbsInfo.replyAt eq 'Y' && writAuthor eq 'Y'}">
                              <a href="javascript:" title="답글작성" class="nttReplyPage">답글 작성</a>
                           </c:if>
                            <a href="/<c:out value="${ctx }"/>/na/ntt/selectNttList.do?mi=<c:out value="${mi}"/>&bbsId=<c:out value="${RQbbsId }"/>" title="목록" class="black">목록</a>
                           </c:otherwise>
                           </c:choose>
                           </div>
                           <!-- //버튼 -->
                    <c:choose>
                    <c:when test="${isApple eq true }">
                    </c:when>
                    <c:otherwise>
                         <c:if test="${RQbbsInfo.answerTy eq 'Y'}">
                        <!-- reply -->
                        <section class="BD_replyWrap">
                           <section class="BD_boxReply">
                              <div class="BD_reply-head">
                                 <form id="answerForm" name="answerForm" enctype="multipart/form-data" method="post">
                                 <div class='hiddenType' style="display:none;">
									<input type="hidden" name="clasHmpgId" value="${clasHmpgId}" />
									<input type="hidden" name="clubHmpgId" value="${clubHmpgId}" />
                                    <input type="hidden" name="bbsId" value="<c:out value="${RQbbsId }"/>"/>
                                    <input type="hidden" name="bbsPrpos" value="<c:out value="${RQbbsInfo.bbsPrpos }"/>"/>
                                    <input type="hidden" name="nttSn" value="<c:out value="${RQnttInfo.nttSn }"/>"/>
                                    <input type="hidden" name="answerSj" value="제목없음" />
                                    <input type="hidden" name="answerSn" id="answerSn"/>
                                    <input type="hidden" name="updtAnswerCn" id="updtAnswerCn"/>
                                    <input type="hidden" name="upperAnswerSn" id="upperAnswerSn"/>
                                  </div>
                                    <p class="info">
                                       <span>전체댓글수<strong id="_countComment">총 ${fn:length(RQanswerList) }개</strong></span>
                                     <c:if test="${answerYn eq 'Y'  }">
                                     
                                     <span>&nbsp;   비밀댓글 사용    <input type='checkbox' id='secretAnswerAt' name='secretAnswerAt' value='N' title = "비밀댓글 사용 여부를 체크하세요"/></span>&nbsp; &nbsp;
                                     <input type='hidden' id ='fileCk' name='fileCk' value='N'>
                                     <c:if test="${RQbbsInfo.answerFileUseAt eq 'Y' }">
                                     <span> &nbsp;  &nbsp; &nbsp; 첨부파일 : <input type='file' name='file' id='answerFileUpload' class='answerFileUpload' value='' title = "첨부할 파일을 선택하세요"/></span>
                                     </c:if>
                                     </c:if> 
<!--                                        <span class="warning">로그인 후 작성이 가능하며 욕설, 상업적인 내용, 특정사안을 비방하는 내용 등은 예고 없이 삭제될 수 있습니다.</span> -->
                                    </p>
                                   <c:if test="${answerYn eq 'Y' && pccWriteAuth eq 'N'}">
										<p class="write">
											<textarea name="answerCn" id="answerCn" title="댓글 입력" class="txtArea"></textarea>
											<button type="button" class="insertAnswer">댓글달기</button>
										</p>
										<p><strong id="_writedByte">0</strong>/ <span id="max_byte">500</span> byte</p>
									</c:if>
									<c:if test="${ pccWriteAuth eq 'Y' }">
										<p class="write">
											<textarea name="answerCn" id="answerCn" title="댓글 입력" class="txtArea"></textarea>
											<button type="button" class="certification">댓글달기</button>
										</p>
										<p><strong id="_writedByte">0</strong>/ <span id="max_byte">500</span> byte</p>
									</c:if>
									
                                 </form>
                              </div>
                              <div class="BD_reply-body">
                                 <c:if test="${!empty RQanswerList }">
                                 <ul id="replyList">
                                    <c:forEach var="rep" items="${RQanswerList }" varStatus="status">
                                    <li id="replyView<c:out value="${rep.answerSn }"/>" <c:if test="${rep.level eq 2 }">style="padding-left:15px;"</c:if>>
                                    <c:if test="${ rep.answerUseAt eq 'Y'}">
                                       <p class="user">
                                       <%-- 비밀댓글(작성자) --%>
                                       <c:choose>
                                       	<c:when test="${rep.secretAt eq 'Y'}">
                                       	 <a href="javascript:">
                                       	 	<c:choose>
			                                	<c:when test="${superAuth eq 'Y' || homeAdminAuth eq 'Y' || rep.secretAnswerAccessCheck eq 'Y' || bbsAnswerManageCheck eq 'Y' || clasMberClasAuthorTy eq '1' ||clasMberClasAuthorTy eq '0'}"><%-- 총관리자 /본인 댓글/게시판관리자 --%>
			                                    	<c:if test="${rep.level eq 2 }">[RE]</c:if>[비밀글]<c:out value="${rep.answerRegNm }"/>
			                                    	 	
			                                    </c:when>
			                                    <c:otherwise>
			                                    	<c:if test="${rep.level eq 2 }">[RE]</c:if>***
			                                    </c:otherwise>
			                             	</c:choose>
                                       	 </a>
                                       	 <span>${rep.answerRegDt }</span>
                                       	</c:when>
                                       	<c:otherwise>
                                      	<a href="javascript:"><c:if test="${rep.level eq 2 }">[RE]</c:if><c:out value="${rep.answerRegNm }"/></a>
                                      	<span>${rep.answerRegDt }</span>
                                       	</c:otherwise>
	                                   </c:choose>
	                                   <%-- //비밀댓글(작성자) --%>
	                                   
                                      </p>
                                      </c:if>
                                       <div   >
                                       	  <p class="_display_mode _comment_body">
                                       	  <%-- 비밀댓글(내용) --%>
	                                          <c:choose>
	                                          	<c:when test="${rep.secretAt eq 'Y'}">
	                                          		<span > 
			                                          	<c:choose>
			                                          		<c:when test="${superAuth eq 'Y' || homeAdminAuth eq 'Y'|| rep.secretAnswerAccessCheck eq 'Y' || bbsAnswerManageCheck eq 'Y'  || clasMberClasAuthorTy eq '1' ||clasMberClasAuthorTy eq '0'}"><%-- 총관리자 /본인 댓글/게시판관리자 --%>
			                                          			<c:if test="${ rep.answerUseAt eq 'Y'}">[비밀글]</c:if>${fn:replace(fn:replace(rep.answerCn , lf, "<br/>"), sp, "&nbsp")}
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
	                                          <%-- //비밀댓글(내용) --%>
	                                         
                                          </p>
                                           <br>
	                                          <span style="float: right;      font-size:13px;">
	                                          <c:if test="${rep.fileNm ne null &&  rep.fileNm ne ''}">
	                                    <c:choose>
					                                   	<c:when test="${rep.secretAt eq 'Y'}">
					                                   	<c:if test="${superAuth eq 'Y' || homeAdminAuth eq 'Y' || rep.secretAnswerAccessCheck eq 'Y' || bbsAnswerManageCheck eq 'Y'|| clasMberClasAuthorTy eq '1' ||clasMberClasAuthorTy eq '0' }"><%-- 총관리자 /본인 댓글/게시판관리자 --%>
					                                   &nbsp;<a href='/common/answerFileDownload.do?dwldUrl=${rep.dwldUrl}'><span style="color:black;">첨부파일 :</span> ${rep.fileNm}</a>
					                                   </c:if>
					                                   </c:when>
					                                   <c:otherwise>
					                                   &nbsp;<a href='/common/answerFileDownload.do?dwldUrl=${rep.dwldUrl}'><span style="color:black;">첨부파일 :</span> ${rep.fileNm}</a>
					                                   </c:otherwise>
					                                   
					                                   </c:choose> 
	                                   </c:if>
	                                   </span>
	                                   
	                                   <c:choose>
										<c:when test="${answerYn eq 'Y'  }">
										
                                          <div class="BD_reply-btn">
                                          <c:if test="${rep.level eq 1 && rep.answerUseAt eq 'Y' }">
                                          <button class="replyAnswer" data-id="<c:out value="${rep.answerSn }"/>">답글</button>
                                          </c:if>
                                          <c:if test="${(manageYn eq 'Y' || RQmberId eq rep.answerRegId) && rep.answerUseAt eq 'Y' }">
                                             <button class="answerUpadteMode" data-id="<c:out value="${rep.answerSn }"/>">수정</button>
                                             <button class="answerDelete" data-id="<c:out value="${rep.answerSn }"/>">삭제</button>
                                          </c:if>
                                          </div>
                                          
										</c:when>                         
										<c:otherwise>
										 <c:if test="${(manageYn eq 'Y' || RQmberId eq rep.answerRegId) && rep.answerUseAt eq 'Y' }">
                                          <div class="BD_reply-btn">
                                             <button class="answerUpadteMode" data-id="<c:out value="${rep.answerSn }"/>">수정</button>
                                             <button class="answerDelete" data-id="<c:out value="${rep.answerSn }"/>">삭제</button>
                                          </div>
                                          </c:if>
										</c:otherwise>        
	                                   </c:choose>
                                       </div>
                                    </li>
                                    <li class="reply" id="replyUpdt<c:out value="${rep.answerSn }"/>" style="display:none;">
                                    <form id="answerUpdtForm<c:out value="${rep.answerSn }"/>" name="answerUpdtForm<c:out value="${rep.answerSn }"/>" enctype="multipart/form-data" method="post">
                                       <p class="user">
                                       <%-- 비밀댓글 체크박스 --%>
                                       <a href="javascript:"><c:out value="${rep.answerRegNm }"/></a>
                                       		<span>${rep.answerRegDt }</span>
                                       		&nbsp; 비밀댓글  <input type='checkbox' class='updateSecretAnswerAt' name='updateSecretAnswerAt' value='${rep.secretAt}'  title = "비밀댓글 사용 여부를 체크하세요"/>
                                       		<input type="hidden" id ="fileCk${rep.answerSn }" name="fileCk" value="N">
                                       		<c:choose>
                                       			<c:when test="${rep.fileNm eq null && rep.fileNm ne ''   }">
                                       			<c:if test="${RQbbsInfo.answerFileUseAt eq 'Y' }">
                                       				&nbsp; <span> 첨부파일등록 : <input type='file' name='file' id='answerFileUpload<c:out value="${rep.answerSn }"/>' class='answerFileUpload answerFile' value='' title = "첨부할 파일을 선택하세요"/></span>
                                       				</c:if>
                                       			</c:when>
                                       			<c:otherwise>
                                       				<span id="fl${rep.answerSn }"> 첨부파일 : ${rep.fileNm} &nbsp;<a id="fldwnld${rep.answerSn }" href="javascript:answerFileDelete(${rep.answerSn })"><img alt="댓글 첨부파일 삭제" src="/images/sch/com/fm/delete.png" style="width:15px;height:15px;"></a></span>
                                       			</c:otherwise>
                                       		</c:choose>
                                       		
                                       	<%-- //비밀댓글 체크박스 --%>
                                       	</p>
                                       	
                                       <div>
                                          <textarea style="width:82%;" name="answerCn${rep.answerSn }" id="answerCn<c:out value="${rep.answerSn }"/>">${rep.answerCn}<%-- ${fn:replace(rep.answerCn , sp, "&nbsp")} --%></textarea>
                                          <div class="BD_reply-btn"><button class="answerCancel" data-id="<c:out value="${rep.answerSn }"/>">취소</button></div>
                                          <button type="button" class="btn updateAnswer" data-id="<c:out value="${rep.answerSn }"/>"><span>댓글수정</span></button>
                                       </div>
                                       </form>
                                    </li>
                                    
                                    <!--  댓글 답글-->
                                     <li class="answerReply" id="reply<c:out value="${rep.answerSn }"/>" style="display:none;">
                                     <form id="answerReplyForm<c:out value="${rep.answerSn }"/>" name="answerReplyForm<c:out value="${rep.answerSn }"/>" enctype="multipart/form-data" method="post">
                                     <span>&nbsp;   비밀댓글 사용    <input type='checkbox' class='secretAnswerAt' name='secretAnswerAt' value='N'  title = "비밀댓글 사용 여부를 체크하세요"/></span>&nbsp; &nbsp;
   									<c:if test="${RQbbsInfo.answerFileUseAt eq 'Y' }">
                                     <span> &nbsp;  &nbsp; &nbsp; 첨부파일 : <input type='file' name='file' id="replyFile<c:out value="${rep.answerSn }"/>" value=''/></span>
                                     </c:if>
                                      <c:if test="${RQbbsInfo.answerFileUseAt ne 'Y' }">
                                     <input type='hidden' name='file' id="replyFile<c:out value="${rep.answerSn }"/>" value=''/>
                                     </c:if>
                                     <div>
                                          <textarea style="width:82%;" name="answerCn${rep.answerSn }" id="answerCn<c:out value="${rep.answerSn }"/>"></textarea>
                                          <div class="BD_reply-btn" style="top:-6px;">
                                          <button class="replyAnswerCancel" data-id="<c:out value="${rep.answerSn }"/>" >취소</button></div>
                                          <button type="button" class="btn replyInsert" data-id="<c:out value="${rep.answerSn }"/>"><span>답글달기</span></button>
                                       </div>
                                     </form>
                                      </li>
                                    </c:forEach>
                                    
                                 </ul>
                                 </c:if> 
                       
                                 <%--<!-- 더보기버튼  -->
                                 <p class="btnMore" style="display:none;"><a href="" id="btnMore">더보기<img src="../images/sch/sub/arrowMore.gif" alt="더보기 화살표"></a></p>
                                 --%>
                                 <c:if test="${empty RQanswerList }">
                                 <p class="BD_noReply" >등록된 댓글이 없습니다. 여러분의 한마디를 남겨주세요~</p>
                                 </c:if>
                              </div>
                           </section>
                        </section>
                        <!-- //reply -->
                        </c:if>
                        
                        <!-- 다음글 이전글 -->
                        <c:if test="${!empty RQprevNttInfo || !empty RQnextNttInfo  }">
                        <nav class="BD_listNavi">
                           <ul>
                              <c:if test="${!empty RQprevNttInfo}">
                              <li class="prev">
	                                 <a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${RQprevNttInfo.nttSn}"/>${selHmpgId}">
                                    <strong>이전글</strong>
                                    <span><c:out value="${RQprevNttInfo.nttSj }"/></span>
                                 </a>
                              </li>
                              </c:if>
                              <c:if test="${!empty RQnextNttInfo  }">
                              <li class="next">
									<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${RQnextNttInfo.nttSn}"/>${selHmpgId}">
                                    <strong>다음글</strong>
                                    <span><c:out value="${RQnextNttInfo.nttSj }"/></span>
                                 </a>
                              </li>
                              </c:if>
                           </ul>
                        </nav>
                        </c:if>
                        <!-- //다음글 이전글 -->
                        
                        <!-- 게시물 이동 -->
                        <c:if test="${!empty moveList}">
                           <div class="BD_table" style="border-top:1px solid #9298af !important;">
                              <table class="ac">
                                 <tr>
                                    <td width="15%"><strong>게시물<br> 이동/복사</strong></td>
                                    <td>
                                    
                                       <select id="selectMove" title="게시물이동/복사">
                                          <c:forEach var="moveList" items="${moveList}" varStatus="status">
                                             <option value="<c:out value="${moveList.cntntsId}"/>"><c:out value="${moveList.menuNavi}"/></option>
                                          </c:forEach>
                                       </select>
                                    </td>
                                    <td>
                                       <div class="btn_st ac mgt20" style="margin-top:0px !important;">
                                          <a href="javascript:void(0);" class="btnMove">이동</a>
                                          <a href="javascript:void(0);" class="btnCopy">복사</a>
                                       </div>
                                    </td>
                                 </tr>
                              </table>
                           </div>
                        </c:if>
                        <!-- //게시판 이동 -->      

                    </c:otherwise>
                    </c:choose>

                    <%-- 문서변환 전달폼 --%>
                    <form name="nttFileViewForm" id="nttFileViewForm" method="post" >
	                    <input type="hidden" id="flpth" name="flpth" value="N" />
	                    <input type="hidden" id="bbsId" name="bbsId" value="N" />
	                    <input type="hidden" id="nttSn" name="nttSn" value="N" />
	                    <input type="hidden" id="fileSn" name="fileSn" value="N" />
	                    <input type="hidden" id="fileNm" name="fileNm" value="N" />
	                    <input type="hidden" id="dwldUrl" name="dwldUrl" value="N" />
                    </form>
<!-- 게시물 만족도 평가 -->
<c:if test="${RQbbsInfo.stsfdgUseAt eq 'Y'}">
	<c:import url="/WEB-INF/jsp/nfu/sch/co/na/csnstNttView.jsp" /> 
</c:if>
<!-- 게시물 만족도 평가 -->
<script>
	$(function () {
		$(".replyAnswer").click(function () {
			var data = $(this).attr("data-id");
			$("#reply"+data).show();
		});
		
		
		$('.replyInsert').click(function(){
	    	  var data = $(this).attr("data-id");
	    	  $("#upperAnswerSn").val(data);
	          var hiddenType = $('.hiddenType').clone(true);
	          var updateform = '#answerReplyForm'+data;
	         
	          $(updateform).append(hiddenType);
				if($("#replyFile"+data).val() != ''){
		    	 var fileSize = document.getElementById("replyFile"+data).files[0].size;
		    	 var fileMaxSize = 50 * 1024 * 1024;
			     if(fileSize > fileMaxSize){
			    	  alert("댓글 첨부파일의 용량이 50MB를 초과 했습니다.");
			    	  return;
			      } 
				}
	         if(  $(updateform).find("#answerCn"+data).valueEmpty()) {
	               alert("내용을 입력해주세요.");
	               $(updateform).find("#answerCn"+data).focus();
	               return;
	           }
	         
	         if(!confirm('댓글을 등록하시겠습니까?')){
	            return;
	         }
	         $(updateform).find("#answerCn"+data).attr("name","answerCn");
	         $(updateform).ajaxSubmit({
	               data : $(updateform).serialize(),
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
	});
               
	//게시물 스크랩 등록
	function nttScrpIns() {
    	var nttSn = $("input[name=nttSn]").val();
        var bbsId = $("input[name=bbsId]").val();
               	
        if(nttSn == "" || nttSn == null){
        	alert("게시물을 인식할 수 없습니다. \n재접속 후 다시 시도해주십시오.");
        } else {
			/*
				nttViewForm에 추가한 mi hidden input값 때문에 일반게시판 수정 페이지 이동시 에러 발생하여 
				게시물 스크랩 버튼 클릭할 때 formData에 값을 넣어 주는 방법으로 수정
			*/
			let formData = $("#nttViewForm").serialize();
	        formData += "&mi=${currMenuId}";
	        
	        if(!confirm("게시물을 스크랩 하시겠습니까?")){
				return false;
			}
	               		
	   		$.ajax({
	   			type : "POST",
	   			dataType : "json",
	   			data : formData,
	   			url : "/${ctx}/mp/ntt/insertNttScrpInfo.do",
	   			success : function(result){
	   				if(result.resultAt == 'L'){
	   					alert("로그인 정보가 없습니다. \n다시 로그인한 후 이용해 주세요.");
	   				} else if(result.resultAt == 'D'){
	   					alert("해당 게시물은 이미 스크랩이 되어 있습니다. \n스크랩된 게시물은 꿈e온 마이페이지에서 확인하실 수 있습니다.");
	   				} else if(result.resultAt == 'N'){
	   					alert("오류가 발생하였습니다. \n관리자에게 문의하십시오.");
	   				} else if(result.resultAt == 'Y') {
	   					alert("게시물이 스크랩 되었습니다. \n추가된 게시물은 꿈e온 마이페이지에서 확인하실 수 있습니다.");
	   					location.href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${RQnttInfo.nttSn}"/>${selHmpgId}";
	   				}
	   			},
	   			error : function(result){
	   				alert("오류가 발생하였습니다. \n관리자에게 문의하십시오.");
	   			}
	   		});
		}
	}
             	
	//게시물 스크랩 취소
    function nttScrpDel() {
    	var nttSn = $("input[name=nttSn]").val();
               	
        if(nttSn == "" || nttSn == null){
        	alert("게시물을 인식할 수 없습니다. \n재접속 후 다시 시도해주십시오.");
        } else {
			/*
				nttViewForm에 추가한 mi hidden input값 때문에 일반게시판 수정 페이지 이동시 에러 발생하여 
				게시물 스크랩 버튼 클릭할 때 formData에 값을 넣어 주는 방법으로 수정
			*/
			
        	if(!confirm("게시물 스크랩을 삭제 하시겠습니까?")){
    			return false;
    		}
			
       		$.ajax({
    			type : "POST",
    			dataType : "json",
    			data : {
    				nttSn : nttSn,
    				delTy : '1'
    			},
    			url : "/${ctx}/mp/ntt/deleteNttScrpInfo.do",
    			success : function(result){
    				if(result.resultAt == 'Y'){
    					alert("게시물 스크랩이 삭제되었습니다.");
    					location.href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${RQnttInfo.nttSn}"/>${selHmpgId}";
    				} else {
    					alert("오류가 발생하였습니다. \n관리자에게 문의하십시오.");
    				}
    			},
    			error : function(result){
    				alert("오류가 발생하였습니다. \n관리자에게 문의하십시오.");
    			}
    		});
       	}
	}
</script>
                   
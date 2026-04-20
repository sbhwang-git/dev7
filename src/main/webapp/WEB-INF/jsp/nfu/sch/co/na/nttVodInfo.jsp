<%@page import="java.util.Map"%>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="appleInfo" value="${ssId }_SSmberInfo_apple_sch" />
<script src="/js/sch/fileUpload.js"></script>
<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
    pageContext.setAttribute("sp", " ");
</jsp:scriptlet>
<%
Map RQbbsInfo = (Map) request.getAttribute("RQbbsInfo");
String registPdUseAt = AddonUtil.nvlEmpty((String)RQbbsInfo.get("registPdUseAt"));
String registPdCheck = AddonUtil.nvlEmpty((String)RQbbsInfo.get("registPdCheck"));
if(!registPdUseAt.equals("N") && registPdCheck.equals("Y")){
   request.setAttribute("registPdResultCheck", "Y");
}
%>

<style>
/* 콘텐츠 레이어 */
.Pstyle {
	opacity:0;
	display:none;
	position:relative;
	width:auto;
	height:auto;
	border:5px solid #fff;
	padding:20px;
	background-color:#fff;
	overflow: auto;
}
.imgClass{text-align:center};
</style>

<script>

	$(function(){
		
	
		/* 비밀댓글 추가 */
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
		 
			$(".reply").on("change",".answerFile" ,function () {
		  		var fileCk =$(this).val();
		  		var data = $(this).attr("data-id");
		  		if (fileCk != ""){
		  			$("#fileCk"+data).val("Y");
		  		}else{
		  			$("#fileCk"+data).val("N");
		  		}
		  	
		  	  });
		      $("#answerFileUpload").change(function () {
		  		var fileCk =$(this).val();
		  		if (fileCk != ""){
		  			$("#fileCk").val("Y");
		  		}else{
		  			$("#fileCk").val("N");
		  		}
		  	
		  	  });	
		/*//비밀댓글 추가 */
		
		$(".certification").click(function () {
			location.href="/<c:out value="${ctx}"/>/common/certification.do?mi=<c:out value="${mi}"/>"	;
		});
		 // 게시물 이동
	      $(".btnMove").click(function(){
	         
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
	                  location.href = "/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?bbsId=<c:out value="${RQbbsId}"/>";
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
	                  location.href = "/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?bbsId=<c:out value="${RQbbsId}"/>";
	               }else if (data=="2"){
	            	   alert("해당 게시판에 권한이 없습니다");
	               }
	               
	            },
	            error : function(data) {
	               alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	            }    
	         });            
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
			$('#nttViewForm').attr('action','/${ctx}/na/ntt/updateNttPage.do').submit();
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
		      //파일 용량 체크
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
	            url: "/${ctx}/na/ntt/deleteNttAnswer.do",
	            dataType: "json",
	            async: true,
	            success: function(responseText, statusText){
	            	alert('댓글이 삭제되었습니다.');
	            	location.href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${RQnttInfo.nttSn}${selHmpgId}";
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
			 var nttDtrn = $("#nttDtrn").val();
	    	 
			 <%--관리자 로그인시 삭제 사유 등록--%>
			 if(manageYn == "Y"){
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
			$("#nttViewForm").ajaxSubmit({
				data : $("#nttViewForm").serialize(),
	            url: "/${ctx}/na/ntt/deleteNttInfo.do",
	            dataType: "json",
	            async: true,
	            success: function(responseText, statusText){
	            	alert('게시물이 삭제되었습니다.');
	            	location.href="/${ctx}/na/ntt/selectNttList.do?bbsId=${RQbbsId}${selHmpgId}";
	            },error : function(responseText, statusText){
	            	msg = "게시물 삭제가 일시적으로 원활하지 않아 처리되지 않았습니다."
			    		+"\n다시 한번 삭제해주시기 바랍니다.";
	            	privateInfoLimit(responseText.resultAt,msg);
				    $("#nttUpdateAt").val("N");
           		} 
	        });
		})
		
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
        	   var fileUpload = "<span> 첨부파일 : <input type='file' name='file' id='answerFileUpload"+answerSn+"' class='answerFileUpload"+answerSn+" answerFile' data-id='"+answerSn+"' value=''/></span>"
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
								<form name="nttViewForm" id="nttViewForm" method="post" >
								<input type="hidden" name="clasHmpgId" value="${clasHmpgId}" />
								<input type="hidden" name="clubHmpgId" value="${clubHmpgId}" />
                       			<input type="hidden" id="nttUpdateAt" value="N" />
								<input type="hidden" name="bbsId" value="<c:out value='${RQnttInfo.bbsId }'/>"/>
								<input type="hidden" name="nttSn" value="<c:out value='${RQnttInfo.nttSn }'/>"/>
								<input type="hidden" name="bbsPrpos" value="<c:out value="${RQbbsInfo.bbsPrpos }"/>"/>
								<input type="hidden" name="upperNttSn" value="<c:out value='${RQnttInfo.upperNttSn }'/>"/>
									<div class="BD_table photo">
										<table>
											<caption><c:out value="${RQnttInfo.nttSj}"/> 상세 보기</caption>
											<colgroup>
												<col style="width: 15%;">
												<col>
											</colgroup>
											<tbody>
												<tr>
													<th scope="col" colspan="4" class="title"><c:out value='${RQnttInfo.nttSj }'/></th>
												</tr>
												<tr>
													<th scope="row">작성자</th>
													<td><c:out value='${RQnttInfo.regNm }'/></td>
													<th scope="row">등록일</th>
													<td>
														<c:choose>
															<c:when test="${!empty RQnttInfo.trnsferUpdtDt }"><fmt:formatDate value="${RQnttInfo.trnsferUpdtDt}" pattern="yyyy.MM.dd"/></c:when>
															<c:otherwise><fmt:formatDate value="${RQnttInfo.regDt}" pattern="yyyy.MM.dd"/></c:otherwise>
												   		</c:choose>
													</td>
												</tr>
												<tr>
												 <td colspan="4">
												 	<c:choose>
														<c:when test="${!empty RQnttInfo.aditCol1}">
														<p class="vid">
											 				<video  width="100%" height="100%" preload="metadata" controls="controls" <c:if test="${RQbbsInfo.atchmnflDwldUseAt eq 'N' && manageYn eq 'N'}"> controlsList="nodownload"</c:if> id="videoCk">
															<source src="<c:out value='${RQnttInfo.aditCol2 }' />" type="video/mp4" />
															</video>
															
															<c:if test="${RQnttInfo.nttSn eq '100024136'}">
																<div class="video-description">
															        <h4>동영상 대체 텍스트</h4>
															        <p>
															        	안녕하세요! 저희는 경남고성음악고등학교의 밴드부 '딜레마' 입니다!
															        	
															        	이번 국제교류에서 오이타니시 고교 학생분들과 함께 해서 굉장히 기쁩니다!
															        	
															        	이 곡은 한국의 유명가수 임재번의 '이 밤이 지나면' 입니다!
															        	
															        	그럼 잘 들어주세요!
															        	
															        	[음악 시작 – 임재범 '이 밤이 지나면' 연주 및 노래 진행]
															        	
															        	(보컬과 밴드 연주가 함께 진행됨)
															        	
															        	[음악 종료]
															        	
															        	[밴드 연주 시작 – Kaz Rodriguez 'Hero' (보컬 없이 밴드 연주만 진행)]
															        	
															        	(드럼, 기타, 베이스 등 악기 중심의 연주가 진행됨)
															        	
															        	[연주 종료]
															        	
																		여러분들 끝까지 들어주셔서 감사합니다!
																		
																		다시 한 번 함께하게 되어서 즐겁고 좋았습니다.
																		
																		지금까지 경남고성음악고교의 밴드부 '딜레마'였습니다!
															        </p>
															    </div>
															</c:if>
														</p>
														</c:when>
														<c:otherwise>
															  <c:forEach var="file" items="${RQnttFileList }">
															   <c:if test="${file.fileTy eq 'vod' }">
																 <%-- <video width="640" height="360"  controls="controls">
																 	<source src="<c:out value='${file.flpth}' />" type="video/mp4" />
																 </video> --%>
																	<object id="MoviePlayer" classid="CLSID:6BF52A52-394A-11D3-B153-00C04F79FAA6" width="550" height="430">
																		<param name="URL" value="${file.flpth}" />
																		<param name="volume" value="100" />
																		<param name="autoStart" value="true" />
																		<param name="mute" value="mini" />
																		<param name="enabled" value="true" />
																		<param name="loop" value="true" />
																		Internet Explorer에서만 실행할 수 있는 동영상입니다.
																		<!--[if !IE]>--> 
																		<object type="video/x-mx-wmv" data="${file.flpth}" width="550" height="430"> 
																		<param name="autoplay" value="true" /> 
																		<param name="controller" value="true" /> 
																		</object> 
																		<!--<![endif]--> 
																	</object>																 
																</c:if>
															  </c:forEach>
														</c:otherwise>
													</c:choose>													 
												 </td>
												</tr>
												<tr>
													<td colspan="4">
														<c:choose>
			                                       	   	 <c:when test="${RQbbsInfo.editrUseAt eq 'Y'}">
			                                       	   	 	 <c:out value="${nttInfoCn }" escapeXml = "false"/>
			                                       	   	 </c:when>
			                                       	   	 <c:otherwise>
			                                       	   	 	${fn:replace(fn:replace(nttInfoCn , lf, "<br/>"), sp, "&nbsp")}  
			                                       	   	 </c:otherwise>
			                                       	    </c:choose>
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
											    <c:if test="${!empty RQnttInfo.nuriType}">
												<tr>
													<th scope="row"><label for="nuriType">공공누리 타입</label></th>
													<td colspan="3">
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
													</td>
												</tr>
												</c:if>
											    </c:if>
											  	<c:if test="${!empty RQnttFileList }">
											  		<c:if test="${(RQbbsInfo.atchmnflDwldUseAt eq 'Y' || RQbbsInfo.atchmnflDwldUseAt eq null) || manageYn eq 'Y'}">
												<tr>
													<th scope="row">첨부파일</th>
													<td colspan="3">
														<ul class="file">
														<c:forEach var="file" items="${RQnttFileList }">
															<li>
																<a href="/common/nttFileDownload.do?fileKey=<c:out value="${file.dwldUrl }"/>">
																		<c:out value="${file.fileNm }"/>&nbsp;
																			<strong>&nbsp;(다운로드 : <c:out value="${file.dwldCo }"/>회)</strong>
																				</a>
															</li>
														</c:forEach>
														</ul>
													</td>
												</tr>
											  </c:if>	
											 	</c:if>
												<jsp:include page="./inc/ntcePd.jsp">
			                                 		<jsp:param name="is_info" value="true"></jsp:param> 
			                                 	</jsp:include>
                          				      <tr id="nttDtrnDiv" class="common_display_none">
			                                    	<th>게시글 삭제사유</th>
			                                    	<td colspan="3">
			                                    		<select id="selectnttDtrn" class="common_width_percent_100" title="게시글 삭제 사유">
							                        		<option value="" selected="selected">선택</option>
							                        		<option value="불건전 내용이 포함된 게시물입니다.">불건전 내용이 포함된 게시물입니다.</option>
							                        		<option value="중복 등록된 게시물입니다.">중복 등록된 게시물입니다.</option>
							                        		<option value="개인정보가 포함된 게시물 입니다.">개인정보가 포함된 게시물 입니다.</option>
							                        		<option value="">직접 입력</option>
							                        	</select>
							                        	<br/><br/>
							                        	<input type="text" name="nttDtrn" id="nttDtrn" class="common_display_none common_width_percent_100" title="직접입력" maxlength="128" value="">
			                                    	</td>
			                                    </tr>
											</tbody>
										</table>
									</div>
									</form>
									<!-- 종아요 만족도 -->
<%-- 									<c:if test="${nttStsfdg eq 'Y' }"> --%>
<%-- 										<c:import url="/sub/sch/common/commonLike.jsp" /> --%>
<%-- 									</c:if> --%>
									
									<!-- 버튼 -->
									<div class="btn_st ar mgt20">
									<!-- 게시물 스크랩 -->
									<c:if test="${scrpAt eq 'N'}">
										<a href="javascript:" onClick="javascript:nttScrpIns();" title="게시물 스크랩"><span>게시물 스크랩</span></a>
									</c:if>
									<c:if test="${scrpAt eq 'Y'}">
										<a href="javascript:" class="red" onClick="javascript:nttScrpDel();" title="게시물 스크랩 삭제"><span>게시물 스크랩 삭제</span></a>
									</c:if>
									<!-- //게시물 스크랩 -->
									<c:choose>
									<c:when test="${isApple eq true}">
										<jsp:include page="./inc/nttListBtn.jsp" />
									</c:when>
									<c:otherwise>
										<c:if test="${RQnttInfo.noticeAt eq 'N'}">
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
									</c:if>
			                            <c:if test="${updtYn eq 'Y' && (registPdResultCheck eq 'Y' || authorAt eq 'Y' || manageYn eq 'Y' || timeCheck eq 'Y')}">
			                       			<c:if test="${RQbbsId eq '3000350' || (RQbbsId ne '3000350' && empty RQnttInfo.noticeUpperSn)}">
												<a href="javascript:" title="수정" class="blue nttUpdatePage">수정</a>
											</c:if>
										</c:if>
										<c:if test="${deleteYn eq 'Y' && (registPdResultCheck eq 'Y' || authorAt eq 'Y' || manageYn eq 'Y')}">
											<a href="javascript:" title="삭제" class=" nttDelete">삭제</a>
										</c:if>
										<a href="/${ctx }/na/ntt/selectNttList.do?bbsId=${RQbbsId }&subjectId=<c:out value="${RQnttInfo.subjectBbsId }"/>${selHmpgId}" title="목록" class="black">목록</a>
									</c:otherwise>
									</c:choose>
									</div>
									<!-- //버튼 -->

						<!--이미지 원본 보기 -->
						<div id="photoViewDiv" class="Pstyle" style="display:none; width:60%; height:90%;">
							<div id="photoViewDivCnt">
							</div>
						</div>
						
					<c:choose>
                    <c:when test="${isApple eq true }">
                    </c:when>
                    <c:otherwise>	
						<!-- 다음글 이전글 -->
						<c:if test="${!empty RQprevNttInfo || !empty RQnextNttInfo  }">
						<nav class="BD_listNavi">
							<ul>
								<c:if test="${!empty RQprevNttInfo}">
								<li class="prev">
									<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${RQprevNttInfo.nttSn}${selHmpgId}">
										<strong>이전글</strong>
										<span>${RQprevNttInfo.nttSj }</span>
									</a>
								</li>
								</c:if>
								<c:if test="${!empty RQnextNttInfo  }">
								<li class="next">
									<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${RQnextNttInfo.nttSn}${selHmpgId}">
										<strong>다음글</strong>
										<span>${RQnextNttInfo.nttSj }</span>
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
                                     
                                     <span>&nbsp;   비밀댓글 사용    <input type='checkbox' id='secretAnswerAt' name='secretAnswerAt' value='N' /></span>&nbsp; &nbsp;
                                     <input type='hidden' id ='fileCk' name='fileCk' value='N'>
                                     <c:if test="${RQbbsInfo.answerFileUseAt eq 'Y' }">
                                     <span> &nbsp;  &nbsp; &nbsp; 첨부파일 : <input type='file' name='file' id='answerFileUpload' class='answerFileUpload' value=''/></span>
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
                                       		&nbsp; 비밀댓글  <input type='checkbox' class='updateSecretAnswerAt' name='updateSecretAnswerAt' value='${rep.secretAt}' />
                                       		<input type="hidden" id ="fileCk${rep.answerSn }" name="fileCk" value="N">
                                       		<c:choose>
                                       			<c:when test="${rep.fileNm eq null && rep.fileNm ne ''   }">
                                       			<c:if test="${RQbbsInfo.answerFileUseAt eq 'Y' }">
                                       				&nbsp; <span> 첨부파일등록 : <input type='file' name='file' id='answerFileUpload<c:out value="${rep.answerSn }"/>' class='answerFileUpload answerFile' value=''/></span>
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
                                     <span>&nbsp;   비밀댓글 사용    <input type='checkbox' class='secretAnswerAt' name='secretAnswerAt' value='N' /></span>&nbsp; &nbsp;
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
								
							</c:otherwise>
							</c:choose>
							<!-- 게시물 만족도 평가 -->
							<c:if test="${RQbbsInfo.stsfdgUseAt eq 'Y'}">
								<c:import url="/WEB-INF/jsp/nfu/sch/co/na/csnstNttView.jsp" /> 
							</c:if>
							<!-- 게시물 만족도 평가 -->

 <script>
                    $(function () {
                    	
                    	document.getElementsByTagName('video')[0].addEventListener('error', function(event) {
							  var add = '<img src="/images/sch/co/na/movie_trans_time.jpg" alt="동영상 변환작업이 진행중입니다. 변환이 완료된 후에는 정상적으로 이용이 가능합니다."/>';
							  $(".vid").html("");
							  $(".vid").html(add);
						});
                    	
                    	$('#videoCk source').on('error', function() {
							  var add = '<img src="/images/sch/co/na/movie_trans_time.jpg" alt="동영상 변환작업이 진행중입니다. 변환이 완료된 후에는 정상적으로 이용이 가능합니다."/>';
							  $(".vid").html("");
							  $(".vid").html(add);
							});                    	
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
                    </script>
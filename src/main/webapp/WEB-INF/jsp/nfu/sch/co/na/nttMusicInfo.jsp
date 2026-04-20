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
<!-- <style>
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
</style> -->

<script>
	$(function(){
		/* 비밀댓글 추가 */
			var secretAnswerAt = "<span>&nbsp;  비밀댓글  <input type='checkbox' id='secretAnswerAt' name='secretAnswerAt' value='N' /></span><span>첨부파일 : <input type='file' name='file' id='answerFileUpload' class='answerFileUpload' value=''/></span>"
		$("p[class=info]").append(secretAnswerAt);
		/* <li id="replyUpdt<c:out value="${rep.answerSn }"/>" style="display:none;"> */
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
	            url: "/${ctx}/na/ntt/insertNttAnswer.do",
	            dataType: "json",
	            async: true,
	            success: function(responseText, statusText){
	            	if(responseText.resultAt == 'answerFileError') {
	                	   alert('댓글 내 첨부파일은 문서파일(doc,docx,hwp,pdf,ppt,pptx,xls,xlsx,txt)만 가능합니다.');
	                   }else {
	            	alert('댓글이 등록되었습니다.');
	            	location.href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${RQnttInfo.nttSn}${selHmpgId}";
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
		      //파일 용량 체크
		      var fileSize = document.getElementById("answerFileUpload"+$(this).attr('data-id')).files[0].size;
		      var fileMaxSize = 50 * 1024 * 1024;
		      if(fileSize > fileMaxSize){
		    	  alert("댓글 첨부파일의 용량이 50MB를 초과 했습니다.");
		    	  return;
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
	                	   alert('댓글 내 첨부파일은 문서파일(doc,docx,hwp,pdf,ppt,pptx,xls,xlsx,txt)만 가능합니다.');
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
        	   var fileUpload = "<span> 첨부파일 : <input type='file' name='file' id='answerFileUpload"+answerSn+"' class='answerFileUpload'"+answerSn+"' value=''/></span>"
        	   $("p[class=user] #fl"+answerSn).empty();
        	   $("p[class=user] #fl"+answerSn).append(fileUpload);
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
								<input type="hidden" name="clasHmpgId" value="<c:out value="${clasHmpgId}"/>" />
								<input type="hidden" name="clubHmpgId" value="<c:out value="${clubHmpgId}"/>" />
                       			<input type="hidden" id="nttUpdateAt" value="N" />
								<input type="hidden" name="bbsId" value="<c:out value='${bbsId }'/>"/>
								<input type="hidden" name="nttSn" value="<c:out value='${RQnttInfo.nttSn }'/>"/>
								<input type="hidden" name="bbsPrpos" value="<c:out value="${RQbbsInfo.bbsPrpos }"/>"/>
								<input type="hidden" name="upperNttSn" value="<c:out value='${RQnttInfo.upperNttSn }'/>"/>
									<div class="BD_table photo">
										<table>
											<caption>제목, 이미지, 이미지설명, 내용을 작성하실 수 있습니다.</caption>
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
			                                       	   	 <c:when test="${RQbbsInfo.editrUseAt eq 'Y'}">
			                                       	   	 	 <c:out value="${nttInfoCn }" escapeXml = "false"/>
			                                       	   	 </c:when>
			                                       	   	 <c:otherwise>
			                                       	   	 	${fn:replace(fn:replace(nttInfoCn , lf, "<br/>"), sp, "&nbsp")}  
			                                       	   	 </c:otherwise>
			                                       	    </c:choose>
														<br/>
														<br/><br/>
														<c:set var="mpCnt" value="0"/>	
														<c:forEach var="file" items="${RQnttFileList }">
															   <c:if test="${file.extsn eq 'mp3' && mpCnt eq 0 }">
																 <audio src="<c:out value='${file.flpth}' />" width="90%" height="60px;"  controls="controls">
																 </audio>
																 <c:set var="mpCnt" value="${mpCnt+1}"/>
																</c:if>
														</c:forEach>
														<br/><br/>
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
													</c:if>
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
									<c:when test="${isApple eq true }">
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
									
									<c:if test="${updtYn eq 'Y' }">
										<a href="javascript:" title="수정" class="blue nttUpdatePage">수정</a>
									</c:if>
									<c:if test="${deleteYn eq 'Y' }">
										<a href="javascript:" title="삭제" class=" nttDelete">삭제</a>
									</c:if>
										<a href="/<c:out value="${ctx }"/>/na/ntt/selectNttList.do?bbsId=<c:out value="${RQbbsId }${selHmpgId}"/>" title="목록" class="black">목록</a>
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
									<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${RQprevNttInfo.nttSn}${selHmpgId}"/>">
										<strong>이전글</strong>
										<span><c:out value="${RQprevNttInfo.nttSj }"/></span>
									</a>
								</li>
								</c:if>
								<c:if test="${!empty RQnextNttInfo  }">
								<li class="next">
									<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${RQnextNttInfo.nttSn}${selHmpgId}"/>">
										<strong>다음글</strong>
										<span><c:out value="${RQnextNttInfo.nttSj }"/></span>
									</a>
								</li>
								</c:if>
							</ul>
						</nav>
						</c:if>
						<!-- //다음글 이전글 -->
								
														
						<c:if test="${RQbbsInfo.answerTy eq 'Y' }">
								<!-- reply -->
								<section class="BD_replyWrap">
									<section class="BD_boxReply">
										<div class="BD_reply-head">
											<form id="answerForm" name="answerForm" enctype="multipart/form-data" method="post">
                                 			<div class='hiddenType'>
												<input type="hidden" name="bbsId" value="<c:out value="${RQbbsId }"/>" />
												<input type="hidden" name="nttSn" value="<c:out value="${RQnttInfo.nttSn }"/>" />
												<input type="hidden" name="answerSj" value="제목없음" />
												<input type="hidden" name="answerSn" id="answerSn"/>
												<input type="hidden" name="updtAnswerCn" id="updtAnswerCn"/>
												<input type="hidden" name="bbsPrpos" value="<c:out value="${RQbbsInfo.bbsPrpos }"/>"/>
											</div>
												<p class="info">
													<span>전체댓글수<strong id="_countComment">총 ${fn:length(RQanswerList) }개</strong></span>
<!-- 													<span class="warning">로그인 후 작성이 가능하며 욕설, 상업적인 내용, 특정사안을 비방하는 내용 등은 예고 없이 삭제될 수 있습니다.</span> -->
												</p>
												<c:if test="${answerYn eq 'Y' }">
												<p class="write">
													<textarea name="answerCn" id="answerCn" title="댓글 입력" class="txtArea"></textarea>
													<button type="button" class="insertAnswer">댓글달기</button>
												</p>
												<p><strong id="_writedByte">0</strong>/ <span id="max_byte">500</span> byte</p>
												</c:if>
											</form>
										</div>
										<div class="BD_reply-body">
											<c:if test="${!empty RQanswerList }">
											<ul id="replyList">
												<c:forEach var="rep" items="${RQanswerList }" varStatus="status">
												<li id="replyView<c:out value="${rep.answerSn }"/>">
													<p class="user">
													<%-- 비밀댓글(작성자) --%>
			                                       <c:choose>
			                                       	<c:when test="${rep.secretAt eq 'Y'}">
			                                       	 <a href="javascript:">
			                                       	 	<c:choose>
						                                	<c:when test="${superAuth eq 'Y' || rep.secretAnswerAccessCheck eq 'Y' || bbsAnswerManageCheck eq 'Y' }"><%-- 총관리자 /본인 댓글/게시판관리자 --%>
						                                    	[비밀글]<c:out value="${rep.answerRegNm }"/>
						                                    </c:when>
						                                    <c:otherwise>
						                                    	***
						                                    </c:otherwise>
						                             	</c:choose>
			                                       	 </a>
			                                       	</c:when>
			                                       	<c:otherwise>
			                                       	<a href="javascript:"><c:out value="${rep.answerRegNm }"/></a>
			                                      	<span><fmt:formatDate value="${rep.answerRegDt }" pattern="yyyy.MM.dd"/></span>
			                                       	</c:otherwise>
				                                   </c:choose>
				                                   <c:if test="${rep.fileNm ne null &&  rep.fileNm ne ''}">
				                                   &nbsp;<a href='/common/answerFileDownload.do?dwldUrl=<c:out value="${rep.dwldUrl}"/>'>첨부파일 : <c:out value="${rep.fileNm}"/></a> 
				                                   </c:if>
				                                   <%-- //비밀댓글(작성자) --%>
													</p>
													<div>
														<p class="_display_mode _comment_body">
														<%-- 비밀댓글(내용) --%>
				                                          <c:choose>
				                                          	<c:when test="${rep.secretAt eq 'Y'}">
				                                          		<span style="color:coral;">
						                                          	<c:choose>
						                                          		<c:when test="${superAuth eq 'Y' || rep.secretAnswerAccessCheck eq 'Y' || bbsAnswerManageCheck eq 'Y' }"><%-- 총관리자 /본인 댓글/게시판관리자 --%>
						                                          			[비밀글]${fn:replace(fn:replace(rep.answerCn , lf, "<br/>"), sp, "&nbsp")}
						                                          		</c:when>
						                                          		<c:otherwise>
						                                          			[비밀글]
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
														<c:if test="${manageYn eq 'Y' || RQmberId eq rep.answerRegId }">
														<div class="BD_reply-btn">
															<button class="answerUpadteMode" data-id="<c:out value="${rep.answerSn }"/>">수정</button>
															<button class="answerDelete" data-id="<c:out value="${rep.answerSn }"/>">삭제</button>
														</div>
														</c:if>
													</div>
												</li>
												<li id="replyUpdt<c:out value="${rep.answerSn }"/>" style="display:none;">
													<form id="answerUpdtForm<c:out value="${rep.answerSn }"/>" name="answerUpdtForm<c:out value="${rep.answerSn }"/>" enctype="multipart/form-data" method="post">
					                                       <p class="user">
					                                       <%-- 비밀댓글 체크박스 --%>
					                                       <a href="javascript:"><c:out value="${rep.answerRegNm }"/></a>
					                                       		<span><fmt:formatDate value="${rep.answerRegDt }" pattern="yyyy.MM.dd"/></span>
					                                       		&nbsp; 비밀댓글  <input type='checkbox' class='updateSecretAnswerAt' name='updateSecretAnswerAt' value='<c:out value="${rep.secretAt}"/>' />
					                                       		<c:choose>
					                                       			<c:when test="${rep.fileNm eq null && rep.fileNm ne ''}">
					                                       				&nbsp; <span> 첨부파일등록 : <input type='file' name='file' id='answerFileUpload<c:out value="${rep.answerSn }"/>' class='answerFileUpload' value=''/></span>
					                                       			</c:when>
					                                       			<c:otherwise>
					                                       				<span id="fl<c:out value="${rep.answerSn }"/>"> 첨부파일 : <c:out value="${rep.fileNm}"/> &nbsp;<a id="fldwnld<c:out value="${rep.answerSn }"/>" href="javascript:answerFileDelete(<c:out value="${rep.answerSn }"/>)"><img alt="댓글 첨부파일 삭제" src="/images/sch/co/na/answer_delete.png"></a></span>
					                                       			</c:otherwise>
					                                       		</c:choose>
					                                       		
					                                       	<%-- //비밀댓글 체크박스 --%>
					                                       	</p>
					                                       	
					                                       <div>
					                                          <textarea name="answerCn<c:out value="${rep.answerSn }"/>" id="answerCn<c:out value="${rep.answerSn }"/>"><c:out value="${rep.answerCn}"/><%-- ${fn:replace(rep.answerCn , sp, "&nbsp")} --%></textarea>
					                                          <div class="BD_reply-btn"><button class="answerCancel" data-id="<c:out value="${rep.answerSn }"/>">취소</button></div>
					                                          <button type="button" class="updateAnswer" data-id="<c:out value="${rep.answerSn }"/>"><span>댓글수정</span></button>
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


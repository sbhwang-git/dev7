<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<script src="/js/sch/fileUpload.js"></script>
<c:set var="appleInfo" value="${ssId }_SSmberInfo_apple_sch" />
<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
    pageContext.setAttribute("sp", " ");
    pageContext.setAttribute("en", "&");
</jsp:scriptlet>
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
				formData : formData,
	            url: "/${ctx}/na/ntt/insertNttAnswer.do",
	            dataType: "json",
	            async: true,
	            success: function(responseText, statusText){
	            	alert('댓글이 등록되었습니다.');
	            	location.href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${RQnttInfo.nttSn}${selHmpgId}";
	            }
	        });
		});
		
		$(document).on("click",".updateAnswer",function(){
			if($('#answerCn'+$(this).attr('data-id')).valueEmpty()) {
	            alert("내용을 입력해주세요.");
	            $('#answerCn'+$(this).attr('data-id')).focus();
	            return;
	        }
			if(!confirm('댓글을 수정하시겠습니까?')){
				return;
			}
			$('#answerSn').val($(this).attr('data-id'));
			$('#updtAnswerCn').val($('#answerCn'+$(this).attr('data-id')).val());
			$("#answerForm").ajaxSubmit({
				formData : formData,
	            url: "/${ctx}/na/ntt/updateNttAnswer.do",
	            dataType: "json",
	            async: true,
	            success: function(responseText, statusText){
	            	if(responseText.resultAt == 'X'){
	            		alert('댓글을 수정할 권한이 없습니다.');
	            	} else {
	            		alert('댓글이 수정되었습니다.');
	            		location.href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${RQnttInfo.nttSn}${selHmpgId}";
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
			$("#answerForm").ajaxSubmit({
				formData : formData,
	            url: "/${ctx}/na/ntt/deleteNttAnswer.do",
	            dataType: "json",
	            async: true,
	            success: function(responseText, statusText){
	            	alert('댓글이 삭제되었습니다.');
	            	location.href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=${RQnttInfo.nttSn}${selHmpgId}";
	            }
	        });
		})
		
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
				formData : formData,
	            url: "/${ctx}/na/ntt/deleteNttInfo.do",
	            dataType: "json",
	            async: true,
	            success: function(responseText, statusText){
	            	alert('게시물이 삭제되었습니다.');
	            	location.href="/${ctx}/na/ntt/selectNttList.do?bbsId=${RQbbsId}";
	            },error : function(responseText, statusText){
	            	msg = "게시물 삭제가 일시적으로 원활하지 않아 처리되지 않았습니다."
			    		+"\n다시 한번 삭제해주시기 바랍니다.";
	            	privateInfoLimit(responseText.resultAt,msg);
				    $("#nttUpdateAt").val("N");
           		} 
	        });
		})
	})
	
	
		//html5 지원 여부 파악
		if (fn_html5Support()) {
			 var mobile_at = "N";	
			 var chkWinodw = window.matchMedia("screen and (max-width: 1024px)");
			 chkWinodw.addListener(function(e) {
				    if(e.matches) {
				        mobile_at = "Y";
				    } else {
				        mobile_at = "N";
				    }
				});
		}else{
			 mobile_at = "N";
		}
	
	 //창크기 변화 감지 ( 모바일 화면  max-width: iPad Pro width 값 )
	
		
	//사진 원본 보기
	var thumbCnt = 0; //썸네일 페이징 처리를 위한 값 세팅
	var thumbStaCnt = 0; //현재 썸네일 페이징의 시작 값 ( 이전, 다음 이미지 이동시 페이징 처리  위한 값 )
	var thumbEndCnt = 0; //현재 썸네일 페이징의 종료 값 ( 이전, 다음 이미지 이동시 페이징 처리  위한 값 )
	function photoView(nttSn,fileSn,filePath){
		
		//데스크탑 화면 처리
		if(mobile_at == "N"){
		
		$.ajax({
			type : "POST",
			url : "/${ctx}/na/ntt/selectPhtoView.do",
			dataType : "json",
			data : {
				nttSn : nttSn
			},
			success : function(result){
				var selectHtml = "";
				var imgList = result;
				
				//해당 게시물의 이미지 보여주기
				selectHtml += "<div class='photo_top_list'>";
				for( var im = 0 ; im < imgList.length ; im++){
					
						selectHtml += "		<ul id='imgTbody"+im+"' class='photoSlider'>";
						selectHtml += "		 <h3 class='tit1'>"+imgList[im].fileNm;
						selectHtml += "		   <span class ='ar'><a href='#cancel' class='b-close' title='닫기'>";
						selectHtml += " 	    <button class='btn btn_dark' type='button'>닫기</button></a></span>";	
						selectHtml += "		 </h3>";
						selectHtml += "          	<h3 class='tit2r'>총 "+imgList.length+" 개 중 "+(im+1)+"번째 이미지</h3>";
						selectHtml += "			<li>";
						selectHtml += "	            <a href='javascript:' onClick = 'prevPhotoView("+im+")' class='btn_prev' title ='이전'>이전</a>";
						selectHtml += "				<img src="+imgList[im].flpth+" class='img'/>";
						selectHtml += "	            <a href='javascript:' onClick = 'nextPhotoView("+im+","+imgList.length+")' class='btn_next' title ='다음'>다음</a>";
						selectHtml += "			</li>";
						selectHtml += "		</ul>";
						
				}
				selectHtml += "</div>";
				
				//썸네일 슬라이드
				selectHtml += "<div class='photo_thumb_list'>";
				selectHtml += " <ul id='imgTbody"+im+"' class='thumbSlider'>";
				selectHtml += "  <li>";
				selectHtml += "   <a href ='javascript:' onClick ='thumbPrevPhtoView()' class='thumb_btn_prev'>이전페이지</a>";
				
					for( var th = 0 ; th < imgList.length ; th++){
						selectHtml +=  "   <a href ='javascript:' onClick ='thumbPhtoView("+th+","+imgList.length+")' id='thumbImg"+th+"' style='display:none' >";
						selectHtml +=  "	<img src="+imgList[th].thumbFilpth+" class='thumbImg' /></a>";
					}
					
				selectHtml += "   <a href ='javascript:' onClick ='thumbNextPhtoView("+imgList.length+")' class='thumb_btn_next'>다음페이지</a>";
				selectHtml += "	 </li>";
				selectHtml += "	</ul>";
				selectHtml += "</div>";
				$('#photoViewDivCnt').html(selectHtml);
				
				//게시물에서 클릭한 이미지 보여주기
				for( var iv = 0 ; iv < imgList.length ; iv++){
					if(imgList[iv].fileSn == fileSn){
						
						$("#imgTbody"+iv).css("display","");
						thumbCnt = iv;
						
						//썸네일 페이징처리 (5개씩 표시)
						var startTv = 0;  //페이징 카운트값
						var endTv = 0; //페이징 종료값
						var tvVal = parseInt(iv/5);
						viewThumbNail("def",tvVal);
						
					}else{
						$("#imgTbody"+iv).css("display","none");
					}
  				}
				
				//이미지 비팝업으로 보여주기
				$('#photoViewDiv').bPopup({
					modalClose : false,
					opacity : 0.6,
					position:[400, 5]
				});
			},
			error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}					
		});
		// 데스크탑 화면 처리 종료
		
	  } else{ //모바일 화면 처리
		  $("#thumbPhoto"+fileSn).attr('onClick','javascript:');
		  $("#thumbPhoto"+fileSn).attr('href',filePath);
		  $("#thumbPhoto"+fileSn).attr('target','_blank');
		  
	  }
	}
	
	//클릭한 썸네일 이미지 보기
	function thumbPhtoView(paraTcnt,imgLength){
		thumbCnt = paraTcnt; //썸네일 페이징 처리를 위한 현잰값 세팅
		//클릭한 이미지 보여주기
		for( var tv = 0 ; tv < imgLength ; tv++){
			if(tv == paraTcnt){
				$("#imgTbody"+paraTcnt).css("display","");		
			}else{
				$("#imgTbody"+tv).css("display","none");
			}
		}
	}
	
	//이전 이미지 보기
	function prevPhotoView(paraCnt){
		if(paraCnt == 0){
			alert("더이상 이미지가 존재하지 않습니다");
			return;
		}
		var prevCnt = parseInt(paraCnt)-1; //다음 이미지 호출을 위한 값 세팅
		thumbCnt = prevCnt; //썸네일 페이징 처리를 위한 현재 값 세팅
		$("#imgTbody"+paraCnt).css("display","none");//현재 이미지 display none
 		$("#imgTbody"+prevCnt).css("display","");//이전 이미지 display 
 		
 		//이동한 이미지가 썸네일 페이지를 이동할경우
 		if(prevCnt < thumbStaCnt){
 			for(var prv = thumbStaCnt ; prv < thumbEndCnt ; prv++){
 				$("#thumbImg"+prv).css("display","none");
 			}
 			
 			//이전 페이지 호출
			var tvPreVal = parseInt(thumbCnt/5);
			var	startPreTv = 5 * tvPreVal; //페이징 카운트값
			var	endPreTv = (5 * (tvPreVal+1) );	//페이징 종료값
			thumbStaCnt = startPreTv;//현재 썸네일 페이징의 시작 값 ( 이전, 다음 이미지 이동시 페이징 처리  위한 값 )
			thumbEndCnt = endPreTv; //현재 썸네일 페이징의 종료 값 ( 이전, 다음 이미지 이동시 페이징 처리  위한 값 )
			//썸네일 이전 페이지 호출
			for(var pr = startPreTv ; pr < endPreTv ; pr++){
				$("#thumbImg"+pr).css("display","");
			}
 		}
 		
	}
	
	//다음 이미지 보기
	function nextPhotoView(paraCnt,imgLength){
		var maxLength = parseInt(imgLength)-1;
		if(paraCnt == maxLength){
			alert("더이상 이미지가 존재하지 않습니다");
			return;
		}
		var nextCnt = parseInt(paraCnt)+1; //다음 이미지 호출을 위한 값 세팅
		thumbCnt = nextCnt; //썸네일 페이징 처리를 위한 현재 값 세팅
		
		$("#imgTbody"+paraCnt).css("display","none");//현재 이미지 display none
 		$("#imgTbody"+nextCnt).css("display","");//다음 이미지 display 
 		
 		//이동한 이미지가 썸네일 페이지를 이동할경우
 		if(nextCnt >= thumbEndCnt){
 			for(var prv = thumbStaCnt ; prv < thumbEndCnt ; prv++){
 				$("#thumbImg"+prv).css("display","none");
 			}
 			
 			//다음 페이지 호출
			var tvNexVal = parseInt(thumbCnt/5);
			var nextVal = tvNexVal+1;
			var startNexTv = 5 * tvNexVal;   //페이징 카운트값
			var	endNexTv = (5 * (tvNexVal+1) );	//페이징 종료값
			thumbStaCnt = startNexTv; //현재 썸네일 페이징의 시작 값 ( 이전, 다음 이미지 이동시 페이징 처리  위한 값 )
			thumbEndCnt = endNexTv; //현재 썸네일 페이징의 종료 값 ( 이전, 다음 이미지 이동시 페이징 처리  위한 값 )
			//썸네일 이전 페이지 호출
			for(var ne = startNexTv ; ne < endNexTv ; ne++){
				$("#thumbImg"+ne).css("display","");
			}
 		}
	}
	
	//쒐네일 이전 페이지
	function thumbPrevPhtoView(){
		var startCur = 0;  //페이징 카운트값
		var endCur = 0; //페이징 종료값
		var curVal = parseInt(thumbCnt/5);
		if(curVal == 0){
			alert("더이상 페이지가 존재하지 않습니다.");
			return;
		}else{
			
			//현재 썸네일 페이지 미호출 하기
			startCur = 5 * curVal; 
			endCur = (5 * (curVal+1) );	
			for(var cu = startCur ; cu < endCur ; cu++){
				$("#thumbImg"+cu).css("display","none");
			}	
			
			//이전 페이지 호출
			var tvPreVal = parseInt(thumbCnt/5);
			var prevVal = tvPreVal-1;
			viewThumbNail("prev",prevVal);
		}
	}
	
	//쒐네일 다음 페이지
	function thumbNextPhtoView(imgLength){
		var startCur = 0;  //페이징 카운트값
		var endCur = 0; //페이징 종료값
		var curVal = parseInt(thumbCnt/5);
		var maxTh = parseInt((imgLength-1)/5);
		if(maxTh == curVal){
			alert("더이상 페이지가 존재하지 않습니다.");
			return;
		}else{
			
			//현재 썸네일 페이지 미호출 하기
			if( curVal == 0 ){
				startCur = 0; 
				endCur = 5;	
			}else{
				startCur = 5 * curVal; 
				endCur = (5 * (curVal+1) );	
			}
			for(var cu = startCur ; cu < endCur ; cu++){
				$("#thumbImg"+cu).css("display","none");
			}
			
			//다음 페이지 호출
			var tvNexVal = parseInt(thumbCnt/5);
			var nextVal = tvNexVal+1;
			viewThumbNail("next",nextVal);
		}
	}
	
	//썸네일 페이지 호출 연산 ( 페이지 호출 타입, 조건연산 )
	function viewThumbNail(pageTy,tvVal){
		var startTv = 0;  //페이징 카운트값
		var endTv = 0; //페이징 종료값
		if( tvVal == 0 ){
			startTv = 0; 
			endTv = 5;	
		}else{
			startTv = 5 * tvVal; 
			endTv = (5 * (tvVal+1) );	
		}
		thumbStaCnt = startTv;//현재 썸네일 페이징의 시작 값 ( 이전, 다음 이미지 이동시 페이징 처리  위한 값 )
		thumbEndCnt = endTv; //현재 썸네일 페이징의 종료 값 ( 이전, 다음 이미지 이동시 페이징 처리  위한 값 )
		
		if(pageTy == "prev" || pageTy == "next"){
			for(var th = startTv ; th < endTv ; th++){
				$("#thumbImg"+th).css("display","");
			}
			//페이지 이동시, 페이지 첫페이지 이미지 호출
			$("#imgTbody"+thumbCnt).css("display","none");
			$("#imgTbody"+startTv).css("display","");
			thumbCnt = startTv;	
		}else{
			for(var th = startTv ; th < endTv ; th++){
				$("#thumbImg"+th).css("display","");
			}
		}
		
	}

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
                       			<input type="hidden" id="nttUpdateAt" value="N" />
								<input type="hidden" name="clasHmpgId" value="<c:out value="${clasHmpgId}"/>" />
								<input type="hidden" name="clubHmpgId" value="<c:out value="${clubHmpgId}"/>" />
								<input type="hidden" name="bbsId" value="<c:out value='${RQbbsId }'/>"/>
								<input type="hidden" name="nttSn" value="<c:out value='${RQnttInfo.nttSn }'/>"/>
								<input type="hidden" name="bbsPrpos" value="<c:out value="${RQbbsInfo.bbsPrpos }"/>"/>
								<input type="hidden" name="upperNttSn" value="<c:out value='${RQnttInfo.upperNttSn }'/>"/>
									<div class="BD_table photo tempimg">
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
													<td><fmt:formatDate value="${RQnttInfo.regDt}" pattern="yyyy.MM.dd"/></td>
												</tr>
												<tr>
												 <td colspan="4">
												  <c:forEach var="file" items="${RQnttFileList }">
												    <c:if test="${!empty file.thumbFilpth }">
											    	<c:set var="fileview" value=""/>
											    	<c:set var="fileviewAt" value="Y"/>
												    <c:choose>
												    	<c:when test="${fn:indexOf(file.fileNm, 'PC') ne -1}">
												    		<c:set var="fileview" value="${RQnttInfo.nttSj}_PC 화면"/>
												    	</c:when>
												    	<c:when test="${fn:indexOf(file.fileNm, '태블릿') ne -1}">
												    		<c:set var="fileview" value="${RQnttInfo.nttSj}_태블릿 화면"/>
												    		<c:set var="fileviewAt" value="N"/>
												    	</c:when>
												    	<c:when test="${fn:indexOf(file.fileNm, '모바일') ne -1}">
												    		<c:set var="fileview" value="${RQnttInfo.nttSj}_모바일 화면"/>
												    		<c:set var="fileviewAt" value="N"/>
												    	</c:when>
												    </c:choose>
												    <c:choose>
												    	<c:when test="${fileviewAt ne 'N'}">
													    <p class="viewTxt tit2"><c:out value="${fileview}"/></p>
													    <a href="<c:out value='${file.flpth}' />" title="<c:out value="${file.fileNm }"/>" target="_blank">
															<img src="<c:out value='${file.flpth}' />" onerror="this.src='/images/sch/co/na/noImg.gif'" class="tempimg" />
														</a>
														</c:when>
														<c:otherwise>
														<p class="viewTxt tit2"><c:out value="${fileview}"/> <a href="<c:out value='${file.flpth}' />" title="<c:out value="${file.fileNm }"/>" class="common_color_sky" target="_blank">[바로가기]</a></p>
														</c:otherwise>
													</c:choose>
													</c:if>
												  </c:forEach>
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
												<jsp:include page="./inc/ntcePd.jsp">
			                                 		<jsp:param name="is_info" value="true"></jsp:param> 
			                                 	</jsp:include>
											</tbody>
										</table>
									</div>
								</form>
<%-- 									<c:import url="/sub/sch/common/commonLike.jsp" /> --%>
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
									<c:if test="${updtYn eq 'Y' }">
										<a href="javascript:" title="수정" class="blue nttUpdatePage">수정</a>
									</c:if>
									<c:if test="${deleteYn eq 'Y' }">
										<a href="javascript:" title="삭제" class=" nttDelete">삭제</a>
									</c:if>
										<a href="/<c:out value="${ctx }"/>/na/ntt/selectNttList.do?bbsId=<c:out value="${RQbbsId }"/><c:out value="${selHmpgId}"/>" title="목록" class="black">목록</a>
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
						<c:if test="${RQbbsInfo.answerTy eq 'Y' }">
								<!-- reply -->
								<section class="BD_replyWrap">
									<section class="BD_boxReply">
										<div class="BD_reply-head">
											<form id="answerForm" name="answerForm" method="post">
												<input type="hidden" name="clasHmpgId" value="<c:out value="${clasHmpgId}"/>" />
												<input type="hidden" name="clubHmpgId" value="<c:out value="${clubHmpgId}"/>" />
												<input type="hidden" name="bbsId" value="<c:out value="${RQbbsId }"/>" />
												<input type="hidden" name="nttSn" value="<c:out value="${RQnttInfo.nttSn }"/>" />
												<input type="hidden" name="answerSj" value="제목없음" />
												<input type="hidden" name="answerSn" id="answerSn"/>
												<input type="hidden" name="updtAnswerCn" id="updtAnswerCn"/>
												<input type="hidden" name="bbsPrpos" value="<c:out value="${RQbbsInfo.bbsPrpos }"/>"/>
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
													<p class="user"><a href="javascript:"><c:out value="${rep.answerRegNm }"/></a><span><fmt:formatDate value="${rep.answerRegDt }" pattern="yyyy.MM.dd"/></span></p>
													<div>
														<p class="_display_mode _comment_body"><c:out value="${rep.answerCn }"/></p>
														<c:if test="${manageYn eq 'Y' || RQmberId eq rep.answerRegId }">
														<div class="BD_reply-btn">
															<button class="answerUpadteMode" data-id="<c:out value="${rep.answerSn }"/>">수정</button>
															<button class="answerDelete" data-id="<c:out value="${rep.answerSn }"/>">삭제</button>
														</div>
														</c:if>
													</div>
												</li>
												<li id="replyUpdt<c:out value="${rep.answerSn }"/>" style="display:none;">
													<p class="user"><a href="javascript:"><c:out value="${rep.answerRegNm }"/></a><span><fmt:formatDate value="${rep.answerRegDt }" pattern="yyyy.MM.dd"/></span></p>
													<div>
														<textarea name="answerCn<c:out value="${rep.answerSn }"/>" id="answerCn<c:out value="${rep.answerSn }"/>"><c:out value="${rep.answerCn }"/></textarea>
														<div class="BD_reply-btn"><button class="answerCancel" data-id="<c:out value="${rep.answerSn }"/>">취소</button></div>
														<button type="button" class="btn updateAnswer" data-id="<c:out value="${rep.answerSn }"/>"><span>댓글수정</span></button>
													</div>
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
											<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${RQprevNttInfo.nttSn}"/><c:out value="${selHmpgId0}"/>">
												<strong>이전글</strong>
												<span><c:out value="${RQprevNttInfo.nttSj }"/></span>
											</a>
										</li>
										</c:if>
										<c:if test="${!empty RQnextNttInfo  }">
										<li class="next">
											<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${RQnextNttInfo.nttSn}"/><c:out value="${selHmpgId}"/>">
												<strong>다음글</strong>
												<span><c:out value="${RQnextNttInfo.nttSj }"/></span>
											</a>
										</li>
										</c:if>
									</ul>
								</nav>
								</c:if>
								<!-- //다음글 이전글 -->
							</c:otherwise>
							</c:choose>	

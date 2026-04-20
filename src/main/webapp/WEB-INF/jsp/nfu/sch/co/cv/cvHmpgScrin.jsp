<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<script>
$(document).ready(function(){
	$('#pageTitle').text("화면관리");
	$('#subContent h1').text("화면관리");
	$('#subContent p strong ').text("메인화면 관리");
});
</script>
<c:set var="clas" value="${ssId }_SSclasHmpgInfo_${clasHmpgId}" />        
                	
                	<!-- 오른쪽 -->
                    <h6 class="tit2 mgt20">템플릿 정보</h6>
                    <form method="post" name="chTmplatForm" id ="chTmplatForm" method="post"> 
					<input type="hidden" name = "srchClasYear" id="srchClasYear" value="<c:out value="${sessionScope[clas].clasYear }"/>" />
                    <input type="hidden" name = "clasHmpgId" id="clasHmpgId" value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />         
                   	<input type="hidden" name="sysId" id ="sysId"  value="<c:out value="${ctx }"/>" />
                    	
                    	<div class="BD_list">
                        <table>
                            <colgroup>
	                            <col style="width:20%;">
	                            <col style="width:35%;">
                            </colgroup>
                             <tbody class = "chInfoTb" >
                            	<tr>
                            		<th scope="col">템플릿 아이디</th>
                            		<td scope="col" >
                            	    	<c:out value="${chInfo.clasTmplatId }"/>
		                            </td>
		                            <th scope="col">템플릿 선택</th>
                            		<td scope="col">
                            			<select name="clasTmplatId" id="clasTmplatId" class="clasTmplatId" title="템플릿을 선택해주세요" style="width:100px;">
	                                        <c:forEach var="tmplat" items="${tmplatList }">
	                                        	<option value="<c:out value="${tmplat.cmmnDetailCode }"/>" title="<c:out value="${tmplat.cmmnDetailCodeNm }"/>" <c:if test="${tmplat.cmmnDetailCode eq chInfo.clasTmplatId }">selected</c:if> >
	                                        	<c:out value="${tmplat.cmmnDetailCodeNm }"/></option>
	                                        </c:forEach>
                                        </select>
                            			&nbsp;&nbsp;<button type="button" id="viewTmplatBtn" class="btn_S btn_green"><span>미리보기</span></button> 
                            		</td>
                            	</tr>
                            </tbody>
                        </table>
                        </div>
                        
                        <div class="ar mgt10">
					  		<button class="btn btn_yellow" id="updateChTmplat" type="button">저장</button>
                   		</div>
                   		
                   		<!--템플릿 미리보기 -->
                    	<div class ="viewTmplatDiv"></div>
	               </form>
	               
	               <h6 class="tit2 mgt20">메인이미지 관리</h6>
	               <form method="post" name="chImgForm" id ="chImgForm" method="post" enctype="multipart/form-data">    
	               <input type="hidden" name = "srchClasYear" value="<c:out value="${sessionScope[clas].clasYear }"/>" />
                   <input type="hidden" name = "clasHmpgId" value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />      
	               <input type="hidden" name="clasImgId" id ="clasImgId"  value="<c:out value="${chInfo.clasImgId}"/>"/>  
	               
	               <div class="BD_list">
                        <table>
                            <colgroup>
	                            <col style="width:20%;">
	                            <col style="width:35%;">
                            </colgroup>
                             <tbody class = "chInfoTb" >
                            	<tr>
                            		<th scope="col">메인이미지</th>
                            		<td scope="col" >
                            	    	<span id = "imgSpan"><c:out value="${chImgInfo.orignlFileNm }"/></span>
		                            </td>
                            		<th scope="col">이미지선택</th>
                            		<td scope="col" >
                            	    	<input type='file' id='imgFile' name='imgFile' />
		                            </td>
                            	</tr>
                            </tbody>
                        </table>
                      </div>
                      
                        <div class="ar mgt10">
					  		<a href="javascript:" id="insertImgBtn" class="btn btn_yellow">저장</a>
                            <a href="javascript:" id="deleteImgBtn" class="btn btn_red">삭제</a>
                   		</div>
                    </form>
                    
                      <h6 class="tit2 mgt20">게시판 미니리스트 관리</h6>
	               <form method="post" name="chMiniBbsForm" id ="chMiniBbsForm" method="post">    
	               <input type="hidden" name = "srchClasYear" value="<c:out value="${sessionScope[clas].clasYear }"/>" />
                   <input type="hidden" name = "clasHmpgId" value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />
                	
                	<div class="BD_list">
                        <table>
                            <colgroup>
	                            <col style="width:30%;">
	                            <col style="width:35%;">
	                            <col style="width:20%;">
                            </colgroup>
                             <tbody class = "chInfoTb" >
                            	<tr>
                            		<th scope="col">미니리스트1</th>
                            		<td scope="col" >
                            		<input type="hidden" id = "miniList_1" value="1" class="miniList">
                            	     <select id = "srchChBbsId_1" class="srchChBbsId">
                            	      <option value="" title="게시판선택">게시판선택</option>
                            	      <c:forEach var="bbs" items="${clasBbsList }">
                            	      	<option value ="<c:out value="${bbs.clasBbsId }"/>" title="<c:out value="${bbs.bbsSj }"/>"<c:if test="${bbs.clasBbsLo eq 1}">selected</c:if> ><c:out value="${bbs.bbsSj }"/></option>
                            	      </c:forEach>
                            	       <option value="N" title="사용안함">사용안함</option>
                            	     </select>
		                            </td>
		                            <td scope="col" >
		                            &nbsp;&nbsp;<button type="button" id="updateLoBtn" onClick ="javascript:updateChBbsLo(1)" class="btn btn_yellow"><span>저장</span></button>
		                            </td>
                            	</tr>
                            	<tr>
                            		<th scope="col">미니리스트2</th>
                            		<td scope="col" >
                            		<input type="hidden" id = "miniList_2" value="2" class="miniList">
                            	     <select id = "srchChBbsId_2" class="srchChBbsId">
                            	      <option value="" title="게시판선택">게시판선택</option>
                            	      <c:forEach var="bbs" items="${clasBbsList }">
                            	      	<option value ="<c:out value="${bbs.clasBbsId }"/>" title="<c:out value="${bbs.bbsSj }"/>"<c:if test="${bbs.clasBbsLo eq '2'}">selected</c:if> ><c:out value="${bbs.bbsSj }"/></option>
                            	      </c:forEach>
                            	        <option value="N" title="사용안함">사용안함</option>
                            	     </select>
		                            </td>
		                            <td scope="col" >
		                            &nbsp;&nbsp;<button type="button" id="updateLoBtn" onClick ="javascript:updateChBbsLo(2)" class="btn btn_yellow"><span>저장</span></button>
		                            </td>
                            	</tr>
                            	<tr>
                            		<th scope="col">포토갤러리</th>
                            		<td scope="col" >
                            		<input type="hidden" id = "miniList_3" value="3" class="miniList">
                            	     <select id = "srchChBbsId_3" class="srchChBbsId">
                            	      <option value="" title="게시판선택">앨범선택</option>
                            	      <c:forEach var="bbs" items="${clasBbsList }">
                            	      	<c:if test="${bbs.bbsTy eq 'GAL' || bbs.bbsTy eq 'PIC'}">
                            	      		<option value ="<c:out value="${bbs.clasBbsId }"/>" title="<c:out value="${bbs.bbsSj }"/>" <c:if test="${bbs.clasBbsLo eq '3' }">selected</c:if> ><c:out value="${bbs.bbsSj }"/></option>
                            	      	</c:if>
                            	      </c:forEach>
                            	        <option value="N" title="사용안함">사용안함</option>
                            	     </select>
		                            </td>
		                            <td scope="col" >
		                            &nbsp;&nbsp;<button type="button" id="updateLoBtn" onClick ="javascript:updateChBbsLo(3)" class="btn btn_yellow"><span>저장</span></button>
		                            </td>
                            	</tr>
                            </tbody>
                        </table>
                       </div>
                    </form>
                    
<script>
//템플릿 저장
$(document).on('click','#updateChTmplat',function(){
	if($("#clasTmplatId").val() == ""){
		alert("템플릿을 선택해주세요.");
		$("#clasTmplatId").focus();
		return;
	}else{
		if(!confirm("템플릿을 변경 하시겠습니까?")) return;
		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  {
		    		clasTmplatId : $("#clasTmplatId").val(),
		    		  clasHmpgId : $("#clasHmpgId").val()
		    },
		     url : "/${ctx}/cv/clashmpg/updateChTmplatInfo.do",
		 success : function(result){
			 		var result = JSON.parse(result);
				   if(result.resultAt == "Y")
					{
					   alert("완료되었습니다.");
					   $('#chTmplatForm').attr('action','/<c:out value="${ctx}"/>/cv/clashmpg/selectChScrinInfo.do').submit();
					}
				   else{
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
					}
		  },
		  error  : function(data) {   
				   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	});		
   }
});

//템플릿 미리보기
$(document).on('click','#viewTmplatBtn',function(){
	
	
	var tmplatId = $("#clasTmplatId :checked").val();
	 
	if($("#clasTmplatId").val() == ""){
		alert("템플릿을 선택해주세요.");
		$("#clasTmplatId").focus();
		return;
	}else{
		 $.ajax({
			    type : "POST",
			datatype : "json",
			    data :  {
			    		  tmplatId : tmplatId
			    },
			     url : "/${ctx}/cv/clashmpg/selectCvTmplatView.do",
			 success : function(result){
				 	   $(".viewTmplatDiv").html(result);
					   alert("조회되었습니다.");
			  },
			  error  : function(data) {   
					   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});	
	}
	
});

//이미지 파일 요소 체크
$('#imgFile').on('change',function(){
	//파일 확장자 체크
	if ($("#imgSpan").text() != ""){
		alert("기존 이미지를 먼저 삭제해주세요.");
		$(this).val("");
		return;
	}else{
		var imgFile = $(this).val();
		var index = imgFile.lastIndexOf('.');
		var extsn = imgFile.substring(index+1, imgFile.length);
		var chkExtsn = "|jpg|gif|bmp|jpeg|png|";
		if(chkExtsn.indexOf(extsn) == -1 ){
			alert("이미지 파일만 업로드 가능합니다.");
			$(this).val("");
			return;
		}else{
			
			//파일 용량 체크
			var imgfileSize = this.files[0].size;
			if( imgfileSize > 1024*1024*10 ){
				alert("파일은 최대 10MB까지 업로드 가능합니다.");
				$(this).val("");
				return;
		    }
		}
	}
	
});

//메인이미지 저장
$(document).on('click','#insertImgBtn',function(){
	if($("#imgSpan").text() == "" && $("#imgFile").val() == ""){
		alert("이미지를 선택해주세요.");
		$("#clasImgId").focus();
		return;
	}else if($("#imgSpan").text() != "" && $("#imgFile").val() == ""){
		alert("기존 이미지를 삭제해주세요.");
		return;
	}else{
		if(!confirm("저장하시겠습니까?")) return;
		$("#chImgForm").ajaxSubmit({
			data : $("#chImgForm").serialize(),
            url: "/<c:out value="${ctx}"/>/cv/clashmpg/updateChImgInfo.do",
            dataType: "json",
            async: true,
            success: function(result){
            	if(result.resultAt == "Y")
				{
				   alert("완료되었습니다.");
				   $('#chTmplatForm').attr('action','/<c:out value="${ctx}"/>/cv/clashmpg/selectChScrinInfo.do').submit();
				}
            	else{
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
				}
            },
        	error : function(xhr){   
        			alert("오류발생 관리자에게 문의해주세요");
			}		
        });
		
   }
});

//메인이미지 삭제
$(document).on('click','#deleteImgBtn',function(){
	if($("#imgSpan").text() == ""){
		alert("등록된 이미지가 없습니다.");
		return;
	}else{
		if(!confirm("삭제하시겠습니까?")) return;
		$("#chImgForm").ajaxSubmit({
			data : $("#chImgForm").serialize(),
            url: "/<c:out value="${ctx}"/>/cv/clashmpg/deleteChImgInfo.do",
            dataType: "json",
            async: true,
            success: function(result){
            	if(result.resultAt == "Y")
				{
				   alert("완료되었습니다.");
				   $('#chTmplatForm').attr('action','/<c:out value="${ctx}"/>/cv/clashmpg/selectChScrinInfo.do').submit();
				}
            	else{
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
				}
            },
        	error : function(xhr){   
        			alert("오류발생 관리자에게 문의해주세요");
			}		
        });
		
   }
});

//미니리스트 저장
function updateChBbsLo(paraLo){
	var bbsId = $("#srchChBbsId_"+paraLo).val();
	var useAt = "";
	if(bbsId == ""){
		alert("게시판을 선택해주세요.");
		$("#srchChBbsId_"+paraLo).focus();
		return;
	}//미니리스트 사용 안함
	else if(bbsId == "N"){
		useAt = "N";
	}else{
		if(!confirm("저장하시겠습니까?")) return;
		useAt = "Y";
	}	
		 $.ajax({
			    type : "POST",
			datatype : "json",
			    data :  {
			    			 bbsId : bbsId,
			    			 useAt : useAt,
			    	    clasHmpgId : $("#clasHmpgId").val(),
			    		 clasBbsLo : $("#miniList_"+paraLo).val()
			    },
			     url : "/${ctx}/cv/clashmpg/updateChBbsLoInfo.do",
			 success : function(result){
				 		var result = JSON.parse(result);
						if(result.resultAt == "Y")
						{
						   alert("완료되었습니다.");
						}else{
							alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
						}
			  },
			  error  : function(data) {   
					   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});	
		
		
	}
</script>
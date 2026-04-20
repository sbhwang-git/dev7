<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<style>
.isnertDiv{margin-top:10px}
</style>

<script>
$(document).ready(function(){
	$('#pageTitle').text("권한관리");
	$('#subContent h1').text("권한관리");
	$('#subContent p strong ').text("동아리 관리");
});
</script>


                <!-- 오른쪽 -->
                <form method="post" name="chAuthorInfoForm" id ="chAuthorInfoForm" method="post">  
                <c:set var="club" value="${ssId }_SSclubHmpgInfo_${clubHmpgId}" />             
                <input type="hidden" id = "clubHmpgId" name="clubHmpgId" value="<c:out value="${sessionScope[club].clubHmpgId }"/>" />   
				<input type="hidden" id="sysId" name="sysId" value="<c:out value="${ctx }"/>"/>   
				
                    <!-- 콘텐츠 -->               
                       <h6 class="tit2 mgt20">권한 소유자 목록</h6>
	                       <div class="BD_Top">
	                        <fieldset class="BD_srch">
	                            <div class="search_input">
								  <input name="srchVal" id="srchVal" title="아이디 또는 이름 입력" class="txt" type="text"  value="<c:out value="${cbMap.srchVal }"/>" onkeyup="onSearchContent()" placeholder="아이디 또는 이름 ">
	 							  <button type="button" onclick="javascript:goSearch()" title="검색" class="btn_M btn_dark srchBtn">검색</button>
		                         </div>
	                        </fieldset>
                     	</div>
                     	
                      <div class="BD_list">
                        <table>
                        	<colgroup>
	                            <col style="width:5%;">
	                            <col style="width:30%;">
	                            <col style="width:25%;">
	                            <col style="width:25%;">
	                            <col style="width:15%;">
                            </colgroup>
                            <thead>
                                <tr>
                                    <th class="ac">번호</th>
                                    <th class="ac">아이디</th>
                                    <th class="ac">이름</th>
                                    <th class="ac" colspan='2'>권한</th>
                               </tr>
                             </thead>
                            <tbody class ="tbody" id="mberTbody" >
                            <c:forEach var="mber" items="${chMberList }" varStatus="status">
                            <c:if test ="${!empty mber.clubAuthorTy}">
                            	<tr>
                            	  <td><c:out value="${status.count }"/></td>
                            	  <td><c:out value="${mber.clubMberId }"/></td>
                            	  <td><c:out value="${mber.mberNm }"/></td>
                            	  <td>
                            	  <c:choose>
	                            	  <c:when test="${mber.clubAuthorTy eq  '0' }">동아리장</c:when>
	                            	  <c:when test="${mber.clubAuthorTy eq  '1' }">부동아리장</c:when>
	                            	  <c:otherwise>동아리 게시판 관리자</c:otherwise>
	                              </c:choose>
                            	  </td>
                            	  <td>
	                            	 <button type="button" id="updateAuthorBtn" class="btn_S btn_red" data-id="delete" data-seq="<c:out value="${mber.clubMberSn }"/>" ><span>삭제</span></button>
                            	  </td>
						    	</tr>
						      </c:if>
                       		</c:forEach>
                           	</tbody>
                        </table>
                       </div>
                     </form>
                     
                   <div class="isnertDiv">
                     <form method="post" name="insertchAuthorForm" id ="insertchAuthorForm" method="post">
                      <input type="hidden" name="clubHmpgId" value="<c:out value="${sessionScope[club].clubHmpgId }"/>"/>   
                      <h4 class="tit2 mgt20">동아리 권한 부여하기</h4>
                      
                      <div class="BD_list">
                      <table>
						<colgroup>
							<col style="width: 25%">
							<col style="width: 25%">
							<col style="width: 25%">
							<col style="width: 25%">
						</colgroup>						
						<tbody>
							<tr>									
								<th scope="row">권한선택</th>
								<td>
								<select id = "clubAuthorTy" name="clubAuthorTy" class="clubAuthorTy">
									  <option value= "" title="권한선택">권한선택</option>
									<c:forEach var="author" items="${authorList }">
									  <option value="<c:out value="${author.cmmnDetailCode }"/>" title="<c:out value="${author.cmmnDetailCodeNm }"/>"><c:out value="${author.cmmnDetailCodeNm }"/></option>
									</c:forEach>
									<c:forEach var="bbsAuthor" items="${chBbsAuthorList }">
									  <option value="<c:out value="${bbsAuthor.authorCode }"/>" title="<c:out value="${bbsAuthor.authorNm }"/>"><c:out value="${bbsAuthor.authorNm }"/></option>
									</c:forEach>
								</select>
								</td>
								<th scope="row">회원선택</th>
                            	 <td>
	                            	<input type="text" class="input_80" id="clubMberId" name="clubMberId" value="" placeHolder="회원검색" readOnly/>
	                            	<input type="hidden" class="clubMberSn" id="clubMberSn" name="clubMberSn" value="" />
	                            	<input type="hidden" class="schMberId" id="schMberId" name="schMberId" value="" />
	                            	<button type="button" class="btn_S btn_green" id="srchMberBtn">회원검색</button>
                            	</td>
							</tr>
						 </tbody>
					   </table>
					  </div>
                     </form>           
                     
                     <div class="ar mgt10">
					  <button class="btn btn_yellow" id="updateAuthorBtn" data-id = "insert" type="button">권한부여</button>
                    </div>  
                    
 				  </div>
 				  
 				  <!--회원 리스트 보기 -->
                  <div class ="viewMberListDiv"></div>
                     
<script>
//검색
function goSearch(){
 $("#chAuthorInfoForm").attr("action","/<c:out value="${ctx}"/>/cb/clubHmpg/selectChAuthorInfo.do").submit();	
};

//권한 삭제
$(document).on('click','#updateAuthorBtn',function(){
	var authorTy = ""; //권한 삭제 시, 공백처리
	var mberSn = "";
	var actTy = $(this).attr("data-id");
	var clubMberId_tmep = $("#clubMberId").val();
	var schMberId = $("#schMberId").val();
	
	//권한 부여 시, 유효성 검사
	if(actTy == 'insert'){
		authorTy = $("#clubAuthorTy").val();
			if(authorTy == ""){
				alert("권한을 선택해주세요.");
				$("#clubAuthorTy").focus();
				return;
			}else if($("#clubMberId").val() == ""){
				alert("회원을 선택해주세요.");
				return;
			}else{
				if(!confirm("권한을 부여하시겠습니까?"))return;		
				mberSn = $("#clubMberSn").val();
			}
	}else{//권한 삭제
		if(!confirm("권한을 삭제하시겠습니까?"))return;
		mberSn = $(this).attr('data-seq');
	}
	
	$.ajax({
	    type : "POST",
	datatype : "json",
	    data :  {
	    	
	    		 schMberId   : schMberId
	    		 ,mberSn   : mberSn
	    		 ,clubAuthorTy : authorTy
	    		 ,clubHmpgId   : $("#clubHmpgId").val()
	    },
	     url : "/<c:out value="${ctx}"/>/cb/clubHmpg/updateChAuthorInfo.do",
	 success : function(result){
		 	   var result = JSON.parse(result);
			   if(result.resultAt == "Y"){
				   alert("완료되었습니다.");
				   $('#chAuthorInfoForm').attr('action','/<c:out value="${ctx}"/>/cb/clubHmpg/selectChAuthorInfo.do').submit();
			   }else{
				   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
				}
	  },
	  error  : function(data) {
			   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	}
  });
});

//권한 선택
$("#clubAuthorTy").change(function(){
 	var authorTy = $("#clubAuthorTy").val();
 	var clubHmpgId = $("#clubHmpgId").val();
 	
 	//관리자 권한 선택 할 경우
 	if(authorTy == '0'){
 		
 		$.ajax({  
 		    type : "POST",
 		datatype : "json",
 		    data :  { 
 		    	clubHmpgId : clubHmpgId,
 		    	srchAuthorTy : authorTy,
 		    	sysId : $("#sysId").val()
 		    },
 		     url : "/<c:out value="${ctx}"/>/cb/clubHmpg/selectChAdminInfo.do",
 		 success : function(result){
 				   var result = JSON.parse(result);
 				   if(result.resultAt == "Y"){
 					   if(result.adminAt == "Y"){
 						   alert("이미 동아리 관리자가 있습니다.");
 						   $("#clubAuthorTy").val("").attr("selected","selected");
 					   }
 					   
 				   }else{
 					  alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");   
 				   }
 		  },
 		  error  : function(data) {   
 				   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
 		  }
 		});
 	}else{
 		$("#clubMberId").focus();
 	}
 	
});


//회원 검색
$(document).on('click','#srchMberBtn',function(){
	
	$.ajax({  
	    type : "POST",
	datatype : "json",
	    data :  {
	    			clubHmpgId : $("#clubHmpgId").val(),
	    			srchConfmAt : "Y",
	    			sysId : $("#sysId").val()
	    },
	     url : "/<c:out value="${ctx}"/>/cb/clubHmpg/selectSrchMberList.do",
	 success : function(result){
		 		$(".viewMberListDiv").html(result);
			   
	  },
	  error  : function(data) {   
			   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	  }
	});
	
});
</script>
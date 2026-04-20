<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<style>
.clubSysIdDrop{width: 165px !important;}
.addClubBtnDiv{float:right;}
.addClubTbody{text-align:center;}
.clubTbody{text-align:center;}
</style>
<script>
$(document).ready(function(){
	
	//동아리 타입 선택
	var clubHmpgTy = "<c:out value="${chInfo.clubHmpgTy}"/>";
	if(clubHmpgTy == 'L'){
		$("#clubHmpgTy2").prop("checked",true);
		$("#hmpgLinkSpan").css("display","");
		
	}else{
		$("#clubHmpgTy1").prop("checked",true);
		$("#hmpgLinkSpan").css("display","none");
		//템플릿 선택
		$("#clubTmplatId").val("<c:out value="${chInfo.clubTmplatId}"/>").attr("selected","selected");
	}
	
    //비회원 접속여부 선택
	var clubAccesAt = "<c:out value="${chInfo.clubAccesAt}"/>";
	if(clubAccesAt == 'Y'){
		$("#clubAccesAt1").prop("checked",true);
	}else{
		$("#clubAccesAt2").prop("checked",true);
	}
	//반 선택
	setClubList();
	
	$('#pageTitle').text("기본정보");
	$('#subContent h1').text("기본정보");
	$('#subContent p strong ').text("동아리 관리");
	
});

</script>
                	<!-- 오른쪽 -->
                    <form method="post" name="cbClubHmpgInfoForm" id ="cbClubHmpgInfoForm" method="post">            
                   		<input type="hidden" name="sysId" id ="sysId"  value="<c:out value="${ctx }"/>" />
                    	<input type="hidden" name="clubHmpgTy" id ="clubHmpgTy"  value="<c:out value="${chInfo.clubHmpgTy}"/>"/>
                    	<input type="hidden" name="clubAccesAt" id ="clubAccesAt"  value="<c:out value="${chInfo.clubAccesAt}"/>"/>
                    	<input type="hidden" name="clubHmpgId" value="<c:out value="${chInfo.clubHmpgId}"/>"/>
                    	<input type="hidden" name="clubOperAt" id ="clubOperAt"  value="<c:out value="${chInfo.clubOperAt}"/>"/>
                    	<input type="hidden" name="clubHmpgNm" id ="clubHmpgNm"  value="<c:out value="${chInfo.clubHmpgNm}"/>"/>
                    	<input type="hidden" name="clubSe" id ="clubSe"  value="<c:out value="${chInfo.clubSe}"/>"/>
                    	
                    	<div class="clubHmpg_List">
                        <table>
                            <colgroup>
	                            <col style="width:15%;">
	                            <col style="width:40%;">
	                            <col style="width:15%;">
	                            <col style="width:30%;">
                            </colgroup>
                             <tbody class = "chInfoTb" >
                            	<tr>
                            		<th scope="col">학교명</th>
                            		<td scope="col" >
                            	    	<c:out value="${chInfo.sysNm }"/>
		                            </td>
		                            <th scope="col">타입 선택</th>
                            		<td scope="col">
                            			<input type= "radio"  id = "clubHmpgTy1" class= "clubHmpgTy" value="H"/>일반&nbsp;&nbsp;
                            			<input type= "radio"  id = "clubHmpgTy2" class= "clubHmpgTy" value="L"/>링크
                            			<span id = "hmpgLinkSpan" style="display:none">
                            			<br><br>
                            			링크주소:<input type="text" name = "clubHmpgLink" id = "clubHmpgLink" value="<c:out value="${chInfo.clubHmpgLink }"/>" class="clubHmpgLink" title="링크주소" placeholder="ex)http://www.example.co.kr" /></span>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">템플릿 선택</th>
                            		<td scope="col">
                            			<select name="clubTmplatId" id="clubTmplatId" class="clubTmplatId" title="템플릿을 선택해주세요" style="width:100px;">
                                        <c:forEach var="tmplat" items="${tmplatList }">
                                        	<option value="<c:out value="${tmplat.cmmnDetailCode }"/>" title="<c:out value="${tmplat.cmmnDetailCodeNm }"/>" <c:if test="${tmplat.cmmnDetailCode eq chInfo.clubTmplatId }">selected</c:if> >
                                        	<c:out value="${tmplat.cmmnDetailCodeNm }"/></option>
                                        </c:forEach>
                                        </select>
                            			&nbsp;&nbsp;<button type="button" id="viewTmplatBtn" class="btn_S btn_green" >미리보기</button> 
                            		</td>
                            		<th scope="col">비회원접속여부</th>
                            		<td scope="col">
                            			<input type= "radio" id = "clubAccesAt1" class= "clubAccesAt" value="Y" title="비회원 접속 가능"/>YES&nbsp;&nbsp;
                            			<input type= "radio" id = "clubAccesAt2" class= "clubAccesAt" value="N" title="회원만 접속"/>NO
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">운영여부</th>
                            		<td scope="col">
                            			<c:choose>
                            			 <c:when test="${chInfo.clubOperAt eq 'W' }">승인대기</c:when>
                            			 <c:when test="${chInfo.clubOperAt eq 'O' }">운영중</c:when>
                            			 <c:when test="${chInfo.clubOperAt eq 'S' }">운영정지</c:when>
                            			 <c:when test="${chInfo.clubOperAt eq 'C' }">폐쇄</c:when>
                            			</c:choose>
                            		</td>
                            		<th scope="col">관리자 아이디</th>
                            		<td scope="col">
                            			<c:out value="${chInfo.clubMberId }"/>
                            		</td>
                            	</tr>
                            </tbody>
                        </table>
                      </div>
	               </form>
	               
	               <div class="ar mgt10">
					  <button class="btn btn_yellow" id="insertclubHmpginfo" type="button">저장</button>
					  <button class="btn btn_dark" id="backclubHmpginfo" type="button">취소</button>
                   </div>  
                    
                    <!--템플릿 미리보기 -->
                    <div class ="viewTmplatDiv"></div>
                    
<script>
//취소
$(document).on('click','#backclubHmpginfo',function(){
	$("#cbClubHmpgInfoForm").attr('action',"/<c:out value="${ctx}"/>/cb/clubHmpg/selectCbHmpgManage.do").submit();
});

//수정
$(document).on('click','#insertclubHmpginfo',function(){
	
	var clubTmplatId  = $("#clubTmplatId").val();
	var clubHmpgNm    = $("#clubHmpgNm").val();
	var clubHmpgTy    = $("#clubHmpgTy").val();
	var clubHmpgLink  = $("#clubHmpgLink").val();
	
	//템플릿 선택 여부
	if(clubHmpgTy == "H" && clubTmplatId == ""){
		alert("템플릿을 선택해주세요.");
		$("#clubTmplatId").focus();
		return;
	}
	//동아리 주소 체크
	if(clubHmpgTy == 'L' && clubHmpgLink == ""){
		alert("동아리 주소를 입력해주세요.");
		$("#clubHmpgLink").focus();
		return;
	}
	
	if(!confirm("동아리 정보를 저장 하시겠습니까?")) return;
	
		$.ajax({
		    type : "POST",
		datatype : "json",
		    data :  $("#cbClubHmpgInfoForm").serialize(),
		     url : "/${ctx}/cb/clubHmpg/updateChBaseInfo.do",
		 success : function(result){
			 	if ( result == 0 ) {
			 		alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			 	} else {
			 		
			 		if ( clubHmpgTy != 'L' ){
			 			alert("완료되었습니다.");
				 	    $("#cbClubHmpgInfoForm").attr('action', '/<c:out value='${ctx}'/>/cb/clubHmpg/selectCbHmpgInfo.do').submit();	
			 		} else {
			 			window.close();
			 		}
			 	    
			 	}
		  },
		  error  : function(data) {   
				 alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	});	
		
	
});

//템플릿 미리보기
$(document).on('click','#viewTmplatBtn',function(){
	
	 
	if($("#clubTmplatId").val() == ""){
		alert("템플릿을 선택해주세요.");
		$("#clubTmplatId").focus();
		return;
	}else{
		 $.ajax({
			    type : "POST",
			datatype : "json",
			    data :  {
			    		  tmplatId : $("#clubTmplatId :checked").val()
			    },
			    url : "/${ctx}/cb/clubHmpg/selectCvTmplatView.do",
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

//동아리 타입 선택
$(".clubHmpgTy").change(function(){
	var hmpgTy = $(this).val();
	
	$("#clubHmpgTy").val(hmpgTy);
	if(hmpgTy == 'L'){
		$("#clubHmpgTy1").prop("checked",false);
		$("#clubHmpgTy2").prop("checked",true);
		$("#hmpgLinkSpan").css("display","");
		
	}else{
		$("#clubHmpgTy1").prop("checked",true);
		$("#clubHmpgTy2").prop("checked",false);
		$("#hmpgLinkSpan").css("display","none");
		$("#clubHmpgLink").val("");
	}
	
});

function clubTmpChk( hmpgTy ){
	
}

//비회원 접속 여부 선택
$(".clubAccesAt").change(function(){
	var clubAccesAt = $(this).val();
	$("#clubAccesAt").val(clubAccesAt);
	if(clubAccesAt == 'Y'){
		$("#clubAccesAt1").prop("checked",true);
		$("#clubAccesAt2").prop("checked",false);
	}else{
		$("#clubAccesAt1").prop("checked",false);
		$("#clubAccesAt2").prop("checked",true);
	}
});


</script>
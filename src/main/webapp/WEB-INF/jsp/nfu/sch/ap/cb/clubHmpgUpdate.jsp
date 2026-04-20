<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<style>
#viewTmplatBtn{margin-top:2px}
.clubHmpgLink{text-align:center;}
.clubHmpgNm{text-align:center;}
</style>
<script>
$(document).ready(function(){
	
	//동아리 타입 선택
	var clubHmpgTy = "<c:out value="${hmpgInfo.clubHmpgTy}"/>";
	if ( clubHmpgTy == 'L' ){
		$("#clubHmpgTy2").prop("checked",true);
		$("#hmpgLinkSpan").css("display","");
		
	} else {
		$("#clubHmpgTy1").prop("checked",true);
		$("#hmpgLinkSpan").css("display","none");
		
		//템플릿 선택
		$("#clubTmplatId").val("<c:out value="${hmpgInfo.clubTmplatId}"/>").attr("selected","selected");
		
	}
	
    //비회원 접속여부 선택
	var clubAccesAt = "<c:out value="${hmpgInfo.clubAccesAt}"/>";
	if ( clubAccesAt == 'Y' ){
		$("#clubAccesAt1").prop("checked",true);
		
	} else {
		$("#clubAccesAt2").prop("checked",true);
	}
	
	//반 선택
	setClubList();
	
});
	
</script>
                <!-- 오른쪽 -->
                    <h4 class="tit1">동아리 수정</h4>
                    <form name="clubHmpgUpdateForm" id="clubHmpgUpdateForm" method="post">
                    	<input type="hidden" name="sysId" id ="sysId"  value="<c:out value="${caMap.sysId }"/>" />
                    	<input type="hidden" name="clubHmpgTy" id ="clubHmpgTy"  value="<c:out value="${hmpgInfo.clubHmpgTy}"/>"/>
                    	<input type="hidden" name="clubAccesAt" id ="clubAccesAt"  value="<c:out value="${hmpgInfo.clubAccesAt}"/>"/>
                    	<input type="hidden" name="clubHmpgId" id ="clubHmpgId"  value="<c:out value="${hmpgInfo.clubHmpgId}"/>"/>
                    	<input type="hidden" name="clubOperAt" id ="clubOperAt"  value="<c:out value="${hmpgInfo.clubOperAt}"/>"/>
                    	
                        <table class="basic_tb">
                            <colgroup>
	                            <col style="width: 13%;">
								<col style="width: 43%;">
								<col style="width: 11%;">
								<col style="width: 33%;">
                            </colgroup>
                             <tbody class = "hmpgInfoTb" >
                            	<tr>
                            		<th scope="col">시스템</th>
                            		<td scope="col" >
			                            <c:out value="${hmpgInfo.sysNm }"/>
                            		</td>
		                            <th scope="col">동아리 타입</th>
                            		<td scope="col">
                            			<input type= "radio"  id = "clubHmpgTy1" class= "clubHmpgTy" value="H"/>일반&nbsp;&nbsp;
                            			<input type= "radio"  id = "clubHmpgTy2" class= "clubHmpgTy" value="L"/>링크
                            			<span id = "hmpgLinkSpan" style="display:none">&nbsp;&nbsp;주소:&nbsp;
                            			<input type="text" name = "clubHmpgLink" id = "clubHmpgLink" value="<c:out value="${hmpgInfo.clubHmpgLink }"/>" class="clubHmpgLink" title="링크주소" placeholder="ex)www.example.co.kr" /></span>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">동아리명</th>
                            		<td scope="col">
                            			<input type="text" id="clubHmpgNm" name="clubHmpgNm" class="clubHmpgNm" title="동아리명" value="${hmpgInfo.clubHmpgNm}">
                            		</td>
                            		<th scope="col">템플릿 선택</th>
                            		<td scope="col">
                            			<select name="clubTmplatId" id="clubTmplatId" class="clubTmplatId" title="템플릿을 선택해주세요" style="width:200px;">
	                                       	<c:forEach var="tmplat" items="${tmplatList }">
	                                        	<option value="<c:out value="${tmplat.cmmnDetailCode }"/>" title="<c:out value="${tmplat.cmmnDetailCodeNm }"/>" <c:if test="${tmplat.cmmnDetailCode eq hmpInfo.clubTmplatId }">selected</c:if> >
	                                        	<c:out value="${tmplat.cmmnDetailCodeNm }"/></option>
	                                        </c:forEach>
                                        </select>
                            			&nbsp;&nbsp;<a href="javascript:" id="viewTmplatBtn" class="btn_M btn_green">미리보기</a> 
                            		</td>
                            	</tr>
                            	<tr>
                            	<th scope="col">동아리 구분</th>
                            		<td scope="col">
                            			<select id="clubSe" name="clubSe">
	                            			<c:if test="${empty clubMenuList }">
	                            				<option value="" <c:if test="${empty hmpgInfo.clubSe }">selected</c:if>>전체</option>
	                            			</c:if>
                            				<c:forEach var="clubMenuList" items="${clubMenuList }">
                            					<option value="${clubMenuList.menuId }" <c:if test="${hmpgInfo.clubSe eq clubMenuList.menuId }">selected</c:if>>${clubMenuList.menuNm} (${clubMenuList.menuId })</option>
                            				</c:forEach>
                            			</select>
                            		</td>
                            	<th scope="col">비회원접속여부</th>
                            		<td scope="col">
                            			<input type= "radio" id = "clubAccesAt1" class= "clubAccesAt" value="Y" title="비회원 접속 가능"/>YES&nbsp;&nbsp;
                            			<input type= "radio" id = "clubAccesAt2" class= "clubAccesAt" value="N" title="회원만 접속"/>NO
                            		</td>
                            	</tr>
                            </tbody>
                        </table>
					</form>
					
					<div class="ar mgt10">
					  <button class="btn btn_yellow" id="updateClubHmpginfo" type="button">수정</button>
                      <button class="btn btn_dark" id="backClubHmpginfo" type="button">취소</button>
                    </div>  
                    
					<!--템플릿 미리보기 -->
                    <div class ="viewTmplatDiv"></div>
                    
                    <!--회원 리스트 보기 -->
                    <div class ="viewMberListDiv"></div>
                    
<!-- 검색 FORM -->
<form name="srchHmpgInfoForm" id="srchHmpgInfoForm" method="post">
<input type="hidden" name="sysId" value="<c:out value="${caMap.sysId }"/>"/>
<input type="hidden" name="sysNm" value="<c:out value="${caMap.sysNm }"/>"/>
<input type="hidden" name="sysSize" value="<c:out value="${caMap.sysSize }"/>" />
<input type="hidden" name="srchClub" value="<c:out value="${caMap.srchClub }"/>"/>
<input type="hidden" name="srchClubYear" value="<c:out value="${caMap.srchClubYear }"/>"/>
<input type="hidden" name="srchClubCode" value="<c:out value="${caMap.srchClubCode }"/>"/>
<input type="hidden" name="srchOperAt" value="<c:out value="${caMap.srchOperAt }"/>"/>
</form>                    

  <script>
  
	//취소
	$(document).on('click','#backClubHmpginfo',function(){
		 $("#srchHmpgInfoForm").attr('action','/apple/cb/club/selectClubHmpgList.do').submit();
	});
	
	//수정
	$(document).on('click','#updateClubHmpginfo',function(){
		var clubTmplatId  = $("#clubTmplatId").val();
		var clubHmpgNm    = $("#clubHmpgNm").val();
		var clubHmpgTy    = $("#clubHmpgTy").val();
		var c7lasHmpgLink  = $("#clubHmpgLink").val();
		
		//템플릿 선택 여부
		if ( clubHmpgTy == "H" && clubTmplatId == "" ){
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
		
		if(!confirm("동아리 정보를 수정 하시겠습니까?")) return;
		
			$.ajax({
			    type : "POST",
			datatype : "json",
			    data :  $("#clubHmpgUpdateForm").serialize(),
			     url : "/apple/cb/club/updateClubBaseHmpgInfo.do",
			 success : function(result){
				 	   if ( result != 0 ) {
				 		  alert("완료되었습니다.");
						  $("#srchHmpgInfoForm").attr('action','/apple/cb/club/selectClubHmpgList.do').submit();
						   
				 	   } else {
				 		  alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");   
				 	   }
					   
			  },
			  error  : function(data) {   
					   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});	
			
		
	});
	
	//템플릿 미리보기
	$(document).on('click','#viewTmplatBtn',function(){
		 
		if ($("#clubTmplatId").val() == ""){
			 alert("템플릿을 선택해주세요.");
			 $("#clubTmplatId").focus();
			 return;
			
		} else {
			
			 $.ajax({
				    type : "POST",
				datatype : "json",
				    data :  {
				    		  tmplatId : $("#clubTmplatId").val()
				    },
				     url : "/apple/cb/club/selectTmplatView.do",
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
		
		if ( hmpgTy == 'L' ){
			$("#clubHmpgTy1").prop("checked",false);
			$("#clubHmpgTy2").prop("checked",true);
			$("#hmpgLinkSpan").css("display","");
			$("#clubTmplatId").val("");
			$("#clubTmplatId").attr("disabled","true");
			
		} else {
			$("#clubHmpgTy1").prop("checked",true);
			$("#clubHmpgTy2").prop("checked",false);
			$("#hmpgLinkSpan").css("display","none");
			$("#clubHmpgLink").val("");
			$("#clubTmplatId").removeAttr("disabled");
			$("#clubTmplatId").val("00081").attr("selected","selected");
			
		}
	});
	
	//비회원 접속 여부 선택
	$(".clubAccesAt").change(function(){
		var clubAccesAt = $(this).val();
		$("#clubAccesAt").val(clubAccesAt);
		
		if ( clubAccesAt == 'Y' ){
			$("#clubAccesAt1").prop("checked",true);
			$("#clubAccesAt2").prop("checked",false);
			
		} else {
			$("#clubAccesAt1").prop("checked",false);
			$("#clubAccesAt2").prop("checked",true);
		}
		$("#clubAccesAt").val(clubAccesAt);
		
	});
	
	
</script>
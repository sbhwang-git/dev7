<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<style>
#viewTmplatBtn{margin-top:2px}
</style>
                <!-- 오른쪽 -->
                    <h4 class="tit1">동아리 정보</h4>
                    <form name="clubHmpgInfoForm" id="clubHmpgInfoForm" method="post">
                    <input type="hidden" name= 'clubTmplatId' id='clubTmplatId' class='clubTmplatId' value='<c:out value="${hmpgInfo.clubTmplatId }"/>' />
                        <table class="basic_tb">
                            <colgroup>
	                            <col style="width:20%;">
	                            <col style="width:35%;">
	                            <col style="width:15%;">
	                            <col style="width:35%;">
                            </colgroup>
                             <tbody class = "addViewDiv" >
                            	<tr>
                            		<th scope="col">시스템</th>
                            		<td scope="col" >
                            	    	<c:out value="${hmpgInfo.sysNm }"/>
		                            </td>
		                            <th scope="col">동아리 타입</th>
                            		<td scope="col">
                            			<c:if test="${hmpgInfo.clubHmpgTy eq 'L' }">링크&nbsp;&nbsp;주소:&nbsp;<c:out value="${hmpgInfo.clubHmpgLink }"/></c:if>
                            			<c:if test="${hmpgInfo.clubHmpgTy eq 'H' }">일반</c:if>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">템플릿 아이디</th>
                            		<td scope="col">
                            			<c:out value="${hmpgInfo.clubTmplatId }"/>&nbsp;&nbsp;<a href="javascript:" id="viewTmplatBtn" class="btn_M btn_green">미리보기</a> 
                            		</td>
                            		<th scope="col">비회원접속여부</th>
                            		<td scope="col">
                            			<c:if test="${hmpgInfo.clubAccesAt eq 'Y' }">YES</c:if>
                            			<c:if test="${hmpgInfo.clubAccesAt eq 'N' }">NO</c:if>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">운영여부</th>
                            		<td scope="col">
                            			<strong>
	                            			<c:choose>
	                            			 <c:when test="${hmpgInfo.clubOperAt eq 'W' }">승인대기</c:when>
	                            			 <c:when test="${hmpgInfo.clubOperAt eq 'O' }">운영중</c:when>
	                            			 <c:when test="${hmpgInfo.clubOperAt eq 'S' }">운영정지</c:when>
	                            			 <c:when test="${hmpgInfo.clubOperAt eq 'C' }">폐쇄</c:when>
	                            			</c:choose>
                            			</strong>
                            		</td>
                            			<th scope="col">동아리장 아이디</th>
                            		<td scope="col">
	                            		<c:out value="${hmpgInfo.clubMberId }"/>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">동아리 구분</th>
                            		<td scope="col">
	                            		<c:choose>
	                            			<c:when test="${not empty hmpgInfo.clubSe }">
			                            		<c:out value="${hmpgInfo.clubSe }"/>
	                            			</c:when>
	                            			<c:otherwise>
	                            				없음
	                            			</c:otherwise>
	                            		</c:choose>
                            		</td>
                            	</tr>
                            </tbody>
                        </table>
					</form>
					
					<div class="ar mgt10">
                      <button class="btn btn_dark" id="backclubHmpginfo" type="button">목록</button>
                    </div>  
                    
					<!--템플릿 미리보기 -->
                    <div class ="viewTmplatDiv"></div>
<!-- 검색 FORM -->
<form name="srchHmpgInfoForm" id="srchHmpgInfoForm" method="post">
<input type="hidden" name="sysId" value="<c:out value="${caMap.sysId }"/>"/>
<input type="hidden" name="sysNm" value="<c:out value="${caMap.sysNm }"/>"/>
<input type="hidden" name="sysSize" value="<c:out value="${caMap.sysSize }"/>" />
<input type="hidden" name="srchClub" value="<c:out value="${caMap.srchClub }"/>"/>
<input type="hidden" name="srchOperAt" value="<c:out value="${caMap.srchOperAt }"/>"/>
</form>

  <script>
  
	//목록
	$(document).on('click','#backclubHmpginfo',function(){
		 $("#srchHmpgInfoForm").attr('action','/apple/cb/club/selectClubHmpgList.do').submit();
	});
	
	//템플릿 미리보기
	$(document).on('click','#viewTmplatBtn',function(){
		 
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
		
	});
	
</script>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<style>
#viewTmplatBtn{margin-top:2px}
</style>
                <!-- 오른쪽 -->
                    <h4 class="tit1">학급누리집 정보</h4>
                    <form name="clasHmpgInfoForm" id="clasHmpgInfoForm" method="post">
                    <input type="hidden" name= 'clasTmplatId' id='clasTmplatId' class='clasTmplatId' value='<c:out value="${hmpgInfo.clasTmplatId }"/>' />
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
		                            <th scope="col">학급누리집 타입</th>
                            		<td scope="col">
                            			<c:if test="${hmpgInfo.clasHmpgTy eq 'L' }">링크&nbsp;&nbsp;주소:&nbsp;<c:out value="${hmpgInfo.clasHmpgLink }"/></c:if>
                            			<c:if test="${hmpgInfo.clasHmpgTy eq 'H' }">일반</c:if>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">학년</th>
                            		<td scope="col">
                            			<c:choose>
										<c:when test="${fn:contains(hmpgInfo.clasGradeCode, 'c')}">
											
											<c:choose>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '08')}">
													<c:set var="gradeCode" value="${hmpgInfo.clasGroupClass} - ${fn:replace(fn:replace(hmpgInfo.clasGradeCode,'c08',''),'c',',')}"/>
												</c:when>
												<c:otherwise>
													<c:set var="gradeCode" value="${fn:replace(hmpgInfo.clasGradeCode,'c',',')}"/>
												</c:otherwise>
											</c:choose>
											
											<c:forEach items="${gradeCode }" var="grade" varStatus="status">
												<c:choose>
													<c:when test="${fn:contains(grade, '00')}"><c:out value='${fn:replace(grade, "00", "유치원")}' /><br></c:when>
													<c:when test="${fn:contains(grade, '07')}"><c:out value='${fn:replace(grade, "07", "특수학급")}' /><br></c:when>
													<c:otherwise>
<%-- 													<c:out value="${grade}"/>&nbsp;학년<br> --%>
													<c:out value="${fn:replace(grade,'0','')}"/>&nbsp;학년 
													</c:otherwise>
												</c:choose>
											</c:forEach>
										</c:when>
										<c:otherwise>
											<c:choose>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '00')}"><c:out value='${fn:replace(hmpgInfo.clasGradeCode, "00", "유치원")}' /></c:when>
												<c:when test="${fn:contains(hmpgInfo.clasGradeCode, '07')}"><c:out value='${fn:replace(hmpgInfo.clasGradeCode, "07", "특수학급")}' /></c:when>
												<c:otherwise>
					 							<c:out value="${hmpgInfo.clasGradeCode}" />&nbsp;학년
												</c:otherwise>
											</c:choose>
										</c:otherwise>
										</c:choose>
                            		</td>
                            		<th scope="col">템플릿 아이디</th>
                            		<td scope="col">
                            			<c:out value="${hmpgInfo.clasTmplatId }"/>&nbsp;&nbsp;<a href="javascript:" id="viewTmplatBtn" class="btn_M btn_green">미리보기</a> 
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">반</th>
                            		<td scope="col">
                            			<c:choose>
                            				<c:when test="${fn:substring(hmpgInfo.clasHmpgNm,fn:length(hmpgInfo.clasHmpgNm)-1,fn:length(hmpgInfo.clasHmpgNm)) ne '반'}">
                            					<c:out value="${hmpgInfo.clasHmpgNm }"/>&nbsp;반
                            				</c:when>
                            				<c:otherwise>
                            					<c:out value="${hmpgInfo.clasHmpgNm }"/>
                            				</c:otherwise>
                            			</c:choose>
                            		</td>
                            		<th scope="col">비회원접속여부</th>
                            		<td scope="col">
                            			<c:if test="${hmpgInfo.clasAccesAt eq 'Y' }">YES</c:if>
                            			<c:if test="${hmpgInfo.clasAccesAt eq 'N' }">NO</c:if>
                            		</td>
                            	</tr>
                            	<tr>
                            		<th scope="col">운영여부</th>
                            		<td scope="col">
                            			<strong>
	                            			<c:choose>
	                            			 <c:when test="${hmpgInfo.clasOperAt eq 'W' }">승인대기</c:when>
	                            			 <c:when test="${hmpgInfo.clasOperAt eq 'O' }">운영중</c:when>
	                            			 <c:when test="${hmpgInfo.clasOperAt eq 'S' }">운영정지</c:when>
	                            			 <c:when test="${hmpgInfo.clasOperAt eq 'C' }">폐쇄</c:when>
	                            			</c:choose>
                            			</strong>
                            		</td>
                            			<th scope="col">담임교사 아이디</th>
                            		<td scope="col">
	                            		<c:out value="${hmpgInfo.clasMberId }"/>
                            		</td>
                            	</tr>
                            </tbody>
                        </table>
					</form>
					
					<div class="ar mgt10">
                      <button class="btn btn_dark" id="backclasHmpginfo" type="button">목록</button>
                    </div>  
                    
					<!--템플릿 미리보기 -->
                    <div class ="viewTmplatDiv"></div>
<!-- 검색 FORM -->
<form name="srchHmpgInfoForm" id="srchHmpgInfoForm" method="post">
<input type="hidden" name="sysId" value="<c:out value="${caMap.sysId }"/>"/>
<input type="hidden" name="sysNm" value="<c:out value="${caMap.sysNm }"/>"/>
<input type="hidden" name="sysSize" value="<c:out value="${caMap.sysSize }"/>" />
<input type="hidden" name="srchClas" value="<c:out value="${caMap.srchClas }"/>"/>
<input type="hidden" name="srchClasYear" value="<c:out value="${caMap.srchClasYear }"/>"/>
<input type="hidden" name="srchOperAt" value="<c:out value="${caMap.srchOperAt }"/>"/>
<input type="hidden" name="srchClasCode" value="<c:out value="${caMap.srchClasCode }"/>"/>
</form>

  <script>
  
	//목록
	$(document).on('click','#backclasHmpginfo',function(){
		 $("#srchHmpgInfoForm").attr('action','/apple/cl/clas/selectClasHmpgList.do').submit();
	});
	
	//템플릿 미리보기
	$(document).on('click','#viewTmplatBtn',function(){
		 
			 $.ajax({
				    type : "POST",
				datatype : "json",
				    data :  {
				    		  tmplatId : $("#clasTmplatId").val()
				    },
				     url : "/apple/cl/clas/selectTmplatView.do",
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
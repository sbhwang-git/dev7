<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="egovframework.nfu.utlsch.CommonUtil"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<% request.setAttribute("sysDate", CommonUtil.getDate()); %>
						 <!-- 오른쪽 -->
					    <form method="post" name="exprnHmpgListForm" id ="exprnHmpgListForm">            
					        <input type="hidden" id="sysId" name="sysId" value="<c:out value="${getMap.sysId }"/>"/>
  							<input type="hidden" id="exprnSn" name="exprnSn" value="${exprnInfo.exprnSn }"/>         
                		</form>
                		
                <div class="board-text">
                	<table class="select_tb" >
                     	<colgroup>
                     	  <col style="width:20%;">
                          <col style="width:80%;">
                        </colgroup>
                        <thead>	
                        	<tr>
	                        	<th>체험학습명 </th>
	                        	<td>${exprnInfo.exprnSj }</td>
                        	</tr>
                        	<c:if test="${exprnInfo.filePath ne null }">
	                        	<tr>
		                        	<th>체험학습사진 </th>
		                        	<td><img src ="${exprnInfo.filePath }" style="width:80%; height:300px;"></td>
	                        	</tr>
                        	</c:if>
                        	<tr>
	                        	<th>신청권한 </th>
	                        	<td>
								  	<c:set var="exprnAuthor" value=",${exprnInfo.exprnAuthor}," />
					                  <c:if test="${fn:indexOf(exprnAuthor,',common=0,') > -1}">전체</c:if>
					                  <c:if test="${fn:indexOf(exprnAuthor,',common=5,') > -1}">학생</c:if>
					                  <c:if test="${fn:indexOf(exprnAuthor,',common=6,') > -1}">학부모</c:if>	                  
					                  <c:if test="${fn:indexOf(exprnAuthor,',common=8,') > -1}">교사</c:if>	                  	
					                  <c:if test="${fn:indexOf(exprnAuthor,',common=3,') > -1}">직원</c:if>
					                  <c:if test="${fn:indexOf(exprnAuthor,',common=2,') > -1}">일반</c:if>
								</td>
                        	</tr>
                        	<tr>
	                        	<th>신청대상설명 </th>
	                        	<td>${exprnInfo.exprnTrget }</td>
                        	</tr>
                        	<tr>
	                        	<th>신청기간</th>
	                        	<td>${exprnInfo.reqstBgnde} ${exprnInfo.reqstBgndeTime } ~ ${exprnInfo.reqstEndde} ${exprnInfo.reqstEnddeTime }</td>
                        	</tr>
                        	<tr>
	                        	<th>운영기간 </th>
	                        	<td>${exprnInfo.operBgnde } ~ ${exprnInfo.operEndde }</td>
                        	</tr>
                        	<tr>
	                        	<th>운영시간 </th>
	                        	<td>${exprnInfo.operBgndeTime } ~ ${exprnInfo.operEnddeTime }</td>
                        	</tr>
                        	<tr>
	                        	<th>운영요일 </th>
	                        	<td>	
	                        		<c:if test="${fn:indexOf(exprnInfo.operDay, 2)> -1 }">월 </c:if>
									<c:if test="${fn:indexOf(exprnInfo.operDay, 3)> -1 }">화 </c:if>
									<c:if test="${fn:indexOf(exprnInfo.operDay, 4)> -1 }">수 </c:if>
									<c:if test="${fn:indexOf(exprnInfo.operDay, 5)> -1 }">목 </c:if>
									<c:if test="${fn:indexOf(exprnInfo.operDay, 6)> -1 }">금 </c:if>
									<c:if test="${fn:indexOf(exprnInfo.operDay, 7)> -1 }">토 </c:if>
									<c:if test="${fn:indexOf(exprnInfo.operDay, 1)> -1 }">일 </c:if>
	                        	</td>
                        	</tr>
                       		<tr>
								<th> 예약일전 신청 가능일 </th>
								<td >
								<c:if test="${exprnInfo.reqstYnDate eq '0' }">
									예약일 하루전까지 접수가능
								</c:if>
								<c:if test="${exprnInfo.reqstYnDate ne '0' }">
									예약일 ${exprnInfo.reqstYnDate }일 이전부터 예약가능
								</c:if>
								
								</td>
								
							</tr>
							<tr>
								<th> 예약일전 취소 가능일 </th>
								<td >
								<c:if test="${exprnInfo.reqstCancelDate eq '0' }">
									당일 취소가능
								</c:if>
								<c:if test="${exprnInfo.reqstCancelDate ne '0' }">
									예약일 ${exprnInfo.reqstCancelDate }일 전까지 취소가능
								</c:if>
								
								</td>
							</tr>
                        	<tr>
                        		<th>체험이용안내 및 설명</th>
                        		<td>${exprnInfo.exprnCn }</td>
                        	</tr>
                        </thead>
                     </table>
                </div>        
                        
	               
				   	
<script>

//검색
function goSearch(){
	$("#exprnHmpgListForm").attr("action","/<c:out value="${ctx}"/>/el/exprn/selectExprnReqstList.do").submit();	
};
$(function () {
	
$(".exprnInfo").click(function () {
	var exprnSn = $(this).attr("data-id");
	$("#exprnSn").val(exprnSn);
	$("#exprnHmpgListForm").attr("action","/<c:out value="${ctx}"/>/el/exprn/selectExprnReqstInfo.do").submit();	
	
})
	
})


</script>
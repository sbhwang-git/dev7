<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="egovframework.nfu.utlsch.CommonUtil"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<% request.setAttribute("sysDate", CommonUtil.getDate()); %>
				<div class="board_box">
					<section class="boardTop">
						 <!-- 오른쪽 -->
					    <form method="post" name="exprnHmpgListForm" id ="exprnHmpgListForm">            
					        <input type="hidden" id="sysId" name="sysId" value="<c:out value="${getMap.sysId }"/>"/>
  							<input type="hidden" id="exprnSn" name="exprnSn" value=""/>         
					        <p class="board-total">
								<span>전체<strong>&nbsp;<c:out value="${exprnListPaging.totalCo }"/></strong>건 </span>
								&nbsp;
								<span><strong><c:out value="${exprnListPaging.currPage}"/>/<c:out value="${exprnListPaging.totalPage}"/></strong>페이지</span>
							</p>
							<fieldset class="board-srch">
								<div>
									<select name="pageIndex" class="BD_tm_none selTxt" title="페이지 목록 수">
									   <option value=10 title="10건" <c:if test="${getMap.pageIndex eq '10'}">selected</c:if> >10건</option>
									   <option value=20 title="20건" <c:if test="${getMap.pageIndex eq '20'}">selected</c:if> >20건</option>
									   <option value=30 title="30건" <c:if test="${getMap.pageIndex eq '30'}">selected</c:if> >30건</option>
									   <option value=40 title="40건" <c:if test="${getMap.pageIndex eq '40'}">selected</c:if> >40건</option>
									   <option value=50 title="50건" <c:if test="${getMap.pageIndex eq '50'}">selected</c:if> >50건</option>
									</select>
									
<!-- 									운영기간 <input type="text" id="srchBgnde" name="srchBgnde" readonly="readonly"> -->
<!-- 									~ <input type="text" id="srchEndde" name="srchEndde" readonly="readonly">  -->
                                <input name="srchTxt" id="srchTxt" title="" class="txt inpTxt common_imemode_active" type="text" value="${getMap.srchTxt}" placeholder="체험학습명">
								<button type="button" onclick="javascript:goSearch()" title="검색" class="btnSearch">검색</button>
								</div>
							</fieldset>
						</form>
					</section>
				</div>
                
                <div class="board-text">
                	<table class="select_tb" >
                     	<colgroup>
                     	  <col style="width:5%;">
                          <col style="width:20%;">
                          <col style="width:20%;">
                          <col style="width:15%;">
                          <col style="width:15%;">
                        </colgroup>
                         <thead>
                             <tr>
                            	<th scope="row">순번</th>
								<th scope="row">체험명</th>
								<th scope="row">접수기간</th>
								<th scope="row">신청대상</th>
								<th scope="row">예약상태</th>
                            </tr>
                          </thead>
                         <tbody>
	                         <c:if test="${empty exprnListPaging.list }">
								<td class="ac" colspan="6">등록된 체험학습이 없습니다.</td>
							 </c:if>
					<c:forEach items="${exprnListPaging.list  }" var="ex" varStatus="var">
					<tr>
						<td class="ac" scope="row">${var.count}</td>
						<td class="ac"  scope="row">${ex.exprnSj }</td>
						<td class="ac"  scope="row">${ex.reqstBgnde } ${ex.reqstBgndeTime } ~<br>${ex.reqstEndde } ${ex.reqstEnddeTime }</td>
						<td class="ac" >
						  <c:if test="${fn:indexOf(ex.exprnAuthor,'common=0') > -1}">전체</c:if>
		                  <c:if test="${fn:indexOf(ex.exprnAuthor,'common=5') > -1}">학생</c:if>
		                  <c:if test="${fn:indexOf(ex.exprnAuthor,'common=6') > -1}">학부모</c:if>	                  
		                  <c:if test="${fn:indexOf(ex.exprnAuthor,'common=8') > -1}">교사</c:if>	                  	
		                  <c:if test="${fn:indexOf(ex.exprnAuthor,'common=3') > -1}">직원</c:if>
		                  <c:if test="${fn:indexOf(ex.exprnAuthor,'common=2') > -1}">일반</c:if>
	                  </td>
	                  <td class="ac">
	                  	  <button type="button" class="btn_S btn_green exprnInfo" data-id="${ex.exprnSn }">조회</button>
		                  <c:if test="${ex.timeCheck eq 'Y'}">
		                  	<button type="button" data-id="${ex.exprnSn }" class="btn_S btn_blue insertReqst">예약하기</button>
		                  </c:if>
		                  <c:if test="${ex.timeCheck eq 'N' }">
		                 	 <button type="button" class="btn_S btn_dark">예약마감</button>
		                  </c:if>
		                   <c:if test="${ex.timeCheck eq 'B' }">
		                  	<button type="button" class="btn_S btn_yellow">예약전</button>
		                   </c:if>
	                  </td>
					</tr>
					</c:forEach>
                        	</tbody>
                     </table>
                </div>        
                
                <div class="mgt20" style="text-align: right;">
                       <c:if test="${memInfo ne null}">
	 						<button class="btn btn_green common_float_right selectReqstList" type="button">나의신청현황</button>
	 					</c:if>
                </div>
	               
	               	<!-- 페이징 -->
					<c:out value="${exprnListPaging.pageTag }" escapeXml="false"/>
				   <!-- //페이징 -->
				   
				   	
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
	
});

$(".selectReqstList").click(function () {
	$("#exprnHmpgListForm").attr("action","/${ctx}/el/exprn/selectMberReqstList.do").submit();
})

$(".insertReqst").click(function () {
	var exprnSn = $(this).attr("data-id");
	$("#exprnSn").val(exprnSn);
	$("#exprnHmpgListForm").attr("action","/<c:out value="${ctx}"/>/el/exprn/exprnReqstViewPage.do").submit();
	
	
})
	
})


</script>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="egovframework.nfu.utlsch.CommonUtil"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<% request.setAttribute("sysDate", CommonUtil.getDate()); %>
						 <!-- 오른쪽 -->
					    <form method="post" name="reqstListForm" id ="reqstListForm">            
					        <input type="hidden" id="sysId" name="sysId" value="<c:out value="${getMap.sysId }"/>"/>
					        <input type="hidden" id="nmprSn" name="nmprSn">
                		</form>
               	<h3 class="tit2">신청 리스트</h3>
               	<br>
                <div class="board-text">
                	<table class="select_tb" >
                     	<colgroup>
                     	  <col style="width:10%;">
                          <col style="width:10%;">
                          <col style="width:10%;">
                          <col style="width:10%;">
                          <col style="width:10%;">
                          <col style="width:10%;">
                        </colgroup>
                        <thead>	
                        	<tr>
	                        	<th>체험학습명 </th>
	                        	<th>예약일자</th>
	                        	<th>전화번호</th>
	                        	<th>이메일</th>
	                        	<th>승인여부 </th>
	                        	<th> </th>
	                        </tr>
	                        
                        		<c:forEach items="${reqstList }" var="re">
                        		<tr>
                        		<td>${re.exprnSj }</td>
                        		<td>${re.reqstDt }</td>
                        		<td>${re.reqstPhone }</td>
                        		<td>${re.reqstEmail }</td>
                        		<td>
                        			<c:if test="${re.reqstAt eq 'Y'}">
                        				승인완료
                        			</c:if>
                        			<c:if test="${re.reqstAt eq 'N'}">
                        				승인대기
                        			</c:if>
                        			<c:if test="${re.reqstAt eq 'D'}"> 
                        				승인거절
                        			</c:if>
                        			<c:if test="${re.reqstAt eq 'C'}">
                        				신청취소
                        			</c:if>
                        		</td>
                        		<td>
                        		<c:if test="${re.reqstAt eq 'N'}">
                        				<button type="button" class="btn_S btn_green updateReqstInfo" data-sn="${re.nmprSn }">수정</button>
                        			</c:if>
                        			<c:if test="${(re.reqstAt eq 'Y' || re.reqstAt eq 'N' ) && re.cancelYn eq 'Y'}">
                        				<button type="button" class="btn_S btn_red cancleReqstInfo" data-sn="${re.nmprSn }">예약취소</button>
                        			</c:if>
                        		</td>
	                        	</tr>
                        		</c:forEach>
                        </thead>
                     </table>
                </div>        
                
                <div class="mgt20" style="text-align: right;">
	 						<button class="btn btn_green common_float_right selectReqstList" type="button">체험 목록</button>
                </div>
                        
	               
				   	
<script>

//검색
$(function () {
	
	$(".selectReqstList").click(function () {
		$("#reqstListForm").attr("action","/${ctx}/el/exprn/selectExprnReqstList.do").submit();
	})
	
	
	
$(".cancleReqstInfo").click(function () {
	var nmprSn = $(this).attr("data-sn");
	
	if(!confirm("취소하시겠습니까?")) return;
	
	$.ajax({
		url : "/${ctx}/el/exprn/updateReqstAtInfo.do", 
     	type: 'post',
     	dataType: "json",
     	data: {
     		reqstAt : "C",
     		nmprSn : nmprSn,
     	},
         success: function(data) {
         	if(data.result =="Y" && data.cnt >0 ){
         		alert("취소 완료되었습니다.");
         		$("#reqstListForm").attr("action","/${ctx}/el/exprn/selectMberReqstList.do").submit();
         	}else if(data.result=="N"){
         		alert("예약 취소가 불가합니다.\n 관리자에게 문의바랍니다.");		
         	}else{
         		alert("오류가 발생하였습니다.\n 관리자에게 문의바랍니다.");
         	}
        },
     	error: function() {
			alert("오류가 발생하였습니다.관리자에게 문의바랍니다.");
        }
	})
});
	
	
	$(".updateReqstInfo").click(function () {
		var nmprSn = $(this).attr("data-sn");
		$("#nmprSn").val(nmprSn);
		
		$("#reqstListForm").attr("action","/${ctx}/el/exprn/updateReqstInfoPage.do").submit();
	});
})


</script>
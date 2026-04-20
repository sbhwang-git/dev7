<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <script src="/js/sch/jquery-ui.min.js"></script>
	<style>
	.select_tb{
	margin-top:50px;
	width:100%;
	margin:auto;
	text-align:center;
	}
	.select_tb tr th{
	text-align:center;
	}
	.job_tbody tr td{
	text-align:center;
	}
 	#ordr_btn{ 
 	float:left;
 	}  
	</style>
	<script type="text/javascript">
	$(document).ready(function(){
		$("#job_tbody").sortable();
	});
    
	</script>
<!-- 오른쪽 -->
<h4 class="tit1 job_share">정렬순서변경</h4>

<form method="post" name="jobOrdrForm" id="jobOrdrForm">
	<!-- 콘텐츠 -->
	<div id="job_list">
		<input type="hidden" name="jobShareSeq" id="jobShareSeq" value="">
		<input type="hidden" name="sysId" id="sysId" value="<c:out value="${joMap.sysId}"/>">
		<input type="hidden" name="ordr_arr" id="ordr_arr" value=""> 
		<input type="hidden" name="seq_arr" id="seq_arr" value="">
			
		<!-- 셀렉트table -->
		<table class="select_tb" id="job_share">
			<colgroup>
				<col style="width: 35%;">
				<col style="width: 35%;">
				<col style="width: 40%;">
			</colgroup>
			<thead>
				<tr>
					<th style="width: 10%">부서</th>
					<th style="width: 10%">직위</th>
					<th style="width: 10%">성명</th>
				</tr>
			</thead>
			<tbody class="job_tbody" id=job_tbody>
				<c:forEach var="ofcpsList" items="${jobOfcpsList}">
					<tr id="<c:out value="${ofcpsList.jobShareSeq}"/>">
						<td>&nbsp;&nbsp;<a href="javascript:" id="ordr_btn" class="btn_S btn_default">순서변경</a>
							<c:out value="${ofcpsList.deptNm}"/>
						</td>
						<td><c:out value="${ofcpsList.ofcps}"/></td>
						<td><c:out value="${ofcpsList.nm}"/></td>
					</tr>
				</c:forEach>
			</tbody>
		</table>
		<div class="ar mgt20">
			<button type="button" onclick="updateOrder()" title="저장" class="btn btn_yellow">저장</button>
			<button type="button" onclick="cancelWork()" title="등록" class="btn btn_dark">취소</button>
		</div>
	</div>
</form>

<script type="text/javascript">
    //순서변경
   function updateOrder(){
	  
       if(!confirm("저장하시겠습니까?")) return;
    	
       var ordr = "";
	   var seq = "";
	   
	   for (var i = 0; i < $("#job_tbody tr").length; i++ ) {
		   ordr += i+"/";
			 seq += $("#job_tbody tr:eq("+i+")").attr("id")+"/";
	    }
	    $("#ordr_arr").val(ordr);
	    $("#seq_arr").val(seq);
	   
		$.ajax({
			type: "POST",
			datatype:"json",
			data: $("#jobOrdrForm").serialize(),
			url: "/apple/jo/jobshare/updateJobShareOrdr.do",
			success:function(data){ 
				if (data > 0) {
					alert("저장되었습니다.");
					$("#jobOrdrForm").attr('action', '/apple/jo/jobshare/selectJobShareList.do').submit();
					
				}  else {
					alert("오류발생 관리자에게 문의해주세요.");		
				}
				
	   		},
	   		error:function(data) {
	   			alert("오류발생 관리자에게 문의해주세요.");
	   			
	   		}
		});
    	
   }
    
	 //취소
	 function cancelWork(){
		 if(!confirm('취소하시겠습니까?')) return;
		 $("#jobOrdrForm").attr('action', '/apple/jo/jobshare/selectJobShareList.do').submit();
	 };
    
</script>

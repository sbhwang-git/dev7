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
	.club_tbody tr td{
	text-align:center;
	}
 	#ordr_btn{ 
 	float:left;
 	}  
	</style>
	<script type="text/javascript">
	$(document).ready(function(){
		$("#club_tbody").sortable();
	});
    
	</script>
<!-- 오른쪽 -->
<h4 class="tit1 ">정렬순서변경</h4>

<form method="post" name="clubOrdrForm" id="clubOrdrForm">
	<!-- 콘텐츠 -->
	<div id="job_list">
		<input type="hidden" name="sysId" id="sysId" value="<c:out value="${caMap.sysId}"/>">
		<input type="hidden" name="ordr_arr" id="ordr_arr" value=""> 
		<input type="hidden" name="seq_arr" id="seq_arr" value="">
			
		<!-- 셀렉트table -->
		<table class="select_tb" >
			<colgroup>
				<col style="width: 35%;">
				<col style="width: 35%;">
				<col style="width: 40%;">
			</colgroup>
			<thead>
				<tr>
					<th style="width: 10%"></th>
				</tr>
			</thead>
			<tbody class="club_tbody" id="club_tbody">
				<c:forEach var="cbList" items="${clubHmpgList}">
					<tr id="<c:out value="${cbList.clubHmpgId}"/>">
						<td>&nbsp;&nbsp;<a href="javascript:" id="ordr_btn" class="btn_S btn_default">순서변경</a>
							<c:out value="${cbList.clubHmpgNm}"/>
						</td>
						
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
	   
	   for (var i = 0; i < $("#club_tbody tr").length; i++ ) {
		   ordr += i+"/";
			 seq += $("#club_tbody tr:eq("+i+")").attr("id")+"/";
	    }
	    $("#ordr_arr").val(ordr);
	    $("#seq_arr").val(seq);
	   
		$.ajax({
			type: "POST",
			datatype:"json",
			data: $("#clubOrdrForm").serialize(),
			url: "/apple/cb/club/updateclubOrdr.do",
			success:function(data){ 
				if (data > 0) {
					alert("저장되었습니다.");
					$("#clubOrdrForm").attr('action', '/apple/cb/club/selectClubHmpgList.do').submit();
					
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
		 $("#clubOrdrForm").attr('action', '/apple/cb/club/selectClubHmpgList.do').submit();
	 };
    
</script>

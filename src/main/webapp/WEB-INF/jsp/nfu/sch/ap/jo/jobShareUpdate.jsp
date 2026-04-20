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
	.select_tb th{
	text-align :center;
	}
	.chrg_job{
	text-align :center;
	margin-left:10px;
	width:80%;
	}
	.insert_chrgJob{
	margin-left:20px;
	text-align:center;
	}
	</style>
<%--<script type="text/javascript">
	    $(document).ready(function(){
	    	$("#chrg_tbody").sortable();
	    	
	    });
	</script> --%>	
                <!-- 오른쪽 -->
                    <!-- 콘텐츠 -->
<div id="job_list">
	<form method="post" name="jobUpdateForm" id="jobUpdateForm">
		<input type="hidden" id="sysId" name="sysId" value="<c:out value="${jobShareInfo.sysId}"/>">
		<input type="hidden" id="jobShareSeq" name="jobShareSeq" value="<c:out value="${jobShareInfo.jobShareSeq}"/>">
		<input type="hidden" id="jobChrgSeq" name="jobChrgSeq" value="">
		<input type="hidden" id="jcSortOrdr" name="jcSortOrdr" value="">
		<input type="hidden" name="ordr_arr" id="ordr_arr" value=""> 
		<input type="hidden" name="seq_arr" id="seq_arr" value="">			

		<h4 class="tit1">업무분장 수정</h4>
		<!-- 셀렉트table -->
		<h6 class="tit2 mgt20" style="margin-top: 10px">
			<strong>직위/성명</strong>
		</h6>
		<table class="select_tb" id="job_share">
			<tbody class="job_tbody" id="job_tbody">
				<tr>
					<th scope="row">부서</th>
					<th scope="row"><span class="ess_itm">*</span>직위</th>
					<th scope="row"><span class="ess_itm">*</span>성명</th>
					<th scope="row"><span class="ess_itm">*</span>담임</th>
					<th scope="row"></th>
				</tr>
				<tr>
					<td class="ac">
						<input class="input_w90" type="text" name="deptNm" id="deptNm" value="<c:out value="${jobShareInfo.deptNm}"/>" maxlength="30" /> &nbsp;&nbsp;
					</td>
					<td class="ac">
						<input class="input_w90" type="text" name="ofcps" id="ofcps" value="<c:out value="${jobShareInfo.ofcps}"/>" maxlength="30" /> &nbsp;&nbsp;
					</td>
					<td class="ac">
						<input class="input_w90" type="text" name="nm" id="nm" value="<c:out value="${jobShareInfo.nm}"/>" maxlength="60" /> &nbsp;&nbsp;
					</td>
					<td class="ac">
						<input class="input_w90" type="text" name="telno" id="telno" value="<c:out value="${jobShareInfo.telno}"/>" maxlength="60" /> &nbsp;&nbsp;
					</td>
					<td class="ac">
						<a href="javascript:" onClick="updateOfcpsInfo(<c:out value="${jobShareInfo.jobShareSeq}"/>)" class="btn_M btn_yellow">수정</a>
					</td>
				</tr>
			</tbody>
		</table>

		<h6 class="tit2 mgt20" style="margin-top: 50px !important">
			<strong>담당업무</strong>
			<em class="fr">
<!-- 				<a href="javascript:" id="update_Ordrbtn" class="btn_S btn_yellow update_Ordrbtn ">순서저장</a>&nbsp; -->
				<a href="javascript:" id="insert_Chrgbtn" class="btn_S btn_sky insert_Chrgbtn ">업무추가</a>
			</em>
		</h6>

		<table class="select_tb" id="job_chrg">
			<thead>
				<tr>
					<th style="width: 20%"><span class="ess_itm">*</span>담당업무</th>
				</tr>
			</thead>
			<tbody class="chrg_tbody" id="chrg_tbody">
				<c:forEach var="chrgList" items="${jobChrgList}">
					<tr>
						<td id="<c:out value="${chrgList.jobChrgSeq}"/>">
							<!-- <a href="#" id="ordr_btn" class="btn_S btn_default">순서변경</a> -->
							&nbsp; 
							<input type="text" class="chrg_job input_w80"  name="chrg_job/<c:out value="${chrgList.jobChrgSeq}"/>" value="<c:out value="${chrgList.chrgJob}"/>" maxlength="250" />
							&nbsp;&nbsp;&nbsp;&nbsp;
							<a href="javascript:" onClick="" id="<c:out value="${chrgList.jobChrgSeq}"/>" class="btn_S btn_yellow updateChrgBtn">수정</a>
							<a href="javascript:" onClick="" id="<c:out value="${chrgList.jobChrgSeq}"/>"  class="btn_S btn_red deleteChrgBtn">삭제</a>
						</td>
					</tr>
				</c:forEach>
			</tbody>
			<tbody class="insert_chrgTbody" id="insert_chrgTbody">
			</tbody>
		</table>
		<div class="ar mgt20">
			<button type="button" onclick="cancelWork()" title="돌아가기" class="btn btn_dark">돌아가기</button>
		</div>
	</form>
</div>

<script type="text/javascript">

	 //돌아가기
	 function cancelWork(){
		 $("#jobUpdateForm").attr('action', '/apple/jo/jobshare/selectJobShareList.do').submit();
	 };
	 
	 //직위수정
	 function updateOfcpsInfo(seq){
		 var deptNm = $("#deptNm").val(); 
		 var ofcps = $("#ofcps").val();
		 var nm = $("#nm").val();
		 var telno = $("#telno").val();
		 
// 		 if (deptNm == ""){
//     		alert("부서를 입력해주세요.");
//     		return;
//     	 }
	 
		 if(ofcps ==""){
			 alert("직위를 입력해주십시오.");
			 return;
		 }
		 
		
		 if(nm ==""){
			 alert("성명을 입력해주십시오.");
			 return;
		 }
		 
		 $.ajax({
				type: "POST",
				datatype:"json",
				data: {
					 sysId :  $("#sysId").val()
					,jobShareSeq : seq
					,ofcps : ofcps
					,nm : nm
					,deptNm : deptNm
					,telno : telno
				},
				url: "/apple/jo/jobshare/updateJobOfcpsInfo.do",
				success:function(data){ 
					if (data > 0) {
						alert("수정되었습니다.");
					} else {
						alert("오류발생 관리자에게 문의해주세요.");	
					}
		   		},
			 	error:function(date){
			 		alert("오류발생 관리자에게 문의해주세요.");
			 	}
			});
		 
	 }
	 
	//담당업무 수정
	 $(".updateChrgBtn").click(function (){
		 var job_chrg_val = $(this).closest("td").find(":input[class='chrg_job']").val();
			
			if(job_chrg_val == ""){
				alert("담당업무를 입력해주세요.");
				return;
			}
		 
		 var jobChrgSeq = $(this).attr("id");
		$("#jobChrgSeq").val(jobChrgSeq);
		
		
		
		 if(!confirm("담당업무를 수정하시겠습니까?")) return; 
		 var data = $("#jobUpdateForm").serialize();
		 
		 $.ajax({
				type: "POST",
				datatype:"json",
				data: data,
				url: "/apple/jo/jobshare/updateJobChrgInfo.do",
				success:function(data){ 
					if (data > 0) {
						alert("수정되었습니다.");
					}else {
						alert("수정을 실패하셨습니다.")
					}
		   		},
			 	error:function(date){
			 		alert("오류발생 관리자에게 문의해주세요.");
			 	}
			});
		 
	 });

	
	//담당업무 순서저장
	 $(".update_Ordrbtn").click(function (){
		 if(!confirm("순서를 저장하시겠습니까?")) return;
		  var ordr = "";
		  var seq = "";
		  var rows = $("#chrg_tbody tr td");
		  
		  for (var i = 0; i < rows.length; i++ ) {
			   ordr += i+"/";
			   seq += $("#chrg_tbody tr td:eq("+i+")").attr("id")+"/";
		    }
		    $("#ordr_arr").val(ordr);
		    $("#seq_arr").val(seq);
		    
		  	var data = $("#jobUpdateForm").serialize();
		  	
		  	$.ajax({
				type: "POST",
				datatype:"json",
				data: data,
				url: "/apple/jo/jobshare/updateJobChrgOrdr.do",
				success:function(data){ 
					if (data > 0) {
						alert("저장되었습니다.");
					} else {
						alert("저장에 실패하셨습니다.")
					}
		   		},
			 	error:function(date){
			 		alert("오류발생 관리자에게 문의해주세요.");
			 	}
			});
		  	
	 });
	 
	//담당업무 추가
	 $(".insert_Chrgbtn").click(function (){
		 var rows = $("#job_chrg tbody tr td");
		 if ( rows.length == 5 ){
			alert("추가할 수 있는 담당업무를 초과하였습니다.");
			return;
		 }
		 
		 var ordr = rows.length;
		 var viewList = "";
		 	 viewList += "<tr><td>";
		 	 viewList += "<li href='javascript:' class='btn_S btn_default' >업무추가</li>";
		 	 viewList += "&nbsp;<input type = 'text' class='insert_chrgJob input_w80' name ='insert_chrgJob/"+ordr+"'  value ='' size='90px' maxlength='250' />"; 
		 	 viewList += "&nbsp;&nbsp;&nbsp;&nbsp;<a href='javascript:' onClick ='insertChrgInfo("+ordr+",this)'  class='btn_S btn_blue insert_Chrginfo'>저장</a>"; 
		 	 viewList += "&nbsp;<a href='javascript:'  id='deleteChrgBtn' class='btn_S btn_red cancelChrgBtn'>취소</a>";
		 	 viewList += "</td></tr>"; 
		  $("#insert_chrgTbody").append(viewList);
	 });
	 
	//담당업무 추가 등록하기
	function insertChrgInfo(ordr,el){
		var job_chrg_val = $(el).closest("td").find(":input[class='insert_chrgJob']").val();
		if(job_chrg_val == ""){
			alert("담당업무를 입력해주세요.");
			return;
		}
		
		if(!confirm("등록하시겠습니까?")) return;
	     $("#jcSortOrdr").val(ordr);
		 var data = $("#jobUpdateForm").serialize();
		 $.ajax({
				type: "POST",
				datatype:"json",
				data: data,
				url: "/apple/jo/jobshare/insertJobChrgInfo.do",
				success:function(data){ 
					if (data > 0) {
						alert("저장되었습니다.");
						$(el).removeAttr('onClick');
						$(el).removeAttr('href');
						$(el).text('등록완료');
						$(el).next().css("display","none");
					} else {
						alert("저장을 실패하셨습니다.");
					}
		   		},
		 	error:function(date){
		 		alert("오류발생 관리자에게 문의해주세요.");
		 	}
			});
	}
	
	//담당업무 등록 취소 시 tr 제거
	$(document).on("click","#deleteChrgBtn",function(){
		$(this).parent().remove();
	});
	
	//담당업무 삭제
	 $(".deleteChrgBtn").click(function (){
		
		 var rows = $("#job_chrg tbody tr td");
		 if ( rows.length == 1 ){
			alert("최소 하나의 담당업무는 존재하여야 합니다.");
			return;
		 }
		 
		 if(!confirm("담당업무를 삭제하시겠습니까?")) return; 
		 var sysId = $("#sysId").val();
		 var jobChrgSeq = $(this).attr("id");
		 
		 $.ajax({
				type: "POST",
				datatype:"json",
				data: {
						 sysId : sysId
						,jobChrgSeq : jobChrgSeq
				},
				url: "/apple/jo/jobshare/deletejobChrgInfo.do",
				success:function(data){ 
					if (data > 0) {
						alert("삭제되었습니다.");
					} else {
						alert("삭제에 실패하셨습니다.");
					}
		   		}
			});
		 $(this).closest('tr').remove(); 
	 });

</script>

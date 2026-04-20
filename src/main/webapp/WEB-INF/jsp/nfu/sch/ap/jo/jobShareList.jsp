<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <script src="/js/sch/jquery-ui.min.js"></script>
<style>
.select_tb{margin-top:50px;width:100%;margin:auto;text-align:center;}
.select_tb th{text-align :center;}
.chrgJob{text-align :center; margin-left:22px;width:90%;}
.job_tb tr td{text-align:center;}

.select_tb th, .select_tb td {text-align:center !important;}

/* 콘텐츠 레이어 */
.Pstyle {
	opacity:0;
	display:none;
	position:relative;
	width:auto;
	border:5px solid #fff;
	padding:20px;
	background-color:#fff;
}
</style>
	<script type="text/javascript">
		$(function(){
			$("#jobSmList").on("click",function(){
				$("#jobListForm").attr("action","/apple/jo/jobshare/selectJobSmList.do").submit();	
			});
		})
	
	    $(document).ready(function(){
	    	$("#insert_job").hide();
		    mergeCell("job_share_tb");
		    
		    var last = null;
		    $("table tbody tr td:nth-child(6)").each(function() {
		        if ((last) && (last != this.innerText)) {
		            $(this).parent().addClass("group");
		        } 
		        last = this.innerText;
		    });
		    

		});
	    
	 // cell merge
		function mergeCell(tableId) {
			// variable 정의
			var first = true;
			var prevRowspan1 = 1;
			var prevCell1 = null;
			var prevRowspan2 = 1;
			var prevCell2 = null;
			var prevRowspan3 = 1;
			var prevCell3 = null;
			var prevRowspan4 = 1;
			var prevCell4 = null;
			var prevRowspan5 = 1;
			var prevCell5 = null;
			// tr 모두 추출
			var rows = $("#" + tableId + " > tbody").children();
				for (var i = 0; i < rows.length; i++ ) {
					
					// first row
					if (first) {
						prevRow = rows[i];
						prevCell1 = $(prevRow).find("td").eq(0); // 부서
						prevCell2 = $(prevRow).find("td").eq(1); // 직위
						prevCell3 = $(prevRow).find("td").eq(2); // 성명
						prevCell4 = $(prevRow).find("td").eq(3); // 담임
						prevCell5 = $(prevRow).find("td").eq(5); // 수정&삭제
						first = false;
						continue;
					}
					
					var row = rows[i]; // row
					var tdList = $(row).find("td"); // row > td 리스트
					var firstCell = $(tdList).eq(0); // 첫 번째 행
					var secondCell = $(tdList).eq(1); // 두 번째 행
					var thirdCell = $(tdList).eq(2); // 세 번째 행
					var fourthCell = $(tdList).eq(3); // 네 번째 행
					var fifthCell = $(tdList).eq(5); // 다섯 번째 행
					
					var firstCellText = $(firstCell).attr('data-id'); // 첫 번째 행 seq 추출
					var secondCellText = $(secondCell).attr('data-id');// 두 번째 행 seq 추출
					
					var firstCellText2 = $(firstCell).attr('dept-nm'); // 첫 번째 행 seq 추출
					var secondCellText2 = $(secondCell).attr('dept-nm');// 두 번째 행 seq 추출
					
					// 두 번째 row 부터 텍스트 비교
					
					if (prevCell1.attr('dept-nm') == firstCellText2) {
						prevRowspan1++;
						$(prevCell1).attr("rowspan", prevRowspan1);
						$(firstCell).remove();
					} else {
						prevRowspan1 = 1;
						prevCell1 = firstCell;
					}
					
					
					if (prevCell1.attr('data-id') == firstCellText) {
						
						if (prevCell2.attr('data-id') == secondCellText) {  // 성명 비교
							prevRowspan2++; // 중복되는 값이 있으므로 rowspan +1
							$(prevCell2).attr("rowspan", prevRowspan2); // 첫 번째 row의 두 번째 cell에 rowspan 추가 (성별)
							$(secondCell).remove(); // 중복 cell element 삭제
							
							prevRowspan3++; 
							$(prevCell3).attr("rowspan", prevRowspan3); 
							$(thirdCell).remove(); 
							
							prevRowspan4++; 
							$(prevCell4).attr("rowspan", prevRowspan4); 
							$(fourthCell).remove(); 
							
							prevRowspan5++; 
							$(prevCell5).attr("rowspan", prevRowspan5); 
							$(fifthCell).remove(); 
							
						} else {
							
							prevRowspan2 = 1;
							prevCell2 = secondCell;
							prevRowspan3 = 1;
							prevCell3 = thirdCell;
							prevRowspan4 = 1;
							prevCell4 = fourthCell;
							prevRowspan5 = 1;
							prevCell5 = fifthCell;
						}
					}
					else {
						prevRowspan2 = 1;
						prevRowspan3 = 1;
						prevRowspan4 = 1;
						prevRowspan5 = 1;
						prevCell2 = secondCell;
						prevCell3 = thirdCell;
						prevCell4 = thirdCell;
						prevCell5 = fifthCell;
					}
				}
		}
	 
	</script>
                <!-- 오른쪽 -->

<!-- 컨테이너 -->
<div id="job_list">
	<h4 class="tit1">업무분장목록</h4>
	<div class="top_box">
		<section class="boardTop">
			<p class="board-total"></p>

			<div class="search_input fr">
				<button type="button" onclick="typePage()" title="타입설정" class="btn btn_green">타입설정</button>
				<button type="button" onclick="insertExel()" title="일괄등록" class="btn btn_sky">일괄등록</button>
				<button type="button" onclick="insertPage()" title="개별등록" class="btn btn_blue">개별등록</button>
				<button type="button" onclick="changeOrder()" title="정렬순서변경" class="btn btn_yellow">정렬순서변경</button>
				<c:if test="${!empty appleAt}">
					<button type="button" class="btn btn_dark" id="jobSmList">홈페이지목록</button>
				</c:if>
			</div>

		</section>
	</div>
	<form method="post" name="jobListForm" id="jobListForm">
		<!-- 콘텐츠 -->
		<input type="hidden" name="sysId" id="sysId" value="<c:out value="${joMap.sysId}"/>">
		<input type="hidden" name="jobShareSeq" id="jobShareSeq" value="">
		<!-- 셀렉트table -->
			<table class="select_tb" id="job_share_tb">
				<colgroup>
					<col style="width: 15%;" >
					<col style="width: 15%;" >
					<col style="width: 15%;" >
					<col style="width: 15%;" >
					<col style="width: 20%;" >
					<col style="width: 20%;" >
				</colgroup>
				<thead>
					<tr>
						<th>부서</th>
						<th>직위</th>
						<th>성명</th>
						<th>담임</th>
						<th>담당업무</th>
						<th></th>
					</tr>
				</thead>
				<tbody class="job_tb" id="select_job">
					<c:forEach var="shareList" items="${jobShareList}" varStatus="status">
						<tr class="tr_job">
							<td dept-nm="<c:out value="${shareList.deptNm}"/>">
								<c:out value="${shareList.deptNm}" escapeXml="false"/>
							</td>
							<td data-id="<c:out value="${shareList.jobShareSeq}"/>">
								<c:out value="${shareList.ofcps}" escapeXml="false"/>
							</td>
							<td><c:out value="${shareList.nm}" escapeXml="false"/></td>
							<td><c:out value="${shareList.telno}" escapeXml="false"/></td>
							<td><c:out value="${shareList.chrgJob}" escapeXml="false"/></td>
							<td>
								<button type="button" onclick="javascript:updatePage(<c:out value="${shareList.jobShareSeq}"/>)" title="수정" class="btn_M btn_yellow">수정</button>
								<button type="button" onclick="javascript:deleteJobShareInfo(<c:out value="${shareList.jobShareSeq}"/>)" title="삭제" class="btn_M btn_red">삭제</button>
							</td>
						</tr>
					</c:forEach>
				</tbody>
			</table>
	</form>
</div>

<div id="insert_job">
	<form method="post" name="jobInsertForm" id="jobInsertForm">
	<input type="hidden" name="sysId" id="sysId" value="<c:out value="${joMap.sysId}"/>">
		<input type="hidden" name="jobShareSeq" id="jobShareSeq" value="">
		<input type="hidden" name="jcOrdrArr" id="jcOrdrArr" value="">
		
		<h4 class="tit1">업무분장등록</h4>
		<h6 class="tit2 mgt20" style="margin-top:10px"><strong>부서/직위/성명/담임</strong></h6>
		<table class="select_tb">
			<thead>
				<tr>
					<th>부서</th>
					<th><span class="ess_itm">*</span>직위</th>
					<th><span class="ess_itm">*</span>성명</th>
					<th>담임</th>
				</tr>
			</thead>
			<tbody>
				<tr>
					<td class="font_b"><input type="text" class= "input_w90" name="deptNm" id="deptNm" value="" maxlength="30"/></td>
					<td class="font_b"><input type="text" class= "input_w90" name="ofcps" id="ofcps" value="" maxlength="30"/></td>
					<td class="font_b"><input type="text" class= "input_w90" name="nm" id="nm" value="" maxlength="60"/></td>
					<td class="font_b"><input type="text" class= "input_w90" name="telno" id="telno" value="" maxlength="60"/></td>
				</tr>
			</tbody>
		</table>
		
		<h6 class="tit2 mgt20" style="margin-top:10px"><strong>담당업무</strong>
			<a href="javascript:" id="insert_Chrgbtn" class="btn_M btn_sky insert_Chrgbtn fr">업무추가</a>&nbsp;&nbsp;
		</h6>
		
		<table class="select_tb" id="job_chrg_tb">
			<thead>
				<tr>
					<th><span class="ess_itm">*</span>담당업무</th>
				</tr>
			</thead>
			<tbody class="chrg_tbody" id="chrg_tbody">
				<tr>
					<td>&nbsp;&nbsp;&nbsp;<input type="text" class="input_w90 ac itemNm" name="chrgJob/0" id="chrgJob0" value="" maxlength="250" /></td>
				</tr>
			</tbody>
		</table>
	</form>

	<div class="ar mgt20">
		<button type="button" onclick="insertJobShareInfo()" title="등록" class="btn btn_blue">등록</button>
		<button type="button" onclick="cancelWork()" title="등록" class="btn btn_dark">취소</button>
	</div>
</div>

<div id="insertAllDiv" class="Pstyle" style="display: none; width: 60%; height: 60%;">
	<div id="insertAllDivCnt"></div>
</div>


<script type="text/javascript">
    
    //입력페이지 호출
    function insertPage(){
    	$("#job_list").hide();
    	$("#insert_job").show();
    };
    
    //exel 입력 페이지 호출
    function insertExel(){
    	$.ajax({
    		type : "post",
    		url : "/apple/jo/jobshare/insertAllJobSharePage.do",
    		dataType : "html", 
    		data     : $("#jobListForm").serialize(),
    		success : function(data) {
    			
    			$('#insertAllDivCnt').html(data);
    			
    			$('#insertAllDiv').bPopup({
    				modalClose : false,
    				opacity : 0.7
    			});
    			
    		},
    		error : function(data) {
    			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
    		}		
    	});	
    };
	
	//타입설정 페이지
	function typePage(){ 
		 $("#jobListForm").attr('action', '/apple/jo/jobshare/selectJobTypePage.do').submit();
	};

	//수정페이지  	
	function updatePage(seq){ 
		 $("#jobShareSeq").val(seq);
		 $("#jobListForm").attr('action', '/apple/jo/jobshare/selectJobShareInfo.do').submit();
	};
	
	//정렬 순서 변경 페이지 
	function changeOrder(){
		$("#jobListForm").attr('action', '/apple/jo/jobshare/selectJobShareOrder.do').submit();
	};
	
	 //등록취소
	 function cancelWork(){
		 $("#job_list").show();
	     $("#insert_job").hide();
	 };
	
	//삭제
	function deleteJobShareInfo(jbSeq){
		 $("#jobShareSeq").val(jbSeq);
		 
		 if(!confirm("해당 업무분장을 삭제하시겠습니까?")) return;
		 
			$.ajax({
				type     : "POST",
				datatype :"json",
				data     : $("#jobListForm").serialize(),
				url      : "/apple/jo/jobshare/deleteJobShareInfo.do",
				success  :function(data){ 
					if (data > 0) {
					   alert("삭제되었습니다.");
					   $("#jobListForm").attr('action', '/apple/jo/jobshare/selectJobShareList.do').submit();
					   
					} else {
						alert("삭제를 실패하셨습니다.")
					}
		   		}
   		  });
	};			
	
	 $(function(){
			var cnt = 0;
			
			//담당업무 추가
			$(".insert_Chrgbtn").on("click",function(){
				var itemCnt = $(".chrg_tbody tr").length;		
				if(itemCnt > 4){
					alert("추가할 수 있는 담당업무를 초과하였습니다.");
					return;
				}
				
				var additem  = "";
				additem += "<tr>";
				additem += " <td>";
				additem += " &nbsp;&nbsp;&nbsp;<input type='text' class='input_w90 ac itemNm' id='chrgJob"+cnt+"' name='chrgJob/"+cnt+"' title='문항입력란'/>&nbsp;&nbsp;&nbsp;";
				additem += " <button class='btn_S btn_red' id='remove'>삭제</button>"; 
				additem += " </td>";
				additem += "</tr>";
				$(".chrg_tbody").append(additem);
				cnt += 1;
			})
			
			//담당업무 등록 취소
			$(document).on('click','#remove',function(){
				$(this).closest("tr").remove();
			});
		});
	 
	 
		//입력
	    function insertJobShareInfo(){
			var deptNm = $("#deptNm").val(); 
			var ofcps = $("#ofcps").val(); 
			var nm = $("#nm").val();
			var telno = $("#telno").val();
			var chrgJob = $(".chrgJob").val();
			
// 	    	if (deptNm == ""){
// 	    		alert("부서를 입력해주세요.");
// 	    		return;
// 	    	}
	    	if (ofcps == ""){
	    		alert("직위를 입력해주세요.");
	    		return;
	    	}
	    	if (nm == ""){
	    		alert("성명을 입력해주세요.");
	    		return;		
	    	}
	    	
	    	var ofcps = $("#ofcps").val();
	    	var nm = $("#nm").val();
	    	var sysId = $("#sysId").val();
	    	var rows = $("#job_chrg_tb tbody tr td");
	    	
	    	//문항 name태그의 이름을 다시 설정해줌(테이블 길이만큼 반복하여)
			itemNmCnt = $('.itemNm').length;
			var leng = 0;
			for (var i = 0; i < itemNmCnt; i++) {
				var name = document.getElementsByClassName('itemNm')[i].getAttribute('name');
				name = document.getElementsByClassName('itemNm')[i].name = 'chrgJob/'+i;
				
				if(document.getElementsByName(name)[0].value.length == 0){
					leng = 1;
				}
			}
			
			if (leng > 0) {
				alert("담당업무를 입력해주세요.");
				return;
			}	
	    	$("#jcOrdrArr").val(itemNmCnt); 
	    	if(!confirm("등록하시겠습니까?")) return;
		  	
		  	$.ajax({
				type: "POST",
				datatype:"json",
				data: $("#jobInsertForm").serialize(),
				url: "/apple/jo/jobshare/insertJobShareInfo.do",
				success:function(data){ 
					if (data > 0) {
						alert("등록되었습니다.");
						location.href = "/apple/jo/jobshare/selectJobShareList.do?sysId="+sysId;
					} else {
						alert("등록에 실패하셨습니다.");
					}
		   		}
			});
	    };
	    
</script>

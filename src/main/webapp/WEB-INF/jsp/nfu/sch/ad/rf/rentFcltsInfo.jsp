<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<meta http-equiv="X-UA-Compatible" content="IE=edge, chrome=1" />
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link href="/css/sch/web/<c:out value="${ctx}"/>/common.css" rel="stylesheet">
         <link href="/css/sch/web/<c:out value="${ctx}"/>/common.css" rel="stylesheet">
        <link href="/css/sch/web/<c:out value="${ctx}"/>/sub.css" rel="stylesheet">
        <link href="/css/sch/web/<c:out value="${ctx}"/>/layout.css" rel="stylesheet">
        <link href="/css/sch/web/<c:out value="${ctx}"/>/con_common.css" rel="stylesheet">
        <link href="/css/sch/web/common/sub.css" rel="stylesheet">
        <link href="/css/sch/co/na/ntt.css" rel="stylesheet">
        <script type="text/javascript" src="/js/sch/html5shiv.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
        <script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.easing.1.3.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.bpopup.min.js"></script>
<script>


</script>


<h4 class="tit1 ">예약 상세 정보</h4> 	
	<div class="BD_table mgt20">
		<table summary="시설물 사용 신청 내역">
		<caption></caption>
		<colgroup>
			<col style="width:30%;">
			<col style="width:*;">
		</colgroup>
		
				  <tr >
				   <th scope="row">시설명</th>
				   <td><c:out value="${rentInfo.fcltsNm}"/></td>
				  </tr>
				  <tr>
				   <th scope="row">예약일</th>
				   <td><c:out value="${rentInfo.bgnde}"/></td>
				  </tr>
				  <tr>
				   <th scope="row">예약시간</th>
				   <td><c:out value="${rentInfo.bgndeTime}"/> ~ <c:out value="${rentInfo.enddeTime}"/></td>
				  </tr>
				  <c:if test="${isAuth }"> 
				   <tr>
				   <th scope="row">예약자명</th>
				   <td><c:out value="${rentInfo.regNm}"/></td>
				  </tr>
				  </c:if>
				  <tr>
				   <th scope="row">참석인원</th>
				   <td><c:out value="${rentInfo.rentNmpr}"/></td>
				  </tr>
				   <tr>
				   <th scope="row">이용목적</th>
				   <td><c:out value="${rentInfo.rentCn}"/></td>
				  </tr>
				   <tr>
				   <th scope="row">소속부서</th>
				   <td><c:out value="${rentInfo.rentDept}"/></td>
				  </tr>
				  <tr>
				  <th scope="row">비고</th>
				 <td><c:out value="${rentInfo.rentRm}"/></td>
				  </tr>
				  <tr>
				  <th scope="row">승인여부</th>
				 <td><c:if test="${rentInfo.confmAt eq 'Y'}"> 승인완료	 </c:if>
				 <c:if test="${rentInfo.confmAt eq 'N'}"> 승인대기	 </c:if>
				 </td>
				  </tr>
		</table>
	</div>
	<div class="ar mgt20">
	<c:if test="${isAuth && rentInfo.confmAt eq 'N' }">
	<button class="btn btn_blue updateConfm" data-nm="Y" data-id="<c:out value="${rentInfo.fcltsRentSeq}"/>">승인</button>
	</c:if>
	<c:if test="${isAuth && rentInfo.confmAt eq 'Y' }">
	<button class="btn btn_blue updateConfm" data-nm="N" data-id="<c:out value="${rentInfo.fcltsRentSeq}"/>">승인취소</button> 
	</c:if>
	<c:if test="${isAuth }">
	<button class="btn btn_red delRent" data-nm="N" data-id="<c:out value="${rentInfo.fcltsRentSeq}"/>">거절</button>
	</c:if>
	
	 <button id="close" class="btn btn_dark">닫기</button>
	</div>
	<form name="actionForm" id="actionForm" method="post">
	<input type="hidden" name="sys_id" id="sys_id" value="<c:out value="${ctx}"/>">
	<input type="hidden" id = "confmAt" name="confmAt" value = "">
	<input type="hidden" id = "fclts_rent_seq" name = "fclts_rent_seq" value = "<c:out value="${rentInfo.fcltsRentSeq}"/>">	
</form>
	<script>
	$(function () {
		$("#close").click(function () {
			window.close();
		});
		
		//신청 취소
	 	$(".updateConfm").click(function () {
	 		var confmAt = $(this).attr("data-nm");
	 		$('#confmAt').val(confmAt);
	 		var msg = "";
	 		if(confmAt == 'Y'){
	 			msg="예약 승인을 하시겠습니까?";
	 		}else{
	 			msg="승인을 취소하시겠습니까?";
	 		}
	 		if(!confirm(msg))return;
	 		
	 		$("#actionForm").ajaxSubmit({
	 			type: "POST",
	 			datatype:"json",
	 			url: "/${ctx}/rf/rentfclts/updateRentConfm.do",
	 			success:function(data){ 
	 				if(data !=0){
	 					alert("완료되었습니다.");
	 					opener.location.reload();
	 					window.close();
	 				   	$('#actionForm').attr('action',"/${ctx}/rf/rentfclts/rentFcltsInfo.do").submit();		
	 				}else{
	 					alert("오류가 발생하였습니다.\n관리자에게 문의 바랍니다.");
	 				}
	 			},error : function(data) {
	 				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	 			}	
	 		});

	 		});
		
	 // 나의 신청내역 삭제
		$(".delRent").click(function () {
			var data = $("#actionForm").serialize();
			if(!confirm("예약을 거절하시겠습니까?"))return;
			//입력
			$.ajax({
				type: "POST",
				datatype:"json",
				data: data,
				url: "/<c:out value="${Map.sys_id}"/>/rf/rentfclts/deleteRentFcltsInfo.do",
				success:function(result){ 
					if(result == 1){
						alert("거절되었습니다.");
	 					opener.location.reload();
	 					window.close();
					}else{
						alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}
		   		},error : function(result){   
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
				}		
			});
		});
	});
	
	</script>
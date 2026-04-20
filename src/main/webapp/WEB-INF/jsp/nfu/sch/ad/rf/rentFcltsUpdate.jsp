<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<meta http-equiv="X-UA-Compatible" content="IE=edge, chrome=1" />
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<link href="/css/sch/web/${ctx }/common.css" rel="stylesheet">
         <link href="/css/sch/web/${ctx }/common.css" rel="stylesheet">
        <link href="/css/sch/web/${ctx }/sub.css" rel="stylesheet">
        <link href="/css/sch/web/${ctx }/layout.css" rel="stylesheet">
        <link href="/css/sch/web/${ctx }/con_common.css" rel="stylesheet">
        <link href="/css/sch/web/common/sub.css" rel="stylesheet">
        <link href="/css/sch/co/na/ntt.css" rel="stylesheet">
        <script type="text/javascript" src="/js/sch/html5shiv.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
        <script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
        <script src="/js/sch/calendar.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.easing.1.3.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.bpopup.min.js"></script>
<link rel="stylesheet" href="/css/sch/com/calendar/jquery-ui.css" type="text/css">
			<c:set var="bgntm" value="${fn:split(rentInfo.wkdyBgntm,':') }"/>
		<c:set var="endtm" value="${fn:split(rentInfo.wkdyEndtm,':') }"/>
		<input type = "hidden" name = "bgntm1" id ="bgntm1" value ="${bgntm[0] }">
		<input type = "hidden" name = "bgntm1" id ="bgntm2" value ="${bgntm[1] }">
		<input type = "hidden" name = "endtm1" id ="endtm1" value ="${endtm[0] }">
		<input type = "hidden" name = "endtm2" id ="endtm2" value ="${endtm[1] }">
		
		
<h4 class="tit1 ">예약 상세 정보</h4>
<form name="actionForm" id="actionForm" method="post"> 	
	<div class="BD_table mgt20">
		<table summary="시설물 사용 신청 내역">
		<caption></caption>
		<colgroup>
			<col style="width:30%;">
			<col style="width:*;">
		</colgroup>
		
				  <tr >
				   <th scope="row">시설명</th>
				   <td>${rentInfo.fcltsNm}</td>
				  </tr>
				   <tr>
				   <th scope="row">운영요일</th>
				   <td> ${rentInfo.reqstDay } </td>
				  </tr>
				  <tr>
				  <tr>
				   <th scope="row">예약일</th>
				   <td><input name="bgnde" title="시작일" id="beginDt" type="text" maxlength="10" value="<c:out value="${rentInfo.bgnde }"/>" readonly>  </td>
				  </tr>
				  <tr>
				   <th scope="row">예약시간</th>
				   <td>
				   <c:set var="beginTime" value="${fn:split(rentInfo.bgndeTime,':')}"/>
				     <c:set var="endTime" value="${fn:split(rentInfo.enddeTime,':')}"/>
				   <select id="beginTime1">
						<c:forEach var="stimeVal" begin="${bgntm[0] }" end="${endtm[0] }" varStatus="status">
							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }" <c:if test="${beginTime[0] eq stimeVal }">selected</c:if>><c:out value="${stimeVal }" /></option>
						</c:forEach>
				    </select>
				     &nbsp;:&nbsp;
				     <c:set var="bgntm1" value="0"/>
				     <c:set var="bgntm2" value="0"/>
				     <c:set var="endtm1" value="50"/>
				     <c:set var="endtm2" value="50"/>
				     <c:if test="${bgntm[0] eq  beginTime[0]}">
				     	<c:set var="bgntm1" value="${bgntm[1]}"/>
				     </c:if>
				     <c:if test="${bgntm[0] eq  endTime[0]}">
				     	<c:set var="bgntm2" value="${bgntm[1]}"/>
				     </c:if>
				     <c:if test="${endtm[0] eq  endTime[0]}">
				     	<c:set var="endtm1" value="${endtm[1]}"/>
				     </c:if>
				     <c:if test="${endtm[0] eq  beginTime[0]}">
				     	<c:set var="endtm2" value="${endtm[1]}"/>
				     </c:if>
				     
				     
				       <select id="beginTime2">
						<c:forEach var="stimeVal" begin="${bgntm1 }" end="${endtm2 }" varStatus="status">
							<c:if test="${ stimeVal % 10  eq 0}">
								<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }" <c:if test="${beginTime[1] eq stimeVal }">selected</c:if>><c:out value="${stimeVal }" /></option>
							</c:if>
						</c:forEach>
				    </select>
<!-- 				     <select id="beginTime2" disabled="disabled" style="background-color: #e2e2e2;"> -->
<%-- 							<option value="00"> <c:out value="00" /></option> --%>
<!-- 					</select> -->
					 &nbsp;~&nbsp;
							<select id="endTime1">
						<c:forEach var="stimeVal"  begin="${bgntm[0]  }" end="${endtm[0]}" varStatus="status">
							<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }"  <c:if test="${endTime[0] eq stimeVal }">selected</c:if> > <c:out value="${stimeVal }" /></option>
						</c:forEach>
				    </select>
				       &nbsp;:&nbsp;
				     <select id="endTime2">
						<c:forEach var="stimeVal" begin="${bgntm2 }" end="${endtm1}" varStatus="status">
							<c:if test="${ stimeVal % 10  eq 0}">
								<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }" <c:if test="${endTime[1] eq stimeVal }">selected</c:if>><c:out value="${stimeVal }" /></option>
							</c:if>
						</c:forEach>
				    </select>
				  
<!-- 				     <select id="endTime2"  disabled="disabled" style="background-color: #e2e2e2;"> -->
<%-- 						<option value="00"> <c:out value="00" /></option> --%>
<!-- 					</select> -->
				   </td>
				  </tr>
				  <c:if test="${isAuth }"> 
				   <tr>
				   <th scope="row">예약자명</th>
				   <td>${rentInfo.regNm}</td>
				  </tr>
				  </c:if>
				  <tr>
				   <th scope="row">참석인원</th>
				   <td><input type="text" name="rentNmpr" id="rentNmpr" value="${rentInfo.rentNmpr}"></td>
				  </tr>
				   <tr>
				   <th scope="row">이용목적</th>
				   <td><input type="text" name="rentCn" id="rentCn" value="${rentInfo.rentCn}"></td>
				  </tr>
				   <tr>
				   <th scope="row">소속부서</th>
				   <td><input type="text" name="rentDept" id="rentDept" value="${rentInfo.rentDept}"></td>
				  </tr>
				  <tr>
				  <th scope="row">비고</th>
				 <td><input type="text" name="rentRm" id="rentRm" value="${rentInfo.rentRm}"></td>
				  </tr>
		</table>
	</div>
	<div class="ar mgt20">
	<a class="btn btn_blue updateRent" data-nm="Y" data-id="${rentInfo.fcltsRentSeq}">수정</a> 
	 <button id="close" class="btn btn_dark">닫기</button>
	</div>
	
	<input type="hidden" name="sys_id" id="sys_id" value="${ctx}">
	<input type="hidden" id = "fclts_rent_seq" name = "fclts_rent_seq" value = "${rentInfo.fcltsRentSeq}">
	<input type="hidden" id = "fclts_seq" name = "fclts_seq" value = "${rentInfo.fcltsSeq}">
	<input type = "hidden" name = "bgndeTime" id ="bgndeTime" value ="">
	<input type = "hidden" name = "enddeTime" id ="enddeTime" value ="">
	<input type="hidden" name="sch_date" id="sch_date" value="">
	
</form>
	<script>
	
	function timeSet(ty) {
		
		var start= 0;
		var end = 50
		var addHtml ="";
		if($("#"+ty+"1").val() == $("#bgntm1").val()){
			start =$("#bgntm2").val();
		}else if ($("#"+ty+"1").val() == $("#endtm1").val()){
			end = $("#endtm2").val();
		}
		for (var i =start; i<=end; i++){
			if((i % 10) == 0){
				if(i == 0){
					addHtml += "<option value=0"+i+">0"+i+"</option>";
				}else{
					addHtml += "<option value="+i+">"+i+"</option>";
				}
			}
		} 	
		$("#"+ty+"2").html(addHtml);
	}

	
	$(function () {
		
// 		timeSet('beginTime');
// 		timeSet('endTime');
		$("#beginTime1").change(function () {
			timeSet('beginTime');
		});
		
		$("#endTime1").change(function () {
			timeSet('endTime');
		})
		
		
		
		$("#close").click(function () {
			window.close();
		});
		
		//신청 취소
	 	$(".updateRent").click(function () {
	 		var reqstDay = "${rentInfo.reqstDay }";
	 		 var today = new Date($("#beginDt").val());
			    var week = new Array('일', '월', '화', '수', '목', '금', '토');
				var day = week[today.getDay() ];
				
				if(reqstDay.indexOf(day) == -1){
					alert("운영요일이 아닙니다.");
  					return;
  				}
	 		var beginTime = $("#beginTime1").val() +":" +$("#beginTime2").val();
	 		var endTime	 = $("#endTime1").val() +":" +$("#endTime2").val();
	 		$("#bgndeTime").val(beginTime); 
	 		$("#enddeTime").val(endTime);   
	 		
	 		if ( beginTime >= endTime){
	 			 alert("예약시간을  잘못설정하셨습니다.");
	 			 return;
	 		}	
	 		$("#sch_date").val($("#beginDt").val());
	 		if(!confirm("수정하시겠습니까?"))return;
	 		
	 		$("#actionForm").ajaxSubmit({
	 			type: "POST",
	 			datatype:"json",
	 			url: "/${ctx}/rf/rentfclts/updateRentInfo.do",
	 			success:function(result){ 
	 				if(result == 1){
	 					alert("완료되었습니다.");
	 				   opener.location.reload();
	 					window.close();
	 				}else if (result == 2){
	 					alert("해당날짜의 예약자가 있습니다.");
	 				}else if (result == 3){
	 					alert("승인된 예약은 수정이 불가합니다.\n관리자에게 문의하세요.");
	 				}else if (result == 4){
	 					alert("해당일자는 휴무입니다.");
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
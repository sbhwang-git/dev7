<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<% request.setCharacterEncoding("utf-8"); %>
<% response.setContentType("text/html; charset=utf-8"); %>
<link rel="stylesheet" href="/css/sch/com/calendar/jquery-ui.css" type="text/css">
<script src="/js/sch/jquery-ui.min.js"></script>
<script src="/js/sch/calendar.js"></script>
	 
	<!-- 디테일Table -->
	<form method="post"  name="rentFcltsSchdulUpdateForm" id = "rentFcltsSchdulUpdateForm">
		<input type="hidden" id = "sys_id" name = "sys_id" value = "${Map.sys_id}">
		<input type="hidden" id = "fclts_seq" name = "fclts_seq" value = "${Map.fclts_seq}">
		<input type="hidden" id = "fclts_schdul_seq" name = "fclts_schdul_seq" value = "${Map.fclts_schdul_seq}">
	
		<h4 class="tit1 cut">일정 추가 하기</h4>
		<table class="detail_tb">
			<colgroup>
				<col style="width:20%">
				<col style="width:80%">
			</colgroup>
			<tbody>
				<tr>
					<th scope="row"><span class="ess_itm">*</span>시설물 이름</th>
					<td class="font_b">
						${fcltsInfo.fcltsNm}
					</td>
				</tr> 												
				<tr>
					<th scope="row"><span class="ess_itm">*</span>일정제목 </th>
						<td class="font_b">
						<input type="text"  name="fclts_schdul_nm" id = "fclts_schdul_nm" value="${schdulInfo.fcltsSchdulNm}" size="40"/>
					</td>
				</tr> 
				<tr>
					<th scope="row"><span class="ess_itm">*</span>일정타입</th>
					<td class="font_b">
						<select name="fclts_schdul_ty" id="fclts_schdul_ty">
<%-- 							<option value="H" <c:if test="${schdulInfo.fcltsSchdulTy == 'H'}">selected</c:if>>휴일</option> --%>
							<option value="I" <c:if test="${schdulInfo.fcltsSchdulTy == 'I'}">selected</c:if>>휴관(예약불가)</option>
<%-- 							<option value="D" <c:if test="${schdulInfo.fcltsSchdulTy == 'D'}">selected</c:if>>평일</option>								 --%>
						</select>
					</td>
				</tr>                                          
				<tr>
					<th scope="row"><span class="ess_itm">*</span>기간</th>
					<td class="font_b">
						<input name="bgnde" title="시작일" id="beginDt" type="text" maxlength="10" value="${schdulInfo.bgnde}" readonly >
						<img alt="" src="/images/sch/btn_calendar.png">~
						<input name="endde" title="종료일" id="endDt" type="text" maxlength="10" value="${schdulInfo.endde}" readonly>
						<img alt="" src="/images/sch/btn_calendar.png">
					</td>
				</tr>
			</tbody>
		</table>
	</form>
	<div class="ar mgt20">
	    <button type="button" onclick =" location.href='javascript:schdulUpdate();' " title="수정" class="btn btn_blue">수정</button>
	    <button type="button" onclick =" location.href='javascript:schdulCancle();' " title="취소" class="btn btn_dark">돌아가기</button>
	</div>

<script type="text/javascript">
				
				//수정하기
				function schdulUpdate() {
					var schdulTitle = $('#schdul_title').val();
					if(schdulTitle == ""){
						alert("일정제목을 입력해주세요");
						return;
					}
					var forms = document.rentFcltsSchdulUpdateForm;
					var beginDt = $("#beginDt").val();
					var endDt = $("#endDt").val();
					var sys_id = $("#sys_id").val();
					if(beginDt > endDt){
						alert("날짜 선택을 다시해주세요. 시작일이 종료일보다 큽니다.");
						return;
					}
					$("#bgnde").val(beginDt);
					$("#endde").val(endDt);
					
					//종일여부
					var chk = $("#alldayChk").prop("checked");
					if(chk == true){
						$("#allday").val("Y");
					}
					if(chk == false){
						$("#allday").val("N");
					}
					
						var bgnde_time = $('#bgnde_time1').val()+":"+$('#bgnde_time2').val()+":00";
						var endde_time = $('#endde_time1').val()+":"+$('#endde_time2').val()+":00";
						
						if (endde_time == "00:00:00"){
							endde_time = "24:00:00";
						}
						if (bgnde_time == "00:00:00" && endde_time == "00:00:00"){
							$("#allday").val("Y");	
						}
						$('#bgnde_time').val(bgnde_time);
						$('#endde_time').val(endde_time);
						
					if($('#beginDt').val() != $('#endDt').val()){
						$("#allday").val("Y");
					}		
					
					var data = $("#rentFcltsSchdulUpdateForm").serialize();
					var allday =$("#allday").val();
					if(!confirm("일정을 수정하시겠습니까?"))return;
					//수정
					$.ajax({
						type: "POST",
						datatype:"json",
						data: data,
						url: "/apple/rf/rentfclts/updateFcltsSchedulInfo.do",
						success:function(data){ 
// 							if(data !=0){
								alert("수정되었습니다.");
							   	$('#rentFcltsSchdulUpdateForm').attr('action',"/apple/rf/rentfclts/fcltsSchdulListPage.do").submit();	
// 							}else{
// 								alert("예약가능한 시간이 아닙니다.");
// 							}
				   		}
					});
				}
				// 돌아가기 
				function schdulCancle(){
					if(!confirm("취소하시겠습니까?"))return;
				   	$('#actionForm').attr('action',"/apple/rf/rentfclts/fcltsSchdulListPage.do").submit();	
				}
</script>

<form name="actionForm" id="actionForm" method="post">
	<input type="hidden" name="sys_id" id="at_sys_id" >
	<input type="hidden" name="fclts_schdul_seq" id="at_fclts_schdul_seq" >
	<input type="hidden" name="fclts_seq" id="at_fclts_seq" >
	<input type="hidden" name ="sch_month" id ="at_sch_month">
	<input type="hidden" name ="sch_date" id ="at_sch_date">
	<input type="hidden" name ="beginDt" id ="at_begin_dt" value="${Map.beginDt}">
	<input type="hidden" name ="endDt" id ="at_end_dt" value="${Map.endDt}">	
</form>	
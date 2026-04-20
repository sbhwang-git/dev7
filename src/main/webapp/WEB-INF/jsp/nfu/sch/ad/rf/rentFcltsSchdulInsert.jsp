<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="egovframework.nfu.utlsch.CommonUtil"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link rel="stylesheet" href="/css/sch/com/calendar/jquery-ui.css" type="text/css">
<script src="/js/sch/jquery-ui.min.js"></script>
<script src="/js/sch/calendar.js"></script>

	<!-- 디테일Table -->
	<form method="post"  name="rentFcltsSchdulInsertForm" id = "rentFcltsSchdulInsertForm">
		<input type="hidden" id = "sys_id" name = "sys_id" value = "<c:out value="${Map.sys_id}"/>">
		<input type="hidden" id = "fclts_seq" name = "fclts_seq" value = "<c:out value="${Map.fclts_seq}"/>">
		<div id='schdulAddView'>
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
							<c:out value="${fcltsInfo.fcltsNm}"/>
						</td>
					</tr> 												
					<tr>
						<th scope="row"><span class="ess_itm">*</span>일정제목 </th>
 						<td class="font_b">
							<input type="text"  name="fclts_schdul_nm" id = "fclts_schdul_nm" size="40"/>
						</td>
					</tr> 
					<tr>
						<th scope="row"><span class="ess_itm">*</span>일정타입</th>
						<td class="font_b">
							<select name="fclts_schdul_ty" id="fclts_schdul_ty">
<!-- 								<option value="H">휴일</option> -->
								<option value="I">휴관(예약불가)</option>
<!-- 								<option value="D">평일</option>								 -->
							</select>
						</td>
					</tr>                                          
					<tr>
						<th scope="row"><span class="ess_itm">*</span>기간</th>
						<td class="font_b">
							<input name="bgnde" title="시작일" id="beginDt" type="text" maxlength="10" value="<%=CommonUtil.getDate() %>" readonly >
							<img alt="" src="/images/sch/btn_calendar.png">~
							<input name="endde" title="종료일" id="endDt" type="text" maxlength="10" value="<%=CommonUtil.getDate() %>" readonly>
							<img alt="" src="/images/sch/btn_calendar.png">
						</td>
					</tr>
				</tbody>
			</table>
			<div class="ar mgt20">
				<a href="#" onClick ="javascript:schdulInsert()" class="btn btn_yellow" title="일정등록하기" >일정등록</a>
				<a href="#" onClick ="javascript:schdulCancle()" class="btn btn_dark" title="돌아가기" >돌아가기</a>
			
			</div>
		</div>
	</form>

<script type="text/javascript">
// 돌아가기 
function schdulCancle(){
	if(!confirm("취소하시겠습니까?"))return;	
   	$('#rentFcltsSchdulInsertForm').attr('action',"/apple/rf/rentfclts/fcltsSchdulListPage.do").submit();		
}
//일정 입력
function schdulInsert(){
	var schdulTitle = $('#fclts_schdul_nm').val();
	if(schdulTitle == ""){
		alert("일정제목을 입력해주세요");
		return;
	}
	var forms = document.rentFcltsSchdulInsertForm;
	var sys_id = $('#sys_id').val();
	var beginDt = $('#beginDt').val(); 
	var endDt = $('#endDt').val();
	
	if(beginDt > endDt){
		alert("날짜 선택을 다시해주세요. 시작일이 종료일보다 큽니다.");
		return;
	}
	
	var data = $("#rentFcltsSchdulInsertForm").serialize();
	if(!confirm("일정을 등록하시겠습니까?"))return;
	//입력
	$.ajax({
		type: "POST",
		datatype:"json",
		data: data,
		url: "/apple/rf/rentfclts/insertFcltsSchedulInfo.do",
		success:function(data){ 
// 			if(data !=0){
				alert("등록되었습니다.");
			   	$('#rentFcltsSchdulInsertForm').attr('action',"/apple/rf/rentfclts/fcltsSchdulListPage.do").submit();	
//  			}else{
// 				alert("예약가능한 시간이 아닙니다.");
// 			}
   		}
	});
}
</script>

<form name="actionForm" id="actionForm" method="post">
	<input type="hidden" name="sys_id" id="at_sys_id" >
	<input type="hidden" name="fclts_seq" id="at_fclts_seq" >
	<input type="hidden" name ="sch_month" id ="at_sch_month">
	<input type="hidden" name ="sch_date" id ="at_sch_date">	
	<input type="hidden" name ="beginDt" id ="at_begin_dt" value="${Map.beginDt}">
	<input type="hidden" name ="endDt" id ="at_end_dt" value="${Map.endDt}">
</form>	

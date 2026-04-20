<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<link href="/css/sch/com/jquery/select2.css" rel="stylesheet" />
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>
<script type="text/javascript" src="/js/sch/calendar.js"></script>
<script src="/js/sch/select2.js"></script>
<script type="text/javascript">
// 운영기간 달력
$(function(){
	$('#exprnSn').select2({
	    	width : '170px'
	});
	
	$("[name='allAt']").click(function () {
		var allAt = $(this).val();
		if(allAt =="Y"){
			$(".exprnSnCk").hide();
		}else{
			$(".exprnSnCk").show();
		}
	})
	
	$("#selectexprnMain").click(function () {
		$("#insertExprnForm").attr("action","/apple/el/exprn/closeExprnList.do").submit();
	})
	
	$("#bgnde, #endde").datepicker({
		dateFormat: 'yy/mm/dd',
		closeText: '닫기',
		prevText: '이전 달',
		nextText: '다음 달',
		currentText: '오늘',
		yearRange: 'c-100:c+10',
		monthNames: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
		monthNamesShort: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
		dayNames: ['일','월','화','수','목','금','토'],
		dayNamesShort: ['일','월','화','수','목','금','토'],
		dayNamesMin: ['일','월','화','수','목','금','토'],
		weekHeader: 'Wk',
		firstDay: 0,
		isRTL: false,
		buttonImageOnly: true, //이미지표시
		showMonthAfterYear: true,
		showButtonPanel: true, 
		changeMonth: true, 
		changeYear: true,
	});		
	
	
	
	$("#btnInsertexprn").click(function () {
		
		
	 	if($("#closeSj").val()==""){
	 		alert("휴관명을 입력해주세요.");
	 		return;
	 	}
	 	
		var bgnde = $("#bgnde").val();
		var endde = $("#endde").val();
		if(bgnde > endde){
			 alert("운영기간을 잘못설정하셨습니다.");
			 return;
		}
		
		if (!confirm("등록하시겠습니까?"))
			return;
	
		$.ajax({
			type : "post",
			url : "/apple/el/exprn/insertCloseExprn.do",
			data : $("#insertExprnForm").serialize(),
			dataType : "json",
			success : function(data) {
				if (data == 1){
					 alert("등록되었습니다..");
					 $("#insertExprnForm").attr("action","/apple/el/exprn/closeExprnList.do").submit();
				}else if (data == -1){
					alert("해당일자에 등록된 휴관일이 있습니다.");
				} else {
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
				
			},
			error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}		
		});		
	});
});

</script>
 
<form name="insertExprnForm" id="insertExprnForm" enctype="multipart/form-data" method="post">
<h4 class="tit1 mgt30">휴관일 등록</h4>
<input type="hidden" name="sysId" value="<c:out value="${getMap.sysId}"/>">
<table class="detail_tb">
	<colgroup>
		<col style="width: 10%">
		<col style="width: 90%">
	</colgroup>
	<tbody>
		<tr>
			<th scope="row">구분</th>
			<td class="font_b">
				<input type="radio" name="allAt" id="allAt1" value="Y" checked > 전체 &nbsp;&nbsp;
				<input type="radio" name="allAt" id="allAt2" value="N"  > 체험종류 선택  
			</td>
		</tr>
		<tr class="exprnSnCk" style="display:none;">
			<th scope="row">체험종류/명</th>
			<td class="font_b">
				<select name="exprnSn" id="exprnSn">
					<option value="">선택</option> 
					<c:forEach var="list" items="${exprnList}">
						<option value="<c:out value="${list.exprnSn }"/>"><c:out value="${list.exprnSj }"/></option>
					</c:forEach>
				</select>
			</td>
		</tr>
		<tr>
			<th scope="row">휴관명</th>
			<td class="font_b"><input type="text" name="closeSj" id="closeSj"></td>
		</tr>
		<tr >
			<th scope="row">휴관일</th>
			<td class="font_b">
				<input type="text" name="bgnde" id="bgnde"  value="" readonly /> ~
				<input type="text" name="endde" id="endde" value="" readonly />	
			</td>
		</tr>			
	</tbody>
</table>
</form>

<div class="ac mgt10">
	<button class="btn btn_blue" id="btnInsertexprn" type="button" title="등록">등록</button>
	<button class="btn btn_dark " id="selectexprnMain" type="button" title="취소">취소</button>
</div>
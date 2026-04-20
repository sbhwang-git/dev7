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
		$("#updateExprnForm").attr("action","/apple/el/exprn/closeExprnList.do").submit();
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
	
	
	
	$("#btnUpdateExprn").click(function () {
		
		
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
		
		if (!confirm("수정하시겠습니까?"))
			return;
	
		$.ajax({
			type : "post",
			url : "/apple/el/exprn/updateExprnClose.do",
			data : $("#updateExprnForm").serialize(),
			dataType : "json",
			success : function(data) {
				if (data == 1){
					 alert("수정되었습니다..");
					 $("#updateExprnForm").attr("action","/apple/el/exprn/closeExprnList.do").submit();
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
 
<form name="updateExprnForm" id="updateExprnForm" enctype="multipart/form-data" method="post">
<h4 class="tit1 mgt30">휴관일 수정</h4>
<input type="hidden" name="sysId" value="<c:out value="${getMap.sysId}"/>">
<input type="hidden" name="closeSn" value="<c:out value="${closeInfo.closeSn}"/>" >
<table class="detail_tb">
	<colgroup>
		<col style="width: 10%">
		<col style="width: 90%">
	</colgroup>
	<tbody>
		<tr>
			<th scope="row">구분</th>
			<td class="font_b">
				<input type="radio" name="allAt" id="allAt1" value="Y" <c:if test="${closeInfo.allAt eq 'Y' }"> checked </c:if> > 전체 &nbsp;&nbsp;
				<input type="radio" name="allAt" id="allAt2" value="N" <c:if test="${closeInfo.allAt eq 'N' }"> checked </c:if>  > 체험종류 선택  
			</td>
		</tr>
		<tr class="exprnSnCk"  <c:if test="${closeInfo.allAt eq 'Y' }"> style="display:none;"</c:if>>
			<th scope="row">체험종류/명</th>
			<td class="font_b">
				<select name="exprnSn" id="exprnSn">
					<option value="">선택</option> 
					<c:forEach var="list" items="${exprnList}">
						<option value="${list.exprnSn }" <c:if test="${closeInfo.exprnSn eq list.exprnSn }">selected </c:if> >${list.exprnSj }</option>
					</c:forEach>
				</select>
			</td>
		</tr>
		<tr>
			<th scope="row">휴관명</th>
			<td class="font_b"><input type="text" name="closeSj" id="closeSj" value="${closeInfo.closeSj }"></td>
		</tr>
		<tr >
			<th scope="row">휴관일</th>
			<td class="font_b">
				<input type="text" name="bgnde" id="bgnde"  value="${closeInfo.bgnde}" readonly /> ~
				<input type="text" name="endde" id="endde" value="${closeInfo.endde}" readonly />	
			</td>
		</tr>			
	</tbody>
</table>
</form>

<div class="ac mgt10">
	<button class="btn btn_blue" id="btnUpdateExprn" type="button" title="수정">수정</button>
	<button class="btn btn_dark " id="selectexprnMain" type="button" title="취소">취소</button>
</div>
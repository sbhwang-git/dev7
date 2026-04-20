<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
        <link rel="stylesheet" href="/css/sch/com/calendar/jquery-ui.css" type="text/css">
        <script src="/js/sch/jquery-ui.min.js"></script>
        <script src="/js/sch/calendar.js"></script>
        <script type="text/javascript">
var schdulInsert = {};
//
schdulInsert.isBorderOn = false;
// document.ready
$(function() {
	$("input.color").each(function(index) {
		var $span0 = $("span.color").eq(index);
		$span0.css("width", "2em");
		$span0.css("display", "inline-block");
		$span0.css("background-color", $(this).val() );
// 		if (schdulInsert.isBorderOn) {
			$span0.css("border", "solid 1px black");
// 		}
	});
});
//돌아가기 
function schdul_Cancle(){
	if (!confirm("취소하시겠습니까?"))return;
	$("#schdulInsertForm").attr('action','/${ctx}/sv/schdulView/schdulCalendarView.do').submit();
}

//일정 입력
function schdul_Insert(){
	var schdulTitle = $('#schdulTitle').val();
	
	if ( schdulTitle == ""){
		 alert("일정제목을 입력해주세요");
		 $('#schdulTitle').focus();
		 return;
	}
	
	var sysId   = $('#sysId').val();
	var beginDt = $('#beginDt').val(); 
	var endDt   = $('#endDt').val();
	
	if ( beginDt > endDt ){
		 alert("날짜 선택을 다시해주세요. 시작일이 종료일보다 큽니다.");
		 return;
	}
	
	var bgndeTime = $('#bgndeTime1').val()+":"+$('#bgndeTime2').val()+":00";
	var enddeTime = $('#enddeTime1').val()+":"+$('#enddeTime2').val()+":00";
	
	$('#bgndeTime').val(bgndeTime);
	$('#enddeTime').val(enddeTime);
	
	if ( bgndeTime == '00:00:00' && enddeTime == '00:00:00' ) {
			$("#allday").prop('checked', true) ;	
	}
	
	//종일여부
	var chk = $("#allday").prop("checked");
	if ( chk == true ){
		 $("#allday").val("Y");
		
	} else {
		$("#allday").val("N");
		if ( bgndeTime > enddeTime ) {
			 alert("시간을 다시 선택해 주세요. 시작시간이 종료시간보다 큽니다.");
			 return;
		}
	}
	
	if (!confirm("일정을 등록하시겠습니까?"))return;
	
	//입력
	$.ajax({
		type : "POST",
	datatype : "json",
		data :  $("#schdulInsertForm").serialize(),
		 url : "/${ctx}/sv/schdulView/insertSchdulInfo.do",
	 success : function(result){ 
			    var result = JSON.parse(result);
			    if ( result.resultAt == 'Y' ){
				     alert("등록되었습니다.");
					 $("#schdulInsertForm").attr('action','/${ctx}/sv/schdulView/schdulCalendarView.do').submit();	
			    
			    } else {
				     alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
				}
	   },
	  error : function(result) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
	}
});
}


//수정하기
function schdulUpdate() {
	var schdulTitle = $('#schdulTitle').val();
	
	if ( schdulTitle == "") {
		 alert("일정제목을 입력해주세요");
		 $('#schdulTitle').focus();
		 return;
	}
	
	var beginDt = $("#beginDt").val();
	var endDt   = $("#endDt").val();
	var sysId   = $("#sysId").val();
	
	if ( beginDt > endDt ) {
		 alert("날짜 선택을 다시해주세요. 시작일이 종료일보다 큽니다.");
		 return;
	}
	
	var bgndeTime = $('#bgndeTime1').val() + ":" + $('#bgndeTime2').val()+":00";				
	var enddeTime = $('#enddeTime1').val() + ":" + $('#enddeTime2').val()+":00";

	$('#bgndeTime').val(bgndeTime);
	$('#enddeTime').val(enddeTime);
	
	if ( bgndeTime == '00:00:00' && enddeTime == '00:00:00' ) {
		$("#allday").prop('checked', true) ;	
	}
	
	//종일여부
	var chk = $("#allday").prop("checked");
	if ( chk == true) {
		$("#allday").val("Y");
		
	} else {
		$("#allday").val("N");
		if ( bgndeTime > enddeTime ) {
			alert("시간을 다시 선택해 주세요. 시작시간이 종료시간보다 큽니다.");
			return;
		}
	}
	
	if ( !confirm("일정을 수정하시겠습니까?")) return;
	
	//수정
	$.ajax({
		type : "POST",
    datatype : "json",
		data : $("#schdulInsertForm").serialize(),
	  	 url : "/${ctx}/sv/schdulView/updateSchdulInfo.do",
	 success : function(result) {
				var result = JSON.parse(result);
				 if ( result.resultAt == 'Y') {
				 	  alert("수정되었습니다.");
				 	  $("#schdulInsertForm").attr('action', '/${ctx}/sv/schdulView/schdulCalendarView.do').submit();
				 
				} else {
					 alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
		},
	   error : function(data) {
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	});
}

//삭제하기 
function schdulDelete() {
	if ( !confirm("일정을 삭제하시겠습니까?"))return;
	var sysId = $('#sysId').val();
	var forms = document.schdulInsertForm;
	
	//삭제
	$.ajax({
	   type : "POST",
   datatype : "json",
	   data : $("#schdulInsertForm").serialize(),
		url : "/${ctx}/sv/schdulView/deleteSchdulInfo.do",
	success : function(result) {
			  var result = JSON.parse(result);
			  if ( result.resultAt == 'Y' ) {
				   alert("삭제되었습니다.");
				   $("#schdulInsertForm").attr('action','/${ctx}/sv/schdulView/schdulCalendarView.do').submit();
				   
			  } else {
				   alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		},
	 error : function(result) {
			  alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}
	});
}

// 돌아가기 
function schdulCancle() {
	if ( !confirm("취소하시겠습니까?"))return;
	$("#schdulInsertForm").attr('action','/${ctx}/sv/schdulView/schdulCalendarView.do').submit();
}

</script>


                        <!-- 디테일Table -->
                       <form method="post"  name="schdulInsertForm" id = "schdulInsertForm">
						<input type="hidden" id = "sysId" name = "sysId" value = "<c:out value="${scMap.sysId }"/>">
						<input type="hidden" id = "sysNm" name = "sysNm" value = "<c:out value="${scMap.sysNm }"/>">
						<input type = "hidden" name = "bgndeTime" id ="bgndeTime" value ="">
						<input type = "hidden" name = "enddeTime" id ="enddeTime" value ="">
						
						<div id='schdulAddView'>
						<h4 class="tit1 cut"><strong>일정 일괄등록</strong></h4>
						<div class="BD_table">
						<table class="detail_tb">
                            <tbody>
                                <tr>
                                    <th ><span class="ess_itm">*</span>일정제목 </th>
                                    <td class="font_b">
								       <input type="text"  name="schdulTitle" id = "schdulTitle" size="25"/>
								     </td>
								      <th scope="row"><span class="ess_itm">*</span>기간</th>
                                     <td class="font_b">
										<input name="bgnde" title="시작일" id="beginDt" type="text" maxlength="10" value="<c:out value="${scMap.today }"/>" readonly >
										<img alt="" src="/images/sch/btn_calendar.png">~
										<input name="endde" title="종료일" id="endDt" type="text" maxlength="10" value="<c:out value="${scMap.endDt}"/>" readonly>
										<img alt="" src="/images/sch/btn_calendar.png">
									 </td>
									 
								    
                                    
                                </tr>                        
                                <tr>
                                    <th scope="row">일정내용 </th>
								     <td class="font_b">
								       <input type="text"  name="schdulCn" id = "schdulCn" size="25"/>
								     </td>
									 
			            				<th scope="row">시간</th>
                                 <td class="font_b">
									 	<select name="bgndeTime1" id = "bgndeTime1">
			            				<c:forEach var="stimeVal" begin="0" end="23" varStatus="status">
			            					<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }" title ="${stimeVal }" ><c:if test="${stimeVal < 10 }">0</c:if><c:out value="${stimeVal }"/></option>
			            				</c:forEach>
			            				</select>&nbsp;시&nbsp;&nbsp;
			            				<select name="bgndeTime2" id = "bgndeTime2">
			            				<c:forEach var="stimeVal" begin="0" end="59" varStatus="status">
			            					<option value="<c:if test="${stimeVal < 10 }">0</c:if>${stimeVal }" title ="${stimeVal }" ><c:if test="${stimeVal < 10 }">0</c:if><c:out value="${stimeVal }"/></option>
			            				</c:forEach>
			            				</select>&nbsp;분&nbsp;&nbsp;~&nbsp;&nbsp;
			            				&nbsp;&nbsp;
			            				<select name="enddeTime1" id = "enddeTime1">
			            				<c:forEach var="etimeVal" begin="0" end="23" varStatus="status">
			            					<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }" title ="${etimeVal }" ><c:if test="${etimeVal < 10 }">0</c:if><c:out value="${etimeVal }"/></option>
			            				</c:forEach>
			            				</select>&nbsp;시&nbsp;&nbsp;
			            				<select name="enddeTime2" id = "enddeTime2">
			            				<c:forEach var="etimeVal" begin="0" end="59" varStatus="status">
			            					<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }" title ="${etimeVal }" ><c:if test="${etimeVal < 10 }">0</c:if><c:out value="${etimeVal }"/></option>
			            				</c:forEach>
			            				</select>&nbsp;분 
			            			</td>
			            			
                                </tr> 
                             
                            </tbody>
                        </table>
                        </div>
	  					<div class="ar mgt20">
	  						<a href="javascript:schdul_Insert();" class="btn btn_blue" title="일정등록하기" >일정등록</a>
                            <a href="javascript:schdul_Cancle();" class="btn btn_dark" title="돌아가기" >돌아가기</a>
                        </div>
		</div>
	</form>


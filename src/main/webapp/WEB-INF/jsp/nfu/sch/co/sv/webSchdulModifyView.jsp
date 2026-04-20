<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<% request.setCharacterEncoding("utf-8"); %>
<% response.setContentType("text/html; charset=utf-8"); %>

        <link rel="stylesheet" href="/css/sch/com/calendar/jquery-ui.css" type="text/css">
        <script src="/js/sch/jquery-ui.min.js"></script>
        <script src="/js/sch/calendar.js"></script>
	 
                        <h4 class="tit1"><strong>일정 상세 정보</strong></h4>
                        <div class="BD_table">
                        <!-- 디테일Table -->
                        <form method="post"  name="schdulUpdateForm" id ="schdulUpdateForm" >
                        <input type="hidden" name ="sysId" id ="sysId" value="<c:out value="${schdulInfo.sysId}"/>">
                        <input type="hidden" name ="sysNm" id ="sysNm" value="<c:out value="${scMap.sysNm}"/>">
                        <input type="hidden" name ="schdulSeq" id ="schdulSeq" value="<c:out value="${schdulInfo.schdulSeq}"/>">
                        <input type = "hidden" name = "bgndeTime" id ="bgndeTime" value ="">
						<input type = "hidden" name = "enddeTime" id ="enddeTime" value ="">
	                        <table class="detail_tb">
	                        <caption>일정상세정보</caption>
	                            <colgroup>
	                            <col style="width:15%">
	                            <col style="width:85%">
	                            </colgroup>
	                            <tbody>
	                                <tr>
	                                    <th scope="row"><span class="ess_itm">*</span>일정제목</th>
	                                    <td class="font_b">
	                                    <input type="text" name = "schdulTitle" id = "schdulTitle" size="50" value ="<c:out value="${schdulInfo.schdulTitle}" escapeXml="false"/>" title="일정제목">
	                                    </td>
	                                </tr>      
	                               	<tr>
                                    <th scope="row">일정내용 </th>
                                    <td class="font_b">
								       <textarea  name="schdulCn" id = "schdulCn" cols="58" rows ="6" title="일정내용" /><c:out value="${schdulInfo.schdulCn}" escapeXml="false"/></textarea>
                                    </td>
                                </tr>                          
	                                <tr>
	                                    <th scope="row"><span class="ess_itm">*</span>기간</th>
	                                     <td class="font_b">
												<input name="bgnde" title="시작일" id="beginDt" type="text" maxlength="10" value="<c:out value="${schdulInfo.bgnde}"/>" readOnly >
												<img alt="" src="/images/sch/btn_calendar.png">~
												<input name="endde" title="종료일" id="endDt" type="text" maxlength="10" value="<c:out value="${schdulInfo.endde}"/>" readOnly>
												<img alt="" src="/images/sch/btn_calendar.png">
	                                     </td>
	                                </tr> 
		                    		  <tr class = "time" >
			                                <th scope="row">시간</th>
				                                <td class="font_b">
												 	<c:set var="btimeSplit" value="${fn:split(schdulInfo.bgndeTime,':') }" />
												 	<select name="bgndeTime1" id = "bgndeTime1" title="시작시">
						            				<c:forEach var="btimeVal" begin="0" end="23" varStatus="status">
						            					<option value="<c:if test="${btimeVal < 10 }">0</c:if>${btimeVal }" <c:if test="${btimeSplit[0] eq  btimeVal}">selected</c:if> ><c:if test="${btimeVal < 10 }">0</c:if><c:out value="${btimeVal }"/></option>
						            				</c:forEach>
						            				</select>&nbsp;시&nbsp;&nbsp;
						            				<select name="bgndeTime2" id = "bgndeTime2" title="시작분">
						            				<c:forEach var="btimeVal" begin="0" end="59" varStatus="status">
						            					<option value="<c:if test="${btimeVal < 10 }">0</c:if>${btimeVal }" <c:if test="${btimeSplit[1] eq  btimeVal}">selected</c:if> ><c:if test="${btimeVal < 10 }">0</c:if><c:out value="${btimeVal }"/></option>
						            				</c:forEach>
						            				</select>&nbsp;분&nbsp;&nbsp;~&nbsp;&nbsp;
						            				&nbsp;&nbsp;
						            				<c:set var="etimeSplit" value="${fn:split(schdulInfo.enddeTime,':') }" />
						            				<select name="enddeTime1" id = "enddeTime1" title="종료시">
						            				<c:forEach var="etimeVal" begin="0" end="23" varStatus="status">
						            					<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }" <c:if test="${etimeSplit[0] eq  etimeVal}">selected</c:if> ><c:if test="${etimeVal < 10 }">0</c:if><c:out value="${etimeVal }"/></option>
						            				</c:forEach>
						            				</select>&nbsp;시&nbsp;&nbsp;
						            				<select name="enddeTime2" id = "enddeTime2" title="종료분">
						            				<c:forEach var="etimeVal" begin="0" end="59" varStatus="status">
						            					<option value="<c:if test="${etimeVal < 10 }">0</c:if>${etimeVal }" <c:if test="${etimeSplit[1] eq  etimeVal}">selected</c:if>><c:if test="${etimeVal < 10 }">0</c:if><c:out value="${etimeVal }"/></option>
						            				</c:forEach>
						            				</select>&nbsp;분 
						            			</td>
			                                </tr>
			                                <tr>
			                                	<th scope="row">색상선택</th>
			                                	<td class="font_b">
				                                <span class="color" >&nbsp;</span>&nbsp;<input type="radio" class = "color" id = "color" name = "color" <c:if test="${empty schdulInfo.color}" >checked</c:if>  value=""  onClick="javascript:document.schdulUpdateForm.color.value=this.value" title="하얀색"/>&nbsp;
				                                	<span class="color" >&nbsp;</span>&nbsp;<input type="radio" class = "color" id = "color" name = "color" <c:if test="${schdulInfo.color eq '#99CCFF'}" >checked</c:if>  value="#99CCFF"  onClick="javascript:document.schdulUpdateForm.color.value=this.value" title="하늘색"/>&nbsp;
				                                	<span class="color" >&nbsp;</span>&nbsp;<input type="radio" class = "color" id = "color" name = "color" <c:if test="${schdulInfo.color eq '#F87878'}" >checked</c:if> value="#F87878" onClick="javascript:document.schdulUpdateForm.color.value=this.value" title="빨강색"/>&nbsp;
				                              		<span class="color" >&nbsp;</span>&nbsp;<input type="radio" class = "color" id = "color" name = "color" <c:if test="${schdulInfo.color eq '#8BD38B'}" >checked</c:if> value="#8BD38B" onClick="javascript:document.schdulUpdateForm.color.value=this.value" title="초록색"/>&nbsp;
				                                	<span class="color" >&nbsp;</span>&nbsp;<input type="radio" class = "color" id = "color" name = "color" <c:if test="${schdulInfo.color eq '#FFCCE5'}" >checked</c:if> value="#FFCCE5" onClick="javascript:document.schdulUpdateForm.color.value=this.value" title="분홍색"/>&nbsp;
				                                	<span class="color" >&nbsp;</span>&nbsp;<input type="radio" class = "color" id = "color" name = "color" <c:if test="${schdulInfo.color eq '#BBBBF5'}" >checked</c:if> value="#BBBBF5" onClick="javascript:document.schdulUpdateForm.color.value=this.value" title="보라색"/>
				                                	<span class="color" >&nbsp;</span>&nbsp;<input type="radio" class = "color" id = "color" name = "color" <c:if test="${schdulInfo.color eq '#FFE400'}" >checked</c:if> value="#FFE400" onClick="javascript:document.schdulUpdateForm.color.value=this.value" title="노란색"/>
				                                	<span class="color" >&nbsp;</span>&nbsp;<input type="radio" class = "color" id = "color" name = "color" <c:if test="${schdulInfo.color eq '#FFBB00'}" >checked</c:if> value="#FFBB00" onClick="javascript:document.schdulUpdateForm.color.value=this.value" title="주황색"/>
			                                	</td>
                                			</tr>
		                               		 <tr>
				                                <th scope="row">종일여부</th>
				                                <td class="font_b">
				                                	<input type="checkbox" id ="allday" name ="allday"  value="" title="종일여부" <c:if test="${schdulInfo.alldayAt eq 'Y'}" >checked</c:if>/>
				                                </td>
			                            	</tr>
	                            </tbody>
	                        </table>
                        </form> 
                        </div>
                        <div class="ar mgt20">
                            <button type="button" onclick =" location.href='javascript:schdulUpdate();' " title="수정" class="btn btn_yellow">수정</button>
                            <button type="button" onclick =" location.href='javascript:schdulDelete();' " title="삭제" class="btn btn_red">삭제</button>
                            <button type="button" onclick =" location.href='javascript:schdulCancle();' " title="취소" class="btn btn_dark">돌아가기</button>
                        </div>
<script type="text/javascript">
//document.ready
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
			data : $("#schdulUpdateForm").serialize(),
		  	 url : "/<c:out value="${ctx}"/>/sv/schdulView/updateSchdulInfo.do",
		 success : function(result) {
					var result = JSON.parse(result);
					 if ( result.resultAt == 'Y') {
					 	  alert("수정되었습니다.");
					 	  $("#schdulUpdateForm").attr('action', "/<c:out value="${ctx}"/>/sv/cldr/webSelectSvCalendarView.do").submit();
					 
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
		var forms = document.schdulUpdateForm;
		
		//삭제
		$.ajax({
		   type : "POST",
	   datatype : "json",
		   data : $("#schdulUpdateForm").serialize(),
			url : "/<c:out value="${ctx}"/>/sv/schdulView/deleteSchdulInfo.do",
		success : function(result) {
				  var result = JSON.parse(result);
				  if ( result.resultAt == 'Y' ) {
					   alert("삭제되었습니다.");
					   $("#schdulUpdateForm").attr('action',"/<c:out value="${ctx}"/>/sv/cldr/webSelectSvCalendarView.do").submit();
					   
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
		$("#schdulUpdateForm").attr('action',"/<c:out value="${ctx}"/>/sv/cldr/webSelectSvCalendarView.do").submit();
	}
</script>
</html>
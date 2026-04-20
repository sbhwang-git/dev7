<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page import="egovframework.nfu.utlsch.CommonHoliday"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="egovframework.nfu.utlsch.UtilsCalendar" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.math.*" %>
<%@ page import="java.util.*" %>
<% 

	Vector veOffList = UtilsCalendar.getVectorHolyDay();
	
	List<Map<String, Object>> dietList = (List<Map<String, Object>>) request.getAttribute("dietList");
	String sysId = (String) request.getAttribute("sysId");
	

	String attrDate = (String) request.getAttribute("date");
	String year = attrDate.substring(0, 4);
	String month = attrDate.substring(5, 7);

	pageContext.setAttribute("year", year);
	pageContext.setAttribute("month", month);

	Calendar calendar = Calendar.getInstance();

	SimpleDateFormat dateFormat = new SimpleDateFormat("yyyyMMdd");
	String today = dateFormat.format(calendar.getTime());
	calendar.set(Integer.parseInt(year), (Integer.parseInt(month) - 1), 1);

	int dayOfWeek = 0;
	
	String prevMonth = "";
	String nextMonth = "";
	String prevYear = "";
	String nextYear = "";

	{// previous month, year
		calendar.add(Calendar.MONTH, -1);
		prevMonth = (calendar.get(Calendar.MONTH) + 1) < 10 ? "0" + (calendar.get(Calendar.MONTH) + 1) : "" + (calendar.get(Calendar.MONTH) + 1);
		prevYear = "" + calendar.get(Calendar.YEAR);
		calendar.add(Calendar.MONTH, +1);
	}

	{// next month, year
		calendar.add(Calendar.MONTH, +1);
		nextMonth = (calendar.get(Calendar.MONTH) + 1) < 10 ? "0" + (calendar.get(Calendar.MONTH) + 1) : "" + (calendar.get(Calendar.MONTH) + 1);
		nextYear = "" + calendar.get(Calendar.YEAR);
		calendar.add(Calendar.MONTH, -1);
	}
%>

<!-- 날짜 -->
<div class="calendar2"> 
	<div class="calendar-left">
	<button class="prev" onclick="javascript:callResvCal('<%= prevYear %>/<%= prevMonth %>/01')">이전달</button>
	<button class="next" onclick="javascript:callResvCal('<%= nextYear %>/<%= nextMonth %>/01')">다음달</button>
	</div>
	<div class="calendar-center">  
		<span class="calendar_date"><h2><c:out value="${year}"/>년<c:out value="${month}"/>월</h2></span>
		<input type="hidden" class="year" value="<c:out value="${year}"/>">
		<input type="hidden" class="month" value="<c:out value="${month}"/>">
		<div class="calendar-right">  
	<select name="srchDietTy" id="srchDietTy" class="srchDietTy" title="식단 구분">
		<c:if test="${empty diMap.dietTyList}">
			<option value="N">식단을입력해주세요</option>
		</c:if>
		<c:forEach var="dietTyList" items="${diMap.dietTyList}">
			<option value="${dietTyList.dietTy}"<c:if test ="${dietTyList.dietTy == diMap.dietTy}">selected</c:if> title="<c:out value="${dietTyList.dietTy}"/>" ><c:out value="${dietTyList.dietTy}"/></option>
		</c:forEach>
	</select>
	<button class="seldietTy btn btn_blue common_cursor_pointer" type="button">선택</button>
	</div>
	</div> 
	
</div>
 
<!-- //날짜 --> 



<!-- 달력 -->
<table class="common_calendar">
    <caption>${menuTitle }</caption>
    <colgroup>
        <col style="width:14.2%;">
        <col style="width:14.3%;">
        <col style="width:14.3%;">
        <col style="width:14.3%;">
        <col style="width:14.3%;">
        <col style="width:14.3%;">
        <col style="width:14.3%;">
    </colgroup>
    <thead>
        <tr>
            <th class="sun" scope="col">일</th>
            <th scope="col">월</th>
            <th scope="col">화</th>
            <th scope="col">수</th>
            <th scope="col">목</th>
            <th scope="col">금</th>
            <th class="sat" scope="col">토</th>
        </tr>
    </thead>
    <tbody>
        <tr>					
				
<%  
	
	for (int idx = 1; idx < calendar.get(Calendar.DAY_OF_WEEK); idx++) { %>
			<td></td>
<%
		dayOfWeek++;
	}
	

	for (int idx = 1; idx <= calendar.getActualMaximum(Calendar.DAY_OF_MONTH); idx++) {
		// 오늘의 날짜
		String date = year + "/" + (Integer.parseInt(month) < 10 ? "0" + Integer.parseInt(month) : "" + Integer.parseInt(month)) + "/" + (idx < 10 ? "0" + idx : "" + idx);
		int dateNum = Integer.parseInt(date.replace("/", ""));
		
		// 공휴일
		String offDay = UtilsCalendar.GetOffDay(veOffList, date);
		
		// TODAY
		if (Integer.parseInt(today) == Integer.parseInt(date.replaceAll("/", ""))) { %>
			<td class="today">
<%		} else { %>
			<td>		
<%		}
		String day = date;
		day = UtilsCalendar.getDayOfTheWeek(day);
		
		if (offDay != null && !"".equalsIgnoreCase(offDay)) {
			
			if(day == "일"){
		%><ul><li class="sun">
				<%= idx %>
				</li>
<%			}else if(day =="토"){ %>
				<li class="sat">
				<%= idx %>
				</li>
<%			}else{ %> 
				<li class="day">
				<%= idx %>
				</li>
		   <%} %>
				<li tabindex="0" class="holiday_title"><%= offDay %></li></ul>
<%			
		
		} else {
		
			%>
				<input type="hidden" name="date" value="<%= date %>"><ul>	
<%				if(day == "일"){ %>
					<li class="sun">
					<%= idx %>
					</li>
<%				}else if(day == "토"){		 %>
					<li class="sat">
					<%= idx %>
					</li>
<%				}else{	 %>
					<li class="day">
					<%= idx %>
					</li>					
<%} %>					
					
												
<%				if (dietList != null && !dietList.isEmpty()) {
					String dietDate = "";
					String dietSeq = "";
					String dietCn = ""; 
				
					for (int i = 0; i < dietList.size(); i++) {
						dietDate = String.valueOf(dietList.get(i).get("dietDate"));
						dietSeq = String.valueOf(dietList.get(i).get("dietSeq"));
						dietCn = (String) dietList.get(i).get("dietCn");
						
						int dvdate = Integer.parseInt(dietDate.replace("/", ""));
						
						if (dateNum == dvdate) { %>
					<li ><a href="#" class="event" title="식단 상세보기" onkeydown="javascript:moveDetail(event,'<%= dietSeq %>');"onclick="javascript:dietInfo('<%= dietSeq %>'); return false;"><%= dietCn %></a></li>												
<%						}
					}%> </ul><%
					}else{ %></ul><%}

					}

			%>
			</td>
<%		
		dayOfWeek++;
		
		if (dayOfWeek == 7 && idx < calendar.getActualMaximum(Calendar.DAY_OF_MONTH)) {  %>
		</tr>
		<tr class="week">
<%			dayOfWeek = 0;
			continue;
		} else if (dayOfWeek != 7 && idx == calendar.getActualMaximum(Calendar.DAY_OF_MONTH)) { 
			while (dayOfWeek != 7) { %>
			<td></td>
<%				dayOfWeek++;	
			}			
		}
	}
	
	
	
	if (dayOfWeek != 0) {
		for (int idx = dayOfWeek; idx < 7; idx++) { %>
			<td>&nbsp;</td>
<%		}
	}
%>
		</tr>
	</tbody>
</table>

<script type="text/javascript">
//이전달 / 다음달
function callResvCal(iDate) {
	var form = document.getElementById("dietManageForm");
	form.action = "/${ctx}/dv/cldr/webDietCalendar.do";
	var dietTy = $("#srchDietTy option:selected").val();
 	$('#dietTy').val(dietTy);
	if (!!iDate)
		$(form).find("[name='date']").val(iDate);
	
 	$.ajax({
		type : "post",
		url : form.action,
		data : $(form).serialize(),
		error : function(xhr, status, error) {
		},
		success : function(obj) {
			$(".dv_calendar_view").empty();
			$(".dv_calendar_view").html(obj);
		}
	}); 
}
function moveDetail(event,dietSeq) {
	var event=(event.keyCode ? event.keyCode : event.which);
	var mi = $('#mi').val();
	if(event == "13"){
		$("#dietSeq").val(dietSeq);
		$("#dietManageForm").attr("action", "/<c:out value="${ctx}"/>/dv/cldr/webDietDetailView.do?mi="+mi+"").submit();
	}
}
function dietInfo(dietSeq) {
	var mi = $('#mi').val();
	$("#dietSeq").val(dietSeq);
	$("#dietManageForm").attr("action", "/<c:out value="${ctx}"/>/dv/cldr/webDietDetailView.do?mi="+mi+"").submit();
}
$(function(){ 
	
$('.seldietTy').on('click',function(){
	var sysId = $("#sysId").val();
	var dietTy = $("#srchDietTy option:selected").val();
	$('#sysId').val(sysId);
   	$('#dietTy').val(dietTy);
   	$('#dietManageForm').attr('action',"/<c:out value="${ctx}"/>/dv/cldr/webSelectDvCalendarView.do").submit();
});

});
</script>
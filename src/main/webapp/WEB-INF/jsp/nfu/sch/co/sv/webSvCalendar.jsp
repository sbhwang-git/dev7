<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="egovframework.nfu.utlsch.UtilsCalendar" %>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.math.*" %>
<%@ page import="java.util.*" %>
<%
	Vector veOffList = UtilsCalendar.getVectorHolyDay();
	
	List<Map<String, Object>> scList = (List<Map<String, Object>>) request.getAttribute("scList");
	String sysId = (String) request.getAttribute("sysId");

	String attrDate = (String) request.getAttribute("date");
	String year = attrDate.substring(0, 4);
	String month = attrDate.substring(5, 7);

	pageContext.setAttribute("year", year);
	pageContext.setAttribute("month", month);

	Calendar calendar = Calendar.getInstance();
	System.out.println("calendar : " + calendar);

	SimpleDateFormat dateFormat = new SimpleDateFormat("yyyyMMdd");
	String today = dateFormat.format(calendar.getTime());
	System.out.println("today : " + today);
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
            <th scope="col">토</th>
        </tr>
    </thead>
    <tbody>
        <tr>					
				
<%  
	System.out.println("Calendar.DAY_OF_WEEK 달력의 첫번째 요일 : " + calendar.get(Calendar.DAY_OF_WEEK));
	for (int idx = 1; idx < calendar.get(Calendar.DAY_OF_WEEK); idx++) { %>
			<td></td>
<%
		dayOfWeek++;
		System.out.println("dayOfWeek 오늘의 요일 구하기 : " + dayOfWeek);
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
		%>		<ul><li class="sun">
				<%= idx %>
				</li>
<%			}else if(day =="토"){ %>
				<span class="sat">
				<%= idx %>
				</li>
<%			}else{ %> 
				<li class="day">
				<%= idx %>
				</li>
		   <%} %>
				<li class="holiday_title"><%= offDay %></li></ul>
<%			
		
		} else {
		
			%>
				<input type="hidden" name="date" value="<%= date %>">	
				<ul>	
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
					
												
<%				if (scList != null && !scList.isEmpty()) {
					String bgnde = "";
					String endde = "";
					String schdulSeq = "";
					String schdulTitle = ""; 
					String schdulTy = "";
					String color = "";

					for (int i = 0; i < scList.size(); i++) {
						bgnde = String.valueOf(scList.get(i).get("bgnde"));
						endde = String.valueOf(scList.get(i).get("endde"));
						schdulSeq = String.valueOf(scList.get(i).get("schdulSeq"));
						schdulTitle = (String) scList.get(i).get("schdulTitle");
						schdulTy = Objects.toString(scList.get(i).get("schdulTy"), "");
						color = (String) scList.get(i).get("color");
						pageContext.setAttribute("color", color);
						
						int sdate = Integer.parseInt(bgnde.replace("/", ""));
						int edate = Integer.parseInt(endde.replace("/", ""));
						
						if ((dateNum >= sdate && dateNum <= edate)) { %>
				<li <c:if test="${color ne null }">style="background-color:${color }"</c:if> ><a class="event" href="#" title="일정 상세보기" onkeydown="javascript:moveDetail(event,'<%= schdulSeq %>');"onclick="javascript:schdulInfo('<%= schdulSeq %>'); return false;"  ><%= schdulTitle %></a></li>										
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
	var form = document.getElementById("schdulManageForm");
	form.action = "/${ctx}/sv/cldr/webSchdulCalendar.do";

	if (!!iDate)
		$(form).find("[name='date']").val(iDate);
	
 	$.ajax({
		type : "post",
		url : form.action,
		data : $(form).serialize(),
		error : function(xhr, status, error) {
		},
		success : function(obj) {
			$(".sv_calendar_view").empty();
			$(".sv_calendar_view").html(obj);
		}
	}); 
}
function moveDetail(event,schdulSeq) {
	var event=(event.keyCode ? event.keyCode : event.which);
	if(event == "13"){
		$("#schdulSeq").val(schdulSeq);
		$("#schdulManageForm").attr("action", "/<c:out value="${ctx}"/>/sv/cldr/webSchdulDetailView.do?mi=<c:out value="${mi}"/>").submit();
	}
}
function schdulInfo(schdulSeq) {
	
	$("#schdulSeq").val(schdulSeq);
	$("#schdulManageForm").attr("action", "/<c:out value='${ctx}'/>/sv/cldr/webSchdulDetailView.do?mi=<c:out value="${mi}"/>").submit();
}


</script>
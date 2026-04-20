<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<script>	
	$(document).ready(function(){
		setCalenDar('curM');	
	});
	
	function setCalenDar(actM){
		
		var date = new Date(); 
		var y = $(".widget17_drawSchedule .year").attr("in-data");
		var m = $(".widget17_drawSchedule .month").attr("in-data");
		var d = date.getDate(); 
		
		if(actM == 'preM'){
			m--;
			if (m < 1){
				y--;
				m = 12;
			}
			$(".widget17_drawSchedule .year").attr("in-data",y).text(y+"년");
			$(".widget17_drawSchedule .month").attr("in-data",m).text(m+"월");
			$(".widget17_drawSchedule .calTbody tr td").remove();
		}
		
		if(actM == 'nextM'){
			m++;
			if (m > 12){
				y++;
				m = 1;
			}
			$(".widget17_drawSchedule .year").attr("in-data",y).text(y+"년");
			$(".widget17_drawSchedule .month").attr("in-data",m).text(m+"월");
			$(".widget17_drawSchedule .calTbody tr td").remove();
		}
		var theDate = new Date(y,m-1,1);
		var theDay = theDate.getDay();
		var last = [0,31,28,31,30,31,30,31,31,30,31,30,31];
	// 4년마다 있는 윤년을 계산합니다.(100년||400년 주기는 제외)
			if( (y%4 == 0 && y%100 != 0) || y%400 == 0 ) {
				last[2] = 29;
			}
		    
		var lastDate = last[m];
	
		var row = Math.ceil((theDay+lastDate)/7);
		var calendar = "";
		var dNum = 1;
		for (var i = 1; i <= row; i++) {
		    calendar += "<tr>";
		    for (var k= 1; k <= 7; k++) {
		        if(i == 1 && k <= theDay || dNum > lastDate) {
		            calendar += "<td> &nbsp; </td>";
		        } else {
		            calendar += "<td id = 'dateTd"+dNum+"'><a id ='aChkDate"+dNum+"' class=''>" + dNum + "</a></td>";
		            dNum++;
		        }
		    }
		    calendar += "</tr>";
		}
		$(".widget17_drawSchedule .calTbody").append(calendar);
		selectScheduleInfo(actM,y,m);
	}
	
	//일정 조회
	function selectScheduleInfo(paraAct,paraY,paraM){
		var sys_id    = "<c:out value="${ctx}"/>";
		var srchDate  = "";
	    var dayArr    = "";
	    var dayArrObj = "";
		if(paraAct == "curM"){
			srchDate = "${dateMap.year}" +"/"+"${dateMap.month}";
		}else{
			srchDate = paraY +"/"+paraM;
		}
		
		$.ajax({
			type     : "POST",
			datatype : "json",
			data     : {
				srchDate : srchDate,
				sys_id : sys_id },
			url      : "/${ctx}/sv/schdulView/selectSchduList.do",
			success  : function(data){
			   	var schList = JSON.parse(data);
			   	var viewScList  = "";
			   	for (var i = 0 ; i < schList.length ; i++){
					if(schList[i].bgnde != ""){
				   		dayArr += schList[i].bgnde.substring(8,10)+"/";
					}
			       	viewScList += "<li><a href='#'><span>"+schList[i].bgnde+"</span>&nbsp;&nbsp;&nbsp;&nbsp;"+schList[i].schdulTitle+"</a></li>"
				}
			   	$(".sch_list_ui li").remove();
			   	$(".sch_list_ui").append(viewScList);
											
			   	dayArrObj = dayArr.split("/");
			   	for (var j = 0 ; j < dayArrObj.length ; j ++){
			    	var dateObj = parseInt(dayArrObj[j]);
			  	 	if( dateObj == $("#dateTd"+dateObj).text() ){
			  		 	$("#aChkDate"+dateObj).attr("class","check");
			  		 	$("#aChkDate"+dateObj).attr("href","javascript:");
			  		 	$("#aChkDate"+dateObj).attr("onClick","javascript:openScheduleDialog('"+srchDate+"',this)");
			  		}
			   	}
	   		},
	   		error    : function(data){
	   			console.log("관리자에게 문의해주세요.");	
	   		}
		});
	}
	
	function openScheduleDialog(srchDate,el){
		var paraDay = $(el).text();
		if(paraDay.length == 1){
			paraDay = "0"+paraDay;
		}
		var openDateObj = srchDate + "/" + paraDay;
		var sys_id      = "<c:out value="${ctx}"/>";
		
		$.ajax({
			type: "POST",
			datatype:"json",
			data : {
						 srchDate : openDateObj
						,sys_id   : sys_id
			},
			url: "/${ctx}/sv/schdulView/selectSchduList.do",
			success:function(result){
				var addList = JSON.parse(result);
				var addHtml = "";
				for(idx=0 ; idx<addList.length ; idx++){
					addHtml +="<tr>\n";
					addHtml +="\t<th scope=\"row\">"+(idx+1)+"</th>\n";
					addHtml +="\t<td class=\"ac\">"+addList[idx].schdulTitle+"</td>\n";
					
					var timeObj = addList[idx].bgndeTime+" ~ "+addList[idx].enddeTime;
					if(addList[idx].bgndeTime == '24:00:00' && addList[idx].enddeTime == '24:00:00'){
						timeObj = "하루종일";
					}
					addHtml +="\t<td class=\"ac\">"+timeObj+"</td>\n";
					addHtml +="</tr>\n";
				}
				$('#schedulPopLayerBody').html(addHtml);
				$("#schedulPopLayer").dialog({
			         autoOpen: false,
			         modal: false,
			         resizeable : false,
			         title: openDateObj + "일정 리스트",
			         width: 550,
			         height: 400,
			         show:{
			       		effect:"blind",
			       		duration: 100
			         },
			         hide:{
			        	 effect:"blind",
			        	duration: 100
			         }
			    }).dialog('open');
			},
			error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}					
		});
	}
</script>

						<!-- 학사일정  -->
						<div class="widget17_drawSchedule widgDetail">
							<h2>학사일정</h2>
							<div class="date_view">
								<span class="year" in-data="${dateMap.year }">${dateMap.year}년</span>
								<span class="month" in-data="${dateMap.month }">${dateMap.month}월</span> 
		                    	<a href="javascript:" class="pre" title="이전" onClick="javascript:setCalenDar('preM')">이전</a>
		                    	<a href="javascript:" class="next" title="다음" onClick="javascript:setCalenDar('nextM')">다음</a> 
							</div>
							<div class="inner">
								<table>
									<caption>학사일정</caption>
									<colgroup>
										<col style="width:15%">
										<col style="width:14%">
										<col style="width:14%">
										<col style="width:14%">
										<col style="width:14%">
										<col style="width:14%">
										<col style="width:15%">
									</colgroup>
									<thead>
										<tr>
											<th scope="col" class="sun">일</th>
											<th scope="col">월</th>
											<th scope="col">화</th>
											<th scope="col">수</th>
											<th scope="col">목</th>
											<th scope="col">금</th>
											<th scope="col" class="sat">토</th>
										</tr>
									</thead>
									<tbody class="calTbody">
									</tbody>
								</table>
							</div>
							<a href="#" class="btn_more" title="더보기">더보기</a>
						</div>
						<!-- //학사일정  -->
						
<div id="schedulPopLayer" style="width:0px; height:0px;display:none;">
	<table class="top_tb" style="border: 2px solid #0b4d93;" >
		<colgroup>
			<col style="width:15%">
			<col style="width:30%">
			<col style="width:30%">
		</colgroup>
		<thead>
			<tr >
				<th>번호</th>
				<th>일정명</th>
				<th>일정시간</th>
			</tr>
		</thead>
		<tbody id="schedulPopLayerBody">
		</tbody>
	</table>
</div>  						
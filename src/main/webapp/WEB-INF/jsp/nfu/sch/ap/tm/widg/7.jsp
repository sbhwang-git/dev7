<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<script>	
	$(document).ready(function(){
		setCalenDar('curM');	
	});
	
	function setCalenDar(actM){
		
		var date = new Date(); 
		var y = $(".widget7_drawSchedule .year").attr("in-data");
		var m = $(".widget7_drawSchedule .month").attr("in-data");
		var d = date.getDate(); 
		
		if ( actM == 'preM' ){
			m--;
			
			if ( m < 1 ){
				y--;
				m = 12;
			}
			m += '';
			
			$(".widget7_drawSchedule .year").attr("in-data",y).text(y+"년");
			$(".widget7_drawSchedule .month").attr("in-data",m).text(m+"월");
			$(".widget7_drawSchedule .calTbody tr td").remove();
			
		} else if( actM == 'nextM' ){ 
			m++;
			
			if ( m > 12 ){
				y++;
				m = 1;
			}
			m += '';
			
			$(".widget7_drawSchedule .year").attr("in-data",y).text(y+"년");
			$(".widget7_drawSchedule .month").attr("in-data",m).text(m+"월");
			$(".widget7_drawSchedule .calTbody tr td").remove();
			
		} else {
			y = date.getFullYear();
			m = date.getMonth()+1;
			$(".widget7_drawSchedule .year").attr("in-data",y).text(y+"년");
			$(".widget7_drawSchedule .month").attr("in-data",m).text(m+"월");
			$(".widget7_drawSchedule .calTbody tr td").remove();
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
		 
		if ( m.length < 2 ){
			 m = "0"+m;		
		 }
		
		for (var i = 1; i <= row; i++) {
		    calendar += "<tr>";
		    for (var k= 1; k <= 7; k++) {
		    	 
		    	var idDate = 1;
		        if(i == 1 && k <= theDay || dNum > lastDate) {
		            calendar += "<td> &nbsp; </td>";
		        } else { 
		        	
		        	if ( dNum < 10){
		        		idDate = "0" + dNum; 
		        	} else {
		        		idDate = dNum;
		        	} 
		        	var schdulDate = y + m + idDate;
		        	
		            calendar += "<td id = 'dateTd"+schdulDate+"' data-id='"+schdulDate+"' ><a id ='aChkDate"+schdulDate+"' class=''>" + dNum + "</a></td>";
		            dNum++;
		        }
		    }
		    calendar += "</tr>";
		}
		$(".widget7_drawSchedule .calTbody").append(calendar);
		selectScheduleInfo(actM,y,m);
	}
	
	//일정 데이터 콘텐츠에 호출
	function selectScheduleInfo(paraAct,paraY,paraM){
		var sysId    = "<c:out value="${ctx}"/>";
		var srchDate  = "";
		if ( paraAct == "curM"){
		     var month = "<c:out value="${dateMap.month}"/>";
		     
		     if ( month.length < 2){
				  month = "0"+month;		    	
		        }
				  srchDate = "<c:out value="${dateMap.year}"/>" +"/"+month;
			 
		} else {
			srchDate = paraY +"/"+paraM;
		}
		
		$.ajax({
				type : "POST",
			datatype : "json",
				data : {
						srchDate : srchDate,
						   sysId : sysId 
				},
				 url : "/<c:out value="${ctx}" default="sample"/>/sv/schdulView/selectSvList.do",
			 success : function(data){
			   
				var schList = JSON.parse(data);
			   	var viewScList  = "";
			   	var bgndeArr    = "";
			   	var enddeArr    = "";
			    
			   	for ( var i = 0 ; i < schList.length ; i++){
					   
			   		   if ( schList[i].bgnde != ""){
				   		 bgndeArr += schList[i].bgnde+",";
				   		 enddeArr += schList[i].endde+",";
					   }
			       	   
			   		  viewScList += "<li><a href='#'><span>"+schList[i].bgnde+"</span>&nbsp;&nbsp;&nbsp;&nbsp;"+schList[i].schdulTitle+"</a></li>"
				}
			   	
			   	$(".sch_list_ui li").remove();
			   	$(".sch_list_ui").append(viewScList);
			   	
			   	var bgndeArrObj = bgndeArr.split(",");
			   	var enddeArrObj = enddeArr.split(",");
			   	
			   	for ( var j = 0 ; j < bgndeArrObj.length ; j ++){
			   			
				      var bgndeObj = bgndeArrObj[j].substring(0,4) + bgndeArrObj[j].substring(5,7) + bgndeArrObj[j].substring(8,10);
				      var enddeObj = enddeArrObj[j].substring(0,4) + enddeArrObj[j].substring(5,7) + enddeArrObj[j].substring(8,10);
				      
					  //달력에 일정 표시
					  for ( var sc = parseInt(bgndeObj) ; sc <= parseInt(enddeObj) ; sc++ ){
				  		    $("#aChkDate"+sc).attr("class","check");
				  		    $("#aChkDate"+sc).attr("href","javascript:");
				  		    $("#aChkDate"+sc).attr("title",bgndeObj+" 행사 내용 상세보기");
				  		    $("#aChkDate"+sc).attr("onClick","javascript:openScheduleDialog('"+srchDate+"',this)");
					  }
			   	}
	   		},
	   		  error : function(data){
	   			console.log("관리자에게 문의해주세요.");	
	   		}
		});
	}
	
	
	//일정 상세 조회
	function openScheduleDialog(srchDate,el){
		var paraDay = $(el).text();
		
		if ( paraDay.length == 1 ){
			 paraDay = "0"+paraDay;
		}
		
		var openDateObj = srchDate + "/" + paraDay;
		var sysId      = "<c:out value="${ctx}"/>";
		
		$.ajax({
			
			    type : "POST",
			datatype :"json",
			    data : {
						 srchDate : openDateObj
					  	   ,sysId : sysId
			},
			     url : "/<c:out value="${ctx}"/>/sv/schdulView/selectWidgSvList.do",
			 success : function(result){
				
				var addList = JSON.parse(result);
				var addHtml = "";
				
				for( idx=0 ; idx < addList.length ; idx++){
					
					//공휴일 데이터 설정
					if( addList[idx].schdulSeq == 'holiday'){
						if( addList[idx].bgnde == openDateObj ){
							
							 addHtml +="<tr>\n";
							 addHtml +="\t<th scope=\"row\">공휴일</th>\n";
							 addHtml +="\t<td class=\"ac\">"+addList[idx].schdulTitle+"</td>\n";
							 
							 var timeObj = "하루종일";
							 
							 addHtml +="\t<td class=\"ac\">"+addList[idx].bgnde+"</td>\n";
							 addHtml +="\t<td class=\"ac\">"+addList[idx].endde+"</td>\n";
							 addHtml +="\t<td class=\"ac\">"+timeObj+"</td>\n";
							 addHtml +="</tr>\n";
							
						}
						
					} else {
						
						 //일반 일정 데이터 설정
						 addHtml +="<tr>\n";
						 addHtml +="\t<th scope=\"row\">"+addList[idx].schdulSeq+"</th>\n";
						 addHtml +="\t<td class=\"ac\">"+addList[idx].schdulTitle+"</td>\n";
						
						 var timeObj = addList[idx].bgndeTime+" ~ "+addList[idx].enddeTime;
						
						 if ( addList[idx].bgndeTime == '00:00:00' && addList[idx].enddeTime == '00:00:00'){
							  timeObj = "하루종일";
						 }
						
						 addHtml +="\t<td class=\"ac\">"+addList[idx].bgnde+"</td>\n";
						 addHtml +="\t<td class=\"ac\">"+addList[idx].endde+"</td>\n";
						 addHtml +="\t<td class=\"ac\">"+timeObj+"</td>\n";
						 addHtml +="</tr>\n";
					}
					 
				}
				
				$('#schedulPopLayerBody').html(addHtml);
				$("#schedulPopLayer").dialog({
					
			           autoOpen : false,
			         	  modal : false,
			         resizeable : false,
			              title : openDateObj + "일정 리스트",
			              width : 550,
			             height : 400,
			               show : {
			       		 effect : "blind",
			       	   duration : 100
			         			},
			               hide : {
			        	 effect : "blind",
			           duration : 100
			         			}
			         			
			    }).dialog('open');
				
			},
			error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}					
		});
	}
</script>


               <div class="widget7_drawSchedule widgDetail">
                    <h2>학사일정</h2>
                    <div class="date_view"> 
                    	<span class="year" in-data="<c:out value="${dateMap.year }"/>"><c:out value="${dateMap.year}"/>년</span> 
                    	<span class="month" in-data="<c:out value="${dateMap.month }"/>"><c:out value="${dateMap.month}"/>월</span> 
                    	<a href="javascript:" class="pre" title="이전" onClick="javascript:setCalenDar('preM')">이전</a>
                    	<a href="javascript:" class="next" title="다음" onClick="javascript:setCalenDar('nextM')">다음</a> 
                    </div>
                    <div class="inner">
                        <table>
                            <caption>
                           	학사일정
                            </caption>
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
                                    <th scope="col" class="sun">S</th>
                                    <th scope="col">M</th>
                                    <th scope="col">T</th>
                                    <th scope="col">W</th>
                                    <th scope="col">T</th>
                                    <th scope="col">F</th>
                                    <th scope="col" class="sat">S</th>
                                </tr>
                            </thead>
                            <tbody class="calTbody">
                            </tbody>
                        </table>
                    </div>
                    <a href="#" class="btn_more" title="더보기">더보기</a> </div>
                    
                    
                    
<div id="schedulPopLayer" style="width:0px; height:0px;display:none;">
	<table class="top_tb" style="border: 2px solid #0b4d93;" >
		<colgroup>
			<col style="width:10%">
			<col style="width:20%">
			<col style="width:20%">
			<col style="width:20%">
			<col style="width:30%">
		</colgroup>
		<thead>
			<tr >
				<th>번호</th>
				<th>일정명</th>
				<th>일정시작일</th>
				<th>일정종료일</th>
				<th>일정시간</th>
			</tr>
		</thead>
		<tbody id="schedulPopLayerBody">
		</tbody>
	</table>
</div>  
		
		
		

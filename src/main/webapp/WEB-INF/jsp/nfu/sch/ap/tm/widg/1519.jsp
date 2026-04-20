<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="RSwidgInfoNm" value="RSwidgInfo${sysWidgId }" />
<c:set var="RSwidgInfoData" value="${requestScope[RSwidgInfoNm] }" />
<!-- 다건 -->
<c:set var="listNm" value="RSwidgDetailList${sysWidgId }" />
<c:set var="listData" value="${requestScope[listNm] }" />
<!-- 단건 -->
<c:set var="infoNm" value="RSwidgDetailInfo${sysWidgId }" />
<c:set var="infoData" value="${requestScope[infoNm] }" />
<!-- 팝업 -->
<c:set var="popListNm" value="RSpopList${infoData.sysWidgDetailSn }" />
<c:set var="popZList" value="${requestScope[popListNm] }" />
<!-- 단건 게시판 게시물 -->
<c:set var="nttListNm" value="RSnttList${infoData.sysWidgDetailSn}" />
<c:set var="nttListData" value="${requestScope[nttListNm] }" />

<div class="pop_schedule00448">
	<span class="nowYear hid" in-data="${dateMap.year }"></span>
	<span class="nowMonth hid" in-data="${dateMap.month }"/></span>
	<div class="tit_wrap">
		<h2 class="heading">${infoData.sysWidgDetailNm eq null ? '행사일정' : infoData.sysWidgDetailNm }</h2>
		<c:choose>
			<c:when test="${not empty infoData.menuId &&  infoData.menuId ne 0 }">
				<a href="/${ctx}/sv/schdulView/schdulCalendarView.do?mi=${infoData.menuId}" class="btn_more"><span class="hid">행사일정 더보기</span><i class="xi-long-arrow-right" aria-hidden="true"></i></a>
			</c:when>
			<c:otherwise>
				<a href="#" class="btn_more"><span class="hid">행사일정 더보기</span><i class="xi-long-arrow-right" aria-hidden="true"></i></a>
			</c:otherwise>
		</c:choose>	
	</div>
	<div class="sche_wrap">							
		<div class="sche_list">
			<p class="month">
				<a href="javascript:setCalenDar('preM')" class="prev"><span class="hid">이전달</span></a>
				<span>${dateMap.year}.<em>>${dateMap.month}</em></span>
				<a href="javascript:setCalenDar('nextM')" class="next"><span class="hid">다음달</span></a>
			</p>
			<div class="sche_table">
				<table>
					<caption>캘린더 : 월, 화, 수, 목, 금, 토, 일</caption>
					<colgroup>
						<col style="width:14.285%" span="7">
					</colgroup>
					<thead>
						<tr> 
							<th scope="col" class="sun">일요일</th>
							<th scope="col">월요일</th>
							<th scope="col">화요일</th>
							<th scope="col">수요일</th>
							<th scope="col">목요일</th>
							<th scope="col">금요일</th>
							<th scope="col" class="sat">토요일</th>
						</tr>
					</thead>
					<tbody class="calTbody">
					</tbody>
				</table>
			</div>
		</div>
		<div class="lst">
			<ul>
			</ul>
		</div>
	</div>
</div>
						
<div id="schedulPopLayer" style="width:0px; height:0px;display:none;">
	<table class="top_tb" style="border: 2px solid #0b4d93;" >
		<colgroup>
			<col style="width:10%">
			<col style="width:25%">
			<col style="width:25%">
			<col style="width:25%">
			<col style="width:15%">
		</colgroup>
		<thead>
			<tr >
				<th>번호</th>
				<th>일정명</th>
				<th>일정시작</th>
				<th>일정종료</th>
				<th>시간</th>
			</tr>
		</thead>
		<tbody id="schedulPopLayerBody">
		</tbody>
	</table>
</div>  	


<script>	
	$(document).ready(function(){
		setCalenDar('curM');	
	});
	
	function setCalenDar(actM){
		
		var date = new Date(); 
		var y = $(".pop_schedule00448 .nowYear").attr("in-data");
		var m = $(".pop_schedule00448 .nowMonth").attr("in-data");
		var d = date.getDate(); 
		var thisDate = "";
		
		if ( actM == 'preM' ){
			m--;
			
			if ( m < 1 ){
				y--;
				m = 12;
			}
			
			
			m += '';
			
			
			thisDate = y+".<em>" + (m < 10 ? "0" + m : m) + "</em>";
			$(".pop_schedule00448 .nowYear").attr("in-data",y);
			$(".pop_schedule00448 .nowMonth").attr("in-data",m);
			$(".pop_schedule00448 .month span").html(thisDate);
			$(".pop_schedule00448 .calTbody").children().remove();
			
		} else if( actM == 'nextM' ){ 
			m++;
			
			if ( m > 12 ){
				y++;
				m = 1;
			}
			
			m += '';

			thisDate = y+".<em>" + (m < 10 ? "0" + m : m) + "</em>";
			$(".pop_schedule00448 .nowYear").attr("in-data",y);
			$(".pop_schedule00448 .nowMonth").attr("in-data",m);
			$(".pop_schedule00448 .month span").html(thisDate);
			$(".pop_schedule00448 .calTbody").children().remove();
			
		} else {
			
			y = date.getFullYear();
			m = date.getMonth()+1;
			thisDate = y+".<em>" + (m < 10 ? "0" + m : m) + "</em>";
			$(".pop_schedule00448 .nowYear").attr("in-data",y);
			$(".pop_schedule00448 .nowMonth").attr("in-data",m);
			$(".pop_schedule00448 .month span").html(thisDate);
			$(".pop_schedule00448 .calTbody").children().remove();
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
		    	var idDate = 1;
		        if(i == 1 && k <= theDay || dNum > lastDate) {
		            calendar += "<td> &nbsp; </td>";
		            
		        } else { 
		        
		        	if ( dNum < 10){
		        		idDate = "0" + dNum; 
		        	} else {
		        		idDate = dNum;
		        	} 
		        	
		        	//년도
		        	var yData = y.toString();
		        	
		        	//월
		            var mData = m.toString();
		        	if ( m < 10 ) {
		        			mData = "0"+mData;
		        	}
		        	
		            //일
		            var tData = idDate.toString();
		        	var schdulDate =  yData + mData + tData;
		        	
		        	
		        	var weekDay =new Date(yData,mData-1,tData);
		        	var day = weekDay.getDay();
		        	var dayClass = "";
		        	var todayClass = "";
		        	
		        	if(day == 0){
		        		dayClass = "sun";
		        	}else if(day == 6){
		        		dayClass = "sat";
		        	}
		        	if(tData == new Date().getDate() && new Date().getMonth()+1 == mData &&   new Date().getFullYear() == yData ){
		                 todayClass = "today";
		              }
		        	
		        	
		            calendar += "<td id = 'dateTd"+schdulDate+"' data-id='"+schdulDate+"' ><span  class='"+todayClass+" "+dayClass+"'>" + dNum + "</span></td>";
		            dNum++;
		        }
		    }
		    calendar += "</tr>";
		}
		
		$(".pop_schedule00448 .calTbody").append(calendar);
		selectScheduleInfo(actM,y,m);
	}
	
	//일정 데이터 콘텐츠에 호출
	function selectScheduleInfo(paraAct,paraY,paraM){
		
		var sysId    = "<c:out value="${ctx}"/>";
		var srchDate  = "";
		var month = "";
			
		if ( paraAct == "curM"){
		     month = "<c:out value="${dateMap.month}"/>";
		     
		     if ( month.length < 2){
				  month = "0"+month;		    	
		        }
				  srchDate = "<c:out value="${dateMap.year}"/>" +"/"+month;
			 
		} else {
			
			if ( paraM.length < 2){
				paraM = "0"+paraM;		    	
		    }
			
			srchDate = paraY +"/"+paraM;
		}
		
		$.ajax({
				type : "POST",
			datatype : "json",
				data : {
						srchDate : srchDate,
						   sysId : sysId 
				},
				 url : "/<c:out value="${ctx}" default="sample"/>/sv/schdulView/selectWidgSvList.do",
			 success : function(data){
			   
				var data = JSON.parse(data);
				var schList = data.list;
			   	var bgndeArr    = "";
			   	var enddeArr    = "";
			   	var enddeArr    = "";
				var viewScList  = "";
				var date = "";

			   	/*목록에 일정 생성 시작*/
			   	for ( var i = 0 ; i < schList.length ; i++){
			   		
			   		   if ( schList[i].bgnde != ""){
				   		 bgndeArr += schList[i].bgnde+",";
				   		 enddeArr += schList[i].endde+",";
					   }
			   		   
			   		  //목록에 일정 생성 
			   			date = schList[i].bgnde.substr(8).replace(new RegExp("/", "g"),".");
			   		
			   		  //목록에 일정 생성
//			   		  viewScList += "<li><a href='javascript:'><span>"+schList[i].bgnde+"</span>&nbsp;&nbsp;&nbsp;&nbsp;"+schList[i].schdulTitle+"</a></li>"
			   		  viewScList += "<li><a href='#'><span class='dt'>"+date+"</span><span class='dsc'>"+schList[i].schdulTitle+"</span></a></li>"
				}
			   	if(schList.length == 0){
			   		viewScList += "<li class='no_data'>데이터가 없습니다.</li>"
			   	}
			   	
				$(".lst ul li").remove();
			   	$(".lst ul").append(viewScList);
			   	
			   	var bgndeArrObj = bgndeArr.split(",");
			   	var enddeArrObj = enddeArr.split(",");
			   	
			    /*달력에 일정 표시 시작*/
			   	for ( var j = 0 ; j < bgndeArrObj.length ; j ++){
			   			
				      var bgndeObj = bgndeArrObj[j].substring(0,4) + bgndeArrObj[j].substring(5,7) + bgndeArrObj[j].substring(8,10);
				      var enddeObj = enddeArrObj[j].substring(0,4) + enddeArrObj[j].substring(5,7) + enddeArrObj[j].substring(8,10);
				      date = bgndeArrObj[j].substring(8,10);
					  //달력에 일정 표시
					  for ( var sc = parseInt(bgndeObj) ; sc <= parseInt(enddeObj) ; sc++ ){
						  	var date = $("#dateTd"+sc).text();
				  		    $("#dateTd"+sc).html("<a id='aChkDate"+sc+"' href='javascript:' title='"+bgndeObj+" 행사 내용 상세보기' class='event'>"+date+"</a>");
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
				
				var result = JSON.parse(result);
				var addList = result.list;
				var addHtml = "";
				
				for( idx=0 ; idx < addList.length ; idx++){
					
					//공휴일 데이터 설정
					if( addList[idx].schdulSeq == 'holiday'){
						if( addList[idx].bgnde == openDateObj ){
							
							 addHtml +="<tr>\n";
							 addHtml +="\t<th scope=\"row\">공휴일</th>\n";
							 addHtml +="\t<td class=\"ac\">"+addList[idx].schdulTitle+"</td>\n";
							 
							 var timeObj = "하루";
							 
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
							  timeObj = "하루";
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

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
 <link rel="stylesheet" href="/css/sch/ap/st/Nwagon.css" type="text/css">
 <link rel="stylesheet" href="/css/sch/co/qr/qustnr.css" type="text/css">
 <style>
.vote_box .box .vote_ques {margin-top:10px; overflow:hidden;}
.vote_box .box .vote_ques li {position:relative; padding:15px 0; border-bottom:1px dashed #b2b7c7;}
.vote_box .box .vote_ques li .ques {position:relative; min-height:20px; padding:5px 80px 5px 40px;}
.vote_box .box .vote_ques li .num {position:absolute; top:0; left:0; display:block; width:30px; height:30px; line-height:30px; color:#fff; font-family:'NanumBold'; text-align:center; border-radius:15px; background:#757e9b;}
.vote_box .box .vote_ques li .result {position:relative; margin:10px 80px 0 0; height:8px; border:1px solid #e3e8eb; background:#f5f7f8;}
.vote_box .box .vote_ques li .graph {position:absolute; top:-1px; left:0; display:block; height:8px; border:1px solid #037bc4; background:#048bdd;}
.vote_box .box .vote_ques li .parti {position:absolute; top:-5px; right:-80px; padding-left:25px; background:url('/images/sch/ap/vv/icon_vote.gif') no-repeat left 2px;}

</style>
<link rel="stylesheet" href="/css/sch/co/qr/qustnr.css" type="text/css">

<script type="text/javascript">
$(document).ready(function(){
	
	
// 	goChart();
});
function printResult() {

    var initBody = document.body.innerHTML;
    window.onbeforeprint = function(){
        document.body.innerHTML =  document.getElementById('qList').innerHTML;
    }
    window.onafterprint = function(){
        document.body.innerHTML = initBody;
    }
    window.print();    
}           

//차트
// function goChart(){
// 	var selectList = data;
// 	var chartNames = [];
//     var chartValues = [];
//     var maxArray = []; // 최대값 확인 목적
// 	var listLength = selectList.length;
// 	for (var i = 0; i < listLength; i++) {
// 		 chartNames.push(selectList[i].conectDate);
// 		 chartValues.push( [selectList[i].visitCo] ); 
// 		 maxArray.push(selectList[i].visitCo);
// 	}
			
// 	var maxValue = Math.max.apply(null, maxArray);
// 	var increment;					
			
// 	if (maxValue < 20) {
// 		increment = 1;
// 	} else if (20 < maxValue < 50) {
//     	increment = 5;
// 	} else if (50 < maxValue < 150) {
// 		increment = 10;
// 	} else {
// 		increment = 20;
// 	}
	
// 	// 차트 옵션
// 	var options = {	
// 		'legend' : {
// 		   names : chartName
// 		},
//        'dataset' : {
// 	      title  : sysNm, 
// 		 values  : chartValues,
//         colorset : ['#cc79a7'],
// 	    fields   : [sysNm],
// 		},
//  	  'chartDiv' : 'resultQnrChart',
// 	 'chartType' : 'line',
//   	 'chartSize' : {width:1000, height:300},
// 	  'maxValue' : maxValue,
// 	 'increment' : increment,
//  }	;
// 	// 차트 실행
// 	Nwagon.chart(options);
// };
</script>
<div class="post_view">
	<!-- 셀렉트table -->
	<form method="post" id="resultQustnrForm" name="resultQustnrForm">
	<input type = "hidden" id ="sysId" name="sysId" value ="<c:out value="${qrpMap.sysId}"/>"/> 
	<input type = "hidden" id ="qustnrSn" name="qustnrSn" value ="<c:out value="${qrpMap.qustnrSn}"/>"/> 
	
	<h4 class="tit1">설문 결과</h4>
	
	<div class="BD_table">
			<table>
				<caption>설문 제목, 내용을 확인할 수 있습니다.</caption>
				<colgroup>
					<col style="width: 15%;">
					<col>
				</colgroup>
				<tbody>
					<tr>
						<th scope="row"><label for="nttSj">설문제목 </label></th>
						<td><c:out value="${qestnrMap.qestnrTitle}"/></td>
					</tr>
					<tr>
						<th scope="row"><label for="nttSj">설문내용</label></th>
						<td><c:out value="${qestnrMap.qestnrCn}"/></td>
					</tr>
					<tr>
						<th scope="row">설문결과 다운</th>
						<td>
							<a href="/<c:out value='${ctx}'/>/qr/qrspns/downloadResult.do?qestnrSn=<c:out value='${qrpMap.qestnrSn}' />&sysId=<c:out value='${qrpMap.sysId}' />&qustnrSn=<c:out value='${qrpMap.qustnrSn}' />" class="btn_M btn_sky">결과 다운로드</a>
							<button type="button" onclick="javascript:printResult()" title="인쇄"  class="btn_M btn_sky"><span>인쇄</span></button>
						</td>
					</tr>
				</tbody>
			</table>
		</div>
		</form>
		<!-- 결과그래프 -->
		<div id="qList">
		<h4 class="tit1 mgt20">결과그래프</h4>
		<c:forEach var="qList" items="${qesList}" varStatus="status">
		<h6 class="tit2 mgt20"><c:out value="${qList.qesitmTitle}"/> </h6>
		<c:if test="${empty qList.qesitmTitle}">
		<div class="vote_box">
		<div class="box">
			<ul class="vote_ques">
			<li>
				
				<c:choose>
					<c:when test="${qList.qrspnsTy == 'qScore'}">
						<p class="ques"><span class="num">문항</span><c:out value="${qList.qiemTitle}"/></p>
						<p class="result">
						<c:if test="${qList.score != 0}">
							<span class="graph" style="width:<c:out value="${100*qList.score / qList.total}"/>%;"></span>
						</c:if>
						<c:if test="${qList.score == 0}">
							<span class="graph" style="width:100%;"></span>
						</c:if>
						<span class="parti"><c:out value="${qList.score}"/>점</span>
						</p><!-- //결과값이 표기 되어야 할때 -->
					</c:when>
					
					<c:otherwise>
						<p class="ques"><span class="num">문항</span><c:out value="${qList.qiemTitle}"/></p>
						<p class="result">
						<c:if test="${qList.cnt != 0}">
							<span class="graph" style="width:<c:out value="${100*qList.cnt / 100}"/>"/>%;"></span>
						</c:if>
						<c:if test="${qList.cnt == 0}">
							<span class="graph" style="width:<c:out value="${qList.cnt}"/>%;"></span>
						</c:if>
						<span class="parti"><c:out value="${qList.cnt}"/></span>
						</p><!-- //결과값이 표기 되어야 할때 -->
					</c:otherwise>
				</c:choose>
				
			</li>
			</ul>
		</div>
		</div>
		</c:if>
		</c:forEach>
		</div>
		<br><br>
		
		
		<h4 class="tit1">결과표</h4>
		<p class="mgt20"></p>
		<c:set var="QESITM_SN" value="" />
		<c:forEach var="qList" items="${qesList}" varStatus="status">
			<c:if test="${!empty qList.qesitmTitle}">
				<c:if test="${!empty QESITM_SN}">
					</tbody>
						</table>
					<p class="mgt20"></p>
				</c:if>
				<c:set var="QESITM_SN" value="${qList.qesitmSn }" />
		<div class ="BD_table">
			<table>
				<caption>설문 문항에 응답할 수 있습니다.</caption>
				<colgroup>  
				  	<col width="90%">
				  	<col width="10%">
				</colgroup>
				<tbody>	
					<tr>
						<th colspan="2" class="tb_bg al"><c:out value="${qList.qesitmTitle} "/>
						</th>
					</tr>
			</c:if>
			
			<c:if test="${qList.qrspnsTy == 'qSingle'}">
					<tr id="single">
						<td class=" "><c:out value="${qList.qiemTitle}"/>
						<%-- <c:if test = "${qList.qetcAt == 'Y'}" >&nbsp;&nbsp;
						<a href="javascript:" class ="btn_S btn_green" onClick="javascript:viewEtcInfo(${qList.qiemSn},this)" title="기타내용을 확인할 수 있습니다.">기타내용열기</a>							
						<a href="javascript:" class ="btn_S btn_dark" onClick="javascript:closeEtcInfo(${qList.qiemSn},this)" title="기타내용을 확인할 수 있습니다.">기타내용닫기</a>														
						</c:if> --%>
						</td>
						
						<td>
							<c:out value="${qList.cnt}"/>
							<c:choose>
								<c:when test="${qrpMap.qustnrFlag eq '기명'}">
										<a href="javascript:" class ="btn_S btn_green fr" onClick="javascript:viewResultMberInfo(<c:out value="${qList.qiemSn}"/>,this)" title="응답자 확인" data-id="<c:out value="${qList.qetcAt}"/>">응답자 확인</a>
										<a href="javascript:" class ="btn_S btn_dark fr common_display_none" onClick="javascript:closeResultMberInfo(<c:out value="${qList.qiemSn}"/>,this)" title="응답자 확인 닫기" >응답자 확인 닫기</a>
								
								</c:when>
								<c:otherwise>
									<c:if test = "${qList.qetcAt == 'Y'}" >&nbsp;&nbsp;
										<a href="javascript:" class ="btn_S btn_green fr" onClick="javascript:viewResultMberInfo(<c:out value="${qList.qiemSn}"/>,this)" title="응답 확인" data-id="<c:out value="${qList.qetcAt}"/>">응답 확인</a>
										<a href="javascript:" class ="btn_S btn_dark fr common_display_none" onClick="javascript:closeResultMberInfo(<c:out value="${qList.qiemSn}"/>,this)" title="응답자 확인 닫기">응답 확인 닫기</a>
									</c:if>
								</c:otherwise>
							</c:choose>
						</td>
					</tr>
			</c:if>
			<c:if test="${qList.qrspnsTy == 'qMulti'}">
					<tr>
						<td class="font_blue"><c:out value="${qList.qiemTitle}"/>
							<c:if test = "${qList.qetcAt == 'Y'}" >&nbsp;&nbsp;
								<a href="javascript:" class ="btn_S btn_green" onClick="javascript:viewEtcInfo(<c:out value="${qList.qiemSn}"/>,this)" title="기타내용을 확인할 수 있습니다.">기타내용</a>
								<a href="javascript:" class ="btn_S btn_dark" onClick="javascript:closeEtcInfo(<c:out value="${qList.qiemSn}"/>,this)" title="기타내용을 확인할 수 있습니다.">기타내용닫기</a>													
							</c:if>
						</td>
						<td> 
						   	<c:out value="${qList.cnt}"/>
						</td>
					</tr>
			</c:if>
			<c:if test="${qList.qrspnsTy == 'qScore'}">
					<tr id ="qScoreTr">
						<td class="font_blue"><c:out value="${qList.qiemTitle}"/>
						<c:if test = "${qList.qetcAt == 'Y'}" >&nbsp;&nbsp;
						<a href="javascript:" class ="btn_S btn_green" onClick="javascript:viewEtcInfo(<c:out value="${qList.qiemSn}"/>,this)" title="기타내용을 확인할 수 있습니다.">기타내용</a>
						<a href="javascript:" class ="btn_S btn_dark" onClick="javascript:closeEtcInfo(<c:out value="${qList.qiemSn}"/>,this)" title="기타내용을 확인할 수 있습니다.">기타내용닫기</a>							
						</c:if>
						</td>
						<td>
						   	<c:out value="${qList.score}"/>점
						</td>
					</tr>
			</c:if>
			
			<c:if test="${status.count eq qesListSize}">
					</tbody>
				</table>
			</div>
		
			</c:if>
	  </c:forEach>
		
		
</div>
	
	
	<div class="ar mgt10">
		<button id="cancelQusBtn" class="btn btn_dark" type="button">목록</button>
	</div>

<c:if test="${ctx eq 'apple' }">
 <form method="post" name="srchForm" id="srchForm" >
 <input type="hidden" name="sysId" value="<c:out value="${qrpMap.sysId }"/>">
 <input type="hidden" name="sysNm" value="<c:out value="${qrpMap.sysNm }"/>">
 <input type="hidden" name="pageIndex" value="<c:out value="${qrpMap.pageIndex }"/>" />
 <input type="hidden" name="beginDt" value="<c:out value="${qrpMap.beginDt }"/>" />
 <input type="hidden" name="endDt" value="<c:out value="${qrpMap.endDt }"/>" />
 <input type="hidden" name="srchTxt" value="<c:out value="${qrpMap.srchTxt }"/>" />
</form>
</c:if>

<script type="text/javascript">
		
		//목록
		$(document).on('click', '#cancelQusBtn', function(){
			
			var ctxVal = '<c:out value="${ctx}"/>';
			if( ctxVal == 'apple'){
				var forms = document.srchForm;
			    forms.action = "/apple/qs/qustnr/selectQustnrList.do";
			    forms.submit();
			}else{
				var forms = document.resultQustnrForm;
				forms.action = "/<c:out value="${ctx}"/>/qr/qrspns/selectQrspnsList.do?mi=${mi}";
			    forms.submit();
			}
		        
		});
	
		//기타내용 확인
		function viewEtcInfo(qiSn,el){
			
			   $.ajax({
					 type : "POST",
					  url : "/apple/qr/qrspns/selectQetcList.do?mi=${mi}",
			     dataType : "json",
					 data : {
						 	  qiemSn : qiSn ,
						 	  qustnrSn : $("#qustnrSn").val() 
					         },
				  success : function(data){
					  		$(".qetcViewTr"+qiSn).remove();
					  		var dataList = data;
					  		if ( dataList.length == 0){
					  			alert("입력된 기타 내용이 없습니다.");
					  		}
					  		var qEtcList = "";
					  		for( var idx=0 ; idx < dataList.length ; idx++){
								qEtcList += "    <tr class = qetcViewTr"+qiSn+">";
								var qustnrEtcObj = "";
								if( dataList[idx].qustnrEtc == null || dataList[idx].qustnrEtc == ''){
									qustnrEtcObj  = "기타";
								}else{
									qustnrEtcObj  = dataList[idx].qustnrEtc;
								}
								qEtcList += "    	<td>" + qustnrEtcObj + "</td>";
								qEtcList += "    	<td>기타내용확인</td>";
								qEtcList += "    </tr>";
					  		}
					  		 $(el).closest("tr").after(qEtcList);
					},
				    error : function(result){   
						    alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}					
				 });
			
		}
		//기타내용 닫기
		function closeEtcInfo(qiSn,el){
			$(".qetcViewTr"+qiSn).remove();
		};
	
		
		
		
		
		
		
		//해당 설문항목에 대한 응답자 확인
		function viewResultMberInfo(qiSn,el){
// 			var $qetcAt
			   $.ajax({
					 type : "POST",
					  url : "/apple/qr/qrspns/selectQiemResultMberList.do",
			     dataType : "json",
					 data : {
						 	  qiemSn : qiSn,
						 	 qustnrSn : $("#qustnrSn").val() 
					         },
				  success : function(data){
					  var dataList = data;
					  $(".resultMberListTr"+qiSn).remove();
					  if ( dataList.length == 0){
				  			alert("입력된 기타 내용이 없습니다.");
				  			return;
				  		}
					  
					  var resultMberList = "";
					  var qustnrFlag =  "<c:out value='${qrpMap.qustnrFlag}' />";
					  var qetcAt =  $(el).attr("data-id");
					  for( var idx=0 ; idx < dataList.length ; idx++){
						  resultMberList += "    <tr class = resultMberListTr"+qiSn+">";
						  	if(qetcAt == 'N'){
						  		resultMberList += "    <td colspan='2'>"+dataList[idx].qmrUsnm +"("+dataList[idx].qmrUsid+")</td>";
						  	}else if(qetcAt == 'Y'){
						  		resultMberList += "    <td colspan='2'>["+dataList[idx].qmrUsnm +"("+dataList[idx].qmrUsid+")] : "+dataList[idx].qustnrEtc+"</td>";
						  	}
						  resultMberList += "    </tr>";
					      }
					  
			  		 $(el).closest("tr").after(resultMberList); 
					 $(el).next("a").removeClass("common_display_none"); 		 
					 $(el).addClass("common_display_none"); 		 
					},
				    error : function(result){   
						    alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
					}					
				 });
			
		}
		//기타내용 닫기
		function closeResultMberInfo(qiSn,el){
			$(".resultMberListTr"+qiSn).remove();
			$(el).prev("a").removeClass("common_display_none"); 		 
		    $(el).addClass("common_display_none"); 
		};
		
</script>
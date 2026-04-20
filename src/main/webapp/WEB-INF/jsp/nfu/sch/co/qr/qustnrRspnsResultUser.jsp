<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
 <link rel="stylesheet" href="/css/sch/ap/st/Nwagon.css" type="text/css">
 <link href="/css/sch/co/na/ntt.css?v=20240903" rel="stylesheet">
 <jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
    pageContext.setAttribute("sp", " ");
</jsp:scriptlet>

<div class="tbl_type02">
	<!-- 셀렉트table -->
	<form method="post" id="resultQustnrForm" name="resultQustnrForm">
		<input type="hidden" id="sysId" name="sysId" value ="${qrpMap.sysId}">
		<input type="hidden" id="qustnrSn" name="qustnrSn" value ="${qrpMap.qustnrSn}">
		<input type="hidden" name="popupYn" value="<c:out value="${popupYn}"/>" />
		
	    <div class="BD_table">
			<table>
				<caption>설문 제목, 내용을 확인할 수 있습니다.</caption>
				<colgroup>
					<col style="width: 15%;">
					<col>
				</colgroup>
				<tbody>
					<tr>
						<th scope="row"><label for="nttSj">설문제목</label></th>
						<td class="al"><c:out value="${qestnrMap.qestnrTitle}" /></td> 
					</tr>
					<tr>
						<th scope="row"><label for="nttSj">설문안내</label></th>
						<td class="al"><c:out value="${fn:replace(fn:replace(qestnrMap.qestnrCn , lf, '<br/>'), sp, '&nbsp')}" escapeXml="false" /></td>
					</tr>
				</tbody>
			</table>
		</div>
		
		<p class="mgt20"></p>
		<c:set var="QESITM_SN" value="" />
		<c:forEach var="qList" items="${qesList}" varStatus="status">
			<c:if test="${!empty qList.qesitmTitle}">
				<c:if test="${!empty QESITM_SN}">
					</tbody>
			</table>
		</div>
		<p class="mgt20"></p>
				</c:if>
				<c:set var="QESITM_SN" value="${qList.qesitmSn }" />
		<div class ="BD_table">
			<table>
				<caption>${qList.qesitmTitle } 문항에 대한 설문 결과를 제공하는 표입니다.</caption>
				<colgroup>  
				  	<col width="70%">
				  	<%-- <col width="10%"> --%>
				</colgroup>
				<tbody>	
					<tr>
						<th colspan="2" class="tb_bg al">
							<c:out value="${qList.qesitmTitle}" /> 
						</th>
					</tr>
			</c:if>
			<c:if test="${qList.qrspnsTy == 'qSingle'}">
					<tr id="single" style="text-align:left;">
							<c:choose>
								<c:when test="${empty qList.qesitmRsn}">
									<td class=" " style="background:#f7f8fc;">${qList.qiemTitle}
									</td>								
									<td nowrap="" style="background:#f7f8fc;">
										<span style="color:red;">${qList.totalcnt}</span>명
									</td>
								</c:when>
								<c:otherwise>
									<td class=" ">${qList.qiemTitle}
										<c:if test = "${qList.qetcAt == 'Y'}" >&nbsp;&nbsp;
										<a href="javascript:" class ="btn_S btn_green" onClick="javascript:viewEtcInfo(${qList.qiemSn},this,'qSingle')" title="기타내용을 확인할 수 있습니다.">기타내용열기</a>							
										<a href="javascript:" class ="btn_S btn_dark" onClick="javascript:closeEtcInfo(${qList.qiemSn},this)" title="기타내용을 확인할 수 있습니다.">기타내용닫기</a>														
										</c:if>
									</td>
									<td nowrap="">
										<progress value="${qList.cnt}" max="${qList.totalcnt}"></progress>
										<span style="color:red;">${qList.percentcnt}</span>% (${qList.cnt}명)
									</td>
								</c:otherwise>
							</c:choose>	
					</tr>
			</c:if>
			<c:if test="${qList.qrspnsTy == 'qMulti'}">
					<tr id="multi" style="text-align:left;">
							<c:choose>
								<c:when test="${empty qList.qesitmRsn}">
									<td class="font_blue" style="background:#f7f8fc;">${qList.qiemTitle}
									</td>
									<td nowrap="" style="background:#f7f8fc;">
										<span style="color:red;">${qList.totalcnt}</span>건
									</td>
								</c:when>
								<c:otherwise>
									<td class="font_blue">${qList.qiemTitle}
										<c:if test = "${qList.qetcAt == 'Y'}" >&nbsp;&nbsp;
										<a href="javascript:" class ="btn_S btn_green" onClick="javascript:viewEtcInfo(${qList.qiemSn},this,'qMulti')" title="기타내용을 확인할 수 있습니다.">기타내용</a>
										<a href="javascript:" class ="btn_S btn_dark" onClick="javascript:closeEtcInfo(${qList.qiemSn},this)" title="기타내용을 확인할 수 있습니다.">기타내용닫기</a>													
										</c:if>
									</td>
									<td nowrap="">
										<progress value="${qList.cnt}" max="${qList.totalcnt}"></progress>
										<span style="color:red;">${qList.percentcnt}</span>% (${qList.cnt}건)
									</td>
								</c:otherwise>
							</c:choose>	
					</tr>
			</c:if>
			<c:if test="${qList.qrspnsTy == 'qScore'}">
					<tr id ="score" style="text-align:left;">
							<c:choose>
								<c:when test="${empty qList.qesitmRsn}">
									<td class="font_blue" style="background:#f7f8fc;">${qList.qiemTitle}
									</td>
									<td nowrap="" style="background:#f7f8fc;">
										<span style="color:red;">${qList.totalscore}</span>점
									</td>			
								</c:when>
								<c:otherwise>
									<td class="font_blue">${qList.qiemTitle}
										<c:if test = "${qList.qetcAt == 'Y'}" >&nbsp;&nbsp;
										<a href="javascript:" class ="btn_S btn_green" onClick="javascript:viewEtcInfo(${qList.qiemSn},this,'qScore')" title="기타내용을 확인할 수 있습니다.">기타내용</a>
										<a href="javascript:" class ="btn_S btn_dark" onClick="javascript:closeEtcInfo(${qList.qiemSn},this)" title="기타내용을 확인할 수 있습니다.">기타내용닫기</a>							
										</c:if>
									</td>
									<td nowrap="">
										<progress value="${qList.score}" max="${qList.totalscore}"></progress>
										<span style="color:red;">${qList.score}</span>점
									</td>
								</c:otherwise>
							</c:choose>							   	
					</tr>
			</c:if>
			<c:if test="${qList.qrspnsTy == 'qSubjective'}">
					<tr id ="subjective" style="text-align:left;">
						<td colspan=2 class="font_blue"">						
						<a href="javascript:" class ="btn_S btn_green" onClick="javascript:viewEtcInfo(${qList.qiemSn},this,'qSubjective')" title="주관식내용을 확인할 수 있습니다.">주관식내용</a>
						<a href="javascript:" class ="btn_S btn_dark" onClick="javascript:closeEtcInfo(${qList.qiemSn},this)" title="주관식내용을 확인할 수 있습니다.">주관식내용닫기</a>	
						</td>						
					</tr>
			</c:if>
			<c:if test="${status.count eq qesListSize}">
				</tbody>
			</table>
		</div>
			</c:if>
	  </c:forEach>
	</form>
	
	<div class="ac mgt10">
		<button id="cancelQusBtn" class ="btn btn_dark" type="button">목록</button>
	</div>
</div>

<script type="text/javascript">
		
	//목록
	$(document).on('click', '#cancelQusBtn', function(){
		var forms = document.resultQustnrForm;
		forms.action = "/<c:out value="${ctx}"/>/qr/qrspns/selectQrspnsList.do";
	    forms.submit();
	});

	//기타내용 확인
	function viewEtcInfo(qiSn,el,qTy){
		$(".qetcViewTr"+qiSn).remove();
		   $.ajax({
				 type : "POST",
				  url : "/<c:out value="${ctx}"/>/qr/qrspns/selectQetcList.do",
		     dataType : "json",
				 data : {
					 	  qiemSn : qiSn,
					 	  qustnrSn : $("#qustnrSn").val()
				         },
			  success : function(data){
				  		var dataList = data;
				  		if ( dataList.length == 0){
				  			alert("입력된 기타 내용이 없습니다.");
				  		}
				  		var qEtcList = "";
				  		for( var idx=0 ; idx < dataList.length ; idx++){
							qEtcList += "    <tr style='text-align:left;' class = qetcViewTr"+qiSn+">";
							
							if( dataList[idx].qustnrEtc != null && dataList[idx].qustnrEtc != ''){
								qEtcList += "    	<td colspan='2'>" + dataList[idx].qustnrEtc + "</td>";
							}
							
							/* if(qTy != 'qSubjective'){
								qEtcList += "    	<td>기타내용확인</td>";	
							}	 */					
							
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
	}
	
</script>
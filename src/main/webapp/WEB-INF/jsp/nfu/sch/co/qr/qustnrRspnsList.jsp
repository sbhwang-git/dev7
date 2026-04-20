<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<script src="/js/sch/calendar.js"></script>
<style>
#srchBtn {
	padding-top: 1px;
}
</style>
        
<form method="post" name="qnrRspnsListForm" id ="qnrRspnsListForm">
	<input type="hidden" name="pageIndex"  id="pageIndex"  value="<c:out value="${qrpMap.pageIndex}"/>"/>
	<input type="hidden" name="sysId"      id="sysId"      value="<c:out value="${qrpMap.sysId}"/>"/>
	<input type="hidden" name="today"      id="today"      value="<c:out value="${qrpMap.today}"/>"/>
	<input type="hidden" name="qrspnsAuth" id="qrspnsAuth" value=""/>
	<input type="hidden" name="resultAuth" id="resultAuth" value="">
	<input type="hidden" name="qestnrSn"   id="qestnrSn"   value=""/>
	<input type="hidden" name="qustnrSn"   id="qustnrSn"   value=""/>
	<input type="hidden" name="srchPaging" id="srchPaging" value="10"/>
	<input type="hidden" name="qustnrFlag" id="qustnrFlag" value=""/>
	
	<!-- <h3 class="page-title">설문응답하기</h3> -->          
	<div class="BD_Top"> 
		<fieldset class="BD_srch">
      		<div class="BD_term">
      			<strong>기간 : </strong>
       			<input name="beginDt" title="시작일" id="beginDt" type="text"maxlength="10" value="<c:out value="${qrpMap.beginDt}"/>" onkeyup="auto_date_format(event, this)" onkeypress="auto_date_format(event, this)">
				<img alt="" src="/images/org/btn_calendar.png"> ~
				<input name="endDt" title="종료일" id="endDt" type="text" maxlength="10" value="<c:out value="${qrpMap.endDt}"/>" onkeyup="auto_date_format(event, this)" onkeypress="auto_date_format(event, this)">
				<img alt="" src="/images/org/btn_calendar.png">
				<input name="srchQuTxt" id="srchQuTxt" title="검색어 입력" class="inpTerm" type="text" value="<c:out value="${qrpMap.srchQuTxt}"/>" placeholder="검색어 입력">
                <button id="srchBtn" title="조회" class="btn btn_green" onClick="javascript:goSearch();">검색</button>
			</div>
		</fieldset>
	</div>  
</form>

<!-- 셀렉트table -->      
<div class="list_tb">                   
	<table class="BD_list">
		<caption>설문조사 목록 표입니다. 번호, 설문제목, 설문시작일, 설문종료일, 설문등록자, 설문참여에 대한 정보를 제공합니다.</caption>
		<colgroup>
			<col width="10%" />
			<col width="44%" />
			<col width="12%" />
			<col width="12%" />
			<col width="12%" />
			<col width="10%" />
		</colgroup>
		<thead>
			<tr>
                <th>번호</th>
                <th>설문제목</th>
                <th>설문시작일</th>
                <th>설문종료일</th>
                <th>설문등록자</th>
                <th>설문참여</th>
            </tr>
		</thead>
		<tbody>
			<c:forEach var="qnrList" items="${qnrListPaging.list}"> 
				<tr>
					<td><c:out value="${qnrList.rsn}"/></td>
					<td class="al"><c:out value="${qnrList.qustnrTitle}"/></td>
					<td><c:out value="${qnrList.qustnrBgnde}"/></td>	
					<td><c:out value="${qnrList.qustnrEndde}"/></td>	
					<td><c:out value="${qnrList.qustnrUsnm}"/></td>	
					<td>
						<c:if test="${qnrList.currAt eq 'Y'}">
							<button class="btn btn_blue" id="qnrInfoBtn" onClick="javascript:selectQrspnsInfo('<c:out value="${qnrList.qrspnsAuth}"/>','<c:out value="${qnrList.qestnrSn}"/>','<c:out value="${qnrList.qustnrSn}"/>','<c:out value="${qnrList.qustnrFlag}"/>','<c:out value="${qnrList.resultAuth}"/>')">설문참여</button>
						</c:if>
						<c:if test="${qnrList.currAt eq 'W'}">
							<button class="btn btn_dark" id="qnrInfoBtn" onClick="alert('준비중인 설문입니다.')">설문준비</button>
						</c:if>
						<c:if test="${qnrList.currAt eq 'N'}">
							<button class="btn btn_red" id="qnrInfoBtn" onClick="javascript:selectResultInfo('<c:out value="${qnrList.qrspnsAuth}"/>','<c:out value="${qnrList.qestnrSn}"/>','<c:out value="${qnrList.qustnrSn}"/>','<c:out value="${qnrList.qustnrFlag}"/>')">결과보기</button>
						</c:if>
					</td>
				</tr>
			</c:forEach>
		</tbody>
	</table>
</div>

<!-- 페이징 -->
<c:out value="${qnrListPaging.pageTag }" escapeXml="false" />
<!-- //페이징 -->
								
<script type="text/javascript">
     	
	//검색
	function goSearch() {
		if ($("#endDt").val() < $("#beginDt").val()) {
    		alert("기간을 확인해주세요.");
    		return false;
    	} else {
    		var forms = document.qnrRspnsListForm;
	       	$("#pageIndex").val($('#srchPaging').val());
			forms.action = "/<c:out value="${ctx}"/>/qr/qrspns/selectQrspnsList.do?mi=${mi}";
			forms.submit();
    	}
	}
	
	//설문참여
	function selectQrspnsInfo(auth, qeSn, quSn, qustnrFlag){
		var forms  = document.qnrRspnsListForm;
		$("#qustnrSn").val(quSn);
		$("#qestnrSn").val(qeSn);
		$("#qrspnsAuth").val(auth);
		$("#qustnrFlag").val(qustnrFlag);
		
		forms.action = "/<c:out value="${ctx}"/>/qr/qrspns/selectQrspnsPage.do?mi=${mi}";
		forms.submit();	
	}
	
	//결과보기
	function selectResultInfo(auth, qeSn, quSn, qustnrFlag, rauth){
		var forms  = document.qnrRspnsListForm;
		$("#qustnrSn").val(quSn);
		$("#qestnrSn").val(qeSn);
		$("#qrspnsAuth").val(auth);
		$("#resultAuth").val(rauth);
		$("#qustnrFlag").val(qustnrFlag);

		forms.action = "/<c:out value="${ctx}"/>/qr/qrspns/selectQrspnsResultUser.do";
		forms.submit();	
	}
	
	function auto_date_format( e, oThis ){
	    
	    var num_arr = [ 
	        97, 98, 99, 100, 101, 102, 103, 104, 105, 96,
	        48, 49, 50, 51, 52, 53, 54, 55, 56, 57
	    ]
	    
	    var key_code = ( e.which ) ? e.which : e.keyCode;
	    if( num_arr.indexOf( Number( key_code ) ) != -1 ){
	    
	        var len = oThis.value.length;
	        if( len == 4 ) oThis.value += "/";
	        if( len == 7 ) oThis.value += "/";
	    
	    }
	    
	}
	
</script>

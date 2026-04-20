<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<link href="/css/sch/com/jquery/select2.css" rel="stylesheet" />
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>
<script type="text/javascript" src="/js/sch/calendar.js"></script>
<script src="/js/sch/select2.js"></script>
<style>
.btnSearch {
    position: absolute;
    right: 0;
    top: 0;
    width: 30px;
    height: 28px;
    font-size: 0;
    background: url(/images/sch/ap/btnSrch.gif) no-repeat;
}
</style>
<script type="text/javascript">

$(function () {
	$("#selectexprnMain").click(function () {
		$("#exprnForm").attr("action","/apple/el/exprn/selectExprnList.do").submit();
	});
	
	$(".updateReqstAt").click(function () {
		var reqstAt = $(this).attr("data-id");
		var nmprSn = $(this).attr("data-sn");
		var exprnSn = $("#exprnSn").val();
		var msg =  "";
		
		if(reqstAt =="Y"){
			msg = "승인";
		}else if(reqstAt =="N"){
			msg = "승인취소";
		}else{
			msg = "삭제";
		}
		
		if(!confirm(msg+" 하시겠습니까?")) return;
		
		$.ajax({
			url : "/apple/el/exprn/updateReqstAtInfo.do", 
	     	type: 'post',
	     	dataType: "json",
	     	data: {
	     		reqstAt : reqstAt,
	     		nmprSn : nmprSn,
	     		exprnSn : exprnSn,
	     	},
	         success: function(data) {
	        	 var result = data.result;
	        	 if(result =="N"){
	        		 alert("정원초과로 해당일자는 승인이 불가합니다");
	        	 }else if(result="Y"){
		         	if(data.cnt > 0){
		         		alert(msg+" 완료되었습니다.");
	    	     		$("#exprnForm").attr("action","/apple/el/exprn/selectExprnInfo.do").submit();
		         	}else{
		         		alert("오류가 발생하였습니다.\n 관리자에게 문의바랍니다.");
	    	     	}
	        	 }else{
	        			alert("오류가 발생하였습니다.\n 관리자에게 문의바랍니다.");
	        	 }
	        },
	     	error: function() {
				alert("오류가 발생하였습니다.관리자에게 문의바랍니다.");
	        }
		})
		
		
		
	})
	
})

function goSearch() {
	$("#exprnForm").attr("action","/apple/el/exprn/selectExprnInfo.do").submit();
}
</script>
 
<form name="exprnForm" id="exprnForm"  method="post">
<h4 class="tit1 mgt30">체험 학습 조회</h4>
<input type="hidden" name="sysId" value="<c:out value="${getMap.sysId}"/>">
<input type="hidden" name="exprnSn" id="exprnSn"  value="<c:out value="${exprnInfo.exprnSn}"/>">
<table class="detail_tb">
	<colgroup>
		<col style="width: 10%">
		<col style="width: 90%">
	</colgroup>
	<tbody>
		<tr>
			<th scope="row">체험종류/명</th>
			<td class="font_b">${exprnInfo.exprnSj }</td>
		</tr>
		<tr class="imgFile">
				<th scope="row">체험활동 이미지 </th>
				
		<c:if test="${exprnInfo.filePath ne null}">
				<td><img src="${exprnInfo.filePath }" style="width:30%; height:300px;"></td>
				</c:if>
			</tr>
		<tr>
			<th scope="row">체험이용안내 및 설명</th>
			<td>
				<c:out value="${exprnInfo.exprnCn }" escapeXml="false"/>
			</td>
		</tr>		
		<tr>
			<th scope="row">신청가능인원</th>
			<td class="font_b"><c:out value="${exprnInfo.exprnNmpr }" />명</td>
		</tr>
		<tr>
			<th scope="row">신청권한</th>
			<td class="font_b">
				<c:set var="exprnAuthor" value=",${exprnInfo.exprnAuthor}," />
	                  <c:if test="${fn:indexOf(exprnAuthor,',common=0,') > -1}">전체
	                  </c:if>
	                  <c:if test="${fn:indexOf(exprnAuthor,',common=5,') > -1}">학생
	                  </c:if>
	                  <c:if test="${fn:indexOf(exprnAuthor,',common=6,') > -1}">학부모
	                  </c:if>	                  
	                  <c:if test="${fn:indexOf(exprnAuthor,',common=8,') > -1}">교사
	                  </c:if>	                  	
	                  <c:if test="${fn:indexOf(exprnAuthor,',common=3,') > -1}">직원
	                  </c:if>
	                  <c:if test="${fn:indexOf(exprnAuthor,',common=2,') > -1}">일반
	                  </c:if>
			</td>
		</tr>
		<tr>
			<th scope="row">신청대상설명</th>
			<td class="font_b"><c:out value="${exprnInfo.exprnTrget }" /></td>
		</tr>
		<tr >
			<th scope="row">신청기간</th>
			<td class="font_b">
				${exprnInfo.reqstBgnde} ${exprnInfo.reqstBgndeTime } ~ ${exprnInfo.reqstEndde} ${exprnInfo.reqstEnddeTime }
				
			</td>
		</tr>
		
		<tr >
			<th scope="row">운영기간</th>
			<td class="font_b">
				${exprnInfo.operBgnde} ~ ${exprnInfo.operEndde}
				
			</td>
		</tr>
		
		<tr >
			<th scope="row">운영시간</th>
			<td class="font_b">
				${exprnInfo.operBgndeTime } ~ ${exprnInfo.operEnddeTime }
			</td>
		</tr>
		<tr>
			<th>운영요일</th>
			<td>
				<c:if test="${fn:indexOf(exprnInfo.operDay, '2')> -1 }">월 </c:if>
				<c:if test="${fn:indexOf(exprnInfo.operDay, '3')> -1 }">화 </c:if>
				<c:if test="${fn:indexOf(exprnInfo.operDay, '4')> -1 }">수 </c:if>
				<c:if test="${fn:indexOf(exprnInfo.operDay, '5')> -1 }">목 </c:if>
				<c:if test="${fn:indexOf(exprnInfo.operDay, '6')> -1 }">금 </c:if>
				<c:if test="${fn:indexOf(exprnInfo.operDay, '7')> -1 }">토 </c:if>
				<c:if test="${fn:indexOf(exprnInfo.operDay, '1')> -1 }">일 </c:if>
			</td>
		</tr>
		
		<tr>
			<th> 예약일전 신청 가능일 </th>
			<td >
			<c:if test="${exprnInfo.reqstYnDate eq '0' }">
				예약일 하루전까지 접수가능
			</c:if>
			<c:if test="${exprnInfo.reqstYnDate ne '0' }">
				예약일 ${exprnInfo.reqstYnDate }일 이전부터 예약가능
			</c:if>
			
			</td>
			
		</tr>
		<tr>
			<th> 예약일전 취소 가능일 </th>
			<td >
			<c:if test="${exprnInfo.reqstCancelDate eq '0' }">
				당일 취소가능
			</c:if>
			<c:if test="${exprnInfo.reqstCancelDate ne '0' }">
				예약일 ${exprnInfo.reqstCancelDate }일 전까지 취소가능
			</c:if>
			
			</td>
		</tr>
		<tr >
			<th scope="row">사용여부</th>
			<td class="font_b">
			<c:if test="${exprnInfo.useAt eq 'Y' }"> 사용 </c:if>
			<c:if test="${exprnInfo.useAt eq 'N' }"> 미사용 </c:if>
			</td>
		</tr>
				
	</tbody>
</table>


<h6 class="tit2 mgt20">신청 리스트</h6>
<div class="top_box">
	<section class="boardTop">
		<p class="board-total">
			<span>전체 <strong class="pc_blue">${reqstPagingList.totalCo } </strong>건</span>
			<span><strong><c:out value="${reqstPagingList.currPage}"/>/<c:out value="${reqstPagingList.totalPage}"/></strong>페이지</span>
			&nbsp;&nbsp;
			<select name="pageIndex" id="pageIndex" title="페이지 목록 수를 선택해주세요.">
				<option value="10" title="10" <c:if test="${getMap.pageIndex eq '10' }">selected</c:if>>10건</option>
				<option value="20" title="20" <c:if test="${getMap.pageIndex eq '20' }">selected</c:if>>20건</option>
				<option value="30" title="30" <c:if test="${getMap.pageIndex eq '30' }">selected</c:if>>30건</option>
				<option value="40" title="40" <c:if test="${getMap.pageIndex eq '40' }">selected</c:if>>40건</option>
				<option value="50" title="50" <c:if test="${getMap.pageIndex eq '50' }">selected</c:if>>50건</option>
			</select>
			
			&nbsp;&nbsp;<span>승인여부</span>
			<select name="comfmTy" id="comfmTy" >
				<option value="" title="" >선택</option>
				<option value="Y" title="승인완료" <c:if test="${getMap.comfmTy eq 'Y' }">selected</c:if> >승인완료</option>
				<option value="N" title="승인대기" <c:if test="${getMap.comfmTy eq 'N' }">selected</c:if>>승인대기</option>
			</select>
			&nbsp;&nbsp;
			<span>예약일자</span>
			<input name="bgnde" id="beginDt" title="시작일" type="text" maxlength="10" value="${getMap.bgnde }"  readonly >
		 	<img alt="" src="/images/sch/btn_calendar.png"> ~
		 	<input name="endde" id="endDt" title="종료일" type="text" maxlength="10" value="${getMap.endde }" readonly="readonly" >
		 	<img alt="" src="/images/sch/btn_calendar.png">&nbsp;&nbsp;
			<input type="text" class="txt" name="srchTxt" id="srchTxt" title="검색어 입력" value="${getMap.srchTxt }" placeholder="신청자명,아이디" style=" margin-right: 30px;">
			<button type="button" onclick="javascript:goSearch()" title="검색" class="btnSearch">검색</button>
		</p>
	</section>						
</div>

<table class="basic_tb mgt20">
	<colgroup>
		<col style="width: 10%">
		<col style="width: 10%">
		<col style="width: 10%">
		<col style="width: 10%">
		<col style="width: 10%">
		<col style="width: 10%">
		<col style="width: 10%">
		<col style="width: 10%">
		<col style="width: 10%">
		
	</colgroup>
	<thead>
		<tr>
			<th scope="col">신청자아이디</th>
			<th scope="col">신청자이름</th>
			<th scope="col">예약일자</th>
			<th scope="col">연락처</th>
			<th scope="col">이메일</th>
			<th scope="col">신청일</th>
			<th scope="col">비고</th>
			<th scope="col">신청상태</th>
			<th></th>
			
		</tr>
	</thead>
	<tbody>
		<c:forEach items="${reqstPagingList.list }" var="reqstList">
			<tr>
				<td class="ac">${reqstList.reqstId }</td>
				<td class="ac">${reqstList.reqstNm }</td>
				<td class="ac">${reqstList.reqstDt }</td>
				<td class="ac">${reqstList.reqstPhone }</td>
				<td class="ac">${reqstList.reqstEmail }</td>
				<td class="ac">${reqstList.regDt }</td>
				<td class="ac">${reqstList.reqstEtc }</td>
				<td class="ac">
				<c:if test="${reqstList.reqstAt eq 'Y'}"> 승인 </c:if>
				<c:if test="${reqstList.reqstAt eq 'C'}">신청 취소 </c:if>
				<c:if test="${reqstList.reqstAt eq 'N'}">승인대기 </c:if>
				
				</td>
				<td class="ac">
				<c:if test="${reqstList.reqstAt eq 'N' }">
					<button type="button" class="btn_S btn_green updateReqstAt" data-sn="${reqstList.nmprSn }" data-id="Y" >승인처리</button>
				</c:if>
				<c:if test="${reqstList.reqstAt eq 'Y' }">
					<button type="button" class="btn_S btn_yellow updateReqstAt" data-sn="${reqstList.nmprSn }" data-id="N" >승인취소</button>
				</c:if>
				<c:if test="${reqstList.reqstAt ne 'C'}">
				<button type="button" class="btn_S btn_red updateReqstAt" data-sn="${reqstList.nmprSn }" data-id="D" >삭제</button>
				</c:if>
				</td>
			</tr>
		</c:forEach> 
	</tbody>
</table>
</form>
<c:out value="${reqstPagingList.pageTag}" escapeXml="false"/>
<div class="ar mgt10">
	<button class="btn btn_dark " id="selectexprnMain" type="button" title="목록">목록</button>
</div>
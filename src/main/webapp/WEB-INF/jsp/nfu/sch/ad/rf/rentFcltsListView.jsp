<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<% String mi = (String) request.getAttribute("currMenuId"); %>
<style>
.srchBtn { position:absolute; right:0; top:0; width:30px; height:28px; font-size:0; background:url('/images/sch/ap/btnSrch.gif') no-repeat;}
</style>
<script type="text/javascript">
function goManage() {
	$('#selectRentForm').attr('action','/apple/rf/rentfclts/rentFcltsManage.do').submit();
}

function goSearch() {
	$('#selectRentForm').attr('action','/apple/rf/rentfclts/rentFcltsListView.do').submit();
}
</script>
 
<form name="selectRentForm" id="selectRentForm" method="post">
<h4 class="tit1 mgt30">시설물 정보</h4>
<input type="hidden" name="sys_id" id="sys_id" value="<c:out value="${Map.sys_id}"/>">
<input type="hidden" name="fclts_seq" id="fclts_seq" value="<c:out value="${Map.fclts_seq}"/>">
<input type="hidden" name="fclts_rent_seq" id="fcltsRentSeq" value="">
<input type="hidden" name="confmAt" id="confmAt" value="">

<table class="detail_tb">
	<colgroup>
		<col style="width: 20%">
		<col style="width: 80%">
	</colgroup>
	<tbody>
		<tr>
			<th scope="row">시설명</th>
			<td class="font_b"><c:out value="${fcltsInfo.fcltsNm}"/></td>
		</tr>
		<tr>
			<th scope="row">운영시간</th>
			<td class="font_b">${fcltsInfo.wkdyBgntm} ~ ${fcltsInfo.wkdyEndtm}</td>
		</tr>
		<tr>
			<th scope="row">운영요일</th>
			<td class="font_b"><c:out value="${fcltsInfo.reqstDay}"/></td>			
		</tr>
		<tr>
			<th scope="row">수용인원</th>
			<td class="font_b"><c:out value="${fcltsInfo.aceptncNmpr}"/>명</td>			
		</tr>
			<tr>
				<th scope="row">신청권한</th>
				<td class="font_b">
					<c:set var="reqstAuthor" value=",${fcltsInfo.reqstAuthor}," />
					<input type="checkbox" name="reqstAuthor" value="common=0" <c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">checked</c:if> title="전체" disabled="disabled" />&nbsp;전체&nbsp;&nbsp;&nbsp;&nbsp;
					<input type="checkbox" name="reqstAuthor" value="common=5" <c:if test="${fn:indexOf(reqstAuthor,',common=5,') > -1}">checked</c:if> 
					<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">checked</c:if> title="학생" disabled="disabled" />&nbsp;학생&nbsp;&nbsp;&nbsp;&nbsp;
					<input type="checkbox" name="reqstAuthor" value="common=6" <c:if test="${fn:indexOf(reqstAuthor,',common=6,') > -1}">checked</c:if> 
					<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">checked</c:if> title="학부모" disabled="disabled" />&nbsp;학부모&nbsp;&nbsp;&nbsp;&nbsp;
					<input type="checkbox" name="reqstAuthor" value="common=8" <c:if test="${fn:indexOf(reqstAuthor,',common=8,') > -1}">checked</c:if> 
					<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">checked</c:if> title="교사" disabled="disabled" />&nbsp;교사&nbsp;&nbsp;&nbsp;&nbsp;
					<input type="checkbox" name="reqstAuthor" value="common=3" <c:if test="${fn:indexOf(reqstAuthor,',common=3,') > -1}">checked</c:if> 
					<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">checked</c:if> title="직원" disabled="disabled" />&nbsp;직원&nbsp;&nbsp;&nbsp;&nbsp;
					<input type="checkbox" name="reqstAuthor" value="common=2" <c:if test="${fn:indexOf(reqstAuthor,',common=2,') > -1}">checked</c:if> 
					<c:if test="${fn:indexOf(reqstAuthor,',common=0,') > -1}">checked</c:if> title="일반" disabled="disabled" />&nbsp;일반&nbsp;&nbsp;&nbsp;&nbsp;
	</tbody>
</table>


<br/>
<h6 class="tit2 mgt20">신청 리스트</h6>
<div class="top_box">
	<section class="boardTop">
		<p class="board-total">
			<span>전체 <strong class="pc_blue"><c:out value="${rentMberListPaing.totalCoComma}"/> </strong>건</span>
			<span class="mgl10"><strong class="pc_blue"><c:out value="${rentMberListPaing.currPage}"/></strong>/<c:out value="${rentMberListPaing.totalPage}"/> 페이지</span>
			&nbsp;&nbsp;
			<select name="pageIndex" id="pageIndex" class="" title="페이지 목록 수를 선택해주세요.">
				<option value=10 title="10" <c:if test="${Map.pageIndex eq '10' }">selected</c:if>>10건</option>
				<option value=20 title="20" <c:if test="${Map.pageIndex eq '20' }">selected</c:if>>20건</option>
				<option value=30 title="30" <c:if test="${Map.pageIndex eq '30' }">selected</c:if>>30건</option>
				<option value=40 title="40" <c:if test="${Map.pageIndex eq '40' }">selected</c:if>>40건</option>
				<option value=50 title="50" <c:if test="${Map.pageIndex eq '50' }">selected</c:if>>50건</option>
			</select>
			
			&nbsp;&nbsp;<span>승인여부</span>
			<select name="comfmTy" id="comfmTy" class="" >
				<option value="" title="" <c:if test="${Map.comfmTy eq null }">selected</c:if>>선택</option>
				<option value="Y" title="승인완료" <c:if test="${Map.comfmTy eq 'Y' }">selected</c:if>>승인완료</option>
				<option value="N" title="승인대기" <c:if test="${Map.comfmTy eq 'N' }">selected</c:if>>승인대기</option>
			
			</select>
			&nbsp;&nbsp;
			<span>예약일시</span>
			<input name="beginDt" id="beginDt"  title="시작일" type="text" maxlength="10" value="${Map.beginDt}" readonly>
		 	<img alt="" src="/images/sch/btn_calendar.png"> ~
		 	<input name="endDt" id="endDt" title="종료일"  type="text" maxlength="10" value="<c:out value="${Map.endDt}"/>" readonly>
		 	<img alt="" src="/images/sch/btn_calendar.png">&nbsp;&nbsp;
			<input type="text" class="txt" name="srchTxtCntnts" id="srchTxtCntnts" title="검색어 입력" value="<c:out value="${Map.srchTxtCntnts}"/>" placeholder="신청자,소속,입력" style=" margin-right: 30px;">
			<button type="button" onclick="javascript:goSearch()" title="검색" class="btn btn_green srchBtn">검색</button>
		</p>
	</section>						
</div>
<table class="basic_tb mgt20">
	<colgroup>
		<col style="width: 5%">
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
			<th scope="col"></th>
			<th scope="col">신청자</th>
			<th scope="col">소속</th>
			<th scope="col">예약일시</th>
			<th scope="col">참석인원</th>
			<th scope="col">이용목적</th>
			<th scope="col">신청일</th>
			<th scope="col">비고</th>
			<th scope="col">신청상태</th>
			
		</tr>
	</thead>
	<tbody>
		<c:forEach items="${rentMberListPaing.list}" var="rentList" varStatus="status">
			<tr class="ac">
				<th scope="row"><c:out value="${status.index + 1}"/></th>
				<td><c:if test="${rentList.regId ne 't_9900' }">
				<c:out value="${rentList.rentTitle}"/>
					<c:out value="(${rentList.regId})"/>
					</c:if>
				</td>
				<td>
				<c:out value="${rentList.rentDept}"/>
				</td>
				<td>
				<c:out value="${rentList.bgnde}"/> &nbsp;&nbsp;${rentList.bgndeTime } ~ ${rentList.enddeTime }
				</td>
				<td>
				<c:out value="${rentList.rentNmpr}"/>명
				</td>
				<td>
				<c:out value="${rentList.rentCn}"/>
				</td>
				<td>
				<fmt:formatDate value="${rentList.regDt}" pattern="YYYY/MM/dd HH:mm"/>
				<td>
				<c:out value="${rentList.rentRm}"/>
				</td>
				<td>
					<c:if test="${rentList.confmAt eq 'Y'}">승인완료 &nbsp;&nbsp; <button class="btn_S btn_yellow updateConfm" data-nm="N" data-id="${rentList.fcltsRentSeq}">승인취소</button> </c:if>
					<c:if test="${rentList.confmAt eq 'N'}">승인대기 &nbsp;&nbsp;<button class="btn_S btn_blue updateConfm" data-nm="Y" data-id="${rentList.fcltsRentSeq}">승인</button> </c:if>
					<button class="btn_S btn_red delRent" data-nm="N" data-id="${rentList.fcltsRentSeq}">삭제</button> 
				</td>
			</tr>
		</c:forEach>
	</tbody>
</table>
</form>
<c:out value="${rentMberListPaing.pageTag }" escapeXml="false"/>

<div class="ar mgt10">
	<button class="btn btn_dark" onclick="javascript:goManage();" type="button" title="목록">목록</button>
</div>
<script>
$(function () {
	
	
	$(".delRent").click(function () {
		var seq = $(this).attr("data-id");
		$("#fcltsRentSeq").val(seq);
		var data = $("#selectRentForm").serialize();
		if(!confirm("예약을 취소하시겠습니까?"))return;
		//입력
		$.ajax({
			type: "POST",
			datatype:"json",
			data: data,
			url: "/<c:out value="${Map.sys_id}"/>/rf/rentfclts/deleteRentFcltsInfo.do",
			success:function(result){ 
				if(result == 1){
					alert("삭제되었습니다.");
				   	$('#selectRentForm').attr('action',"/apple/rf/rentfclts/rentFcltsListView.do").submit();	
				}else{
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}
	   		},error : function(result){   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");	
			}		
		});
	});
	
	
	//신청 취소
 	$(".updateConfm").click(function () {
 		var fcltsRentSeq = $(this).attr("data-id");
 		var confmAt = $(this).attr("data-nm");
 		$('#fcltsRentSeq').val(fcltsRentSeq);
 		$('#confmAt').val(confmAt);
 		var msg = "";
 		if(confmAt == 'Y'){
 			msg="예약 승인을 하시겠습니까?";
 		}else{
 			msg="승인을 취소하시겠습니까?";
 		}
 		if(!confirm(msg))return;
 		
 		$("#selectRentForm").ajaxSubmit({
 			type: "POST",
 			datatype:"json",
 			url: "/apple/rf/rentfclts/updateRentConfm.do",
 			success:function(data){ 
 				if(data !=0){
 					alert("완료되었습니다.");
 				   	$('#selectRentForm').attr('action',"/apple/rf/rentfclts/rentFcltsListView.do").submit();		
 				}else{
 					alert("오류가 발생하였습니다.\n관리자에게 문의 바랍니다.");
 				}
 			},error : function(data) {
 				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
 			}	
 		});

 		});

});


</script>
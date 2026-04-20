<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<style type="text/css">
.basic_tb {width:100%; border:1px solid #cdd2d9; border-top:3px solid #405467; font-family:"Nanum"; font-size:13px; letter-spacing:-1px;}
.basic_tb th { font-size:14px; background:#f5f5f5; font-family:"NanumBold"}
.basic_tb th, 
.basic_tb td { color:#222; padding:10px 15px; border:1px solid #cdd2d9}
.basic_tb td { font-size:13px; font-family:"Nanum";}
</style>
<script>
// 취소
function reqstDelete(id, time){
	if (time == "N") {
		alert("신청기간이 만료되었습니다.");
		return;
	}
	
	var userInfo = "<c:out value="${userInfo}"/>";
	
	if (userInfo == "N") {
		alert("로그인 후 취소해주세요.");
		return;
	}
	
	if (!confirm("취소하시겠습니까?"))
		return;	
	
	$("input[name='nmprNo']").val(id);
	var nmprNo = id;
	$.ajax({
		type : "post",
		url : "/<c:out value='${ctx}'/>/rm/reqst/deleteReqstMberInfo.do",
		data : {
			nmprNo : nmprNo
		},
		dataType : "json",
		success : function(data){
			if (data > 0) {
				alert("취소되었습니다.");
			} else {
				alert("취소에 실패하였습니다.");
			}
			
			location.href = "/<c:out value='${ctx}'/>/rm/reqst/main.do?mi=<c:out value="${currMenuId}"/>";
		},
		error : function(data){
			alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
		}			
	});
}
</script>

<h6 class="tit2 mgt20">신청 리스트</h6>
<table class="basic_tb mgt20">
	<colgroup>
		<col style="width: 6%">
		<col style="width: *%">
		<col style="width: 13%">
		<col style="width: 8%">
		<col style="width: 10%">
		<col style="width: 11%">
		<col style="width: 16%">
		<col style="width: 11%">
	</colgroup>
	<thead>
		<tr>
			<th></th>
			<th>신청제목</th>
			<th>신청대상</th>
			<th>정원</th>
			<th>신청자 이름</th>
			<th>신청자 연락처(휴대폰)</th>
			<th>신청일시</th>
			<th>상태</th>
		</tr>
	</thead>
	<tbody>
		<c:set var="currIdx" value="${reqstListPaging.maxIdx}" />
		<c:forEach items="${reqstListPaging.list}" var="reqstList" varStatus="status">
			<tr class="ac">
				<th scope="row"><c:out value="${currIdx}"/></th>
				<td><c:out value="${reqstList.reqstSj}"/></td>
				<td><c:out value="${reqstList.reqstTrget}"/></td>
				<td><c:out value="${reqstList.nowReqstNmpr}"/>/<c:out value="${reqstList.reqstNmpr}"/></td>
				<td><c:out value="${reqstList.reqstUsnm}"/></td>
				<td><c:out value="${reqstList.reqstPhone}"/></td>
				<td><c:out value="${reqstList.reqstDt}"/></td>
				<td>
					<c:if test="${reqstList.reqstAt eq 'Y'}">신청완료
					<c:choose>
						<c:when test="${reqstList.timeCheck eq 'Y' }">
							<button class="btn_S btn_red" onclick="javascript:reqstDelete('<c:out value="${reqstList.nmprNo}"/>', '<c:out value="${reqstList.timeCheck}"/>'); return;" type="button" title="취소">취소</button>
						</c:when>
						<c:otherwise>
							마감
						</c:otherwise>
					</c:choose>
					</c:if>
					<c:if test="${reqstList.reqstAt eq 'N'}">신청취소</c:if>
				</td>
			</tr>
			<c:set var="currIdx" value="${currIdx-1}" />
		</c:forEach>
	</tbody>
</table>

<c:out value="${reqstListPaging.pageTag}" escapeXml="false"/>

<div class="ar mgt10">
	<button class="btn btn_dark" onclick="location.href='/<c:out value="${ctx}"/>/rm/reqst/main.do?mi=<c:out value="${currMenuId}"/>'" type="button" title="목록">목록</button>
</div>
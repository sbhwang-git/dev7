<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<script>
$(document).ready(function(){
	$('#pageTitle').text("회원정보");
	$('#subContent h1').text("회원정보");
	$('#subContent p strong ').text("회원관리");
});
</script>

<div class="post_view">
	<!-- 테이블 가로값이 넓을때 post_view 로 감싸주세요! -->
	<form method="post" name="chMberInfoForm" id="chMberInfoForm">
	<c:set var="clas" value="${ssId }_SSclasHmpgInfo_${clasHmpgId}" />             
	<input type="hidden" id = "srchClasYear" name="srchClasYear" value="<c:out value="${sessionScope[clas].clasYear }"/>" />
    <input type="hidden" id = "clasHmpgId" name="clasHmpgId" value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />
    <input type="hidden" id = "nonClasMber" value="<c:out value="${nonClasMber }"/>" />
		
	<!-- 셀렉트table -->
	<div class="BD_list">
	<table class="detail_tb">
		<colgroup>
			<col style="width: 20%">
			<col style="width: 80%">
		</colgroup>						
		<tbody>
			<tr>									
				<th scope="row">아이디</th>
				<td><c:out value="${mberInfo.mberId}"/></td>
			</tr>
			<tr>
				<th scope="row">이름</th>
				<td><c:out value="${mberInfo.mberNm}"/></td>
			</tr>
<%-- 			<tr>									
				<th>전화번호</th>
				<td><c:out value="${mberInfo.mbtlnum}"/></td>
			</tr>
			<tr>
				<th>이메일</th>
				<td><c:out value="${mberInfo.email}"/></td>
			</tr> --%>
			<!-- 회원구분 -->
			<tr>
				<th scope="row">회원구분</th>
				<td>
					<c:choose>
						<c:when test="${mberInfo.mberTy eq '2'}">
						일반
						</c:when>
						<c:when test="${mberInfo.mberTy eq '3'}">
						직원
						</c:when>
						<c:when test="${mberInfo.mberTy eq '5'}">
						학생
						</c:when>
						<c:when test="${mberInfo.mberTy eq '6'}">
						학부모
						</c:when>
						<c:when test="${mberInfo.mberTy eq '7'}">
						졸업생
						</c:when>
						<c:when test="${mberInfo.mberTy eq '8'}">
						교사
						</c:when>
					</c:choose>
				</td>
			</tr>
			<c:if test="${mberInfo.mberTy eq '6' && not empty chldrnList}">
			<!-- 자녀목록 -->
			<tr>
				<th scope="row">나의 자녀</th>
				<td>
					<span>
						<c:forEach var="chldrnList" items="${chldrnList }" varStatus="status">
							<c:if test="${status.count gt 1}"><c:set var="rest" value=", " /></c:if>
							<c:out value="${rest}"/><c:out value="${chldrnList.chldrnNm}"/>(<c:out value="${chldrnList.stdnprntChldrnId}"/>)
						</c:forEach>
					</span>
				</td>
			</tr>
			</c:if>
			<c:if test="${empty nonClasMber }">
				<tr>
					<th>승인여부</th>
					<td>
				 	 <c:if test="${mberInfo.clasConfmAt eq 'Y' }">승인완료</c:if>
					 <c:if test="${mberInfo.clasConfmAt eq 'N' }">승인대기</c:if>
					</td>
				</tr>
				<tr>									
					<th>승인자</th>
					<td><c:out value="${mberInfo.clasConfmUsnm}"/></td>
				</tr>
				<tr>
					<th>승인자 ID</th>
					<td><c:out value="${mberInfo.clasConfmUsid}"/></td>
				</tr>
				<tr>									
					<th>승인일</th>
					<td><c:out value="${mberInfo.clasConfmDt}"/></td>
				</tr>
			</c:if>
		</tbody>
	</table>
	</div>
	</form>								
	<!-- //셀렉트table -->
	<div class="ar mgt10">
		<button class="btn btn_dark" type="button" id="backBtn">돌아가기</button>
	</div>									
</div>

<script type="text/javascript">

//돌아가기
$(document).on('click','#backBtn',function(){
	var nonClasMber = $("#nonClasMber").val();
	if ( nonClasMber == "Y" ) {
		$('#chMberInfoForm').attr('action','/<c:out value="${ctx}"/>/cv/clashmpg/selectNoChMberList.do').submit();	
	} else {
		$('#chMberInfoForm').attr('action','/<c:out value="${ctx}"/>/cv/clashmpg/selectChMberList.do').submit();	
	}
	
});
	
</script>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:choose>
	<c:when test="${param.tabTy eq '1'}">
		<c:set var="schTabUrl" value="/${ctx}/sb/sbscrb/selectSbscrbInfo.do" />
	</c:when>
	<c:when test="${param.tabTy eq '2'}">
		<c:set var="schTabUrl" value="/${ctx}/mp/ntt/selectMyNttList.do" />
	</c:when>
	<%-- <c:when test="${param.tabTy eq '3'}">
		<c:set var="schTabUrl" value="/${ctx}/mp/menu/selectMenuScrpList.do" />
	</c:when> --%>
	<c:when test="${param.tabTy eq '4'}">
		<c:set var="schTabUrl" value="/${ctx}/mp/ntt/selectNttScrpList.do" />
	</c:when>
	<c:when test="${param.tabTy eq '5'}">
		<c:set var="schTabUrl" value="/${ctx}/mp/ntt/selectMyAnswerList.do" />
	</c:when>
	<c:when test="${param.tabTy eq '6'}">
		<c:set var="schTabUrl" value="/${ctx}/mp/selectMyRsvList.do" />
	</c:when>
	<c:when test="${param.tabTy eq '7'}">
		<c:set var="schTabUrl" value="/${ctx}/mg/mssage/mssageListPage.do" />
	</c:when>
</c:choose>

<c:choose>
	<c:when test="${ctx eq 'dreameon'}">  
		<div class="tab_st1">
			<ul>
				<li<c:if test="${empty param.tabTy || param.tabTy eq '1'}"> class="on"</c:if>><a href="/${ctx}/sb/sbscrb/selectSbscrbInfo.do"<c:if test="${param.tabTy eq '1'}"> title="선택된 페이지"</c:if>>회원정보</a></li>
				<li<c:if test="${param.tabTy eq '2'}"> class="on"</c:if>><a href="/${ctx}/mp/ntt/selectMyNttList.do"<c:if test="${param.tabTy eq '2'}"> title="선택된 페이지"</c:if>>나의 게시물</a></li>
				<%-- <li<c:if test="${param.tabTy eq '3'}"> class="on"</c:if>><a href="/${ctx}/mp/menu/selectMenuScrpList.do"<c:if test="${param.tabTy eq '3'}"> title="선택된 페이지"</c:if>>스크랩 메뉴</a></li> --%>
				<li<c:if test="${param.tabTy eq '4'}"> class="on"</c:if>><a href="/${ctx}/mp/ntt/selectNttScrpList.do"<c:if test="${param.tabTy eq '4'}"> title="선택된 페이지"</c:if>>스크랩 게시물</a></li>
				<li<c:if test="${param.tabTy eq '5'}"> class="on"</c:if>><a href="/${ctx}/mp/ntt/selectMyAnswerList.do"<c:if test="${param.tabTy eq '5'}"> title="선택된 페이지"</c:if>>나의 댓글</a></li>
				<li<c:if test="${param.tabTy eq '6'}"> class="on"</c:if>><a href="/${ctx}/mp/selectMyRsvList.do"<c:if test="${param.tabTy eq '6'}"> title="선택된 페이지"</c:if>>나의 예약 내역</a></li>
				<li><a href="/${ctx}/na/ntt/selectNttList.do?bbsId=6000021">묻고답하기</a></li>
				<li<c:if test="${param.tabTy eq '7'}"> class="on"</c:if>><a href="/${ctx}/mg/mssage/mssageListPage.do"<c:if test="${param.tabTy eq '7'}"> title="선택된 페이지"</c:if>>쪽지함</a></li>
			</ul>
		</div>
	</c:when>
	<c:otherwise>
		<ul class="tab_st tab_li5">
		    <li<c:if test="${empty param.tabTy || param.tabTy eq '1'}"> class="on"</c:if>><a href="/${ctx}/sb/sbscrb/selectSbscrbInfo.do"<c:if test="${param.tabTy eq '1'}"> title="선택된 페이지"</c:if>>회원정보</a></li>
			<li<c:if test="${param.tabTy eq '2'}"> class="on"</c:if>><a href="/${ctx}/mp/ntt/selectMyNttList.do"<c:if test="${param.tabTy eq '2'}"> title="선택된 페이지"</c:if>>나의 게시물</a></li>
			<%-- <li<c:if test="${param.tabTy eq '3'}"> class="on"</c:if>><a href="/${ctx}/mp/menu/selectMenuScrpList.do"<c:if test="${param.tabTy eq '3'}"> title="선택된 페이지"</c:if>>스크랩 메뉴</a></li> --%>
			<li<c:if test="${param.tabTy eq '4'}"> class="on"</c:if>><a href="/${ctx}/mp/ntt/selectNttScrpList.do"<c:if test="${param.tabTy eq '4'}"> title="선택된 페이지"</c:if>>스크랩 게시물</a></li>
			<li<c:if test="${param.tabTy eq '5'}"> class="on"</c:if>><a href="/${ctx}/mp/ntt/selectMyAnswerList.do"<c:if test="${param.tabTy eq '5'}"> title="선택된 페이지"</c:if>>나의 댓글</a></li>
			<li<c:if test="${param.tabTy eq '7'}"> class="on"</c:if>><a href="/${ctx}/mg/mssage/mssageListPage.do"<c:if test="${param.tabTy eq '7'}"> title="선택된 페이지"</c:if>>쪽지함</a></li>
		</ul>
	</c:otherwise>
</c:choose>

<!-- 회원정보, 쪽지함 아닐 때 -->
<c:if test="${ctx eq 'dreameon' && param.tabTy ne '1' && param.tabTy ne '6' && param.tabTy ne '7'}">
	<ul class="tab_list">
		<li class="${param.path_se ne 'org' ? 'on' : '' }"><a href="${schTabUrl}?path_se=sch" title="선택된 페이지">학교누리집</a></li>
		<li class="${param.path_se eq 'org' ? 'on' : '' }"><a href="${schTabUrl}?path_se=org">행정누리집</a></li>
	</ul>
</c:if>

<!-- 나의 예약 내역일 때 -->
<c:if test="${ctx eq 'dreameon' && param.tabTy eq '6'}">
	<ul class="tab_list">
		<li<c:if test="${empty param.rsvTy || param.rsvTy eq '1'}"> class="on"</c:if>><a href="/${ctx}/mp/selectMyRsvList.do?rsvTy=1">견학/체험</a></li>
		<li<c:if test="${param.rsvTy eq '2'}"> class="on"</c:if>><a href="/${ctx}/mp/selectMyRsvList.do?rsvTy=2">시설대관</a></li>
		<li<c:if test="${param.rsvTy eq '3'}"> class="on"</c:if>><a href="/${ctx}/mp/selectMyRsvList.do?rsvTy=3">공연</a></li>
		<li<c:if test="${param.rsvTy eq '4'}"> class="on"</c:if>><a href="/${ctx}/mp/selectMyRsvList.do?rsvTy=4">교구대여</a></li>
		<li<c:if test="${param.rsvTy eq '5'}"> class="on"</c:if>><a href="/${ctx}/mp/selectMyRsvList.do?rsvTy=5">교육/연수</a></li>
		<li<c:if test="${param.rsvTy eq '6'}"> class="on"</c:if>><a href="/${ctx}/mp/selectMyRsvList.do?rsvTy=6">종합복지관 객실</a></li>
		<li<c:if test="${param.rsvTy eq '7'}"> class="on"</c:if>><a href="/${ctx}/mp/selectMyRsvList.do?rsvTy=7">가야산독서당정글북</a></li>
		<li<c:if test="${param.rsvTy eq '8'}"> class="on"</c:if>><a href="/${ctx}/mp/selectMyRsvList.do?rsvTy=8">학생교육원남해분원</a></li>
		<li<c:if test="${param.rsvTy eq '9'}"> class="on"</c:if>><a href="/${ctx}/mp/selectMyRsvList.do?rsvTy=9">미숭산교직원휴양원</a></li>
	</ul>
</c:if>
	
<script>
$(document).ready(function() {
	$('#pageTitle').text("마이페이지");
	$('#sideContent h1').text("마이페이지");
});
</script>


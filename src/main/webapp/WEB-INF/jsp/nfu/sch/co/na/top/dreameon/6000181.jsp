<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="tab_st1">
	<ul>
		<li><a href="/<c:out value="${ctx}"/>/sb/sbscrb/selectSbscrbInfo.do">회원정보</a></li>
		<li><a href="/<c:out value="${ctx}"/>/mp/ntt/selectMyNttList.do">나의 게시물</a></li>
		<li><a href="/<c:out value="${ctx}"/>/mp/ntt/selectNttScrpList.do">스크랩 게시물</a></li>
		<li><a href="/<c:out value="${ctx}"/>/mp/ntt/selectMyAnswerList.do">나의 댓글</a></li>
		<li><a href="/<c:out value="${ctx}"/>/mp/selectMyRsvList.do">나의 예약 내역</a></li>
		<li class="on" title="선택된 페이지"><a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?bbsId=6000181">묻고답하기</a></li>
		<li><a href="/<c:out value="${ctx}"/>/mg/mssage/mssageListPage.do">쪽지함</a></li>
	</ul>
</div>
	
<script>
$(document).ready(function() {
	$('#pageTitle').text("마이페이지");
	$('#sideContent h1').text("마이페이지");
});
</script>
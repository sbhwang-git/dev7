.<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<ul class="tab_st tab_li0">
	<li><a href="/<c:out value="${ctx}"/>/sb/sbscrb/selectSbscrbInfo.do">회원정보</a></li>
	<li><a href="/<c:out value="${ctx}"/>/mp/ntt/selectMyNttList.do">나의 게시물</a></li>
	<li><a href="/<c:out value="${ctx}"/>/mp/menu/selectMenuScrpList.do">스크랩 메뉴</a></li>
	<li><a href="/<c:out value="${ctx}"/>/mp/ntt/selectNttScrpList.do">스크랩 게시물</a></li>
	<li><a href="/<c:out value="${ctx}"/>/mp/ntt/selectMyAnswerList.do">나의 댓글</a></li>
	<li class="on"><a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?bbsId=110" title="선택된 페이지">묻고답하기</a></li>
	<li><a href="/<c:out value="${ctx}"/>/mg/mssage/mssageListPage.do">쪽지함</a></li>
</ul>

<ul class="tab_st tab_li2">
	<li class="on"><a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?bbsId=110" title="선택된 페이지">학교누리집</a></li>
	<li><a href="">행정누리집</a></li>
</ul>
	
<script>
$(document).ready(function() {
	$('#pageTitle').text("마이페이지");
	$('#sideContent h1').text("마이페이지");
});
</script>


<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- 홈페이지 관리 -->
<h4 class="tit1">템플릿 조회</h4>
	<table class="basic_tb">
		<colgroup>
			<col style="width: 20%;">
			<col style="width: 80%;">
		</colgroup>
		<tbody>
			<tr>
				<th scope="row">템플릿아이디</th>
				<td><c:out value="${tmplatMap.tmplatId }" /></td>
			</tr>
			<tr>
				<th scope="row">템플릿명</th>
				<td><c:out value="${tmplatMap.tmplatNm }" /></td>
			</tr>
			<tr>
				<th scope="row">템플릿 종류</th>
				<td><c:out value="${tmplatMap.tmplatTyNm }" /></td>
			</tr>
			<tr>
				<th scope="row">템플릿 그룹</th>
				<td><c:out value="${tmplatMap.tmplatGroupNm }" /></td>
			</tr>
			<tr>
				<th scope="row">템플릿 사용여부</th>
				<td><c:out value="${tmplatMap.tmplatUseAt eq 'Y' ? '사용' : '미사용' }" /></td>
			</tr>
			<tr>
				<th scope="row">템플릿 메뉴아이디</th>
				<td><c:out value="${tmplatMap.tmplatMenuId }" /></td>
			</tr>
			<tr>
				<th scope="row">사용시스템 갯수</th>
				<td><c:out value="${tmplatMap.tmplatUseCo }" /></td>
			</tr>
			<tr>
				<th scope="row">템플릿 설명</th>
				<td><c:out value="${tmplatMap.tmplatDc }" /></td>
			</tr>
		</tbody>
	</table>
	<div class="ar mgt10">
        <a href="javascript:" class="btn btn_dark listBtn" title="목록으로">목록으로</a>
    </div>  

<script type="text/javascript">
<%-- 조회페이지--%>
$(".listBtn").click(function(){
	location.href ="/apple/tm/tmplat/selectTmplatList.do";
})
</script>
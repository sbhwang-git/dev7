<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<form name="uptTmplatSysWidgForm" id="uptTmplatSysWidgForm" method="POST">
	<input type="hidden" name="sysWidgSn" value="<c:out value="${sysWidgMap.sysWidgSn }" />" >
	<div style="height:50px">
		<h6 class="tit2 fl">템플릿 콘텐츠 정보</h6>
		<a href="#cancel" class="b-close2 fr" data-id="tmplatCommonInfo" title="닫기">
			<button class="btn_S btn_dark" type="button">닫기</button>
		</a>
	</div>
	<div>
		<table class="basic_tb">
			<colgroup>
				<col style="width: 30%;">
				<col style="width: 70%;">
			</colgroup>
			<tbody>
				<tr>
					<th scope="row">템플릿 콘텐츠명</th>
					<td><c:out value="${sysWidgMap.sysWidgNm }" /></td>
				</tr>
				<tr>
					<th scope="row">콘텐츠 아이디</th>
					<td><c:out value="${sysWidgMap.sysWidgId }" /></td>
				</tr>
				<tr>
					<th scope="row">콘텐츠번호</th>
					<td><c:out value="${sysWidgMap.widgSn }" /></td>
				</tr>
			</tbody>
		</table>
		<div class="ar mgt10">
			<a href="javascript:" class="btn btn_red doDelTmplatWidg" title="등록">템플릿 콘텐츠삭제</a>
	    </div>  
	</div>
</form>		
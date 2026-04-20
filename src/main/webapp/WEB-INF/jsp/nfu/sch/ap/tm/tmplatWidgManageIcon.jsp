<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<form name="uptTmplatIconForm" id="uptTmplatIconForm" method="POST">
	<input type="hidden" name="widgIconSn" value="<c:out value="${widgMap.widgIconSn }" />" >
	<div style="height:50px">
		<h6 class="tit2 fl">콘텐츠 아이콘 정보</h6>
		<a href="#cancel" class="b-close2 fr" data-id="tmplatCommonInfo" title="취소">
			<button class="btn_S btn_dark" type="button">닫기</button>
		</a>
	</div>
	<div>
			<table class="basic_tb">
				<colgroup>
					<col style="width: 20%;">
					<col style="width: 80%;">
				</colgroup>
				<tbody>
					<tr>
						<th scope="row">콘텐츠 아이콘 번호</th>
						<td><c:out value="${widgMap.widgIconSn }" /></td>
					</tr>
					<tr>
						<th scope="row">대체텍스트</th>
						<td><c:out value="${widgMap.widgIconAlt }" /></td>
					</tr>
					<tr>
						<th scope="row">아이콘 이미지</th>
						<td><img src="<c:out value="${widgMap.widgIconFlpth }" />" alt="<c:out value="${widgMap.widgIconAlt }" />"></td>
					</tr>
				</tbody>
			</table>
			<div class="ar mgt10">
				<a href="javascript:" class="btn btn_red doDelIcon" title="아이콘 삭제">아이콘 삭제</a>
		    </div>  
		</div>
</form>		
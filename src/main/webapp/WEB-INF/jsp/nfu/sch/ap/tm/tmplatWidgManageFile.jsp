<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<form name="uptTmplatFileForm" id="uptTmplatFileForm" method="POST">
	<input type="hidden" name="tmplatFile" value="<c:out value="${retMap.parDataSn }" />" >
	<input type="hidden" name="tmplatId" value="<c:out value="${retMap.tmplatId }" />" >
	<div style="height:50px">
		<h6 class="tit2 fl">파일 정보</h6>
		<a href="#cancel" class="b-close2 fr" data-id="tmplatCommonInfo" title="취소">
			<button class="btn_S btn_dark" type="button">닫기</button>
		</a>
	</div>
	<div>
		<textarea style="width:100%; height:450px" name="fileCnts"><c:out value="${fileCnts }" /></textarea>
	</div>
	<div class="ar mgt10">
		<a href="javascript:" class="btn btn_yellow doUptFile" title="등록">파일수정</a>
    </div> 
</form>		
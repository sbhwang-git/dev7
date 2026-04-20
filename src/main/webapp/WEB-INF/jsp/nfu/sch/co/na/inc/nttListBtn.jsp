<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ntt List Button</title>
</head>
<body>
	<a href="/apple/nt/ntts/selectNttTotalList.do?sysId=<c:out value="${dataId }"/>" title="목록" class="black">목록</a>
	<c:if test="${isCombine }"><!-- 총괄관리자 확인 -->
		<a href="/apple/nt/ntts/selectNttSysList.do?mi=2020" title="홈페이지목록" class="black">홈페이지 목록</a>
	</c:if>
</body>
</html>
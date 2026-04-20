<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<%
String ssoDomain = "http://helpsc.cne.go.kr/cv/cvplView/";
%>
<html lang="ko">
	<head>
		<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
		<title>신청 완료 :: 통합로그인</title>
		<link rel="stylesheet" type="text/css" href="/css/sch/ad/cv/default.css" />
	</head>
	<body>
		<div class="minwon_done">
			<form name="sendForm" method="post" action="<%=ssoDomain%>list.do">
				<img src="/images/sch/ad/cv/minwon_done.jpg" alt="정상적으로 신청 완료되었습니다. 요청하신 민원은 신청일로부터 3일(업무일 기준) 이내에 처리됩니다. 처리기간이 지났거나 요청 민원에 대한 자세한 사항은 통합로그인 운영 담당(055-269-0774)로 전화주세요."/><br />
				<div class="btn2"><input type="submit" value="확인" title="확인"/></div>
			</form>
		</div>
	</body>
</html>
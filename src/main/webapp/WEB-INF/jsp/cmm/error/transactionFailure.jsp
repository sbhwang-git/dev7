<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html lang="ko">
	<head>
		<meta http-equiv="Content-Type" content="text/html; charset=utf-8" >
		<meta http-equiv="content-language" content="ko">
		<title> 경남교육청 </title>
	    <link rel="stylesheet" href="/css/sch/com/error/6.css" media="all">
	    <link rel="stylesheet" href="/css/sch/com/error/error.css" media="all">
		<style>
			.error_box .inner .txt1{margin-bottom:40px;}
		</style>
		<script type="text/javascript">
			function fncGoAfterErrorPage(){
			    history.back(-2);
			}
		</script>
	</head>
	<body>
	    <div class="error_box">
	        <div class="inner">
	            <!-- <p class="logo"><img src="/00_common/images/sch/con_com/no_page_logo.png" alt=""></p> -->
	            <p class="txt1">트랜젝션 수행중 오류가 발생하였습니다.</p>
	            <%-- <p class="txt2">정상적인 접근인 경우 관리자에게 문의하십시오.<br>
	                <span>TEL) 055-269-0769</span>
	            </p> --%>
	        </div>
	    </div>
	</body>
</html>

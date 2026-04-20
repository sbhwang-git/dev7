<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<script type="text/javascript" src="/js/sch/html5shiv.js"></script>
<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
<script type="text/javascript" src="/js/sch/jquery.easing.1.3.js"></script>
<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>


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
	            <p  class="txt1">알 수 없는 오류가 발생했습니다.</p>
	            <%-- <p class="txt2">정상적인 접근인 경우 관리자에게 문의하십시오.<br>
	                <span>TEL) 055-269-0769</span>
	            </p> --%>
	        </div>
	    </div>
	</body>
</html>

<script type="text/javascript">
function getCookie(name) {
    // 쿠키 전체를 가져옴
    const cookies = document.cookie.split(';');
    
    // 각 쿠키를 검사
    for (let i = 0; i < cookies.length; i++) {
        const cookie = cookies[i].trim(); // 앞뒤 공백 제거

        // 원하는 쿠키 이름과 일치하는지 확인
        if (cookie.startsWith(name + '=')) {
            return cookie.substring((name + '=').length); // 쿠키 값 반환
        }
    }
    // 쿠키가 없으면 null 반환
    return null;
};

const returnUrl = getCookie('returnUrlCookie');

if(returnUrl != null){
	$('.error_box').css('display', 'none');
	 // URL 객체 생성
	 const pathParts = returnUrl.split('/');
	 const sysId = pathParts[3]; // 네 번째 요소 추출

	 location.href=returnUrl;
};
</script>
<%@ page contentType="text/html; charset=utf-8" pageEncoding="utf-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%-- <%response.setStatus(404);%> --%>
<%-- <%response.setStatus(200);%> --%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" >
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta http-equiv="content-language" content="ko">
<title>요청하신 페이지를 찾을수 없습니다</title>

<style>

*{margin:0;padding:0; margin:0 auto;}
body{font-size:12px; color:#666; font-family:"돋움",Dotum,Gulim,AppleGothic,Sans-serif; *word-break:break-all; -ms-word-break:break-all; text-align:center;}

.warning{ position:relative; top:100px; width:602px; height:186px; border:1px solid #15abc0; text-align:left;}
.warning p{ margin:20px 0 0 100px; line-height:20px;}
.warning p strong{ color:#15abc0;}
.warning_btn{margin-top:10px; text-align:center; }
.warning_btn input{height:20px; width:100px; margin:0 5px; padding:0 10px;}
.p_title { color:#00f; font-weight:bold; font-size:20px;}

</style>

<script language="JavaScript" type="text/JavaScript">
// 우클릭 방지
document.oncontextmenu = function anonymous() { alert('마우스 오른쪽 버튼은 사용하실 수 없습니다'); return false } ;
</script>

</head>

<body>

	<div class="warning">
		<p class="p_title" style="height:30px; border-bottom:1px dotted #ddd;" title="요청하신 페이지를 찾을수가 없습니다.">요청하신 페이지를 찾을수가 없습니다.</p>
        <p><strong>죄송합니다. 유효하지 않은 요청입니다.</strong><br />
        요청하신 페이지가 변경이 되었거나 삭제되어 페이지를 찾을 수 없습니다. <br />
        입력하신 주소가 정확인지 다시 한번 확인해 주시기 바랍니다.</p>
        <!-- <div class="warning_btn"><input type="button" value="이전으로" title="이전으로" onClick="javascript:history.back(-1);"/> --><!-- <input type="button" value="로그인으로 " title="로그인으로" onClick="javascript:location.href='/login.do'"/> --></div>
	</div>

</body>


</html>
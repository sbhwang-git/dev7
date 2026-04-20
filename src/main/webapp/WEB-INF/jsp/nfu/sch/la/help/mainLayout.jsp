<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE html>
<html lang="ko">
<head>
<c:import url="/sub/sch/common/commonInc1.jsp" />
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport"
	content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">
<title><c:out value="${htmlTitle }" /></title>
<link type="text/css" rel="stylesheet" href="/css/sch/web/help/common.css" />
<link type="text/css" rel="stylesheet" href="/css/sch/web/help/main.css"
	media="all" />
<!--[if lt IE 9]><script src="/js/sch/web/help/html5.js"></script><![endif]-->
<script type="text/javascript" src="/js/sch/web/help/jquery.min.1.11.0.js"></script>
<script type="text/javascript" src="/js/sch/web/help/common.js"></script>
<script type="text/javascript" src="/js/sch/web/help/common-scroll.js"></script>
<script type="text/javascript" src="/js/sch/web/help/main.js"></script>
<script type="text/javascript" src="/js/sch/web/help/jquery-ui.min.js"></script>
<c:import url="/sub/sch/common/commonInc2.jsp" />
</head>
<!-- 로그인체크 -->
	<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
<!-- 로그인체크 -->
<body>
	<!-- 바로가기 -->
	<div id="skipArea">
		<a href="#gnb">메인메뉴 바로가기</a> <a href="#container">본문으로 바로가기</a>
	</div>
	<!-- //바로가기 -->
	<div id="wrap">
		<!-- header -->
		<c:import url="header.jsp" />
		<!-- //header  -->
		<div class="box_mot_1">
			<!-- container -->
			<div id="container">
				<c:import url="main.jsp" />
				<!-- footer -->
				<c:import url="footer.jsp" />
				<!-- // footer -->
			</div>
			<!-- //container -->
		</div>
	</div>
</body>
</html>
<c:import url="/sub/sch/common/commonInc3.jsp" />
<script>
	function popupClose(popupId){
		$("#popupId"+popupId).hide();
	}
	function popupLoginCheck(){
		var loginInfo = "<c:out value='${sessionScope[loginInfo]}'/>";
		if(loginInfo != ""){
			location.href="/help/na/ntt/selectNttList.do?mi=505326&bbsId=3000003";
		}else{
			alert("로그인후 이용 가능합니다.");
// 			location.href="/sso/business.jsp";
			location.href="<c:out value='${loginLinkUrl}'/>";
			
		}
	}
	
</script>
<%--
<div id="popupId0910" tabindex="-1" role="dialog"
	class="ui-dialog ui-corner-all ui-widget ui-widget-content ui-front ui-draggable ui-resizable popupRt"
	aria-describedby="popupNormal1235" aria-labelledby="ui-id-1"
	style="position: absolute; height: auto; width: auto;left:450px; display: block;top:100px;">
	<div
		class="ui-dialog-titlebar ui-corner-all ui-widget-header ui-helper-clearfix ui-draggable-handle">
		<span id="ui-id-1" class="ui-dialog-title">만족도 조사</span>
		<button type="button" onClick="popupClose('0910');"
			class="ui-button ui-corner-all ui-widget ui-button-icon-only ui-dialog-titlebar-close"
			title="Close">
			<span class="ui-button-icon ui-icon ui-icon-closethick"></span><span
				class="ui-button-icon-space"> </span>Close
		</button>
	</div>
	<div id="popupNormal1235"
		style="width: auto; min-height: 0px; max-height: none; height: 440px;"
		class="ui-dialog-content ui-widget-content">
		<a href="/help/help/sv2.do" target="_blank">
		<img src="/upload/help/pm/pop1.png" width="600" height="500" alt="만족도 조사" style="
    width: 450px;
    height: 433px;
"></a>
			
	</div>
	</div>
	<div class="ui-resizable-handle ui-resizable-n" style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-e" style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-s" style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-w" style="z-index: 90;"></div>
	<div
		class="ui-resizable-handle ui-resizable-se ui-icon ui-icon-gripsmall-diagonal-se"
		style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-sw" style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-ne" style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-nw" style="z-index: 90;"></div>
</div>
--%>

<%-- <div id="popupId0910" tabindex="-1" role="dialog"
	class="ui-dialog ui-corner-all ui-widget ui-widget-content ui-front ui-draggable ui-resizable popupRt"
	aria-describedby="popupNormal1235" aria-labelledby="ui-id-1"
	style="position: absolute; height: auto; width: 650px; top: 50px; left: 50px; display: block;">
	<div
		class="ui-dialog-titlebar ui-corner-all ui-widget-header ui-helper-clearfix ui-draggable-handle">
		<span id="ui-id-1" class="ui-dialog-title">모바일알림장_비회원 접속 허용방법</span>
		<button type="button" onClick="popupClose('0910');"
			class="ui-button ui-corner-all ui-widget ui-button-icon-only ui-dialog-titlebar-close"
			title="Close">
			<span class="ui-button-icon ui-icon ui-icon-closethick"></span><span
				class="ui-button-icon-space"> </span>Close
		</button>
	</div>
	<div id="popupNormal1235"
		style="width: auto; min-height: 0px; max-height: none; height: 450px;"
		class="ui-dialog-content ui-widget-content">
		<img
			src="/upload/sample2/pm/img_4171c74e-255e-41c9-8465-39bfc6e118181551943390877.jpg"
			width="600" height="400"
			alt="모바일알림장_비회원 접속 허용방법">
<div style="height:20px;padding-top:10px; padding-left:20px; border:1px solid #ddd; ">
		첨부자료1 : <a href="/common/nttFileDownload.do?fileKey=91a05fd95c701ad4710dc5a3e36f6447" target="_self" title="첨부자료 다운로드" style="padding-right:25px; background: url(/images/sch/ap/pm/icoFile.png) right center no-repeat;">모바일알림장_비회원 접속 허용방법.hwp</a><br>
	</div>
	</div>
	<div class="ui-resizable-handle ui-resizable-n" style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-e" style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-s" style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-w" style="z-index: 90;"></div>
	<div
		class="ui-resizable-handle ui-resizable-se ui-icon ui-icon-gripsmall-diagonal-se"
		style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-sw" style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-ne" style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-nw" style="z-index: 90;"></div>
</div> --%>

<%--
<div id ="popupId0849" tabindex="-1" role="dialog"
	class="ui-dialog ui-corner-all ui-widget ui-widget-content ui-front ui-draggable ui-resizable popupRt"
	aria-describedby="popupNormal1236" aria-labelledby="ui-id-2"
	style="position: absolute; height: auto; width: 381px; top: 105px; left: 490px; display: block; z-index: 101;">
	<div
		class="ui-dialog-titlebar ui-corner-all ui-widget-header ui-helper-clearfix ui-draggable-handle">
		<span id="ui-id-2" class="ui-dialog-title">개편홈페이지</span>
		<button type="button" onClick="popupClose('0849');"
			class="ui-button ui-corner-all ui-widget ui-button-icon-only ui-dialog-titlebar-close"
			title="Close">
			<span class="ui-button-icon ui-icon ui-icon-closethick"></span><span
				class="ui-button-icon-space"> </span>Close
		</button>
	</div>
	<div id="popupNormal1236"
		style="width: auto; min-height: 0px; max-height: none; height: 355px;"
		class="ui-dialog-content ui-widget-content">
		<img
			src="/upload/help/pm/img_6d2e7a0a-6828-4499-9d1c-0b5841fff2f71539571024432.png"
			width="350" height="350"
			alt="개편홈페이지 바로가기" usemap="#Map01">
			<map name="Map01" id="Map01">
				<area title="개편홈페이지 바로가기" href="/school/main.do" shape="rect" coords="0,0,347,280" target="_blank" alt="개편홈페이지 바로가기" />
				<area title="의결달기" href="javascript:popupLoginCheck();" shape="rect" coords="76,275,262,350" alt="의견달기" />
			</map>
	</div>
	<div class="ui-resizable-handle ui-resizable-n" style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-e" style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-s" style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-w" style="z-index: 90;"></div>
	<div
		class="ui-resizable-handle ui-resizable-se ui-icon ui-icon-gripsmall-diagonal-se"
		style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-sw" style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-ne" style="z-index: 90;"></div>
	<div class="ui-resizable-handle ui-resizable-nw" style="z-index: 90;"></div>
</div>
--%>
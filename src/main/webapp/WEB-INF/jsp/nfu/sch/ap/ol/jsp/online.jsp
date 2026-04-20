<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html lang="ko">
<head>
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0">
<title>초등 배움꾸러미</title>
<link rel="stylesheet" href="/css/sch/online/com/common.css" media="all">

<link rel="stylesheet" href="/css/sch/online/com/con_common.css" media="all">
<link rel="stylesheet" href="/css/sch/online/071/layout.css" media="all">
<link rel="stylesheet" href="/css/sch/online/071/sub.css" media="all">
<link rel="stylesheet" href="/css/sch/online/071/page_view.css" media="all">
<link rel="stylesheet" href="/css/sch/web/common/schl_con_common.css" media="all">
<link rel="stylesheet" href="/css/sch/co/na/ntt.css" media="all">


        <script type="text/javascript" src="/js/sch/html5shiv.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery-ui.min.js"></script>
        <script type="text/javascript" src="/js/sch/jquery.form.min.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.easing.1.3.js"></script>
		<script type="text/javascript" src="/js/sch/jquery.bpopup.min.js"></script>

</head>
<body>
<style>
.tab_st li.on.gr a{color:white; background:green !important;}
.btn_S {display:inline-block; *display:inline; zoom:1; margin:0; font-family:"NanumBold"; font-size:11px; color:#fff; line-height:20px; text-align:center; border-radius:3px; vertical-align:middle; -ms-touch-action:manipulation; touch-action:manipulation; border:1px solid transparent; white-space:nowrap; padding:0 2px}
.btn_green { background-color:#26B99A; border-color:#4cae4c}
.btn { display:inline-block; *display:inline; zoom:1; margin:0 5px 5px 0; font-family:"NanumBold"; font-size:14px; color:#fff; line-height:20px; text-align:center; border-radius:3px; vertical-align:middle; -ms-touch-action:manipulation; touch-action:manipulation; border:1px solid transparent; white-space:nowrap; padding:6px 12px}
.BD_srch {padding-right: 10% !important;}
@media (max-width:800px) {
.BD_Top{width:87% !important; }
.BD_Top .BD_srch select {width:35% !important;}
}
</style>
<script >
$(function () {
	$(".hide").css("display","none");
	$(".clas01").css("display","block");
	
	$(".mNavi").click(function () {
		var id = $(this).attr("data-id");
		$(".hide01").css("display","none");
		$(".hide").css("display","none");
		$(".clas"+id).css("display","block");
		$(".tab_st li").removeClass("on");
		$(".clas"+id+" .tab_st li[data-id='"+id+"04']").addClass("on");
		$(".clsf"+id+"04").css("display","block");
		$(".BD_Top").show();
		$("#clas"+id).val(id+"04");
	});
	
	
	$("#menuOpen").click(function () {
        // var allwrapHeight = $("#wrap").height();
         $("#mNavi").css("display", "block");
        // $("#mNavi").css("height", allwrapHeight);
			$('.box_mot_1').addClass('on');//추가
			
         $("#mNavi").stop().animate({
             "left": "0"
         }, 300)
	});
	$(".dep").click(function () {
		$('.box_mot_1').removeClass('on');//추가
		$("#mNavi").stop().animate({
            "left": "-255"
        }, 300)
	});
	
	$("#mtitle").click(function () {
		$('.box_mot_1').removeClass('on');//추가
		$("#mNavi").stop().animate({
            "left": "-255"
        }, 300)
	});
	

		$(".tab_st li").click(function () {
			$(".tab_st li").removeClass("on");
			var data = $(this).attr("data-id");
			var dataNm = $(this).attr("data-nm");
			var dataSn = $(this).attr("data");
			if(dataNm=='selectBox'){
				$(".BD_Top").show();
				$("#clas"+dataSn).val(dataSn+"04");
			}else{
				$(".BD_Top").hide();
			}
			$(this).addClass("on");
			$(".hide01").css("display","none");
			$(".clsf"+data).css("display","block");
			
		
	});
	
		
	
});
function searchBtn(data) {
	var clas = $("#clas"+data).val();
	if(clas == ""){
		alert("주간학습자료를 선택해주세요");
		return;
	}
	$(".hide01").css("display","none");
	$(".clsf"+clas).css("display","block");
	
}	
</script>
<style>
.study_box table td.bg_green{font-weight: bold;}
.study_box table td.bg_yellow{font-weight: bold;}
</style>
<!-- 바로가기 -->
<div id="skipArea"> <a href="#gnb">메인메뉴 바로가기</a> <a href="#container">본문으로 바로가기</a> </div>
<!-- //바로가기 -->
<div id="wrap"> 
    <!-- web -->
    <div class="area_header"> 
        <!-- 헤더 -->
        <div class="header">
            <header>
                <div id="web"> 
                    <!-- 웹 gnb -->
                    <nav id="webNavi">
                    <br>
                    <h1><a href="#" ><img  src="/images/sch/online/com/logo.png" alt="logo"></a></h1>
                        <ul id="gnb">
                            <li class="mNavi" data-id="01"><a href="#">1학년</a></li>
                            <li class="mNavi" data-id="02"><a href="#">2학년</a></li>
                            <li class="mNavi" data-id="03"><a href="#">3학년</a> </li>
                            <li class="mNavi" data-id="04"><a href="#">4학년</a></li>
                            <li class="mNavi" data-id="05"><a href="#">5학년</a></li>
                            <li class="mNavi" data-id="06"><a href="#">6학년</a></li>
                        </ul>
                    </nav>
                    <!-- 웹 gnb --> 
                </div>
            </header>
        </div>
        <!-- 헤더--> 
    </div>
    <!-- //web --> 
    <!-- tablet, moblie -->
    <div id="tablet">
        <div id="mNavi">
            <div id="mtitle"><a href="#">메뉴닫기</a></div>
            <nav id="mgnb">
                <ul>
                    <li class="mNavi" data-id="01" ><a href="#" class="dep">1학년</a></li>
                    <li class="mNavi" data-id="02"><a href="#" class="dep">2학년</a></li>
                    <li class="mNavi" data-id="03"><a href="#" class="dep">3학년</a></li>
                    <li class="mNavi" data-id="04"><a href="#" class="dep">4학년</a></li>
                    <li class="mNavi" data-id="05"><a href="#" class="dep">5학년</a></li>
                    <li class="mNavi" data-id="06"><a href="#" class="dep">6학년</a></li>
                </ul>
            </nav>
        </div>
        <div id="tabletHeader">
        <div id="tabletLogo"><span class="Txt">초등배움꾸러기</span><a style="right: -71px;" href="#"><img style="width:57%" src="/images/sch/online/com/logo.png" alt="logo"></a></div>
        </div>
        <div id="tabletGnb">
            <div id="menuOpen"><a href="#"><img src="/images/sch/online/071/common/btn_menu_t.png" alt="메뉴열기"></a></div>
        </div>
    </div>
    <!-- //tablet -->
    <div class="box_mot_1"> 
        <!-- 컨테이너 -->
        <div id="sub_container"> 
            <div class="sub_content"> 
                <!-- sub Content -->
                <!-- 서브 페이지 내용 -->
                <div class="studyPage">
                    <!-- 페이지뷰 -->
                   <div class="clas01 hide">
                   <jsp:include page="clas01.jsp" />
                   </div>
                    <div class="clas02 hide">
                  <jsp:include page="clas02.jsp" />
                   </div>
                    <div class="clas03 hide">
                  <jsp:include page="clas03.jsp" />
                   </div>
                    <div class="clas04 hide">
                 <jsp:include page="clas04.jsp" />
                   </div>
                    <div class="clas05 hide">
                  <jsp:include page="clas05.jsp" />
                   </div>
                    <div class="clas06 hide">
                   <jsp:include page="clas06.jsp" />
                   </div>
                   
                    <!-- //페이지뷰 -->  
                </div>
                <!-- //서브 페이지 내용 끝 --> 
                <!-- //sub Content 끝 --> 
            </div>
        </div>
        <!-- //컨테이너 --> 
    </div>
</div>
</body>
</html>
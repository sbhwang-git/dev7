<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="ko" >
<head>
	<c:import url="/sub/sch/common/commonInc1.jsp"/>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,  maximum-scale=1.0, minimum-scale=1.0, user-scalable=no, target-densitydpi=medium-dpi">
<title>${htmlTitle }</title>
<link rel="stylesheet" type="text/css" href="/css/sch/intro/mw.css">
<link rel="stylesheet" type="text/css" href="/css/sch/intro/webfont.css">
<link rel="stylesheet" type="text/css" href="/css/sch/web/${ctx }/layout.css">
<link rel="stylesheet" type="text/css" href="/css/sch/web/${ctx }/main_widget.css">

<script src="/js/sch/jquery.min.js"></script>
<script src="/js/sch/html5shiv.js"></script>
<script type="text/javascript" src="/js/sch/common-scroll.js"></script>
<script type="text/javascript" src="/js/sch/intro/common.js"></script>
<script src="/js/sch/web/common/common_search.js"></script>

<script>
$(function () {
	$("#webNavi,.top_menu,.box_search_0,header h1").remove();
// 	$("#menuOpen img").attr("src","/images/sch/intro/ico_toggle.gif");
// 	$("#searchOpen img").attr("src","/images/sch/intro/ico_search.gif");
});

function goList(link) {
	if(link == ""){
		alert("존재하지 않는 게시판입니다.");
	}else{
		location.href=link;
	}
	
}
</script>
<c:if test="${tmplatId  eq '00316' || tmplatId eq  '00306' || tmplatId eq '00303' }">
<style>
#tabletGnb #menuOpen {width:40px !important; height:40px !important; }
#tabletSearch #searchOpen  {width:40px !important; height:40px !important; }
#tabletGnb #menuOpen img {width:25px !important; height: 25px !important;}
#tabletSearch #searchOpen img {width:25px !important; height: 25px !important;}

#tabletGnb #menuOpen a img {margin-top: 10px !important; vertical-align :baseline !important;}
#tabletSearch #searchOpen a img {margin-top: 10px !important; vertical-align :baseline !important;}
</style>
</c:if>
<c:if test="${tmplatId  eq '00313'  }">
<style>
#tabletGnb #menuOpen a {width:30px !important; height:30px !important;line-height:35px !important; }
#tabletSearch #searchOpen a {width:30px !important; height:30px !important; line-height:35px !important;}
#tabletSearch #searchOpen img {width: 25px !important; height:25px !important;}
#tabletGnb #menuOpen img {width: 25px !important; height:25px !important;}
</style>
</c:if>
<c:if test="${ tmplatId eq '00325' }">
<style>
#tabletGnb #menuOpen a {width:30px !important; height:30px !important;line-height:35px !important; }
#tabletSearch #searchOpen a {width:30px !important; height:30px !important; line-height:30px !important;}
#tabletSearch #searchOpen img {width: 20px !important; height:20px !important;}
#tabletGnb #menuOpen img {width: 20px !important; height:20px !important;}
</style>
</c:if>
<c:if test="${tmplatId  eq '00128' }">
<style>
.visual img {background: #fff url(/images/sch/web/yongzi-h/main/m_bg.png) repeat-x 0 0;}
</style>
</c:if>
<c:if test="${tmplatId  eq '00123' || tmplatId eq '00145' ||tmplatId eq '00158' || tmplatId eq '00154' }">
<style>
.visual img {height:400px !important;}
.main_visual {height:400px !important;}
</style>
</c:if>


</head>
<body >
<div id="wrap"> 
		<c:import url="../${ctx }/header.jsp"/>
    <!-- container -->
    <div id="container">
    <c:import url="introVisual.jsp"/>
        <div class="main_content"> 
            <!-- 공지사항 -->
            <div class="MC_box4">
                        <div class="notice">
                            <h2>${introInfo.nttTitle}  </h2>
                            <div class="list_box">
                                <ul>
                                <c:forEach var="ntt" items="${introInfo.nttList }" varStatus="var">
                                    <li><a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn }&mi=${ntt.menuId }">${ntt.nttSj } </a><span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yy-MM-dd"/></span></li>
                                </c:forEach>
                                </ul>
                            </div>
                            <c:if test="${introInfo.nttTy eq 'BBS'}">
                          
                            <a href="/${ctx }/na/ntt/selectNttList.do?mi=${introInfo.menuId}&bbsId=${introInfo.bbsId }" class="btn_more" title="더보기">더보기</a>
                            </c:if>
                            <c:if test="${introInfo.nttTy ne 'BBS'}">
                            <a href="/${ctx }/co/col/selectColctList.do?mi=${introInfo.menuId}" class="btn_more" title="더보기">더보기</a>
                            </c:if>
                        </div>
                    </div>
            
            
            <!-- 공지사항 --> 
            
            <!-- 링크1 -->
            <div class="m_link">
                <ul>
				<c:if test="${not empty introInfo.link1}">
				<li class="link1"><a href="javascript:goList('${introInfo.link1 }')">${introInfo.linkTitle1 }</a></li>
				</c:if>
				
				<c:if test="${not empty introInfo.link2}">
				<li class="link2"><a href="javascript:goList('${introInfo.link2  }')">${introInfo.linkTitle2 }</a></li>
				</c:if>
				
				<c:if test="${not empty introInfo.link3}">
				<li class="link3"><a href="javascript:goList('${introInfo.link3  }')">${introInfo.linkTitle3 }</a></li>
				</c:if>
				
				<c:if test="${not empty introInfo.link4}">
				<li class="link4"><a href="javascript:goList('${introInfo.link4  }')">${introInfo.linkTitle4}</a></li>
				</c:if>
				
				<c:if test="${not empty introInfo.link5}">
				<li class="link5"><a href="javascript:goList('${introInfo.link5  }')">${introInfo.linkTitle5 }</a></li>
				</c:if>
				
				<c:if test="${not empty introInfo.link6}">
				<li class="link6"><a href="javascript:goList('${introInfo.link6  }')">${introInfo.linkTitle6 }</a></li>
				</c:if>
				
				
                </ul>
            </div>
            <!-- //링크1 --> 
            
        </div>
    </div>
    <!-- //container --> 
    
    <!-- footer -->
  <footer>
<div class="intro_area_footer">
		<!-- 220725 -->
		<div class="intro_box_footer">
			<div class="intro_footer_link">
				<ul>
						${footerLinkUrlInfo }
				</ul>
			</div>
			<div class="intro_box_info">
				<address>${addressInfo }</address> 
<p class="copyright">${copyrightInfo }</p>
			</div>
		</div>
		<!-- // 220725 -->
	</div>
</footer>
    
</div>
</body>
</html>

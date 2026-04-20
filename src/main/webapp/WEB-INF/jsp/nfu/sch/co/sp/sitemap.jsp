<%@ page language="java" contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<link href="/css/sch/co/na/font.css" rel="stylesheet">
<link href="/css/sch/co/sp/page_view.css" rel="stylesheet">

<script>
	$(document).ready(function(){
		$('#pageTitle').text("사이트맵");
		$('#sideContent h1').text("사이트맵");
		$(".tab_st").remove();
		var sitemapBoxCount =  $(".sitemap_warp").find(".sitemapBox").length;
		var siteMapSize = 0;
		var siteMapheight = 0;
		var indexCheck = 0;
 		var indexCount = 1;
 		//3차메뉴 체크
 		var siteMapThreeSize = 0;
 		
		for(var i=0; i<=sitemapBoxCount;i++){	
			//메뉴 길이 체크
			if($(".sitemap_warp").children(".sitemapBox:eq("+i+")").children("ul").children("li").size() > siteMapSize){
				siteMapSize = $(".sitemap_warp").children(".sitemapBox:eq("+i+")").children("ul").children("li").size();
			}
			//3차 메뉴 관련 체크후 추가
			if($(".sitemap_warp").children(".sitemapBox:eq("+i+")").children("ul").children("li").children("ul").children("li").size() > siteMapThreeSize){
				siteMapThreeSize = $(".sitemap_warp").children(".sitemapBox:eq("+i+")").children("ul").children("li").children("ul").children("li").size();
			}
			
			//메뉴 길이 체크 후 메뉴 높이값지정
			if(indexCount!=0 && indexCount%4 == 0){
				siteMapheight = (siteMapSize * 35)+180;
				if(siteMapThreeSize > 0){
					siteMapheight += (siteMapThreeSize * 12);
				}
				
				$(".sitemap_warp").children(".sitemapBox:eq("+indexCheck+")").css("height",siteMapheight+"px");
				$(".sitemap_warp").children(".sitemapBox:eq("+indexCheck+")").nextAll().css("height",siteMapheight+"px");
				siteMapSize = 0;
				indexCheck = indexCheck+4;
			}
			indexCount = indexCount +1;
		}
		
		siteMapSize = 0;
		siteMapheight = 0;
		//3차메뉴 체크
 		var siteMapThreeSize = 0;
		
 		for(var j=0;j<sitemapBoxCount%4;j++){
			if($(".sitemap_warp").children(".sitemapBox:eq("+(sitemapBoxCount-(j+1))+")").children("ul").children("li").size() > siteMapSize){
				siteMapSize = $(".sitemap_warp").children(".sitemapBox:eq("+(sitemapBoxCount-(j+1))+")").children("ul").children("li").size();
			}
			//3차 메뉴 관련 체크후 추가
			if($(".sitemap_warp").children(".sitemapBox:eq("+(sitemapBoxCount-(j+1))+")").children("ul").children("li").children("ul").children("li").size() > siteMapThreeSize){
				siteMapThreeSize = $(".sitemap_warp").children(".sitemapBox:eq("+(sitemapBoxCount-(j+1))+")").children("ul").children("li").children("ul").children("li").size();
			}
			
 		}
 		//나머지 메뉴 높이값 지정
		siteMapheight = (siteMapSize * 35)+80;
		if(siteMapThreeSize > 0){
			siteMapheight += (siteMapThreeSize * 10);
		}
 		
		$(".sitemap_warp").children(".sitemapBox:eq("+(sitemapBoxCount-(sitemapBoxCount%4))+")").css("height",siteMapheight+"px");
		$(".sitemap_warp").children(".sitemapBox:eq("+(sitemapBoxCount-(sitemapBoxCount%4))+")").nextAll().css("height",siteMapheight+"px");
	});
</script>

<div style="padding-top:50px"><!-- 임으로 패딩값 넣음 --> 
	<!-- 사이트맵 -->
	<div class="sitemap_warp">
		<c:forEach var="mL" items="${menuList }"  varStatus="status" > 
		<c:if test="${mL.useAt eq 'Y' and mL.menuLevel eq '1'}">
			<div class="sitemapBox" id="sitemapBox<c:out value="${status.count}"/>">
				<h3><c:out value="${mL.menuNm }"/></h3>
				<ul class="siteMap">
					<c:forEach var="list" items="${menuList }" > 
					<c:if test="${list.useAt eq 'Y'}">
						<c:if test="${list.menuLevel eq '1' and list.menuTy ne 'MENU' and mL.menuId eq list.menuId}">
								<li><a href="<c:out value="${list.menuUrl }"/>?mi=<c:out value="${list.menuId }"/>&bbsId=<c:out value="${list.cntntsId }"/>">
									<c:out value="${list.menuNm }"/></a></li>
						</c:if>
						<c:if test="${mL.menuId eq list.upperMenuId}">
							<li>
								<c:choose>
									<c:when test="${list.menuTy eq 'BBS' }">
										<a href="<c:out value="${list.menuUrl }"/>?mi=<c:out value="${list.menuId }"/>&bbsId=<c:out value="${list.cntntsId }"/>">
										<c:out value="${list.menuNm }"/></a>
									</c:when>
									<c:when test="${list.menuTy eq 'SUB' }">
										<a href="<c:out value="${list.menuUrl }"/>?mi=<c:out value="${list.menuId }"/>&cntntsId=<c:out value="${list.cntntsId }"/>">
										<c:out value="${list.menuNm }"/></a>
									</c:when>
									<c:otherwise>
										<a href="<c:out value="${list.menuUrl }"/>?mi=<c:out value="${list.menuId }"/>">
										<c:out value="${list.menuNm }"/></a>
									</c:otherwise>
								</c:choose>
								
								<!-- 3차메뉴 체크-->
								<c:set var="menuLevelCheck" value="false" />
								<c:forEach var="list3" items="${menuList }" > 
									<c:if test="${list3.menuLevel eq '3' && list.menuId eq list3.upperMenuId }">
									<c:if test="${!menuLevelCheck}">
										<c:set var="menuLevelCheck" value="true"/>
										<ul>
									</c:if>
									<li>
									<c:choose>
										<c:when test="${list3.menuTy eq 'BBS' }">
											<a href="<c:out value="${list3.menuUrl }"/>?mi=<c:out value="${list3.menuId }"/>&bbsId=<c:out value="${list3.cntntsId }"/>">
											<c:out value="${list3.menuNm }"/></a>
										</c:when>
										<c:when test="${list3.menuTy eq 'SUB' }">
											<a href="<c:out value="${list3.menuUrl }"/>?mi=<c:out value="${list3.menuId }"/>&cntntsId=<c:out value="${list3.cntntsId }"/>">
											<c:out value="${list3.menuNm }"/></a>
										</c:when>
										<c:otherwise>
											<a href="<c:out value="${list3.menuUrl }"/>?mi=<c:out value="${list3.menuId }"/>">
											<c:out value="${list3.menuNm }"/></a>
										</c:otherwise>
									</c:choose>
									</li>
									</c:if>
									
									<c:if test="${list3.menuLevel eq '3' && list.menuId ne list3.upperMenuId }">
									<c:if test="${menuLevelCheck}">
										<c:set var="menuLevelCheck" value="false"/>
										</ul>
									</c:if>
									</c:if>
								</c:forEach>
							</li>
						</c:if>
					</c:if>
					</c:forEach>
				</ul>
			</div>
		</c:if>
		</c:forEach>
	</div>
	<!-- //사이트맵 --> 
</div>

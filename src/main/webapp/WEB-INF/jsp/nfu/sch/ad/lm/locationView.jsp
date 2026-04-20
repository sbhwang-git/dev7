<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<style>
/* 찾아오시는길 */
.map_box {position:relative; height:500px; background:#f5f7f8;}
/* 
.map_info {padding:25px 0 25px; background:url("/ad/lm/images/sch/sub/bg_map_pt.png") repeat #e7eaf0}
.map_info li {padding:5px 0 20px 45px;}
.map_info li dl dt (font-size:20px;)
.map_info li dl dd {font-family:"NotoR"; font-size:13px;}
.map_info li.mi_add {background-size:40px}
.map_info li.mi_con {background-size:40px}
  */
.map_info {position:relative;padding: 10px 0 20px;color:#212121;/* background:url("/ad/lm/images/sch/sub/bg_map_pt.png") repeat #c8d1db; */border-top: 2px solid #333;border-bottom: 1px solid #333;margin: 30px 0 0;overflow: hidden;}
.map_info ul {/* overflow:hidden; */}
.map_info li {float:left;margin: 5px 0 0 20px;}
.map_info li.mi_add {height:60px;padding-left: 60px;background:url("/ad/sch/lm/images/sub/icon_map1.png") no-repeat left center;background-size: 50px;}
.map_info li.mi_con {height:60px;padding-left: 60px;background:url("/ad/sch/lm/images/sub/icon_map2.png") no-repeat left center;background-size: 50px;}

.map_info li dl dt {font-family:"NotoR";font-size: 18px;margin-top: 5px;/* background: #0091ea; *//* border-radius: 10px; *//* padding: 10px; *//* display: inline-block; *//* color: #fff; */}
.map_info li dl dd {margin:10px 20px 0 0;font-family:"NotoR";font-size: 13px;}
.map_info .btn_map {position:absolute; right:15px; top:15px; width:100px; height:30px; line-height:30px; border:1px solid #606d8d;}
.map_info .btn_map a {display:block; text-align:center; font-size:17px; color:#3f4553; }
.map_info .btn_map a span {padding-left:35px; background:url("/ad/sch/lm/images/sub/btn_map.png") no-repeat left center;}
</style>


<c:set var="checkLocationCntntsType" value="${fn:replace(sysLocationInfo.locationCntntsTy,' ','')}"/>

                            	<!-- 페이지뷰 -->
                                <div>
                                	
										<div class="page">
										
										
<div id="cntntsView">	
	<c:set var="readyPageInfo" value=""/>
	<c:choose>
		<c:when test="${ctx eq 'cne' }">
			<c:import url="/WEB-INF/jsp/nfu/sch/ad/lm/locationKcgView.jsp" />
		</c:when>
		<c:otherwise>
			<c:choose>
			 	<%-- 기본타입 --%>
				<c:when test="${empty checkLocationCntntsType || checkLocationCntntsType eq '' 
								|| checkLocationCntntsType eq 'N'}">
					<c:import url="/WEB-INF/jsp/nfu/sch/ad/lm/locationViewPage.jsp" />
				</c:when>
				<%-- 콘텐츠단일사용 --%>
				<c:when test="${checkLocationCntntsType eq 'O'}">
					<c:if test="${!empty cntntsView}">
						<c:out value="${cntntsView}" escapeXml="false"/>
					</c:if>
					<c:if test="${cntntsViewPageCheckAt == 'Y'}">
						<c:import url="${targetPageInfo}"/>
					</c:if>
				</c:when>
				<%-- 콘텐츠+기본사용 --%>
				<c:when test="${checkLocationCntntsType eq 'D'}">
					<c:import url="/WEB-INF/jsp/nfu/sch/ad/lm/locationViewPage.jsp" />
					<c:if test="${!empty cntntsView}">
						<c:out value="${cntntsView}" escapeXml="false"/>
					</c:if>
					<c:if test="${cntntsViewPageCheckAt == 'Y'}">
						<c:import url="${targetPageInfo}"/>
					</c:if> 
					<br/>
				</c:when>
				<%-- 기타 --%>
				<c:otherwise>
					<c:set var="readyPageInfo" value="/WEB-INF/jsp/nfu/sch/ad/rc/info.jsp"/>
				</c:otherwise>
			</c:choose>
			<c:if test="${readyPageInfo ne ''}">
				<c:import url="${readyPageInfo}" />
			</c:if>
			
		</c:otherwise>
	</c:choose>
	
</div>

									</div>
                                </div>
                                <!-- //페이지뷰 -->	

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="RSwidgInfoNm" value="RSwidgInfo${sysWidgId }" />
<c:set var="RSwidgInfoData" value="${requestScope[RSwidgInfoNm] }" />
<!-- 다건 -->
<c:set var="listNm" value="RSwidgDetailList${sysWidgId }" />
<c:set var="listData" value="${requestScope[listNm] }" />
<!-- 단건 -->
<c:set var="infoNm" value="RSwidgDetailInfo${sysWidgId }" />
<c:set var="infoData" value="${requestScope[infoNm] }" />
<!-- 팝업 -->
<c:set var="popListNm" value="RSpopList${infoData.sysWidgDetailSn }" />
<c:set var="popZList" value="${requestScope[popListNm] }" />
<!-- 단건 게시판 게시물 -->
<c:set var="nttListNm" value="RSnttList${infoData.sysWidgDetailSn}" />
<c:set var="nttListData" value="${requestScope[nttListNm] }" />


<!-- 단건 게시판 게시물 -->
<c:set var="detailNm" value="RSwidgDetailInfo${infoData.sysWidgDetailSn}" />
<c:set var="dataNm" value="RSdietList${infoData.sysWidgDetailSn}" />
<c:set var="dataList" value="${requestScope[dataNm] }" />

	<!-- 오늘의 식단 -->
  	<div class="meal_menu155">
			<p class="imgBox"><img src="/images/sch/template/00348/main/155_img_meal.png" alt=""></p>
			<h2>${infoData.sysWidgDetailNm eq null ? '오늘의 식단' : infoData.sysWidgDetailNm  }</h2>
			<ul>
				<c:forEach var="diet" items="${dataList}" varStatus="status">
					<c:if test="${diet.dietOrdr eq 1}">
					    <li>
							<dl>
		                 		<dt class="kcal"><span>${diet.dietTy}<strong> ${diet.dietCal } kal</strong></span></dt>
			              		<dd class="meal_list">${diet.dietCn }</dd>
		                	</dl>
			            </li>
					</c:if>    
	            </c:forEach>
            </ul>
		<c:choose>
			<c:when test="${!empty infoData.menuId }">	
				<a href="/${ctx }/dv/dietView/selectDietCalendarView.do?mi=${infoData.menuId}" class="btn_more"><span class="hid">오늘의 식단</span>더보기<i class="xi-plus-min" aria-hidden="true"></i></a>
			</c:when>
			<c:otherwise>
				<a href="/${ctx }/dv/dietView/selectDietCalendarView.do" class="btn_more"><span class="hid">오늘의 식단</span>더보기<i class="xi-plus-min" aria-hidden="true"></i></a>
			</c:otherwise>
		</c:choose>
 	</div>  
	<!-- // 오늘의 식단 --> 
                    
                    
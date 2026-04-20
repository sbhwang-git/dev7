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
<c:set var="detailNm" value="RSwidgDetailInfo${infoData.sysWidgDetailSn}" />
<c:set var="dataNm" value="RSdietList${infoData.sysWidgDetailSn}" />
<c:set var="dataList" value="${requestScope[dataNm] }" />
	<!-- 오늘의 식단 -->
  	<div class="meal_box074">
  		<div class="meal074">
			<h2>${infoData.sysWidgDetailNm }</h2>
				<c:forEach var="diet" items="${dataList}" varStatus="status">
				<c:if test="${diet.dietOrdr eq 1}">
	                <p class="meal_list">${diet.dietCn }</p>
	                <p class="img"><img src="/images/sch/web/${ctx}/main/074_icon_meal.png"></p>
	             </c:if>   
	            </c:forEach>
	            
 			<c:choose>
				<c:when test="${!empty infoData.menuId }">
				 <a href="/${ctx }/dv/dietView/selectDietCalendarView.do?mi=${infoData.menuId}" class="btn_more"><img src="/images/sch/web/${ctx }/main/074_btn_more2.png" alt="더보기 "></a>
				</c:when>
				<c:otherwise>
				 <a href="/${ctx }/dv/dietView/selectDietCalendarView.do" class="btn_more"><img src="/images/sch/web/${ctx }/main/074_btn_more2.png" alt="더보기 "></a>
				</c:otherwise>
			</c:choose>
		</div>
 	</div>  
	<!-- // 오늘의 식단 --> 
                    
                    
                    
                    


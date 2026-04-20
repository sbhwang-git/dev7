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

<form method="post"  name="dietWidgForm" class="dietWidgForm" >
<input type="hidden" name ="mi"  value="<c:out value="${infoData.menuId}"/>">
<input type="hidden" name ="dietSeq" id ="dietSeq" value ="<c:out value="${dataList[0].dietSeq}"/>" >
</form>

<div class="meal_menu00446">
	<div class="tit_wrap">
		<h2 class="heading">오늘의 식단</h2>
		<c:choose>
			<c:when test="${dataList[0].dietSeq eq null}">
				<a href="/${ctx }/dv/dietView/selectDietCalendarView.do?mi=${infoData.menuId}" class="btn_more"><em class="hid">오늘의 식단 더보기</em><img src="/images/sch/template/00446/main/00446_more_arr.png" alt="화살표"></a>
			</c:when>
			<c:otherwise>
				<a href="#" onclick="javascript:dietDetail('${ctx}', 'dietWidgForm');" class="btn_more"><em class="hid">오늘의 식단 더보기</em><img src="/images/sch/template/00446/main/00446_more_arr.png" alt="화살표"></a>
			</c:otherwise>
		</c:choose>
	</div>
	<div class="inner">
		<ul>
			<c:forEach var="diet" items="${dataList}" varStatus="status">
					<c:if test="${diet.dietOrdr eq 1}">
					    <li>
							<dl>
		                 		<dt class="kcal"><span>${diet.dietTy}</span> ${diet.dietCal} <em>kal</em></dt>
			              		<dd class="meal_list">${diet.dietCn }</dd>
		                	</dl>
			            </li>
					</c:if>    
            </c:forEach>
		</ul>
	</div>
	<img src="/images/sch/template/00446/main/00446_img_meal.png" alt="">
</div>

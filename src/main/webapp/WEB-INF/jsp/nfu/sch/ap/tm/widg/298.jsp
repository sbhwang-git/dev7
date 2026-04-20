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

<c:set var="detailNm" value="RSwidgDetailInfo${infoData.sysWidgDetailSn}" />
<c:set var="dataNm" value="RSdietList${infoData.sysWidgDetailSn}" />
<c:set var="dataList" value="${requestScope[dataNm] }" />

<form method="post"  name="dietWidgForm" class="dietWidgForm" >
<input type="hidden" name ="mi"  value="<c:out value="${infoData.menuId}"/>">
<input type="hidden" name ="dietSeq" id ="dietSeq" value ="<c:out value="${dataList[0].dietSeq}"/>" >
</form> 

<!-- 식단 -->
<div class="meal_menu039">
		<h2>${infoData.sysWidgDetailNm }</h2>
		<div class="meal_menu_w">
			<c:forEach var="diet" items="${dataList}" varStatus="status">
                <p class="kcal">${diet.dietCal }<span>kal</span></p>
                <p class="meal_list">${diet.dietCn }</p>
            </c:forEach>
            <c:if test="${empty dataList}">
                <p class="kcal"></p>
                <p class="meal_list"></p>
            </c:if>
      <!-- <span class="imgBg"><img src=/images/sch/template/00123/main/012_img_menu.png alt="식단이미지"></span> -->
		</div>
		<c:if test="${ctx eq 'ogya-m'}">
			<a href="/ogya-m/dv/cldr/webSelectDvCalendarView.do?mi=96041" class="btn_more" title="더보기">더보기</a>
		</c:if>
		<c:if test="${ctx ne 'ogya-m'}">
			<c:if test="${dataList[0].dietSeq eq null}">
	  		 		<a href="/${ctx }/dv/dietView/selectDietCalendarView.do?mi=${infoData.menuId}" class="btn_more" title="더보기">더보기</a>
	  		</c:if>
	  		<c:if test="${dataList[0].dietSeq ne null}">
	  				<a href="#" onclick="javascript:dietDetail('${ctx}', 'dietWidgForm');" class="btn_more" title="더보기">더보기</a>
	  		</c:if>
  		</c:if>
</div>  
<!-- //식단 --> 
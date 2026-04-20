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

	<!-- 오늘의 식단 -->
  	<div class="meal_menu022">
			<h2>${infoData.sysWidgDetailNm }</h2>
			<div class="dietDiv">
				<c:forEach var="diet" items="${dataList}" varStatus="status">
				<c:if test="${diet.dietOrdr eq 1}">
					<c:set var="menuId" value="${diet.menuId}"/>
					<p class="kcal">${diet.dietTy }  ${diet.dietCal } kal</p>	                
	                <p class="meal_list">${diet.dietCn }</p>
	            </c:if>    
	            </c:forEach>
              <span class="imgBg"><c:if test="${empty diet.fileStreCours }"><img src="/images/sch/template/00115/main/022_img_lunch.png" alt=""></c:if>${diet.fileStreCours}</span>
			</div>
  			<c:if test="${dataList[0].dietSeq eq null}">
  		 		<a href="/${ctx }/dv/dietView/selectDietCalendarView.do?mi=${infoData.menuId}" class="btn_more" title="더보기">더보기</a>
  			</c:if>
  			<c:if test="${dataList[0].dietSeq ne null}">
  				<a href="#" onclick="javascript:dietDetail('${ctx}', 'dietWidgForm');" class="btn_more" title="더보기">더보기</a>
  			</c:if>
 	</div>  
	<!-- // 오늘의 식단 --> 

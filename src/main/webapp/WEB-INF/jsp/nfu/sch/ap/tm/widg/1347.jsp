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

<div class="meal_menu00408">
	<div class="tit_wrap">
		<h2 class="heading">${infoData.sysWidgDetailNm eq '타이틀' ? '오늘의 식단' : infoData.sysWidgDetailNm  }</h2>
	</div>
	<div class="inner">
		<ul>	
			<c:forEach var="diet" items="${dataList}" varStatus="status">
				<c:if test="${diet.dietOrdr eq 1}">
				    <li>
				    	<dl>
							<dt class="kcal">${diet.dietTy } ${diet.dietCal } Kcal</dt>
							<dd class="meal_list">${diet.dietCn } </dd>
						</dl>
		            </li>
				</c:if>    
            </c:forEach>
		</ul>
	</div>
	<c:choose>
		<c:when test="${dataList[0].dietSeq eq null}">
			<a href="/${ctx }/dv/dietView/selectDietCalendarView.do?mi=${infoData.menuId}" class="btn_more" title="포토갤러리 더보기"><span class="hid">더보기</span><i class="xi-long-arrow-right" aria-hidden="true"></i></a>
		</c:when>
		<c:otherwise>
			<a href="#" onclick="javascript:dietDetail('${ctx}', 'dietWidgForm');" class="btn_more" title="포토갤러리 더보기"><span class="hid">더보기</span><i class="xi-long-arrow-right" aria-hidden="true"></i></a>
		</c:otherwise>
	</c:choose>	
	<p class="img"><img src="/images/sch/template/00408/main/00408_meal_bg.png" alt=""></p>
</div>


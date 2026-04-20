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


<div class="pop00410 popupZone">
    <div class="tit_wrap">
        <h2 class="heading"><span>${infoData.sysWidgDetailNm eq '타이틀' ? '알림판' : infoData.sysWidgDetailNm }</span></h2>
        <div class="control">
            <p class="page"><strong></strong><span></span></p>
            <div class="btnBox">
                <a href="" class="prev"><span class="hid">팝업존 이전</span><i class="xi-play" aria-hidden="true"></i></a>
                <a href="" class="stop"><span class="hid">팝업존 정지</span><i class="xi-pause" aria-hidden="true"></i></a>
                <a href="" class="play"><span class="hid">팝업존 재생</span><i class="xi-play" aria-hidden="true"></i></a>
                <a href="" class="next"><span class="hid">팝업존 다음</span><i class="xi-play" aria-hidden="true"></i></a>
            </div>
        </div>
    </div>
    <div class="pop_img" id="popupSlide">
        <c:forEach var="pop" items="${popZList }" varStatus="status">
	   		   <p class="item">
	   				<a href="${pop.url }" title="${pop.title }" <c:if test="${pop.newWinAt eq 'Y' }">target="_blank"</c:if>>
	   					<img src="${pop.fileStreCours }" alt="${pop.title }" />
	   				</a>
	   		   </p>
   		   </c:forEach>
    </div>
</div>


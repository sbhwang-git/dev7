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

<div class="M_link012_1">
	<c:forEach var="itm" items="${listData}" varStatus="status">
	<c:if test="${not empty itm.sysWidgDetailFlpth && itm.sysWidgDetailFlpth ne ''}">
		<c:set var="imgCheck" value="Y" />
	</c:if>
	</c:forEach>
		<c:choose>
			<c:when test="${imgCheck eq 'Y'}">
				<c:forEach var="itm" items="${listData}" varStatus="status">
				<c:choose>
					<c:when test="${status.count eq 1}">
						<h2>${itm.sysWidgDetailNm}</h2>
						<ul>
					</c:when>
					<c:otherwise>
						<li class="link_0${status.count }"><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }"><img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" ><span>${itm.sysWidgDetailNm}</span></a></li>
					</c:otherwise>
				</c:choose>
				</c:forEach>
			</ul>
			</c:when>
			<c:otherwise>
			<h2>바로가기</h2>
			<ul>
				<li class="link_01"><a href="#"><img src="/images/sch/template/00156/main/012_link01.png" alt="연구자료실"><span>연구자료실</span></a></li>
                <li class="link_02"><a href="#"><img src="/images/sch/template/00156/main/012_link02.png" alt="방과후학교"><span>방과후학교</span></a></li>
                <li class="link_03"><a href="#"><img src="/images/sch/template/00156/main/012_link03.png" alt="도서관"><span>도서관</span></a></li>
			</ul>
			</c:otherwise>
		</c:choose>
</div>

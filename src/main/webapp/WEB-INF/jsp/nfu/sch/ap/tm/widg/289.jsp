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
<c:set var="imgCheck" value="N"/>

<div class="M_link038_1">
	<c:if test="${not empty infoData && not empty infoData.sysWidgDetailFlpth}">
		<c:set var="imgCheck" value="Y" />
	</c:if>
 <ul>
		<c:choose>
			<c:when test="${imgCheck eq 'Y'}">
				<li class="link_01">
					<a href="${infoData.sysWidgDetailUrl}" target="${infoData.sysWidgDetailTrgt }">
						<img src="${infoData.sysWidgDetailFlpth}" alt="${infoData.sysWidgDetailAlt}">
						<span>${infoData.sysWidgDetailNm}</span>
						<p><c:if test="${empty infoData.textData1}">&nbsp;</c:if>${infoData.textData1}</p>
					</a>
					</li>
			</c:when>
			<c:otherwise>
				<li class="link_01">
					<a href="#">
						<img src="/images/sch/template/00122/main/038_link3.png" alt="학교알리미">
						<span>학교알리미</span>
						<p>&nbsp;</p>
					</a>
				</li>
			</c:otherwise>
		</c:choose>
</ul>
</div>
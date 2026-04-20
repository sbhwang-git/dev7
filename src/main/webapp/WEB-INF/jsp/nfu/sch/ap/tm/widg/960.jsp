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
		<!-- 바로가기 -->
		<div class="M_link105">
			<ul>
				<c:forEach var="itm" items="${listData}" varStatus="status">
					<c:if test="${not empty itm.sysWidgDetailFlpth && itm.sysWidgDetailFlpth ne ''}">
						<c:set var="imgCheck" value="Y" />
					</c:if>
				</c:forEach>
				<c:choose>
					<c:when test="${imgCheck eq 'Y'}">
					<c:forEach var="itm" items="${listData}" varStatus="status">
						<li><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }"><span class="img"><img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" ></span><span class="txt"><p>${itm.sysWidgDetailNm}</p></span></a></li>
					</c:forEach>
					</c:when>
					<c:otherwise>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00305/main/105_mlink01.png" alt="전자민원창구"></span><span class="txt"><p>전자민원창구</p></span></a></li>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00305/main/105_mlink02.png" alt="정보공개방"></span><span class="txt"><p>정보공개방</p></span></a></li>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00305/main/105_mlink03.png" alt="학교회계현황"></span><span class="txt"><p>학교회계현황</p></span></a></li>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00305/main/105_mlink04.png" alt="총동창회"></span><span class="txt"><p>총동창회</p></span></a></li>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00305/main/105_mlink05.png" alt="학교폭력상담"></span><span class="txt"><p>학교폭력상담</p></span></a></li>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00305/main/105_mlink06.png" alt="디지털도서관"></span><span class="txt"><p>디지털도서관</p></span></a></li>
					</c:otherwise>
				</c:choose>
			</ul>
		</div>
		<!-- //바로가기 --> 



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


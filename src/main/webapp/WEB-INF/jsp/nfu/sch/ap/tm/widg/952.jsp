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
		<div class="M_link104">
			<ul>
				<c:forEach var="itm" items="${listData}" varStatus="status">
					<c:if test="${not empty itm.sysWidgDetailFlpth && itm.sysWidgDetailFlpth ne ''}">
						<c:set var="imgCheck" value="Y" />
					</c:if>
				</c:forEach>
				<c:choose>
					<c:when test="${imgCheck eq 'Y'}">
					<c:forEach var="itm" items="${listData}" varStatus="status">
						<li class="link_0${status.count }"><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }"><p class="imgbox"><img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" ></p><p class="txt">${itm.sysWidgDetailNm}</p></a></li>
					</c:forEach>
					</c:when>
					<c:otherwise>
						<li class="link_01"><a href="#"><p class="imgbox"><img src="/images/sch/template/00304/main/104_link01_ico.png" alt="전자민원창구"></p><p class="txt">전자민원창구</p></a></li>
						<li class="link_02"><a href="#"><p class="imgbox"><img src="/images/sch/template/00304/main/104_link02_ico.png" alt="정보공개방"></p><p class="txt">정보공개방</p></a></li>
						<li class="link_03"><a href="#"><p class="imgbox"><img src="/images/sch/template/00304/main/104_link03_ico.png" alt="학교회계현황"></p><p class="txt">학교회계현황</p></a></li>
						<li class="link_04"><a href="#"><p class="imgbox"><img src="/images/sch/template/00304/main/104_link04_ico.png" alt="총동창회"></p><p class="txt">총동창회</p></a></li>
						<li class="link_05"><a href="#"><p class="imgbox"><img src="/images/sch/template/00304/main/104_link05_ico.png" alt="학교폭력상담"></p><p class="txt">학교폭력상담</p></a></li>
					</c:otherwise>
				</c:choose>
			</ul>
		</div>
		<!-- //바로가기 --> 



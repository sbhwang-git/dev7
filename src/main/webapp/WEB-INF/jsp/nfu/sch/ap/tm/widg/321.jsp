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
		<div class="M_link074">
				<c:forEach var="itm" items="${listData}" varStatus="status">
					<c:if test="${not empty itm.sysWidgDetailFlpth && itm.sysWidgDetailFlpth ne ''}">
						<c:set var="imgCheck" value="Y" />
					</c:if>
				</c:forEach>
			<ul>
				<c:choose>
					<c:when test="${imgCheck eq 'Y'}">
						<c:forEach var="itm" items="${listData}" varStatus="status">
							<li class="link${status.count }"><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }"><img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" ><span>${itm.sysWidgDetailNm}</span></a></li>
						</c:forEach>
					</c:when>
					<c:otherwise>
						<li class="link1"><a href="#"><img src="/images/sch/web/template/00126/main/074_m_link01.png" alt="입학안내"><span>입학안내</span></a></li>
						<li class="link2"><a href="#"><img src="/images/sch/web/template/00126/main/074_m_link02.png" alt="교육과정"><span>교육과정</span></a></li>
						<li class="link3"><a href="#"><img src="/images/sch/web/template/00126/main/074_m_link03.png" alt="셔틀버스안내"><span>셔틀버스안내</span></a></li>
					</c:otherwise>
				</c:choose>
			</ul>
		</div>
		<!-- //바로가기 --> 
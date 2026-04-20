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

<style>
.widgAddOptionCss1 { position:absolute !important; height:150px !important; }
.widgModOptionCss1 { position:absolute !important; height:150px !important; }
</style>


<c:set var="visualCheck" value="N"/>
	<!-- 메인 비주얼 -->
	<div class="main_visual">
			<ul id="m_visual">
					<c:forEach var="visualList" items="${listData}" varStatus="status">
						<c:if test="${!empty visualList.sysWidgDetailFlpth}">
							<c:set var="visualCheck" value="Y" />
						</c:if>
					</c:forEach>
					<c:choose>
						<c:when test="${visualCheck eq 'Y'}">
						<c:forEach var="visualList" items="${listData}" varStatus="status">
							<c:if test="${not empty visualList.sysWidgDetailFlpth}">
								<li><img alt="${visualList.sysWidgDetailAlt}" src="${visualList.sysWidgDetailFlpth}"> </li>
							</c:if>	
						</c:forEach>
						</c:when>
						<c:otherwise>
							<li><img src="/images/sch/template/00115/main/M_visual.png" alt="슬기롭고 정의로우며, 튼튼하게 자라나는 어린이 경남초등학교"></li>
							<li><img src="/images/sch/template/00115/main/M_visual.png" alt="슬기롭고 정의로우며, 튼튼하게 자라나는 어린이 경남초등학교"></li>
						</c:otherwise>
					</c:choose>
			</ul>
	</div>
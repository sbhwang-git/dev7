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

<!-- 메인비주얼(이미지) -->
<div class="main_visual">
	<ul id="m_visual">
		<c:forEach var="visualList" items="${listData}" varStatus="status">
		<c:if test="${empty visualList.sysWidgDetailFlpth}">
			<c:set var="visualCheck" value="Y" />
		</c:if>
		</c:forEach>
		
		<c:forEach var="visualList" items="${listData}" varStatus="status">
		<c:if test="${visualCheck ne 'Y'}">
			<li><img alt="${visualList.sysWidgDetailAlt}" src="${visualList.sysWidgDetailFlpth}"> </li>
		</c:if>
		</c:forEach>
		<c:if test="${visualCheck eq 'Y' || empty listData}">
			<li><img src="/images/sch/template/00172/main/M_visual.png" alt="Kyongbuk high school 실력으로 세상을 섬기는 인재 경남고등학교 경남고등학교 방문을 환영합니다."></li>
			<li><img src="/images/sch/template/00172/main/M_visual.png" alt="Kyongbuk high school 실력으로 세상을 섬기는 인재 경남고등학교 경남고등학교 방문을 환영합니다."></li>
		</c:if>
	</ul>
</div>
<!-- //메인비주얼(이미지) -->

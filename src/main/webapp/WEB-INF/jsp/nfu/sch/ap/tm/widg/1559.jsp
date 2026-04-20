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


<div class="MVisual00454 visual">
	<div class="slider" id="visualSlide">
		<c:set var="visualCount" value="0" />
		<c:forEach var="visualList" items="${listData}" varStatus="status">
		<c:if test="${empty visualList.sysWidgDetailFlpth && status.index eq 0}">
			<c:set var="visualCheck" value="Y" /> 
		</c:if>
				<c:if test="${visualCheck ne 'Y'}">
					<c:set var="visualCount" value="${visualCount + 1}" />
					 <p class="item"><img alt="${visualList.sysWidgDetailAlt}" src="${visualList.sysWidgDetailFlpth}"></p>
				</c:if>
		</c:forEach>
		<c:if test="${visualCheck eq 'Y' || empty listData}">
	        <p class="item"><img src="/images/sch/template/00454/main/m_visual.png" alt="꿈을 실현하는 학교 학생들이 행복한 교육"></p> 
	        <p class="item"><img src="/images/sch/template/00454/main/m_visual.png" alt="꿈을 실현하는 학교 학생들이 행복한 교육"></p>
	    </c:if>
	</div>
	
	<c:if test="${visualCheck eq 'Y' || (visualCheck ne 'Y' && visualCount > 1)}">
		<div class="control">
			<a href="" class="prev"><span class="hid">비주얼 이전</span><i class="xi-angle-left" aria-hidden="true"></i></a>
			<a href="" class="stop"><span class="hid">비주얼 정지</span><i class="xi-pause" aria-hidden="true"></i></a>
			<a href="" class="play"><span class="hid">비주얼 재생</span><i class="xi-play" aria-hidden="true"></i></a>
			<a href="" class="next"><span class="hid">비주얼 다음</span><i class="xi-angle-right" aria-hidden="true"></i></a>
		</div>
	</c:if>
</div>
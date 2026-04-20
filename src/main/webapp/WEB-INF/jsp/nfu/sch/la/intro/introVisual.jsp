<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="RSwidgInfoNm" value="RSwidgInfo${sysWidgId }" />
<c:set var="RSwidgInfoData" value="${requestScope[RSwidgInfoNm] }" />
<!-- 다건 -->
<c:set var="listNm" value="RSwidgDetailList1" />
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


<c:set var="visualCheck" value="N"/>
	<!-- 메인 비주얼 -->
					<c:if test="${introInfo.imgPath ne '' && introInfo.imgPath ne null}">
						<c:set var="visualCheck" value="Y" />
					</c:if>
					<c:if test="${visualCheck eq 'Y'}">
						<p class="visual main_visual"><img src="${introInfo.imgPath}"></p>
					</c:if>
					<c:if test="${visualCheck ne 'Y' }">
						<p class="visual"><img src="/images/sch/intro/m_visual.jpg" alt="배움이 즐거운 학교 함께 가꾸는 경남 교육"></p>
					</c:if>

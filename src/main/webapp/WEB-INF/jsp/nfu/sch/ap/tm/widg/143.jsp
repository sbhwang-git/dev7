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
		<!-- 바로가기 -->
		<div class="M_link001">
			<ul>
				<c:forEach var="itm" items="${listData}" varStatus="status">
					<c:choose>
						<c:when test="${itm.sysWidgDetailUrl eq null}">
							<li class="link_0${status.count }"><a href="javascript:void(0);" target="${itm.sysWidgDetailTrgt }" class="cursor_default">${itm.sysWidgDetailNm}</a></li>
						</c:when>
						<c:otherwise>
							<li class="link_0${status.count }"><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }">${itm.sysWidgDetailNm}</a></li>
						</c:otherwise>
					</c:choose>
				</c:forEach>
				<c:if test="${empty listData}">
					<li class="link_01"><a href="#"></a></li>
					<li class="link_02"><a href="#"></a></li>
					<li class="link_03"><a href="#"></a></li>
					<li class="link_04"><a href="#"></a></li>
				</c:if>
			</ul>
		</div>
		<!-- //바로가기 --> 


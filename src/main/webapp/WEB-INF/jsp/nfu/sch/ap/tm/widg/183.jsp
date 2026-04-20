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
		<div class="M_link011_2">
				<c:forEach var="itm" items="${listData}" varStatus="status">
					<c:if test="${!empty itm.sysWidgDetailUrl && itm.sysWidgDetailUrl ne null}">
						<c:set var="imgCheck" value="Y" />
					</c:if>
				</c:forEach>
			<ul>
				<c:choose>
					<c:when test="${imgCheck eq 'Y'}">
						<c:forEach var="itm" items="${listData}" varStatus="status">
						<c:if test="${status.count lt 9 }">
								<li class="link_0${status.count }"><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }"><span>${itm.sysWidgDetailNm}</span></a></li>
						</c:if>		
						</c:forEach>
					</c:when>
					<c:otherwise>
	                    <li class="link_01"><a href="#">학부모서비스</a></li>
	                    <li class="link_02"><a href="#">온라인투표</a></li>
	                    <li class="link_03"><a href="#">학교알리미</a></li>
	                    <li class="link_04"><a href="#">자유발언대</a></li>
	                    <li class="link_05"><a href="#">교원능력개발평가</a></li>
	                    <li class="link_06"><a href="#">디지털도서관</a></li>
	                    <li class="link_07"><a href="#">학교폭력신고</a></li>
	                    <li class="link_08"><a href="#">전자민원창구</a></li>
					</c:otherwise>
				</c:choose>
			</ul>
		</div>
		<!-- //바로가기 --> 
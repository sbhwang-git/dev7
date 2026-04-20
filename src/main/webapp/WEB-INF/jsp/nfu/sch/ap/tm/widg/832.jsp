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
		<div class="M_link064">
			<ul>
				<c:forEach var="itm" items="${listData}" varStatus="status">
					<c:if test="${not empty itm.sysWidgDetailFlpth && itm.sysWidgDetailFlpth ne ''}">
						<c:set var="imgCheck" value="Y" />
					</c:if>
				</c:forEach>
				<c:choose>
					<c:when test="${imgCheck eq 'Y'}">
						<c:forEach var="itm" items="${listData}" varStatus="status">
								<li class="link_0${status.count }"><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }"><img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" ><span>${itm.sysWidgDetailNm}</span></a></li>
						</c:forEach>
					</c:when>
					<c:otherwise>
						<li class="link_01"><a href="#"><img src="/images/sch/template/00183/main/064_link1_1.png" alt="학부모운영위원회"><span>학부모운영위원회</span></a></li>
						<li class="link_02"><a href="#"><img src="/images/sch/template/00183/main/064_link1_2.png" alt="방과후학교"><span>방과후학교</span></a></li>
						<li class="link_03"><a href="#"><img src="/images/sch/template/00183/main/064_link1_3.png" alt="교수학습지원센터"><span>교수학습지원센터</span></a></li>
						<li class="link_04"><a href="#"><img src="/images/sch/template/00183/main/064_link1_4.png" alt="사이버도서관"><span>사이버도서관</span></a></li>
						<li class="link_05"><a href="#"><img src="/images/sch/template/00183/main/064_link1_5.png" alt="사이버학습"><span>사이버학습</span></a></li>
						<li class="link_06"><a href="#"><img src="/images/sch/template/00183/main/064_link1_6.png" alt="학급홈페이지"><span>학급홈페이지</span></a></li>
					</c:otherwise>
				</c:choose>
			</ul>
		</div>
		<!-- //바로가기 --> 
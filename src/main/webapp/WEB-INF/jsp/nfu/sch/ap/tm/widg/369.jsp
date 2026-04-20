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
		<div class="M_link055">
			<ul>
				<c:forEach var="itm" items="${listData}" varStatus="status">
					<c:if test="${not empty itm.sysWidgDetailFlpth && itm.sysWidgDetailFlpth ne ''}">
						<c:set var="imgCheck" value="Y" />
					</c:if>
				</c:forEach>
				<c:choose>
					<c:when test="${imgCheck eq 'Y'}">
						<c:forEach var="itm" items="${listData}" varStatus="status">
								<li class="link_0${status.count }"><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }"><img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" ><p>${itm.sysWidgDetailNm}</p></a></li>
						</c:forEach>
					</c:when>
					<c:otherwise>
						<li class="link_01"><a href="#"><img src="/images/sch/template/00132/main/055_link01.png" alt="학교알리미"><p>학교알리미</p></a></li>
						<li class="link_02"><a href="#"><img src="/images/sch/template/00132/main/055_link02.png" alt="방과후학교"><p>방과후학교</p></a></li>
						<li class="link_03"><a href="#"><img src="/images/sch/template/00132/main/055_link03.png" alt="교원능력개발평가"><p>교원능력개발평가</p></a></li>
						<li class="link_04"><a href="#"><img src="/images/sch/template/00132/main/055_link04.png" alt="디지털도서관"><p>디지털도서관</p></a></li>
						<li class="link_05"><a href="#"><img src="/images/sch/template/00132/main/055_link05.png" alt="학부모게시판"><p>학부모게시판</p></a></li>
						<li class="link_06"><a href="#"><img src="/images/sch/template/00132/main/055_link06.png" alt="민원안내"><p>민원안내</p></a></li>
						<li class="link_07"><a href="#"><img src="/images/sch/template/00132/main/055_link07.png" alt="대입자료실"><p>대입자료실</p></a></li>
						<li class="link_08"><a href="#"><img src="/images/sch/template/00132/main/055_link08.png" alt="학습자료실"><p>학습자료실</p></a></li>
					</c:otherwise>
				</c:choose>
			</ul>
		</div>
		<!-- //바로가기 --> 
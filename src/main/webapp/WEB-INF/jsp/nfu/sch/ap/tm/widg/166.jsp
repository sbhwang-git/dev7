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
		<div class="M_link009">
				<c:forEach var="itm" items="${listData}" varStatus="status">
					<c:if test="${not empty itm.sysWidgDetailFlpth && itm.sysWidgDetailFlpth ne ''}">
						<c:set var="imgCheck" value="Y" />
					</c:if>
				</c:forEach>
				<ul>
				<c:choose>
					<c:when test="${imgCheck eq 'Y' }">
						<c:forEach var="itm" items="${listData}" varStatus="status">
								<li class="link_0${status.count }"><c:if test="${status.count ne 1}"><span class="bg_l"></span></c:if>
								<a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }"
								<c:if test ="${itm.sysWidgDetailTrgt eq '_blank'}">title="새창열림" </c:if>><img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" ><span>${itm.sysWidgDetailNm}</span></a><c:if test="${fn:length(listData) ne status.count}"><span class="bg_r"></span></c:if></li>
						</c:forEach>
					</c:when>
					<c:otherwise>
	                    <li class="link_01"><a href="#"><img src="/images/sch/template/00107/main/009_link1_1.png" alt="방과후학교"><span>방과후학교</span></a><span class="bg_r"></span></li>
	                    <li class="link_02"><span class="bg_l"></span><a href="#"><img src="/images/sch/template/00107/main/009_link1_2.png" alt="디지털도서관"><span>디지털도서관</span></a><span class="bg_r"></span></li>
	                    <li class="link_03"><span class="bg_l"></span><a href="#"><img src="/images/sch/template/00107/main/009_link1_3.png" alt="학교알리미"><span>학교알리미</span></a><span class="bg_r"></span></li>
	                    <li class="link_04"><span class="bg_l"></span><a href="#"><img src="/images/sch/template/00107/main/009_link1_4.png" alt="학부모서비스"><span>학부모서비스</span></a><span class="bg_r"></span></li>
	                    <li class="link_05"><span class="bg_l"></span><a href="#"><img src="/images/sch/template/00107/main/009_link1_5.png" alt="학급홈페이지"><span>학급홈페이지</span></a><span class="bg_r"></span></li>
	                    <li class="link_06"><span class="bg_l"></span><a href="#"><img src="/images/sch/template/00107/main/009_link1_6.png" alt="학교안전진단"><span>학교안전진단</span></a></li>
					</c:otherwise>
				</c:choose>
				</ul>
		</div>
		<!-- //바로가기 --> 
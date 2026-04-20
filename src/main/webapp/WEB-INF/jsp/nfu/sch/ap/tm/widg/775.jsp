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

<div class="M_link049">
	<c:forEach var="itm" items="${listData}" varStatus="status">
	<c:if test="${not empty itm.sysWidgDetailFlpth && itm.sysWidgDetailFlpth ne ''}">
		<c:set var="imgCheck" value="Y" />
	</c:if>
	</c:forEach>
	<ul>
		<c:choose>
			<c:when test="${imgCheck eq 'Y'}">
			<c:set var="itmCount" value="0"/>
				<c:forEach var="itm" items="${listData}" varStatus="status">
				<c:set var="itmCount" value="${itmCount+1}"/>
					<li class="link_0${status.count }"><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }"><img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" ><span>${itm.sysWidgDetailNm}</span></a></li>
				</c:forEach>
			</c:when>
			<c:otherwise>
				 <li class="link_01"><a href="#"><img src="/images/sch/template/00176/main/049_link1_1.png" alt="고입자료실"><span>고입자료실</span></a></li>
                 <li class="link_02"><a href="#"><img src="/images/sch/template/00176/main/049_link1_2.png" alt="운영위원회"><span>운영위원회</span></a></li>
                 <li class="link_03"><a href="#"><img src="/images/sch/template/00176/main/049_link1_3.png" alt="방과후학교"><span>방과후학교</span></a></li>
                 <li class="link_04"><a href="#"><img src="/images/sch/template/00176/main/049_link1_4.png" alt="학교알리미"><span>학교알리미</span></a></li>
                 <li class="link_05"><a href="#"><img src="/images/sch/template/00176/main/049_link1_5.png" alt="학습자료실"><span>학습자료실</span></a></li>
                 <li class="link_06"><a href="#"><img src="/images/sch/template/00176/main/049_link1_6.png" alt="학부모게시판"><span>학부모게시판</span></a></li>
                 <li class="link_07"><a href="#"><img src="/images/sch/template/00176/main/049_link1_7.png" alt="학교폭력신고"><span>학교폭력신고</span></a></li>
                 <li class="link_08"><a href="#"><img src="/images/sch/template/00176/main/049_link1_8.png" alt="민원안내"><span>민원안내</span></a></li>
			</c:otherwise>
		</c:choose>
	</ul>
</div>

<c:if test="${itmCount ne 8}">
	<c:if test="${itmCount eq 1}"><style>..M_link049 ul li { width:auto; float: center;} </style></c:if>
	<c:if test="${itmCount eq 2}"><style>..M_link049 ul li { width:489px;} </style></c:if>	
	<c:if test="${itmCount eq 3}"><style>..M_link049 ul li { width:325px;} </style></c:if>
	<c:if test="${itmCount eq 4}"><style>..M_link049 ul li { width:244px;} </style></c:if>
	<c:if test="${itmCount eq 5}"><style>..M_link049 ul li { width:195px;} </style></c:if>
	<c:if test="${itmCount eq 6}"><style>..M_link049 ul li { width:162px;} </style></c:if>	
	<c:if test="${itmCount eq 7}"><style>..M_link049 ul li { width:139px;} </style></c:if>
</c:if>

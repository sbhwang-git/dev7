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

<div class="M_link150">
		<c:forEach var="itm" items="${listData}" varStatus="status">
	<c:if test="${not empty itm.sysWidgDetailFlpth && itm.sysWidgDetailFlpth ne ''}">
		<c:set var="imgCheck" value="Y" />
	</c:if>
	</c:forEach>
	<ul>
		<c:choose>
			<c:when test="${imgCheck eq 'Y'}">
				<c:forEach var="itm" items="${listData}" varStatus="status">
					<li ><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }"><p class="ico"><img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" ></p><span>${itm.sysWidgDetailNm}</span></a></li>
				</c:forEach>
			</c:when>
			<c:otherwise>
				<li ><a href="#"><p class="ico"><img src="/images/sch/template/00343/main/150_link01_1.png" alt="디지털도서관"></p><span>디지털도서관</span></a></li>
                <li ><a href="#"><p class="ico"><img src="/images/sch/template/00343/main/150_link01_2.png" alt="방과후학교"></p><span>방과후학교</span></a></li>
                <li ><a href="#"><p class="ico"><img src="/images/sch/template/00343/main/150_link01_3.png" alt="내친구교육넷"></p><span>학습자료실</span></a></li>
                <li ><a href="#"><p class="ico"><img src="/images/sch/template/00343/main/150_link01_4.png" alt="내친구교육넷"></p><span>사이버도서관</span></a></li>
                <li ><a href="#"><p class="ico"><img src="/images/sch/template/00343/main/150_link01_5.png" alt="내친구교육넷"></p><span>학교알리미</span></a></li>
                <li ><a href="#"><p class="ico"><img src="/images/sch/template/00343/main/150_link01_6.png" alt="내친구교육넷"></p><span>정보공개</span></a></li>
                <li ><a href="#"><p class="ico"><img src="/images/sch/template/00343/main/150_link01_7.png" alt="내친구교육넷"></p><span>운영위원회</span></a></li>
			</c:otherwise>
		</c:choose>
	</ul>
</div>
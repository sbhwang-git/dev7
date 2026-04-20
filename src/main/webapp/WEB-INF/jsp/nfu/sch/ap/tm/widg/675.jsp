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

<div class="M_link031_3"> 
<p></p>
	<c:if test="${not empty infoData.sysWidgDetailFlpth && infoData.sysWidgDetailFlpth ne ''}">
		<c:set var="imgCheck" value="Y" />
	</c:if>
	<ul>
		<c:choose>
			<c:when test="${imgCheck eq 'Y'}">
					<li class="link_0${status.count }"><a href="${infoData.sysWidgDetailUrl}" target="${infoData.sysWidgDetailTrgt }"><img src="${infoData.sysWidgDetailFlpth}" alt="${infoData.sysWidgDetailAlt}" ><h2>${infoData.sysWidgDetailNm}</h2></a></li>
			</c:when>
			<c:otherwise>
				<a href="">
                        <h2>방과후학교</h2>
                        <img src="/images/sch/template/00165/main/031_link1_1.png" alt="방과후학교"> </a> 
			</c:otherwise>
		</c:choose>
	</ul>	
</div>
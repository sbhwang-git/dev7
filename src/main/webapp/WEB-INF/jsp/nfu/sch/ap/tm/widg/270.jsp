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


				<div class="birthday030">
					<c:choose>
						<c:when test="${empty infoData.sysWidgDetailFlpth || infoData.sysWidgDetailFlpth == null}">
							<h2>${infoData.sysWidgDetailNm}</h2>
							<a href="${infoData.sysWidgDetailUrl}" target="${infoData.sysWidgDetailTrgt }">
							<div class="birt_list">
							<p>${infoData.textData1}</p>
							<span class="imgBg"><img src="/images/sch/template/00119/main/030_img_book.png" alt=""></span>
							</div>
							</a>
						</c:when>
						<c:otherwise>
									<h2>${infoData.sysWidgDetailNm}</h2>
									<%-- <p>${infoData.sysWidgDetailUrl }</p> --%>
									<a href="${infoData.sysWidgDetailUrl}" target="${infoData.sysWidgDetailTrgt }">
									<div class="birt_list">
									<p>${infoData.textData1}</p>
								 	<span class="imgBg"><img src="${infoData.sysWidgDetailFlpth}" alt="${infoData.sysWidgDetailAlt}"></span>
									</div>
									</a>
						</c:otherwise>
					</c:choose>				
				</div>
		
	

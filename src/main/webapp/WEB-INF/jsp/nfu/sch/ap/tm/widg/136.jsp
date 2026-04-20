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
		<!-- 이미지팝업 전담경찰관 -->
				<div class="pop027_Img">
					<c:choose>
						<c:when test="${empty infoData.sysWidgDetailFlpth || infoData.sysWidgDetailFlpth == null}">
							<h2>${infoData.textData1}</h2>
							<p class="txt">${infoData.textData2}</p>
							<img src="/images/sch/template/00101/main/027_img_popbox01.png" alt="우리학교 전담 경찰관 학교내에 폭력을 예방하고 학생들의 안전한 학교생활을 위해 노력 하겠습니다 ">
						</c:when>
						<c:otherwise>
							<c:choose>
								<c:when test="${empty infoData.sysWidgDetailUrl || infoData.sysWidgDetailUrl == null}">
									<img src="${infoData.sysWidgDetailFlpth}" alt="${infoData.sysWidgDetailAlt}">
								</c:when>
								<c:otherwise>
									<h2>${infoData.textData1}</h2>
									<a href="${infoData.sysWidgDetailUrl}">
										<p class="txt">${infoData.textData2}</p>
										<img src="${infoData.sysWidgDetailFlpth}" alt="${infoData.sysWidgDetailAlt}">
									</a>
								</c:otherwise>
							</c:choose>
						</c:otherwise>
					</c:choose>				
				</div>
		<!-- // 이미지팝업 전담경찰관 --> 
		
		

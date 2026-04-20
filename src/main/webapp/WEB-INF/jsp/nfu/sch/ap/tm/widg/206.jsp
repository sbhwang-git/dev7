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
		<div class="M_link015_2">
				<c:forEach var="itm" items="${listData}" varStatus="status">
					<c:if test="${not empty itm.sysWidgDetailNm && !empty itm.sysWidgDetailNm}">
						<c:set var="imgCheck" value="Y" />
					</c:if>
				</c:forEach>
				<ul>
				<c:choose>
					<c:when test="${imgCheck eq 'Y'}">
						<c:forEach var="itm" items="${listData}" varStatus="status">
							<li class="link_0${status.count }">
								<a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }">
									<h2>${itm.sysWidgDetailNm}</h2>
									<p>${itm.textData1}</p>
									<img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" >
								</a>
							</li>
						</c:forEach>
					</c:when>
					<c:otherwise>
                     <li class="link_01">
                         <a href="#">
                             <h2>학교폭력신고</h2>
                             <p>학교폭력신고 게시판입니다.</p>
                             <img src="/images/sch/template/00112/main/015_M_link2.png" alt="아이콘이미지">
                         </a>
                     </li>
                     <li class="link_02">
                         <a href="#">
                             <h2>학부모서비스</h2>
                             <p>학부모서비스 게시판입니다.</p>
                             <img src="/images/sch/template/00112/main/015_M_link3.png" alt="아이콘이미지">
                         </a>
                     </li>
					</c:otherwise>
				</c:choose>
			</ul>
		</div>
		<!-- //바로가기 --> 
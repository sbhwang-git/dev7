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
		<div class="M_link02">
			<ul>
				<c:forEach var="itm" items="${listData}" varStatus="status">
					<c:if test="${not empty itm.sysWidgDetailFlpth && itm.sysWidgDetailFlpth ne ''}">
						<c:set var="imgCheck" value="Y" />
					</c:if>
				</c:forEach>
				<c:choose>
					<c:when test="${imgCheck eq 'Y'}">
						<c:forEach var="itm" items="${listData}" varStatus="status">
								<li class="link_0${status.count }"><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }">
								<img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" ><h3>${itm.sysWidgDetailNm}</h3><p>${itm.textData1}</p></a></li>
						</c:forEach>
					</c:when>
					<c:otherwise>
						<li class="link_01">
						<a href="#">
						<img src="/images/sch/template/00170/main/042_link02_1.png" alt="대입자료실">
						<h3>도서관안내</h3>
						<p>도서관페이지로<br /> 안내합니다.</p>
                 		</a></li>
                 		
						<li class="link_02">
						<a href="#">
						<img src="/images/sch/template/00170/main/042_link02_2.png" alt="학급홈페이지"><h3>학급홈페이지</h3>
               		   <p>학급홈페이지로<br /> 안내합니다.</p>
						</a></li>
					</c:otherwise>
				</c:choose>
			</ul>
		</div>
		<!-- //바로가기 --> 
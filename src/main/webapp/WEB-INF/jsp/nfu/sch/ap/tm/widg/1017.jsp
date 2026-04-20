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
		<div class="M_link112">
			<ul>
				<c:forEach var="itm" items="${listData}" varStatus="status">
					<c:if test="${not empty itm.sysWidgDetailFlpth && itm.sysWidgDetailFlpth ne ''}">
						<c:set var="imgCheck" value="Y" />
					</c:if>
				</c:forEach>
				<c:choose>
					<c:when test="${imgCheck eq 'Y'}">
					<c:forEach var="itm" items="${listData}" varStatus="status">
						<li><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }"><span class="img"><img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" ></span><p>${itm.sysWidgDetailNm}</p></a></li>
					</c:forEach>
					</c:when>
					<c:otherwise>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00312/main/112_link01_1.png" alt="바로가기 아이콘1"></span><p>바로가기 아이콘1</p></a></li>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00312/main/112_link01_2.png" alt="바로가기 아이콘2"></span><p>바로가기 아이콘2</p></a></li>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00312/main/112_link01_3.png" alt="바로가기 아이콘3"></span><p>바로가기 아이콘3</p></a></li>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00312/main/112_link01_4.png" alt="바로가기 아이콘4"></span><p>바로가기 아이콘4</p></a></li>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00312/main/112_link01_5.png" alt="바로가기 아이콘5"></span><p>바로가기 아이콘5</p></a></li>
					</c:otherwise>
				</c:choose>
			</ul>
		</div>
		<!-- //바로가기 --> 

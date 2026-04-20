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
		<div class="M_link110">
			<ul>
				<c:forEach var="itm" items="${listData}" varStatus="status">
					<c:if test="${not empty itm.sysWidgDetailFlpth && itm.sysWidgDetailFlpth ne ''}">
						<c:set var="imgCheck" value="Y" />
					</c:if>
				</c:forEach>
				<c:choose>
					<c:when test="${imgCheck eq 'Y'}">
					<c:forEach var="itm" items="${listData}" varStatus="status">
						<li><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }"><span class="img"><img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" ></span><span class="txt">${itm.sysWidgDetailNm}</span></a></li>
					</c:forEach>
					</c:when>
					<c:otherwise>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00310/main/110_link01_1.png" alt="아이콘 링크1"></span><span class="txt">아이콘 링크1</span></a></li>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00310/main/110_link01_2.png" alt="아이콘 링크2"></span><span class="txt">아이콘 링크2</span></a></li>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00310/main/110_link01_3.png" alt="아이콘 링크3"></span><span class="txt">아이콘 링크3</span></a></li>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00310/main/110_link01_4.png" alt="아이콘 링크4"></span><span class="txt">아이콘 링크4</span></a></li>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00310/main/110_link01_5.png" alt="아이콘 링크5"></span><span class="txt">아이콘 링크5</span></a></li>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00310/main/110_link01_6.png" alt="아이콘 링크6"></span><span class="txt">아이콘 링크6</span></a></li>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00310/main/110_link01_7.png" alt="아이콘 링크7"></span><span class="txt">아이콘 링크7</span></a></li>
						<li><a href="#"><span class="img"><img src="/images/sch/template/00310/main/110_link01_8.png" alt="아이콘 링크8"></span><span class="txt">아이콘 링크8</span></a></li>
					</c:otherwise>
				</c:choose>
			</ul>
		</div>
		<!-- //바로가기 --> 

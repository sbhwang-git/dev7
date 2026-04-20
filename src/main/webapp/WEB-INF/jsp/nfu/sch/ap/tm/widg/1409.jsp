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

	<div class="M_link00414">
	<ul> 
		<c:forEach var="itm" items="${listData}" varStatus="status">
			<c:if test="${not empty itm.sysWidgDetailFlpth && itm.sysWidgDetailFlpth ne ''}">
				<c:set var="imgCheck" value="Y" />
			</c:if>
		</c:forEach>
		<c:choose> 
			<c:when test="${imgCheck eq 'Y'}">
			<c:forEach var="itm" items="${listData}" varStatus="status">
				<li><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }">
					<p class="img"><img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" ></p>
					<p class="txt"><span><em>${itm.sysWidgDetailNm}</em></span></p>
				</a></li>
			</c:forEach>
			</c:when>
			<c:otherwise>
				 <c:forEach begin="1" step="1" end="4" varStatus="status">
					<li>
						<a href="javascript:alert('연결된메뉴가없습니다.')">
							<p class="img"><img src="/images/sch/template/00414/main/00414_link01_icn0${status.count}.png"></p>
							<p class="txt"><span><em>아이콘${status.count}</em></span></p>
						</a> 
					</li>
				</c:forEach>
			</c:otherwise>
		</c:choose>
	</ul>
</div>
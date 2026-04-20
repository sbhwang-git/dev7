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

<div class="M_link021_1">
	<c:forEach var="itm" items="${listData}" varStatus="status">
	<c:if test="${not empty itm.sysWidgDetailFlpth && itm.sysWidgDetailFlpth ne ''}">
		<c:set var="imgCheck" value="Y" />
	</c:if>
	</c:forEach>
	<ul>
		<c:choose>
			<c:when test="${imgCheck eq 'Y'}">
				<c:forEach var="itm" items="${listData}" varStatus="status">
					<li class="link_0${status.count }"><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }"><img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" ><span>${itm.sysWidgDetailNm}</span><p>${itm.textData1}</p></a></li>
				</c:forEach>
			</c:when>
			<c:otherwise>
				 <li><a href="#"><img src="/images/sch/template/00160/main/021_link01.png" alt="운영위원회"><span>운영위원회</span>
                      <p>안내 페이지로 이동합니다안내 페이지로 이동합니다</p>
                      </a></li>
                  <li><a href="#"><img src="/images/sch/template/00160/main/021_link02.png" alt="고입자료실"><span>고입자료실</span>
                      <p>안내 페이지로 이동합니다</p>
                      </a></li>
                  <li><a href="#"><img src="/images/sch/template/00160/main/021_link03.png" alt="방과후학교"><span>방과후학교</span>
                      <p>안내 페이지로 이동합니다</p>
                      </a></li>
                  <li><a href="#"><img src="/images/sch/template/00160/main/021_link04.png" alt="학부모서비스"><span>학부모서비스</span>
                      <p>안내 페이지로 이동합니다</p>
                      </a></li>
			</c:otherwise>
		</c:choose>
	</ul>
</div>
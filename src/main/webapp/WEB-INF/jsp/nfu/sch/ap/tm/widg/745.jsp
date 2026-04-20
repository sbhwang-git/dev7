<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="RSwidgInfoNm" value="RSwidgInfo${sysWidgId }" />
<c:set var="RSwidgInfoData" value="${requestScope[RSwidgInfoNm] }" />
<!-- 다건 -->
<c:set var="listNm" value="RSwidgDetailList${sysWidgId }" />
<c:set var="infoData" value="${requestScope[listNm] }" />
<!-- 단건 -->
<c:set var="infoNm" value="RSwidgDetailInfo${sysWidgId }" />
<c:set var="infoData" value="${requestScope[infoNm] }" />
<!-- 팝업 -->
<c:set var="popListNm" value="RSpopList${infoData.sysWidgDetailSn }" />
<c:set var="popZList" value="${requestScope[popListNm] }" />
<!-- 단건 게시판 게시물 -->
<c:set var="nttListNm" value="RSnttList${infoData.sysWidgDetailSn}" />
<c:set var="nttinfoData" value="${requestScope[nttListNm] }" />

<c:set var="imgCheck" value="N"/>

<!-- 바로가기 -->
<div class=M_link044_3>
         <c:if test="${infoData.sysWidgDetailNm ne '타이틀' && infoData.sysWidgDetailNm ne null}">
            <c:set var="imgCheck" value="Y" />
         </c:if>
      <ul>
      <li>
         <c:choose>
         <c:when test="${imgCheck eq 'Y'}">
            <a href="${infoData.sysWidgDetailUrl}" target="${infoData.sysWidgDetailTrgt }">
			<img src="${infoData.sysWidgDetailFlpth}" alt="${infoData.sysWidgDetailAlt}" >
			<span>${infoData.sysWidgDetailNm}</span>
			<p>${infoData.textData1}</p></a>
         </c:when>
         <c:otherwise>
         		<a href="javascript:"><h2>학급홈페이지</h2><p></p></a>
         </c:otherwise>
      </c:choose>
      </li>
      </ul>   
</div>
<!-- //바로가기 --> 

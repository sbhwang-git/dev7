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
      <div class="sch_police037">
               <c:if test="${infoData.sysWidgDetailNm ne '타이틀' && infoData.sysWidgDetailNm ne null}">
                  <c:set var="imgCheck" value="Y" />
               </c:if>
            <c:choose>
               <c:when test="${imgCheck eq 'Y'}">
                <a href="${infoData.sysWidgDetailUrl}" target="${infoData.sysWidgDetailTrgt }"><h2>${infoData.sysWidgDetailNm}</h2><p class="info">${infoData.textData1}</p>
                <p class="img"><img src="/images/sch/template/00169/main/037_img_police.png" alt="전담경찰관 이미지"></p></a>
               </c:when>
               <c:otherwise>
               		<a href="javascript:"><h2>학급홈페이지</h2>
               		<p class="info">학교내에 폭력을 예방하고 학생들의 안전한 학교생활을 위해 노력 하겠습니다 </p>
               		<p class="img"><img src="/images/sch/template/00169/main/037_img_police.png" alt="전담경찰관 이미지"></p>
               		</a>
               </c:otherwise>
            </c:choose>
      </div>
      <!-- //바로가기 --> 
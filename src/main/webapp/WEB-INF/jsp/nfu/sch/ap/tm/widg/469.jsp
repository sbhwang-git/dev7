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
      <div class=M_link070_2>
               <c:if test="${infoData.sysWidgDetailNm ne '타이틀' && infoData.sysWidgDetailNm ne null}">
                  <c:set var="imgCheck" value="Y" />
               </c:if>
            <c:choose>
               <c:when test="${imgCheck eq 'Y'}">
                  <a href="${infoData.sysWidgDetailUrl}" target="${infoData.sysWidgDetailTrgt }"> <h2>${infoData.sysWidgDetailNm}</h2><p>${infoData.textData1}</p>
               	  <img src="/images/sch/template/00189/main/070_link2_1.png">
               	 </a>
               </c:when>
               <c:otherwise>
               		 <h2>학급홈페이지</h2><p>학급홈페이지 바로가기 입니다.</p>
		             <img src="/images/sch/template/00189/main/070_link2_1.png">
		             <a href="javascript:" class="btn_more" title="더보기"></a>
               </c:otherwise>
            </c:choose>
      </div>
      <!-- //바로가기 --> 
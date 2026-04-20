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
      <div class="M_link064_2">
       <h2 class="hid">바로가기</h2>
         <ul>
            <c:forEach var="itm" items="${listData}" varStatus="status">
               <c:if test="${!empty itm.sysWidgDetailUrl && itm.sysWidgDetailUrl ne null}">
                  <c:set var="imgCheck" value="Y" />
               </c:if>
            </c:forEach>
            <c:choose>
            	<c:when test="${imgCheck eq 'Y'}">
		            <c:forEach var="itm" items="${listData}" varStatus="status">
		                  <li><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }"><span>${itm.sysWidgDetailNm}</span><img src="/images/sch/template/00183/main/064_btn_more4.png" alt="${itm.sysWidgDetailNm}" /></a></li>
		            </c:forEach>
            	</c:when>
            	<c:otherwise>
                    <li ><a href="#"><span>입학안내</span><img src="/images/sch/template/00183/main/064_btn_more4.png" alt="입학안내 더보기" />
                    </a></li>
                    <li ><a href="#"><span>학부모서비스</span><img src="/images/sch/template/00183/main/064_btn_more4.png" alt="학부모서비스 더보기" /></a></li>
                    <li ><a href="#"><span>기숙형고교안내</span><img src="/images/sch/template/00183/main/064_btn_more4.png" alt="기숙형고교안내 더보기" /></a></li>
                    <li ><a href="#"><span>학교회계현황</span><img src="/images/sch/template/00183/main/064_btn_more4.png" alt="학교회계현황 더보기" /></a></li>
                    <li ><a href="#"><span>교원능력개발평가</span><img src="/images/sch/template/00183/main/064_btn_more4.png" alt="교원능력개발평가 더보기" /></a></li>
                    <li ><a href="#"><span>학교운영위원회</span><img src="/images/sch/template/00183/main/064_btn_more4.png" alt="학교운영위원회 더보기" /></a></li>
                    <li ><a href="#"><span>학교폭력신고센터</span><img src="/images/sch/template/00183/main/064_btn_more4.png" alt="학교폭력신고센터 더보기" /></a></li>
                    <li ><a href="#"><span>방과후학교</span><img src="/images/sch/template/00183/main/064_btn_more4.png" alt="방과후학교 더보기" /></a></li>
            	</c:otherwise>
            </c:choose>

         </ul>
      </div>
      <!-- //바로가기 --> 



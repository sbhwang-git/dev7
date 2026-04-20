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
      <div class="M_link054">
         <ul>
            <c:forEach var="itm" items="${listData}" varStatus="status">
               <c:if test="${itm.sysWidgDetailNm ne '' && itm.sysWidgDetailNm ne null}">
                  <c:set var="imgCheck" value="Y" />
               </c:if>
            </c:forEach>
            <c:choose>
            	<c:when test="${imgCheck eq 'Y'}">
            	<c:forEach var="itm" items="${listData}" varStatus="status">
                  <li class="link_0${status.count }"><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }"><span>${itm.sysWidgDetailNm}</span></a></li>
            	</c:forEach>
            	</c:when>
            	<c:otherwise>
                  			<li class="link_01"><a href="#"><span>교원능력개발평가시스템</span></a></li>
                            <li class="link_02"><a href="#"><span>커리어넷</span></a></li>
                            <li class="link_03"><a href="#"><span>업무포털</span></a></li>
                            <li class="link_04"><a href="#"><span>내자녀바로알기</span></a></li>
                            <li class="link_05"><a href="#"><span>학교알리미</span></a></li>
                            <li class="link_06"><a href="#"><span>방과후학교 수강신청</span></a></li>
                            <li class="link_07"><a href="#"><span>독서교육종합지원시스템</span></a></li>
                            <li class="link_08"><a href="#"><span>학교홍보영상</span></a></li>
                            <li class="link_09"><a href="#"><span>에듀넷</span></a></li>
                            <li class="link_10"><a href="#"><span>입학전형요강</span></a></li>

            	</c:otherwise>
            </c:choose>
         </ul>
      </div>
      <!-- //바로가기 --> 



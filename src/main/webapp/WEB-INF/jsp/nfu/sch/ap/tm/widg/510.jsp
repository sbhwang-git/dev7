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
      <div class="M_link077_2">
      	 <ul>
      	
               <c:if test="${infoData.sysWidgDetailNm ne '타이틀' && infoData.sysWidgDetailNm ne null}">
                  <c:set var="imgCheck" value="Y" />
               </c:if>
            <c:choose>
               <c:when test="${imgCheck eq 'Y'}">
                <li class="link2_01"><a href="${infoData.sysWidgDetailUrl}" target="${infoData.sysWidgDetailTrgt }"><img src="/images/sch/template/00147/main/077_link2_1.png" alt=""><span>${infoData.sysWidgDetailNm}</span><p>${infoData.textData1}</p></a></li>
               </c:when>
               <c:otherwise>
               		<li class="link2_01">
               		<a href="${infoData.sysWidgDetailUrl}"><img src="/images/sch/template/00147/main/077_link2_1.png" alt=""><span>${infoData.sysWidgDetailNm}</span> 
               		<p>${infoData.textData1}</p>
               		</a>
               		</li>
               </c:otherwise>
            </c:choose>
            </ul>
      </div>
      <!-- //바로가기 --> 


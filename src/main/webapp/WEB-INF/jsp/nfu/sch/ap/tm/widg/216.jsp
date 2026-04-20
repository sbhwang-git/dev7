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

<c:set var="popListNm" value="RSpopList${infoData.sysWidgDetailSn }" />
<c:set var="popZList" value="${requestScope[popListNm] }" />

<div class="pop016">
	<h2>${infoData.sysWidgDetailNm }</h2>
		<div class="pop_cnt pop" id="popup">
	 <div class="nss_pg control"> 
			<span class="popupCount"><strong>1</strong>/${fn:length(popZList) }</span>
			<a href="javascript:" rel="prev" class="pre" title="이전페이지">이전페이지</a>
			<a href="javascript:" rel="stop" class="stop" title="일시정지">일시정지</a>
			<a href="javascript:" rel="play" class="play" title="재생">재생</a>
			<a href="javascript:" rel="next" class="next" title="다음페이지">다음페이지</a>
		</div>     
		<ul class="pop_img">
          	<c:forEach var="pop" items="${popZList }" varStatus="status">
			<c:if test="${status.index eq 0 }">
				<c:set var="classOn" value="on" />
			</c:if>
             <c:if test="${status.index > 0 }">
             	<c:set var="classOn" value="" />
             	<c:set var="classCurrent" value="" />
             </c:if>
            <li class="${classOn }"><a href="${pop.url }" title="${pop.title }" <c:if test="${pop.newWinAt eq 'Y' }">target="_blank"</c:if>><img src="${pop.fileStreCours }" alt="${pop.title }" /></a></li>
             </c:forEach>
       </ul>
      
      <!-- 180713 : 팝업리스트 레이어추가 --> 
      <a href="javascript:" class="list" id="Pop_ListOpen" title="리스트보기">리스트보기</a><!-- 리스트보기 클릭시 아래 div 스타일 display:block; 로 변경 -->
      <div class="pop_layer_box">
          <div class="pop_layer">
              <h3>${infoData.sysWidgDetailNm }</h3>
      		  <ul>
				<c:forEach var="pop" items="${popZList }" varStatus="status">
                  	<li><a href="${pop.url }" title="${pop.title }" <c:if test="${pop.newWinAt eq 'Y' }">target="_blank"</c:if>>${pop.popupTitle }</a></li>
                </c:forEach>
			  </ul>
              <a href="javascript:" class="pop_close" id="Pop_ListClose">닫기</a> </div>
      </div>
      <!-- //180713 : 팝업리스트 레이어추가 --> 
      </div>
  </div>
  
  
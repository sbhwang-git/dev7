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

<div class="pop009">
		<div class="pop_cnt pop" id="popup">
			<h2>${infoData.sysWidgDetailNm }</h2>
			<div class="nss_pg control"> 
				<span class="popupCount"><strong>1</strong>/${fn:length(popZList) }</span>
				<a href="javascript:#popup" rel="prev" class="pre" title="이전">이전</a> 
				<a href="javascript:#popup" rel="stop" class="stop" title="정지">정지</a> 
				<a href="javascript:#popup" rel="play" class="play" title="재생">재생</a> 
				<a href="javascript:#popup" rel="next" class="next" title="다음">다음</a> 
			</div>
			<ul class="pop_img">

           	<c:set var="classOn" value="" />
			<c:forEach var="pop" items="${popZList }" varStatus="status">
			<c:if test="${status.index eq 0 }">
				<c:set var="classOn" value="on" />
			</c:if>
                   	<c:if test="${status.index > 0 }">
                   		<c:set var="classOn" value="" />
                   		<c:set var="classCurrent" value="" />
                   	</c:if>
                   	<c:if test="${ctx eq 'gamcheon-p'}">
	                   	<c:if test="${pop.popupSn eq 50011280 ||
	                   	pop.popupSn eq 50005805 ||pop.popupSn eq 50005806 ||
	                   	pop.popupSn eq 50005200 || pop.popupSn eq 50004289 }">
	                   	<c:choose>
	                   		<c:when test="${pop.newWinAt eq 'Y' }">
			               		<li class="${classOn }"><a href="${pop.url }" title="${pop.popupTitle } 새창열림" target="_blank">
	        	       		</c:when>
	            	   		<c:otherwise>
	               				<li class="${classOn }"><a href="${pop.url }" title="${pop.popupTitle }">
	               			</c:otherwise>
	               		</c:choose>
	               		<img src="${pop.fileStreCours }" alt="${pop.popupCn }" /></a></li>
	                	</c:if>
	                </c:if>
	                <c:if test="${ctx ne 'gamcheon-p'}">
	                   	<c:choose>
	                   		<c:when test="${pop.newWinAt eq 'Y' }">
			               		<li class="${classOn }"><a href="${pop.url }" title="${pop.popupTitle } 새창열림" target="_blank">
	        	       		</c:when>
	            	   		<c:otherwise>
	               				<li class="${classOn }"><a href="${pop.url }" title="${pop.popupTitle }">
	               			</c:otherwise>
	               		</c:choose>
	               		
	                   	<img src="${pop.fileStreCours }" alt="${pop.popupCn }" /></a></li>
                   	</c:if>
                	</c:forEach>
			</ul>
				<a href="javascript:" class="list" id="Pop_ListOpen" title="리스트보기">리스트보기</a> 

			<div class="pop_layer_box">
					<div class="pop_layer">
							<h3>${infoData.sysWidgDetailNm }</h3>
							<ul>
								<c:forEach var="pop" items="${popZList }" varStatus="status">
								<c:if test="${ctx eq 'gamcheon-p'}">
				                   	<c:if test="${pop.popupSn eq 50011280 ||
				                   	pop.popupSn eq 50005805 ||pop.popupSn eq 50005806 ||
				                   	pop.popupSn eq 50005200 || pop.popupSn eq 50004289 }">
				                   	<c:choose>
                   						<c:when test="${pop.newWinAt eq 'Y' }">
               								<li class="${classOn }"><a href="${pop.url }" title="${pop.popupTitle } 새창열림" target="_blank">
               							</c:when>
					               		<c:otherwise>	
						               		<li class="${classOn }"><a href="${pop.url }" title="${pop.popupTitle }">
               							</c:otherwise>
               						</c:choose>
               					${pop.popupTitle }</a></li>
				                   	</c:if>
				                </c:if>
				                <c:if test="${ctx ne 'gamcheon-p'}">
		                    		<c:choose>
                   						<c:when test="${pop.newWinAt eq 'Y' }">
               								<li class="${classOn }"><a href="${pop.url }" title="${pop.popupTitle } 새창열림" target="_blank">
               							</c:when>
					               		<c:otherwise>	
						               		<li class="${classOn }"><a href="${pop.url }" title="${pop.popupTitle }">
               							</c:otherwise>
               						</c:choose>
               						${pop.popupTitle }</a></li>
               					</c:if>
		                    	</c:forEach>
							</ul>
							<a href="javascript:" class="pop_close" id="Pop_ListClose">닫기</a> </div>
			</div>
		</div>
	</div>
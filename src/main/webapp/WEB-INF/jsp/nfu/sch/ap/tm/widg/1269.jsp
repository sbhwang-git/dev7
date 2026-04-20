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

<div class="pop156">
		<div class="pop_cnt pop" id="popup">
			<h2>${infoData.sysWidgDetailNm eq null ? '알림판' : infoData.sysWidgDetailNm }</h2>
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
               		<li class="${classOn }"><a href="${pop.url }" title="${pop.title }" <c:if test="${pop.newWinAt eq 'Y' }">target="_blank"</c:if>>
               			<img src="${pop.fileStreCours }" alt="${pop.title }" />
               		</a></li>
               	</c:forEach>
			</ul>
			<div class="nss_pg control"> 
				<span><strong>1</strong> / 7</span>
				<a href="javascript:;" rel="prev" class="prev"><i class="xi-angle-left" aria-hidden="true"></i><span class="hid">이전페이지</span></a>
				<a href="javascript:;" rel="stop" class="stop"><i class="xi-pause" aria-hidden="true"></i><span class="hid">일시정지</span></a>
				<a href="javascript:;" rel="play" class="play" title="재생"><i class="xi-play" aria-hidden="true"></i><span class="hid">재생</span></a>
				<a href="javascript:;"  rel="next" class="next"><i class="xi-angle-right" aria-hidden="true"></i><span class="hid">다음페이지</span></a>
				<a href="javascript:;" class="list" id="Pop_ListOpen"><i class="xi-bars" aria-hidden="true"></i><span class="hid">리스트보기</span></a>
			</div>
			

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
		</div>
	</div>

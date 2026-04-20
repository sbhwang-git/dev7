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
                    
                    		<div class="box_pop" id="popup">
								<div class="pop_cnt">
									<h2>${infoData.sysWidgDetailNm }</h2>
									<ul class="pop">
									<c:forEach var="pop" items="${popZList }" varStatus="status">
			                    		<li><a href="${pop.url }" title="${pop.title }" <c:if test="${pop.newWinAt eq 'Y' }">target="_blank"</c:if>><img src="${pop.fileStreCours }" alt="${pop.title }"></a></li>
			                    	</c:forEach>
									</ul>
									<div class="control"> 
										<span><strong>1</strong>/1</span>
										<a href="javascript:" rel="prev" class="prev" title="이전">이전</a> 
										<a href="javascript:" rel="stop" class="stop" title="정지">정지</a> 
										<a href="javascript:" rel="play" class="play" title="재생">재생</a> 
										<a href="javascript:" rel="next" class="next" title="다음">다음</a> 
									</div>
								</div>
							</div>

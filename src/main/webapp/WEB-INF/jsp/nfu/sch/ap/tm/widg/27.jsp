<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="listNm" value="RSwidgDetailInfo${sysWidgId }" />
<c:set var="detailNm" value="RSpopList${requestScope[listNm].sysWidgDetailSn }" />
<c:set var="dataList" value="${requestScope[detailNm] }" />

                    <h2>${requestScope[listNm].sysWidgDetailNm }</h2>
                    <ul class="pop">
                    	<c:forEach var="pop" items="${dataList }" varStatus="status">
                    	<li class="widget27_pop_img"><a href="${pop.url }" title="${pop.title }" <c:if test="${pop.newWinAt eq 'Y' }">target="_blank"</c:if>><img src="${pop.fileStreCours }" alt="${pop.title }"></a></li>
                    	</c:forEach>
                    </ul>
                    <div class="control"> <a href="#popup01" rel="prev" class="prev" title="이전">이전</a> <a href="#popup01" rel="stop" class="stop" title="정지">정지</a> <a href="#popup01" rel="play" class="play" title="재생">재생</a> <a href="#popup01" rel="next" class="next" title="다음">다음</a></div>

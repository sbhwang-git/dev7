<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page	import="egovframework.nfu.utlsch.WebFilterUtil"%>

<script>
$( function() {
	$(".widget26 h2 a").on("click",function(){
		$(".widget26 h2 a").removeClass("current");
		$(".widget26 .notibox").removeClass("on");
		$(this).addClass("current");
		$(this).parent().next(".notibox").addClass("on");
	});
});
</script>
<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="listNm" value="RSwidgDetailList${sysWidgId }" />
<c:set var="dataList" value="${requestScope[listNm] }" />


				<c:forEach var="bbs" items="${dataList }" varStatus="status">
                	<c:set var="nttNm" value="RSnttList${bbs.sysWidgDetailSn}" />
                	<c:set var="nttList" value="${requestScope[nttNm] }" />
                	<c:set var="classOn" value="" />
                	<c:set var="classCurrent" value="" />
                   	<c:if test="${status.index eq 0 }">
                   		<c:set var="classOn" value=" on" />
                   		<c:set var="classCurrent" value="current" />
                   	</c:if>
                   	<c:if test="${status.index > 0 }">
                   		<c:set var="classOn" value="" />
                   		<c:set var="classCurrent" value="" />
                   	</c:if>
                	<h2 class="tit_${status.count } titIcon"><a href="javascript:" class="${classCurrent }" title="${bbs.sysWidgDetailNm }">${bbs.sysWidgDetailNm }</a></h2>
                    <div class="notibox${classOn }">
                    	<c:set var="listYn" value="N" />
                    	<c:if test="${!empty nttList }">
                    		<c:forEach var="ntt" items="${nttList }" varStatus="status1">
	                    		<c:choose>
	                    			<c:when test="${status1.index eq 0 }">
	                    <div class="top_list">
	                    	<a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${bbs.menuId }">
								<p class="img"><img src="${ntt.flpth }" alt="${ntt.nttSj }"></p>
								<dl>	
									<dt>${ntt.nttSj}</dt>
									<dd><c:out value="${ntt.nttCn}"/></dd>
									<dd class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy.MM.dd"/></dd>
								</dl>
							</a>
						</div>
										<c:if test="${fn:length(nttList) > 1 }">
						<div class="list_box">				
							<ul>										
										<c:set var="listYn" value="Y" />
										</c:if>
									</c:when>
									<c:otherwise>
                            	<li><a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${bbs.menuId }">${ntt.nttSj}</a><span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy-MM-dd"/></span></li>
	                        		</c:otherwise>
	                        	</c:choose>
	                        </c:forEach>	
	                        <c:if test="${listYn eq 'Y' }">
							</ul>
						</div>
							</c:if>
                        </c:if>
                        <a href="/${ctx }/na/ntt/selectNttList.do?mi=${bbs.menuId }&bbsId=${bbs.bbsId}" class="btn_more" title="더보기">+ 더보기</a> 
                    </div>
                </c:forEach>
                

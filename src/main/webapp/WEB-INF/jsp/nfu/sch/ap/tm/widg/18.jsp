<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<script>
$( function() {
	$(".widget18_notice01 h2 a").on("click",function(){
		$(".widget18_notice01 h2 a").removeClass("current");
		$(".widget18_notice01 .list_box").removeClass("on");
		$(this).addClass("current");
		$(this).parent().next(".list_box").addClass("on");
	});
});
</script>
<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="listNm" value="RSwidgDetailList${sysWidgId }" />
<c:set var="dataList" value="${requestScope[listNm] }" />

						 <div class="widget18_notice01 widgDetail">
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
		                	<h2 class="tit_${status.count }"><a href="javascript:" class="${classCurrent }">${bbs.sysWidgDetailNm }</a></h2>
		                    <div class="list_box${classOn }">
		                    	<c:if test="${!empty nttList }">
		                        <ul class="ul_list">
		                        	<c:forEach var="ntt" items="${nttList }" varStatus="status1">
		                            <li><a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${bbs.menuId }">${ntt.nttSj}</a><span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="MM.dd"/></span></li>
		                            </c:forEach>
		                        </ul>
		                        </c:if>
		                        <a href="/${ctx }/na/ntt/selectNttList.do?mi=${bbs.menuId }&bbsId=${bbs.bbsId}" class="btn_more" title="더보기">+ 더보기</a> 
		                    </div>
		                	</c:forEach>
		                </div>
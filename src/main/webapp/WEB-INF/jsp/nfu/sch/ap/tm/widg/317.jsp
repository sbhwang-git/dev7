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
<c:set var="bbs" value="${requestScope[infoNm] }" />
<!-- 팝업 -->
<c:set var="popListNm" value="RSpopList${infoData.sysWidgDetailSn }" />
<c:set var="popZList" value="${requestScope[popListNm] }" />
<!-- 단건 게시판 게시물 -->
<c:set var="nttListNm" value="RSnttList${infoData.sysWidgDetailSn}" />
<c:set var="nttListData" value="${requestScope[nttListNm] }" />


				<div class="notice074_2 bg_mint">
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
                   	
                	<h2 class="tit_${status.count } ${classCurrent}">${bbs.sysWidgDetailNm }</h2>
                       	<c:forEach var="ntt" items="${nttList }" varStatus="status1">
                       		<c:if test="${status1.count eq 1 }">
                       		<a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${ntt.menuId }">
                             <dl>
	                       		<dt>${ntt.nttSj}</dt>
	                       		<dd>${ntt.nttCn}</dd>
	                       		<dd class="date"><fmt:formatDate value="${ntt.regDt}" pattern="YYYY.MM.dd"/></dd>
	                         </dl>
	                         </a> 
                       		</c:if>
	                    </c:forEach>
                    
                    	<ul class="ul_list">
                    	<c:forEach var="ntt" items="${nttList }" varStatus="status1">
                    		<c:if test="${status1.count gt 1 }">
	                            <li><a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${ntt.menuId }">${ntt.nttSj}</a></li>
                    		</c:if>
	                    </c:forEach>
						</ul>
						<c:choose>
						<c:when test="${bbs.sysWidgBbsTy eq 'COLCT'}">
						<a href="/${ctx }/co/col/selectColctList.do?mi=${bbs.menuId}" class="btn_more" title="더보기"><img src="/images/sch/web/${ctx}/main/074_btn_more2.png" alt="더보기 "></a>
						</c:when>
						<c:otherwise>
                        <a href="/${ctx }/na/ntt/selectNttList.do?mi=${bbs.menuId }&bbsId=${bbs.bbsId}" class="btn_more" title="더보기"><img src="/images/sch/web/${ctx}/main/074_btn_more2.png" alt="더보기 "></a> 
						</c:otherwise>
						</c:choose>
			</div>
			
<script>
$( function() {
	$(".notice053 h2").on("click",function(){
		$(".notice053 h2").removeClass("current");
		$(".notice053 .list_box").removeClass("on");
		$(this).addClass("current");
		$(this).next(".list_box").addClass("on");
	});
});
</script>
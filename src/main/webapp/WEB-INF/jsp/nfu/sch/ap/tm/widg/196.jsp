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
				<div class="notice014">
				<c:forEach var="bbs" items="${listData }" varStatus="status">
                	<c:set var="nttNm" value="RSnttList${bbs.sysWidgDetailSn}" />
                	<c:set var="nttList" value="${requestScope[nttNm] }" />
                	<c:set var="classOn" value="" />
                	<c:set var="classCurrent" value="" />
                   	<c:if test="${status.index eq 0 }">
                   		<c:set var="classOn" value=" on" />
                   		<c:set var="classCurrent" value=" current" />
                   	</c:if>
                	<h2 class="tit_${status.count}${classCurrent}"><a href="javascript:" title="${bbs.sysWidgDetailNm }">${bbs.sysWidgDetailNm }</a></h2>
                    <div class="list_box${classOn}">
                    	<div>
                       	<c:forEach var="ntt" items="${nttList }" varStatus="status1">
                       		<c:if test="${status1.count eq 1 }">
                         <div class="top_list"> <a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${ntt.menuId }">
                         <dl>
	                       		<dt>${ntt.nttSj}</dt>
	                       		<dd>
	                       		<c:choose>
	                       			<c:when test="${fn:length(ntt.nttCn) ge 50 }">
	                       				<c:out value="${fn:substring(ntt.nttCn,0,50)}..."/>
	                       			</c:when>
	                       			<c:otherwise>
	                       				<c:out value="${ntt.nttCn}"/>
	                       			</c:otherwise>
	                       		</c:choose>
	                       		</dd>
	                       		<dd class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy-MM-dd"/></dd>
	                         </dl></a> 
	                        </div>
                       		</c:if>
	                    </c:forEach>
                    	</div>
                    
                    
                    	<ul class="ul_list">
                    	<c:forEach var="ntt" items="${nttList }" varStatus="status1">
                    		<c:if test="${status1.count lt 4 }">
	                            <li><a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${ntt.menuId }">${ntt.nttSj}</a><span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy-MM-dd"/></span></li>
                    		</c:if>
	                    </c:forEach>	
						</ul>
                        <c:choose>
						<c:when test="${bbs.sysWidgBbsTy eq 'COLCT'}">
                        <a href="/${ctx }/co/col/selectColctList.do?mi=${bbs.menuId}" class="btn_more" title="더보기"><span>${bbs.sysWidgDetailNm } 더보기</span></a>			
						</c:when>
						<c:otherwise>
                        <a href="/${ctx }/na/ntt/selectNttList.do?mi=${bbs.menuId }&bbsId=${bbs.bbsId}" class="btn_more" title="더보기"><span>${bbs.sysWidgDetailNm } 더보기</span></a> 
						</c:otherwise>
						</c:choose>  
                    </div>
                </c:forEach>
			</div>
			
<script>
$( function() {
	$(".notice014 h2").on("click",function(){
		$(".notice014 h2").removeClass("current");
		$(".notice014 .list_box").removeClass("on");
		$(this).addClass("current");
		$(this).next(".list_box").addClass("on");
	});
});
</script>





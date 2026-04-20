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
						
				<div class="notice_02 widget45">
				<c:forEach var="bbs" items="${listData }" varStatus="status">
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
                	<h2 class="tit_${status.count }"><a href="javascript:" class="${classCurrent }" title="${bbs.sysWidgDetailNm }">${bbs.sysWidgDetailNm }</a></h2>
                    <div class="list_box${classOn }">
                    	<c:set var="listYn" value="N" />
                    	<c:if test="${!empty nttList }">
                    		<c:forEach var="ntt" items="${nttList }" varStatus="status1">
	                    		<c:choose>
	                    			<c:when test="${status1.index eq 0 }">
	                    <div class="top_list">	
	                    	<a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${bbs.menuId }">
	                    		<span class="img"><img src="/images/sch/template/00041/main/img_notice1.png" alt=""></span>
								<dl>
									<dt>${ntt.nttSj}</dt>
									<dd><c:out value="${ntt.nttCn}"/></dd>
									<dd class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy.MM.dd"/></dd>
								</dl>
							</a>
						</div>
										<c:if test="${fn:length(nttList) > 1 }">
						<ul class="ul_list">										
										<c:set var="listYn" value="Y" />
										</c:if>
									</c:when>
									<c:otherwise>
                            <li><a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${bbs.menuId }">${ntt.nttSj}</a><span><fmt:formatDate value="${ntt.regDt}" pattern="yyyy-MM-dd"/></span></li>
	                        		</c:otherwise>
	                        	</c:choose>
	                        </c:forEach>	
	                        <c:if test="${listYn eq 'Y' }">
						</ul>
							</c:if>
                        </c:if>
                        <a href="/${ctx }/na/ntt/selectNttList.do?mi=${bbs.menuId }&bbsId=${bbs.bbsId}" class="btn_more" title="더보기">${bbs.sysWidgDetailNm } 더보기</a> 
                    </div>
                </c:forEach>
			</div>
			
<script>
$( function() {
	$(".widget45 h2 a").on("click",function(){
		$(".widget45 h2 a").removeClass("current");
		$(".widget45 .list_box").removeClass("on");
		$(this).addClass("current");
		$(this).parent().next(".list_box").addClass("on");
	});
});
</script>


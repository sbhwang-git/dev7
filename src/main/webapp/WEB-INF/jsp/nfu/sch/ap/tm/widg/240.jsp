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

				<div class="notice024_2">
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
                   	
                	<h2 class="tit_${status.count }"><a href="javascript:" class="${classCurrent}" title="${bbs.sysWidgDetailNm }">${bbs.sysWidgDetailNm }</a></h2>
                    <div class="list_box${classOn }">
                       	<c:forEach var="ntt" items="${nttList }" varStatus="status1">
                       	<c:if test="${status1.count eq 1 }">
                         <div class="top_list"> <a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${ntt.menuId }">
                         <p class="img"><img src="/images/sch/template/00116/main/img_notice2.png" alt="게시판 아이콘"></p>
                         <dl>
	                       		<dt>${ntt.nttSj}</dt>
	                       		<dd>
	                   			    <c:choose>
		                       			<c:when test="${fn:length(ntt.nttCn) ge 40 }">
		                       				<c:out value="${fn:substring(ntt.nttCn,0,40)}..."/>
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
                    	<c:if test="${empty nttList }">
                    			<div class="top_list"> <a href="javascript:" class="cursor_default">
	                    			<p class="img"><img src="/images/sch/template/00116/main/img_notice2.png" alt="게시판 아이콘"></p>
			                         	<dl>
				                       		<dt>&nbsp;</dt>
				                       		<dd>&nbsp;</dd>
				                       		<dd class="date">&nbsp;</dd>
				                         </dl>
	                    			</a>
                    			</div>
                    	</c:if>
                    	<ul class="ul_list">
                    	<c:forEach var="ntt" items="${nttList }" varStatus="status1">
                    		<c:if test="${status1.count gt 1 }">
	                            <li><a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${ntt.menuId }">${ntt.nttSj}</a><span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="MM-dd"/></span></li>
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
	$(".notice024_2 h2").on("click",function(){
		$(".notice024_2 h2 a").removeClass("current");
		$(".notice024_2 .list_box").removeClass("on");
		$(this).children().addClass("current");
		$(this).next(".list_box").addClass("on");
	});
});
</script>
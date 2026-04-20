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

<div class="notice109_1">
	<c:forEach var="bbs" items="${listData }" varStatus="status">
	<c:if test="${status.count  le 3 }">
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

	<h2>
	<a href="javascript:" title="${bbs.sysWidgDetailNm }" class="${classCurrent}">${bbs.sysWidgDetailNm }</a>
	</h2>
	<div class="list_box${classOn }">
    	 <ul>
    	 <c:forEach var="ntt" items="${nttList }" varStatus="status1">
          <li>
	  <a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${ntt.menuId }">${ntt.nttSj}</a>
	  <span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy-MM-dd"/></span>
	  </li>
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
	</c:if>
	</c:forEach>
</div>
<div class="notice109_2">
	<c:forEach var="bbs" items="${listData }" varStatus="status">
	<c:if test="${status.count gt 3 }">
	<c:set var="nttNm" value="RSnttList${bbs.sysWidgDetailSn}" />
	<c:set var="nttList" value="${requestScope[nttNm] }" />
	<c:set var="classOn1" value="" />
	<c:set var="classCurrent1" value="" />
	 <c:if test="${status.index eq 3 }">
	  <c:set var="classOn1" value=" on" />
	  <c:set var="classCurrent1" value="current" />
	 </c:if>
	<c:if test="${status.index > 3 }">
	 <c:set var="classOn1" value="" />
	 <c:set var="classCurrent1" value="" />
	</c:if>

	<h2>
	<a href="javascript:" title="${bbs.sysWidgDetailNm }" class="${classCurrent1}"> ${bbs.sysWidgDetailNm }</a>
	</h2>
	<div class="list_box${classOn1 }">
    	 <ul>
    	 <c:forEach var="ntt" items="${nttList }" varStatus="status1">
          <li>
	  <a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${ntt.menuId }">${ntt.nttSj}</a>
	  <span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy-MM-dd"/></span>
	  </li>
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
	</c:if>
	</c:forEach>
</div>
	
<script>
$( function() {
	$(".notice109_1 h2").on("click",function(){
		$(".notice109_1 h2 a").removeClass("current");
		$(".notice109_1 .list_box").removeClass("on");
		$(this).children("a").addClass("current");
		$(this).next(".list_box").addClass("on");
	});
	$(".notice109_2 h2").on("click",function(){
		$(".notice109_2 h2 a").removeClass("current");
		$(".notice109_2 .list_box").removeClass("on");
		$(this).children("a").addClass("current");
		$(this).next(".list_box").addClass("on");
	});
});
</script>

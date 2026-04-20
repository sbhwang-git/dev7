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


				<div class="notice051">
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
                 
                	<h2 class="tit_${status.count }"><a href="javascript:" title="${bbs.sysWidgDetailNm }" class="${classCurrent} <c:if test="${empty bbs.sysWidgDetailNm || bbs.sysWidgDetailNm eq null}">cursor_default</c:if>"><c:if test="${empty bbs.sysWidgDetailNm || bbs.sysWidgDetailNm eq null}">&nbsp;</c:if>  ${bbs.sysWidgDetailNm }</a></h2>
                       	<div class="noti_box${classOn }">
                          <p class="img"><img src="/images/sch/template/00129/main/051_noti_ico.png" alt="게시판 아이콘"> </p> 
                       	<c:forEach var="ntt" items="${nttList }" varStatus="status1">
                       		<c:if test="${status1.count eq 1 }">
                             <dl>
	                       		<dt> <a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${ntt.menuId }">${ntt.nttSj}</a></dt>
	                       		<dd class="txt"> <a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${ntt.menuId }"><c:out value="${ntt.nttCn}"/></a></dd>
	                       		<dd class="dete"> <a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${ntt.menuId }"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy-MM-dd"/></a></dd>
	                         </dl>
                       		</c:if>
                       	</c:forEach>
                       	 <div class="list_box">
                    	<ul>
                    	<c:forEach var="ntt" items="${nttList }" varStatus="status1">
                    		<c:if test="${status1.count gt 1 }">
	                            <li><a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${ntt.menuId }">${ntt.nttSj}</a><span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="YYYY.MM.dd"/></span></li>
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
				</div> 
                </c:forEach>
			</div>
			
<script>

$( function() {
	$(".notice051 h2").on("click",function(){
		if($.trim($(this).text()) != ""){
			$(".notice051 h2 a").removeClass("current");
			$(".notice051 .noti_box").removeClass("on");
			$(this).children().addClass("current");
			$(this).next(".noti_box").addClass("on");
		}
	});
});
</script>




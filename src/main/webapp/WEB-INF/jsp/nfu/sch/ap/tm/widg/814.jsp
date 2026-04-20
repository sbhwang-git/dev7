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

		<!--포토앨범 -->
		<div class="gallery061">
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
                   	
                	<h2 class="tit_${status.count }"><a href="javascript:" title="${bbs.sysWidgDetailNm }" class="${classCurrent}">${bbs.sysWidgDetailNm }</a></h2>
                	
                    <div class="gall_box${classOn }">
                    <p class="gall_info">${bbs.textData1}</p>
                    	<ul class="gall_list">
                    	<c:forEach var="ntt" items="${nttList }" varStatus="status1">
                    	  <c:if test="${status1.count eq 1}">
							<li><a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${bbs.menuId }">
							<p class="img"><img src="${ntt.flpth}" alt="${ntt.nttSj}"></p>
								<dl>
									<dt>${ntt.nttSj}</dt>
									<dd class="txt"><c:out value="${ntt.nttCn}"/></dd>
									<dd class="date"><fmt:formatDate value="${ntt.regDt}" pattern="YYYY.MM.dd"/></dd>
								</dl>
						 </c:if>		
	                    </c:forEach>	
						</ul>
                        <a href="/${ctx }/na/ntt/selectNttList.do?mi=${bbs.menuId }&bbsId=${bbs.bbsId}" class="btn_more" title="더보기"><span>${bbs.sysWidgDetailNm } 더보기</span></a> 
                    </div>
                </c:forEach>
		</div>
		<!-- //포토앨범 --> 


<script>
$( function() {
	$(".gallery061 h2").on("click",function(){
		$(".gallery061 h2 a").removeClass("current");
		$(".gallery061 .gall_box").removeClass("on");
		$(this).children("a").addClass("current");
		$(this).next(".gall_box").addClass("on");
	});
});
</script>












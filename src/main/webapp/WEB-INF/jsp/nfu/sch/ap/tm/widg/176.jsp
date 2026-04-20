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
				<div class="notice011">
                	<h2><c:if test="${empty infoData.sysWidgDetailNm  || infoData.sysWidgDetailNm eq null}">&nbsp;</c:if> ${infoData.sysWidgDetailNm }</h2>
                   	<p class="img"><img src="/images/sch/template/00109/main/011_ico_news.png"></p>
                    <div class="list_box">
                    	<ul>
                    	<c:forEach var="ntt" items="${nttListData }" varStatus="status1">
                            <li><a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}">${ntt.nttSj}</a><span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy-MM-dd"/></span></li>
	                    </c:forEach>	
						</ul>
                    </div>
                         <c:choose>
						<c:when test="${infoData.sysWidgBbsTy eq 'COLCT'}">
                        <a href="/${ctx }/co/col/selectColctList.do?mi=${bbs.menuId}" class="btn_more" title="더보기"><span>${bbs.sysWidgDetailNm } 더보기</span></a>			
						</c:when>
						<c:otherwise>
                        <a href="/${ctx }/na/ntt/selectNttList.do?mi=${infoData.menuId }&bbsId=${infoData.bbsId}" class="btn_more" title="더보기"><span>${bbs.sysWidgDetailNm } 더보기</span></a> 
						</c:otherwise>
						</c:choose>  
			</div>
			

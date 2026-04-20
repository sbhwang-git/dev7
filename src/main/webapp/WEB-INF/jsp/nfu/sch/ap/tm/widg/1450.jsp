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




<div class="notice00419 notice0041902">
	<div class="titTab">
		<ul>
			<c:forEach var="bbs" items="${listData }" varStatus="status">
			    <c:set var="classCurrent" value="" />
				<c:if test="${status.index eq 0 }">
					<c:set var="classCurrent" value="current" />
				</c:if>
				<c:if test="${status.index > 0 }">
					<c:set var="classCurrent" value="" />
				</c:if>
				<li><a href="#notice${status.count+3}" class="${classCurrent}"><span>${bbs.sysWidgDetailNm }</span></a></li>
			</c:forEach>
		</ul> 
	</div>
	<div class="tabWrap">
		<c:forEach var="bbs" items="${listData }" varStatus="status">
			<c:set var="nttNm" value="RSnttList${bbs.sysWidgDetailSn}" />
		    <c:set var="nttList" value="${requestScope[nttNm] }" />
    		<c:set var="classOn" value="" />
    		<c:if test="${status.index eq 0 }">
					<c:set var="classOn" value=" on" />
			</c:if>
			<c:if test="${status.index > 0 }">
					<c:set var="classOn" value="" />
			</c:if>
			<div class="list_box ${classOn}" id="notice${status.count+3}">
				<c:forEach var="ntt" items="${nttList }" varStatus="status1"> 
					<c:if test="${status1.count eq 1 }">
						<a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${ntt.menuId }" class="topList">
							<dl >
                                <dt>${ntt.nttSj }</dt>
                                <dd>
                                    <p class="txt"><c:out value="${ntt.nttCn}" escapeXml="false"/></p>
                                    <span class="date"><fmt:formatDate value="${ntt.regDt}" pattern="yyyy.MM.dd"/></span>
                                    <p class="img"><img src="/images/sch/template/00419/main/00419_notice_img02.png" alt=""></p>
                                </dd>
                            </dl>
						</a>
					</c:if>
				</c:forEach>
				<ul>
					<c:forEach var="ntt" items="${nttList }" varStatus="status1"> 
						<c:if test="${status1.count ne 1 }">
							 <li>
								<a href="/${ctx }/na/ntt/selectNttInfo.do?nttSn=${ntt.nttSn}&mi=${ntt.menuId }">
									<p>${ntt.nttSj }</p>
									<span><fmt:formatDate value="${ntt.regDt}" pattern="yyyy.MM.dd"/></span>
								</a>
							</li>
						</c:if>
					</c:forEach>
				</ul>
				<c:choose>
					<c:when test="${bbs.sysWidgBbsTy eq 'COLCT'}">
						 <a href="/${ctx }/co/col/selectColctList.do?mi=${bbs.menuId}" class="btn_more btnTy" title="공지사항 더보기"><i class="xi-plus" aria-hidden="true"></i></a>
					</c:when>
					<c:otherwise>
						<a href="/${ctx }/na/ntt/selectNttList.do?mi=${bbs.menuId }&bbsId=${bbs.bbsId}" class="btn_more btnTy" title="공지사항 더보기"><i class="xi-plus" aria-hidden="true"></i></a>
					</c:otherwise>
				</c:choose>
			</div>
		</c:forEach>
	</div>
</div>
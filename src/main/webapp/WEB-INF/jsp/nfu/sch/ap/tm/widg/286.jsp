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

<!-- <p class="common_lh_px_1">&nbsp;</p> -->
<%--  <c:import url="/sub/sch/common/commonBannerZone.jsp"/> --%>

<!-- 배너존 -->
           <div class="banner_zone bannerRolling">
               <div class="inner">
                   <h2>배너모음</h2>
                   <div class="btn"> 
                   		<a href="#bannerPrev" class="pre" title="이전">이전</a>
                   		<a href="#bannerStop" class="stop" title="정지">정지</a>
                   		<a href="#bannerPlay" class="play" title="재생">재생</a>
                   		<a href="#bannerNext" class="next" title="다음">다음</a>
<!--                    		<a href="#bannerList" class="list dialogAllBannerList" title="리스트">리스트</a>  -->
                   </div>
				   <ul class="obj">	<!-- 180921 -->
						<c:forEach var="bann" items="${bannList}">
							<c:if test="${bann.bannerTemp eq 'A'}">
							   <li id="bannerBg<c:out value="${bann.baInsttSn }"/>"  style="background:url('<c:out value="${bann.fileStreCours}"/>') no-repeat; background-size:155px 40px; width:155px; height:40px;margin-bottom:10px;">
							   <a href="${bann.url }" <c:if test="${bann.url ne '#' }">target="_blank"</c:if> title="${bann.bannerTitle }">&nbsp;</a>
							   </li>
							</c:if>
							<c:if test="${bann.bannerTemp eq 'B' }">
								<li id="bannerBg<c:out value="${bann.baInsttSn }"/>"   style="background:url('<c:out value="${bann.bcrnImagePath}"/>') no-repeat; background-size:155px 40px; width:155px; height:40px;margin-bottom:10px;">
								<a href="${bann.url }" <c:if test="${bann.url ne '#' }">target="_blank"</c:if> title="${bann.bannerTitle }">
									<div class="bannerContent" style="margin: 0 auto; width: 88%; height: 90%; padding-top: 5%; overflow-y: auto;">
										${bann.bannerCn }
									</div>
								</li>
								</a>
							</c:if>
						</c:forEach>
                   </ul>
               </div>
           </div>
<!-- 배너존 -->  
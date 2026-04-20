<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<link rel="stylesheet" href="/css/sch/com/commonBannerZone.css">

<!-- 배너존 -->
           <div class="banner_zone bannerRolling">
               <div class="inner">
                   <h2>배너모음</h2>
                   <div class="btn"> 
                   <a href="#bannerPrev" class="pre"><i class="xi-angle-left" aria-hidden="true"></i><span class="hid">이전</span></a>
				   <a href="#bannerStop" class="stop"><i class="xi-pause" aria-hidden="true"></i><span class="hid">정지</span></a>
				   <a href="#bannerStop" class="play"><i class="xi-play" aria-hidden="true"></i><span class="hid">재생</span></a>
				   <a href="#bannerNext" class="next"><i class="xi-angle-right" aria-hidden="true"></i><span class="hid">다음</span></a>
				   <a href="#bannerList" class="list dialogAllBannerList"><i class="xi-bars" aria-hidden="true"></i><span class="hid">리스트</span></a></div>
				   <ul class="obj">	<!-- 180921 -->
						<c:forEach var="bann" items="${bannList}">
							<c:if test="${bann.bannerTemp eq 'A'}">
							   		   <li id="bannerBg<c:out value="${bann.baInsttSn }"/>"  style="background:url('<c:out value="${bann.fileStreCours}"/>') no-repeat; background-size:155px 45px; width:155px; height:45px;margin-bottom:10px;">
									   <a href="${bann.url }" <c:if test="${bann.url ne '#' }">target="_blank" title="${bann.bannerTitle }새창열림"</c:if><c:if test="${bann.url eq '#' }">title="${bann.bannerTitle }" </c:if> >${bann.bannerTitle }</a>
									   </li>
							</c:if>
							<c:if test="${bann.bannerTemp eq 'B' }">
											<li id="bannerBg<c:out value="${bann.baInsttSn }"/>"   style="background:url('<c:out value="${bann.bcrnImagePath}"/>') no-repeat; background-size:155px 45px; width:155px; height:45px;margin-bottom:10px;">
											<a href="${bann.url }" <c:if test="${bann.url ne '#' }">target="_blank"</c:if> title="${bann.bannerTitle }">
												<div class="bannerContent" style="margin: 0 auto; width: 88%; height: 90%; padding-top: 5%; overflow-y: auto;">
													${bann.bannerCn }
												</div>
											</a>
											</li>
							</c:if>
						</c:forEach>
                   </ul>
               </div>
           </div>
           <!-- 배너존 -->  
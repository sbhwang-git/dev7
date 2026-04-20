<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<link rel="stylesheet" href="/css/sch/com/commonBannerZone.css">

<!-- 배너존 -->
           <div class="banner_zone bannerRolling">
               <div class="inner">
                   <h2>배너모음</h2>
                   <div class="btn"> <a href="#bannerPrev" class="pre" title="이전">이전</a><a href="#bannerStop" class="stop" title="정지">정지</a><a href="#bannerPlay" class="play" title="재생">재생</a><a href="#bannerNext" class="next" title="다음">다음</a><a href="#bannerList" class="list dialogAllBannerList" title="리스트">리스트</a> </div>
				   <ul class="obj">	<!-- 180921 -->
						<c:forEach var="bann" items="${bannList}">
							<c:if test="${bann.bannerTemp eq 'A'}">
							 	<c:choose>
							  		<c:when test="${ctx eq 'gngseumak-h' || ctx eq 'gamcheon-p' || ctx eq 'ogya-m'}">
								  		<c:if test="${bann.bannerSn eq '2015157' ||
								  		bann.bannerSn eq 2015158 || bann.bannerSn eq 2015159 ||
								  		bann.bannerSn eq 2015160 || bann.bannerSn eq 2015161 || bann.bannerSn eq 2015162 ||
								  		bann.bannerSn eq 2015163 || bann.bannerSn eq 2015164 ||
								  		bann.bannerSn eq 2015165 || bann.bannerSn eq 2015166 ||
								  		bann.bannerSn eq 2015167 || bann.bannerSn eq 2015168 ||
								  		bann.bannerSn eq 2015169 || bann.bannerSn eq 2015170 ||
								  		bann.bannerSn eq 2015171 || bann.bannerSn eq 2015172 ||
								  		bann.bannerSn eq 2015173 || bann.bannerSn eq 2015174 ||
								  		bann.bannerSn eq 2015462 || bann.bannerSn eq 2015571 ||
								  		bann.bannerSn eq 2015888 || bann.bannerSn eq 5000913 ||
								  		bann.bannerSn eq 5000904 || bann.bannerSn eq 5000658 ||
								  		bann.bannerSn eq 5000634 || bann.bannerSn eq 5000634 ||
								  		bann.bannerSn eq 5000405 || bann.bannerSn eq 5000404 
								  		}">
										   <li id="bannerBg<c:out value="${bann.baInsttSn }"/>"  style="background:url('<c:out value="${bann.fileStreCours}"/>') no-repeat; background-size:155px 45px; width:155px; height:45px;margin-bottom:10px;">
										   <a href="${bann.url }" <c:if test="${bann.url ne '#' }">target="_blank" title="${bann.bannerTitle }새창열림"</c:if>  <c:if test="${bann.url eq '#' }">title="${bann.bannerTitle }" </c:if>>${bann.bannerTitle }</a>
										   </li>
										</c:if>
							   		</c:when>
							   		<c:otherwise>
							   		   <li id="bannerBg<c:out value="${bann.baInsttSn }"/>"  style="background:url('<c:out value="${bann.fileStreCours}"/>') no-repeat; background-size:155px 45px; width:155px; height:45px;margin-bottom:10px;">
									   <a href="${bann.url }" <c:if test="${bann.url ne '#' }">target="_blank" title="${bann.bannerTitle }새창열림"</c:if><c:if test="${bann.url eq '#' }">title="${bann.bannerTitle }" </c:if> >${bann.bannerTitle }</a>
									   </li>
							   		</c:otherwise>
							   	</c:choose>
							   		
							</c:if>
						
							<c:if test="${bann.bannerTemp eq 'B' }">
								<c:choose>
									<c:when test="${ctx eq 'gngseumak-h' || ctx eq 'gamcheon-p' || ctx eq 'ogya-m'}">
								  		<c:if test="${bann.bannerSn eq 2015157 ||
								  		bann.bannerSn eq 2015158 || bann.bannerSn eq 2015159 ||
								  		bann.bannerSn eq 2015160 || bann.bannerSn eq 2015161 || bann.bannerSn eq 2015162 ||
								  		bann.bannerSn eq 2015163 || bann.bannerSn eq 2015164 ||
								  		bann.bannerSn eq 2015165 || bann.bannerSn eq 2015166 ||
								  		bann.bannerSn eq 2015167 || bann.bannerSn eq 2015168 ||
								  		bann.bannerSn eq 2015169 || bann.bannerSn eq 2015170 ||
								  		bann.bannerSn eq 2015171 || bann.bannerSn eq 2015172 ||
								  		bann.bannerSn eq 2015173 || bann.bannerSn eq 2015174 ||
								  		bann.bannerSn eq 2015462 || bann.bannerSn eq 2015571 ||
								  		bann.bannerSn eq 2015888 || bann.bannerSn eq 5000913 ||
								  		bann.bannerSn eq 5000904 || bann.bannerSn eq 5000658 ||
								  		bann.bannerSn eq 5000634 || bann.bannerSn eq 5000634 ||
								  		bann.bannerSn eq 5000405 || bann.bannerSn eq 5000404 ||
								  		bann.bannerSn eq 5024104 || bann.bannerSn eq 5024105
								  		}">
											<li id="bannerBg<c:out value="${bann.baInsttSn }"/>"   style="background:url('<c:out value="${bann.bcrnImagePath}"/>') no-repeat; background-size:155px 45px; width:155px; height:45px;margin-bottom:10px;">
											<a href="${bann.url }" <c:if test="${bann.url ne '#' }">target="_blank"</c:if> title="${bann.bannerTitle }">
												<div class="bannerContent" style="margin: 0 auto; width: 88%; height: 90%; padding-top: 5%; overflow-y: auto;">
													${bann.bannerCn }
												</div>
											</a>
											</li>
										</c:if>
									</c:when>
									<c:otherwise>
											<li id="bannerBg<c:out value="${bann.baInsttSn }"/>"   style="background:url('<c:out value="${bann.bcrnImagePath}"/>') no-repeat; background-size:155px 45px; width:155px; height:45px;margin-bottom:10px;">
											<a href="${bann.url }" <c:if test="${bann.url ne '#' }">target="_blank"</c:if> title="${bann.bannerTitle }">
												<div class="bannerContent" style="margin: 0 auto; width: 88%; height: 90%; padding-top: 5%; overflow-y: auto;">
													${bann.bannerCn }
												</div>
											</a>
											</li>
									
									</c:otherwise>
								</c:choose>
							</c:if>
						</c:forEach>
                   </ul>
               </div>
           </div>
           <!-- 배너존 -->  
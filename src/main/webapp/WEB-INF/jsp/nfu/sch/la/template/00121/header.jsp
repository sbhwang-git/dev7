<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

			<div class="area_header"> 
				<!-- 헤더 -->
				<header>
					<div id="web">
						<div id="webNavi">
							<!-- 웹로고 -->
							${headerTopLineWebLogoInfo }
							<!-- 웹로고 -->
							
							<!-- 로그인체크 -->
							<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
							<c:set var="appleInfo" value="${ssId }_SSmberInfo_apple" />
							
							<div class="snb">
							<!-- //로그인체크 -->					
								<ul>
									${headerTopLineStartAddInfo }
		                            <c:if test="${empty sessionScope[loginInfo]}">
		                            	${headerTopLineLogoutAddInfo}
		                            </c:if>
		                            <c:if test="${!empty sessionScope[loginInfo]}">
		                            	${headerTopLineLoginAddInfo }
		                            <c:if test="${!empty sessionScope[appleInfo]}">
		                            	${headerTopLineLoginAdminAddInfo }
		                            </c:if>
		                            </c:if>
									${headerTopLineEndAddInfo }
								</ul>
							</div> 
						<!--START-->
						<!--END-->
						<!-- 웹 검색 -->
						${headerTopLineWebSearchInfo}
						<!-- //웹 검색 -->
						
						<div id="guidebox">
			                <ul>
			                    ${footerLinkUrlInfo }
			                </ul>
			            </div>
						
						<div id="fnb">
			                <address>
			              	 ${addressInfo }
			                </address>
			                <div class="copyright">
			                    <p class="copyright">${copyrightInfo }</p>
			                </div>
			            </div>
						
						</div>
						<div id='leftbg' style='left: 0px;'></div>
					</div>
				</header>
				<!-- 헤더--> 
			</div>
			<!-- //web --> 
			<!-- tablet, moblie -->
			<div id="tablet">
				<div id="mNavi">
					<div id="mtitle"><a href="#">메뉴닫기</a></div>
					<nav id="mgnb">
						<div class="snb">
						<ul>
							${headerTopLineStartAddInfo }
                            <c:if test="${empty sessionScope[loginInfo]}">
                            	${headerTopLineLogoutAddInfo}
                            </c:if>
                            <c:if test="${!empty sessionScope[loginInfo]}">
                            	${headerTopLineLoginAddInfo }
                            <c:if test="${!empty sessionScope[appleInfo]}">
                            	${headerTopLineLoginAdminAddInfo }
<!--                             <li><a href="/apple/main.do" target="_blank" title="관리자시스템">관리자시스템</a></li>	 -->
                            </c:if>
                            </c:if>
							${headerTopLineEndAddInfo }
						</ul>
							
						</div>
						<!--M_START-->
						<!--M_END-->
					</nav>
				</div>
				
				<!-- 모바일로고 -->
				${headerTopLineMobileLogoInfo }
				<!-- 모바일로고 -->
				
				<!-- 태블릿 검색 -->
					${headerTopLineMobileSearchInfo}
				<!-- 태블릿 검색 --> 
			</div>



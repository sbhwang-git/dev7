<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

			<div class="area_header"> 
				<!-- 헤더 -->
				<header>
					<!-- 웹로고 -->
					${headerTopLineWebLogoInfo }
					<!-- 웹로고 -->
					
					<!-- 웹 검색 -->
					${headerTopLineWebSearchInfo}
					<!-- //웹 검색 -->
					
					<!-- 로그인체크 -->
					<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
					<c:set var="appleInfo" value="${ssId }_SSmberInfo_apple" />
					<!-- //로그인체크 -->					
					
					<div class="top_menu">
					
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
					<div id="web"> 
						<!--START-->
						<nav id="webNavi">
							<ul id="gnb">
							<li class="mNavi" data-id="200000343"><a href="/4000namyang-p/gt/grt/selectGrtView.do?mi=200000343"  >ㄹ올호</a>
							</li>
							<li class="mNavi" data-id="200000344"><a href="/4000namyang-p/na/ntt/selectNttList.do?mi=200000344&bbsId=3337"  >ㅁㄴㅇㅁㄴㅇㄴㅁ</a>
							</li>
							<li class="mNavi" data-id="200000345"><a href="/4000namyang-p/na/ntt/selectNttList.do?mi=200000345&bbsId=1608"  >ㅎ로허헐</a>
							</li>
							<li class="mNavi" data-id="200000346"><a href="/4000namyang-p/na/ntt/selectNttList.do?mi=200000346&bbsId=1608"  >호ㅓㅎ러</a>
							</li>
							<li class="mNavi" data-id="200000347"><a href="#"  >ㅀ오ㅗ</a>
							</li>
							<li class="mNavi" data-id="200000348"><a href="#"  >ㄹ올오</a>
							</li>
								</ul>
						</nav>
						<!--END-->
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
							<ul>
							<li><a class="dep" href="/4000namyang-p/gt/grt/selectGrtView.do?mi=200000343"  >ㄹ올호</a>
								</li>
							<li><a class="dep" href="/4000namyang-p/na/ntt/selectNttList.do?mi=200000344&bbsId=3337"  >ㅁㄴㅇㅁㄴㅇㄴㅁ</a>
								</li>
							<li><a class="dep" href="/4000namyang-p/na/ntt/selectNttList.do?mi=200000345&bbsId=1608"  >ㅎ로허헐</a>
								</li>
							<li><a class="dep" href="/4000namyang-p/na/ntt/selectNttList.do?mi=200000346&bbsId=1608"  >호ㅓㅎ러</a>
								</li>
							<li><a class="dep" href="#"  >ㅀ오ㅗ</a>
								</li>
							<li><a class="dep" href="#"  >ㄹ올오</a>
								</li>
							</ul>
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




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
							<li class="mNavi" data-id="200004231"><a href="#?mi=200004231"  >학교소개</a>
								<ul class="box">
									<li data-id="200004232"><a href="#?mi=200004231"  >인사말</a>
								</ul>
							</li>
							<li class="mNavi" data-id="200004233"><a href="#?mi=200004233"  >학교소식</a>
							</li>
							<li class="mNavi" data-id="200004234"><a href="#?mi=200004234"  >교육연구</a>
							</li>
							<li class="mNavi" data-id="200004235"><a href="#?mi=200004235"  >공동체마당</a>
							</li>
							<li class="mNavi" data-id="200004236"><a href="#?mi=200004236"  >늘봄학교</a>
							</li>
							<li class="mNavi" data-id="200004237"><a href="#?mi=200004237"  >정보공개</a>
							</li>
							<li class="mNavi" data-id="200004238"><a href="#?mi=200004238"  >병설유치원</a>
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
							<li><a class="dep" href="#?mi=200004231"  >학교소개</a>
									<ul>
										<li><a href="#?mi=200004231"    class="dep2">인사말</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="#?mi=200004233"  >학교소식</a>
								</li>
							<li><a class="dep" href="#?mi=200004234"  >교육연구</a>
								</li>
							<li><a class="dep" href="#?mi=200004235"  >공동체마당</a>
								</li>
							<li><a class="dep" href="#?mi=200004236"  >늘봄학교</a>
								</li>
							<li><a class="dep" href="#?mi=200004237"  >정보공개</a>
								</li>
							<li><a class="dep" href="#?mi=200004238"  >병설유치원</a>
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




				${headerTopLineMobileLogoInfo }
				<!-- 모바일로고 -->
				
				<!-- 태블릿 검색 -->
					${headerTopLineMobileSearchInfo}
				<!-- 태블릿 검색 --> 
			</div>



			</li>
									</ul>
								</li>
							<li><a class="dep" href="#?mi=200004233"  >학교소식</a>
								</li>
							<li><a class="dep" href="#?mi=200004234"  >교육연구</a>
								</li>
							<li><a class="dep" href="#?mi=200004235"  >공동체마당</a>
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




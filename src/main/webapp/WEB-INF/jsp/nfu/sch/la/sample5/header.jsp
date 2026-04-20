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
							<li class="mNavi" data-id="500235"><a href="/sample5/common/openInfoSys.do?mi=500235"  >정보공개제도안내</a>
							</li>
							<li class="mNavi" data-id="500262"><a href="/sample5/common/civCompInfo.do?mi=500262"  >민원안내</a>
							</li>
							<li class="mNavi" data-id="500263"><a href="/sample5/common/intCivComp.do?mi=500263"  >전자민원창구안내</a>
							</li>
							<li class="mNavi" data-id="500264"><a href="/sample5/api/openApi.do?mi=500264"  >정보목록연계</a>
							</li>
							<li class="mNavi" data-id="500265"><a href="/sample5/common/openInfoCprEm.do?mi=500265"  >이메일무단수집거부</a>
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
		                            </c:if>
	                            </c:if>
								${headerTopLineEndAddInfo }
							</ul>
						</div>
						<!--M_START-->
							<ul>
							<li><a class="dep" href="/sample5/common/openInfoSys.do?mi=500235"  >정보공개제도안내</a>
								</li>
							<li><a class="dep" href="/sample5/common/civCompInfo.do?mi=500262"  >민원안내</a>
								</li>
							<li><a class="dep" href="/sample5/common/intCivComp.do?mi=500263"  >전자민원창구안내</a>
								</li>
							<li><a class="dep" href="/sample5/api/openApi.do?mi=500264"  >정보목록연계</a>
								</li>
							<li><a class="dep" href="/sample5/common/openInfoCprEm.do?mi=500265"  >이메일무단수집거부</a>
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





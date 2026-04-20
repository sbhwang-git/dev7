<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@page	import="egovframework.nfu.utlsch.SystemSchSessionInfo"%>
<%@page	import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page	import="java.util.Map"%>
<%
	Map userInfo = SystemSchSessionInfo.getSessionUserInfo(request, "help");
	String mberId = "";
	if (userInfo!=null) {
		mberId = AddonUtil.nvlEmpty(""+userInfo.get("mberId"));
	}
%>
		<!-- web -->
		<div class="area_header"> 
			<!-- 헤더 -->
			<header>
				<!-- 로그인체크 -->
				<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
                   <c:set var="appleInfo" value="${ssId }_SSmberInfo_apple" />
                   <!-- /로그인체크 --> 
                   <%--
				<div class="box_search_0">
					<form name="siteSearchForm" method="get">
						<label for="topSearch_1" class="hid">검색</label>
						<input type="text" id="topSearch_1" name="keyword" title="검색">
						<button><span>검색</span></button>
					</form>
				</div>
			 	--%>
				<h1><a href="/${ctx }/main.do"><img src="/images/sch/web/help/common/logo.png" alt="홈페이지 지원센터"></a></h1>
				<%-- 서버용 --%>
				<c:if test="${realServerAt eq 'Y'}">
				 <c:if test="${!empty sessionScope[appleInfo]}">
				${headerTopLineWebSearchInfo}
				 </c:if>
				<div class="top_menu">
					<ul>
						<li><a href="/${ctx }/main.do">홈</a></li>
                           <c:if test="${empty sessionScope[loginInfo]}">
						<li><a href="/sso/business.jsp" title="로그인">로그인</a></li>
						<%-- <li><a href="/help/sso/business.do" title="로그인">로그인</a></li> --%>
                           </c:if>
                           <c:if test="${!empty sessionScope[loginInfo]}">
                           	<% if (userInfo!=null && ( mberId.equals("webmaster1") || mberId.equals("schmaster1") || mberId.equals("schmaster2") || mberId.equals("schmaster4") )) { %>
                            <li><a href="http://helpsc.cne.go.kr/minwon/cv/cvpl/list.do" title="민원관리">민원관리</a></li>
                            <% } %>
							 <c:if test="${!empty sessionScope[appleInfo]}">
                            	${headerTopLineLoginAdminAddInfo }
                            </c:if>
                           	<li><a href="/sso/logout.jsp" title="로그아웃">로그아웃</a></li>
                           	<%-- <li><a href="/help/sso/logout.do" title="로그아웃">로그아웃</a></li> --%>
                           </c:if>
					</ul>
				</div>
				</c:if>
				
				<%-- 로컬용 --%>
				<c:if test="${realServerAt eq 'N'}">
				${headerTopLineWebSearchInfo}
				<div class="top_menu">
					<ul>
						<li><a href="/${ctx }/main.do">홈</a></li>
                           <c:if test="${empty sessionScope[loginInfo]}">
						<li><a href="/${ctx}/lo/login/loginPage.do" title="로그인">로그인</a></li>
                           </c:if>
                           <c:if test="${!empty sessionScope[loginInfo]}">
                            <li><a href="/${ctx}/lo/login/updatePasswordPage.do" title="비밀번호변경">&nbsp;&nbsp;비밀번호변경&nbsp;&nbsp;</a></li>
                            <% if (userInfo!=null && (mberId.equals("ADMIN") || mberId.equals("webmaster1") || mberId.equals("schmaster1")  || mberId.equals("schmaster2") )) { %>
                            <li><a href="http://helpsc.cne.go.kr/minwon/cv/cvpl/list.do" title="민원관리">민원관리</a></li>
                            <% } %>
							 <c:if test="${!empty sessionScope[appleInfo]}">
                            	${headerTopLineLoginAdminAddInfo }
                            </c:if>
                           	<li><a href="/${ctx}/lo/login/logout.do" title="로그아웃">로그아웃</a></li>
                           </c:if>
					</ul>
				</div>
				</c:if>
				<div id="web"> 
					<!-- 웹 gnb -->
						<!--START-->
						<nav id="webNavi">
							<ul id="gnb">
							<li class="mNavi" data-id="1826"><a href="/help/cm/cntnts/cntntsView.do?mi=1831&cntntsId=581"  >소개마당</a>
								<ul class="box">
									<li data-id="1831"><a href="/help/cm/cntnts/cntntsView.do?mi=1831&cntntsId=581"  >지원센터란?</a>
								</ul>
							</li>
							<li class="mNavi" data-id="1827"><a href="/help/na/ntt/selectNttList.do?mi=1854&bbsId=3000410"  >지원마당</a>
								<ul class="box">
									<li data-id="1838"><a href="/help/na/ntt/selectNttList.do?mi=1838&bbsId=905"  >자주하는질문</a>
									<li data-id="1851"><a href="/help/na/ntt/selectNttList.do?mi=1851&bbsId=915"  >묻고답하기</a>
									<li data-id="527944"><a href="/help/na/ntt/selectNttList.do?mi=1854&bbsId=3000410"  >수정요청</a>
									<li data-id="507139"><a href="/help/na/ntt/selectNttList.do?mi=507139&bbsId=3000594"  >도메인 신청</a>
									<c:if test="${exclBbsListAuth eq 'Y'}">
										<li data-id="527946"><a href="/help/na/ntt/selectNttList.do?mi=527946&bbsId=5035642"  >기관계정신청</a>
									</c:if>
									<li data-id="547675"><a href="/help/na/ntt/selectNttList.do?mi=547675&bbsId=5112628"  >기능개선 의견</a>
								</ul>
							</li>
							<li class="mNavi" data-id="1828"><a href="/help/na/ntt/selectNttList.do?mi=1837&bbsId=904"  >알림마당</a>
								<ul class="box">
									<li data-id="1837"><a href="/help/na/ntt/selectNttList.do?mi=1837&bbsId=904"  >공지사항</a>
									<li data-id="1867"><a href="/help/na/ntt/selectNttList.do?mi=1867&bbsId=942"  >개선사항안내</a>
								</ul>
							</li>
							<li class="mNavi" data-id="1829"><a href="/help/na/ntt/selectNttList.do?mi=1868&bbsId=943"  >정보마당</a>
								<ul class="box">
									<li data-id="1843"><a href="/help/sm/schoolMap.do?mi=1843"  >홈페이지현황</a>
									<li data-id="1868"><a href="/help/na/ntt/selectNttList.do?mi=1868&bbsId=943"  >업무자료실</a>
									<li data-id="1845"><a href="/help/na/ntt/selectNttList.do?mi=1845&bbsId=909"  >동영상매뉴얼</a>
								</ul>
							</li>
							<li class="mNavi" data-id="1830"><a href="/help/na/ntt/selectNttList.do?mi=1871&bbsId=946"  >디자인시안</a>
								<ul class="box">
									<li data-id="506874"><a href="/help/na/ntt/selectNttList.do?mi=1872&bbsId=947"  >메인디자인</a>
									<!--<li data-id="1834"><a href="/help/na/ntt/selectNttList.do?mi=1834&bbsId=901"  >디자인신청현황</a>
									<li data-id="1886"><a href="/help/na/ntt/selectNttList.do?mi=1886&bbsId=961"  >메뉴변경신청현황</a>
									<li data-id="505326"><a href="/help/na/ntt/selectNttList.do?mi=505326&bbsId=3000003"  >오류신고/개편의견</a>
									<li data-id="507096"><a href="#check" onclick="menuAccessCheck('507096', 'help')" >수정요청학교현황</a>
									<li data-id="507399"><a href="/help/na/ntt/selectNttList.do?mi=507399&bbsId=3000677"  >기능개선요청</a>-->
								</ul>
							</li>


<!--<li class="mNavi" data-id="535585"><a href="/help/rm/reqst/main.do?mi=535585"  >교육신청</a>
							</li>-->
								</ul>
						</nav>
						<!--END-->
					<!-- 웹 gnb --> 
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
						<%-- 서버용 --%>
						<c:if test="${realServerAt eq 'Y'}">
						<ul>
							<li><a href="/${ctx }/main.do">홈</a></li>
                            <c:if test="${empty sessionScope[loginInfo]}">
							<li><a href="/sso/business.jsp" title="로그인">로그인</a></li>
                            </c:if>
                            <c:if test="${!empty sessionScope[loginInfo]}">
                            <li><a href="/sso/logout.jsp" title="로그아웃">로그아웃</a></li>
                            </c:if>
						</ul>
						</c:if>
						<%-- 로컬용 --%>
						<c:if test="${realServerAt eq 'N'}">
						<ul>
							<li><a href="/${ctx }/main.do">홈</a></li>
                            <c:if test="${empty sessionScope[loginInfo]}">
							<li><a href="/${ctx}/lo/login/loginPage.do" title="로그인">로그인</a></li>
                            </c:if>
                            <c:if test="${!empty sessionScope[loginInfo]}">
                            <li><a href="/${ctx}/lo/login/logout.do" title="로그아웃">로그아웃</a></li>
                            </c:if>
						</ul>
						</c:if>
					</div>
					<!--M_START-->
							<ul>
							<li><a class="dep" href="/help/cm/cntnts/cntntsView.do?mi=1831&cntntsId=581"  >소개마당</a>
									<ul>
										<li><a href="/help/cm/cntnts/cntntsView.do?mi=1831&cntntsId=581"    class="dep2">지원센터란?</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/help/na/ntt/selectNttList.do?mi=1854&bbsId=3000410"  >지원마당</a>
									<ul>
										<li><a href="/help/na/ntt/selectNttList.do?mi=1838&bbsId=905"    class="dep2">자주하는질문</a>
										<li><a href="/help/na/ntt/selectNttList.do?mi=1851&bbsId=915"    class="dep2">묻고답하기</a>
										<li><a href="/help/na/ntt/selectNttList.do?mi=1854&bbsId=3000410"    class="dep2">수정요청</a>
											<ul>
												<li><a href="/help/na/ntt/selectNttList.do?mi=1854&bbsId=3000410"   class="dep3">수정요청</a>
												<li><a href="/help/na/ntt/selectNttList.do?mi=527943&bbsId=5035641"   class="dep3">메인디자인 변경신청	</a>
											</ul>
										</li>
										<li><a href="/help/na/ntt/selectNttList.do?mi=507139&bbsId=3000594"    class="dep2">도메인 신청</a>
										<c:if test="${exclBbsListAuth eq 'Y'}">
											<li><a href="/help/na/ntt/selectNttList.do?mi=527946&bbsId=5035642"    class="dep2">기관계정신청</a>
										</c:if>
										<li><a href="/help/na/ntt/selectNttList.do?mi=547675&bbsId=5112628"    class="dep2">기능개선 의견</a>
										</li>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/help/na/ntt/selectNttList.do?mi=1837&bbsId=904"  >알림마당</a>
									<ul>
										<li><a href="/help/na/ntt/selectNttList.do?mi=1837&bbsId=904"    class="dep2">공지사항</a>
										<li><a href="/help/na/ntt/selectNttList.do?mi=1867&bbsId=942"    class="dep2">개선사항안내</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/help/na/ntt/selectNttList.do?mi=1868&bbsId=943"  >정보마당</a>
									<ul>
										<li><a href="/help/sm/schoolMap.do?mi=1843"    class="dep2">홈페이지현황</a>
										<li><a href="/help/na/ntt/selectNttList.do?mi=1868&bbsId=943"    class="dep2">업무자료실</a>
										<li><a href="/help/na/ntt/selectNttList.do?mi=1845&bbsId=909"    class="dep2">동영상매뉴얼</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/help/na/ntt/selectNttList.do?mi=1871&bbsId=946"  >디자인시안</a>
									<ul>
										<li><a href="/help/na/ntt/selectNttList.do?mi=1872&bbsId=947"    class="dep2">메인디자인</a>
											<ul>
												<li><a href="/help/na/ntt/selectNttList.do?mi=1871&bbsId=946"   class="dep3">유치원</a>
												<li><a href="/help/na/ntt/selectNttList.do?mi=1872&bbsId=947"   class="dep3">초등학교</a>
												<li><a href="/help/na/ntt/selectNttList.do?mi=1873&bbsId=948"   class="dep3">중학교</a>
												<li><a href="/help/na/ntt/selectNttList.do?mi=1874&bbsId=949"   class="dep3">고등학교</a>
												<li><a href="/help/na/ntt/selectNttList.do?mi=1875&bbsId=950"   class="dep3">특수학교</a>
											</ul>
										</li>
<!--										<li><a href="/help/na/ntt/selectNttList.do?mi=1834&bbsId=901"    class="dep2">디자인신청현황</a>
										<li><a href="/help/na/ntt/selectNttList.do?mi=1886&bbsId=961"    class="dep2">메뉴변경신청현황</a>
										<li><a href="/help/na/ntt/selectNttList.do?mi=505326&bbsId=3000003"    class="dep2">오류신고/개편의견</a>
										<li><a href="#check"  onclick="menuAccessCheck('507096', 'help')"  class="dep2">수정요청학교현황</a>
										<li><a href="/help/na/ntt/selectNttList.do?mi=507399&bbsId=3000677"    class="dep2">기능개선요청</a>
										</li>-->
									</ul>
								</li>

<!--<li><a class="dep" href="/help/rm/reqst/main.do?mi=535585"  >교육신청</a>
								</li>-->
							
							</ul>
					<!--M_END-->
				</nav>
			</div>
			<div id="tabletHeader">
				<div id="tabletLogo"><a href="/help/main.do"><img src="/images/sch/web/help/common/logo.png" alt="홈페이지지원센터"></a></div>
			</div>
			<div id="tabletGnb">
				<div id="menuOpen"><a href="#"><img src="/images/sch/web/help/common/btn_menu_t.png" alt="메뉴열기"></a></div>
			</div>
			<%--
			<!-- 태블릿 검색 -->
			<div id="tabletSearch">
				<div id="searchOpen"><a href="#"><img src="/images/sch/web/help/common/btn_search_t.png" alt="검색열기"></a></div>
			</div>
			<div id="mSearch">
				<form name="searchFrm" id="searchFrm" method="POST">
					<div class="con">
						<p>
							<input type="text" id="searchText" name="searchText" class="inputText" title="통합 검색어">
							<button type="button" class="btnSearch" id="searchTextBtn"><span>검색</span></button>
						</p>
						<button type="button" class="btnSearchClose"><span>통합검색 닫기</span></button>
					</div>
				</form>
			</div>
			<!-- 태블릿 검색 -->
			--%> 
		</div>
		<!-- //tablet -->
		
			

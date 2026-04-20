<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
		<c:if test="${!empty loginMsg && loginMsg=='N'}">
		<script>
		alert("가입정보가 없습니다.");
		</script>
		</c:if>
		<c:if test="${!empty loginMsg && loginMsg=='W'}">
		<script>
		alert("회원 가입 승인 대기중 입니다.");
		</script>
		</c:if>	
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
				<div class="top_menu">
					<ul>
						<li><a href="/${ctx }/main.do">홈</a></li>
                           <c:if test="${empty sessionScope[loginInfo]}">
						<li><a href="/${ctx}/lo/login/loginPage.do" title="로그인">로그인</a></li>
                           </c:if>
                           <c:if test="${!empty sessionScope[loginInfo]}">
                            <li><a href="/${ctx}/lo/login/updatePasswordPage.do" title="비밀번호변경">&nbsp;&nbsp;비밀번호변경&nbsp;&nbsp;</a></li>
                           	<li><a href="/${ctx}/lo/login/logout.do" title="로그아웃">로그아웃</a></li>
                           </c:if>
					</ul>
				</div>
				<div id="web"> 
					<!-- 웹 gnb -->
						<!--START-->
						<nav id="webNavi">
							<ul id="gnb">
							<li class="mNavi"><a href="/help/cm/cntnts/cntntsView.do?mi=1831&cntntsId=581"  >소개마당</a>
								<ul class="box">
									<li><a href="/help/cm/cntnts/cntntsView.do?mi=1831&cntntsId=581"  >지원센터란?</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/help/na/ntt/selectNttList.do?mi=1834&bbsId=901"  >지원마당</a>
								<ul class="box">
									<li><a href="/help/na/ntt/selectNttList.do?mi=1834&bbsId=901"  >디자인신청</a>
									<li><a href="/help/na/ntt/selectNttList.do?mi=1886&bbsId=961"  >메뉴변경신청</a>
									<li><a href="/help/na/ntt/selectNttList.do?mi=1838&bbsId=905"  >자주하는질문</a>
									<li><a href="/help/na/ntt/selectNttList.do?mi=1851&bbsId=915"  >묻고답하기</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/help/na/ntt/selectNttList.do?mi=1837&bbsId=904"  >알림마당</a>
								<ul class="box">
									<li><a href="/help/na/ntt/selectNttList.do?mi=1837&bbsId=904"  >공지사항</a>
									<li><a href="/help/na/ntt/selectNttList.do?mi=1867&bbsId=942"  >개선사항안내</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/help/cm/cntnts/cntntsView.do?mi=1843&cntntsId=584"  >정보마당</a>
								<ul class="box">
									<li><a href="/help/cm/cntnts/cntntsView.do?mi=1843&cntntsId=584"  >구축현황</a>
									<li><a href="/help/na/ntt/selectNttList.do?mi=1868&bbsId=943"  >매뉴얼</a>
									<li><a href="/help/na/ntt/selectNttList.do?mi=1845&bbsId=909"  >동영상교육자료</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/help/na/ntt/selectNttList.do?mi=1871&bbsId=946"  >디자인시안</a>
								<ul class="box">
									<li><a href="/help/na/ntt/selectNttList.do?mi=1871&bbsId=946"  >유치원</a>
									<li><a href="/help/na/ntt/selectNttList.do?mi=1872&bbsId=947"  >초등학교</a>
									<li><a href="/help/na/ntt/selectNttList.do?mi=1873&bbsId=948"  >중학교</a>
									<li><a href="/help/na/ntt/selectNttList.do?mi=1874&bbsId=949"  >고등학교</a>
									<li><a href="/help/na/ntt/selectNttList.do?mi=1875&bbsId=950"  >특수학교</a>
								</ul>
							</li>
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
						<ul>
							<li><a href="/${ctx }/main.do">홈</a></li>
                            <c:if test="${empty sessionScope[loginInfo]}">
							<li><a href="/${ctx}/lo/login/loginPage.do" title="로그인">로그인</a></li>
                            </c:if>
                            <c:if test="${!empty sessionScope[loginInfo]}">
                            <li><a href="/${ctx}/lo/login/logout.do" title="로그아웃">로그아웃</a></li>
                            </c:if>
						</ul>
					</div>
					<!--M_START-->
							<ul>
							<li><a class="dep" href="/help/cm/cntnts/cntntsView.do?mi=1831&cntntsId=581">소개마당</a>
								<ul>
									<li><a class="dep2" href="/help/cm/cntnts/cntntsView.do?mi=1831&cntntsId=581">지원센터란?</a>
								</ul>
							</li>
							<li><a class="dep" href="/help/na/ntt/selectNttList.do?mi=1834&bbsId=901">지원마당</a>
								<ul>
									<li><a class="dep2" href="/help/na/ntt/selectNttList.do?mi=1834&bbsId=901">디자인신청</a>
									<li><a class="dep2" href="/help/na/ntt/selectNttList.do?mi=1886&bbsId=961">메뉴변경신청</a>
									<li><a class="dep2" href="/help/na/ntt/selectNttList.do?mi=1838&bbsId=905">자주하는질문</a>
									<li><a class="dep2" href="/help/na/ntt/selectNttList.do?mi=1851&bbsId=915">묻고답하기</a>
								</ul>
							</li>
							<li><a class="dep" href="/help/na/ntt/selectNttList.do?mi=1837&bbsId=904">알림마당</a>
								<ul>
									<li><a class="dep2" href="/help/na/ntt/selectNttList.do?mi=1837&bbsId=904">공지사항</a>
									<li><a class="dep2" href="/help/na/ntt/selectNttList.do?mi=1867&bbsId=942">개선사항안내</a>
								</ul>
							</li>
							<li><a class="dep" href="/help/cm/cntnts/cntntsView.do?mi=1843&cntntsId=584">정보마당</a>
								<ul>
									<li><a class="dep2" href="/help/cm/cntnts/cntntsView.do?mi=1843&cntntsId=584">구축현황</a>
									<li><a class="dep2" href="/help/na/ntt/selectNttList.do?mi=1868&bbsId=943">매뉴얼</a>
									<li><a class="dep2" href="/help/na/ntt/selectNttList.do?mi=1845&bbsId=909">동영상교육자료</a>
								</ul>
							</li>
							<li><a class="dep" href="/help/na/ntt/selectNttList.do?mi=1871&bbsId=946">디자인시안</a>
								<ul>
									<li><a class="dep2" href="/help/na/ntt/selectNttList.do?mi=1871&bbsId=946">유치원</a>
									<li><a class="dep2" href="/help/na/ntt/selectNttList.do?mi=1872&bbsId=947">초등학교</a>
									<li><a class="dep2" href="/help/na/ntt/selectNttList.do?mi=1873&bbsId=948">중학교</a>
									<li><a class="dep2" href="/help/na/ntt/selectNttList.do?mi=1874&bbsId=949">고등학교</a>
									<li><a class="dep2" href="/help/na/ntt/selectNttList.do?mi=1875&bbsId=950">특수학교</a>
								</ul>
							</li>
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
		
			

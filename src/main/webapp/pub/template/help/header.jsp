<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

		<!-- header-->
		<header id="header">
			<div class="header_wrap">

				<div class="header_top">

					<h1>
						<a href="">
							<img src="/images/sch/template/help/common/logo.png" alt="${param.schoolName }">
						</a>
					</h1>

					<div class="totalSearch">
						<form name="siteSearchForm" method="get">
							<div class="srch_box">
								<select name="fruits" class="select">
									<option value="전체">전체</option>
									<option value="검색어1">검색어1</option>
								</select>
								<label class="hid" for="topSearch_1">검색어를 입력해주세요</label>
								<input type="text" placeholder="검색어를 입력해주세요" id="topSearch_1" name="keyword">
							</div>
							<button><span class="hid">통합검색 버튼</span><i class="xi-search" aria-hidden="true"></i></button>
						</form>
						<button type="button" class="btnClose"><i class="xi-close" aria-hidden="true"></i><em class="hid">모바일 통합검색
								닫기</em></button>
					</div>

					<div class="topUtil">
						<ul class="util">
							<li><a href="">홈</a></li>
							<li style="display:none;"><strong>홍길동</strong>님 환영합니다.</li>
							<li style="display:none;"><a href="" class="pass">비밀번호변경</a></li>
							<li style="display:none;"><a href="" class="loginfo">로그아웃</a>
							</li>
							<li><a href="">로그인</a></li>
							<!-- <li><a href="">회원가입</a></li> -->
							<li class="sitemap"><a href="">사이트맵</a></li>
						</ul>
						<a href="" class="fullmenu" id="fullmenuOpen"><i class="xi-bars" aria-hidden="true"></i>전체메뉴</a>
					</div>

				</div>

				<!-- NAV : fullDown / oneDown / oneFull -->
				<div id="nav" class="oneDown">
					<div id="gnb">
						<div class="depth01">
							<ul>
								<li>
									<a href=""><span>소개마당</span></a>
									<div class="depth02"><!-- 2차메뉴는 div.depth02 안으로-->
										<div class="titBox">
											<p>
												<span>소개마당</span>
												<em>학교통합누리집 지원센터를 소개합니다.</em>
											</p>
										</div>
										<ul class="group">
											<li><a href=""><span>지원센터란</span></a></li>
										</ul>
									</div>
								</li>
								<li>
									<a href=""><span>지원마당</span></a>
									<div class="depth02"><!-- 2차메뉴는 div.depth02 안으로-->
										<div class="titBox">
											<p>
												<span>지원마당</span>
												<em>학교통합누리집 지원센터 지원마당입니다.</em>
											</p>
										</div>
										<ul class="group">
											<li><a href=""><span>자주하는질문</span></a></li>
											<li><a href=""><span>묻고답하기</span></a></li>
											<li><a href=""><span>수정요청</span></a></li>
											<li><a href=""><span>도메인신청</span></a>
												<!-- <div class="depth03">
													<ul class="group">
														<li><a href=""><span>3depth</span></a></li>
														<li><a href=""><span>3depth</span></a></li>
														<li><a href="" target="_blank" title="새창"><span>3depth</span></a></li>
													</ul>
												</div> -->
											</li>
											<li><a href=""><span>기관계정신청</span></a></li>
											<li><a href=""><span>기능개선 의견</span></a></li>
										</ul>
									</div>
								</li>
								<li>
									<a href=""><span>알림마당</span></a>
									<div class="depth02"><!-- 2차메뉴는 div.depth02 안으로-->
										<div class="titBox">
											<p>
												<span>알림마당</span>
												<em>학교통합누리집 지원센터 알림마당입니다.</em>
											</p>
										</div>
										<ul class="group">
											<li><a href=""><span>공지사항</span></a></li>
											<li><a href=""><span>개선사항안내</span></a></li>
										</ul>
									</div>
								</li>
								<li>
									<a href=""><span>정보마당</span></a>
									<div class="depth02"><!-- 2차메뉴는 div.depth02 안으로-->
										<div class="titBox">
											<p>
												<span>정보마당</span>
												<em>학교통합누리집 지원센터 정보마당입니다.</em>
											</p>
										</div>
										<ul class="group">
											<li><a href=""><span>누리집현황</span></a></li>
											<li><a href=""><span>업무자료실</span></a></li>
											<li><a href=""><span>동영상매뉴얼</span></a></li>
										</ul>
									</div>
								</li>
								<li>
									<a href=""><span>디자인시안</span></a>
									<div class="depth02"><!-- 2차메뉴는 div.depth02 안으로-->
										<div class="titBox">
											<p>
												<span>디자인시안</span>
												<em>학교통합누리집 지원센터 디자인시안입니다.</em>
											</p>
										</div>
										<ul class="group">
											<li><a href=""><span>메인디자인</span></a></li>
										</ul>
									</div>
								</li>
							</ul>
						</div>
					</div>
				</div>
				<!-- //NAV : fullDown / oneDown / oneFull -->

				<!-- moblie button-->
				<a href="" class="mBtn mSearch" id="mSearchOpen"><span class="hid">모바일검색 열기</span><i class="xi-search"
						aria-hidden="true"></i></a>
				<!-- //moblie button-->

			</div>

			<!-- 팝업영역 열기/닫기 버튼 -->
			<c:if test="${param.layoutType eq 'main'}">
				<a href="javascript:;" class="popBtn">POPUP</a>
			</c:if>
			<!-- //팝업영역 열기/닫기 버튼 -->
		</header>
		<!-- //header -->
		<!-- gnb shadow -->
		<!-- <div id="gnbblind"></div> -->

		<!-- fullmenu -->
		<div class="popFullmenu">
			<div class="fullmenu_wrap">
				<h2>전체메뉴</h2>
				<div class="popUntil">
					<ul class="user"></ul>
					<ul class="util"></ul>
				</div>
				<div class="fullmenu_group"></div>
				<a href="#" id="fullmenuClose" class="fullmenuClose"><i class="xi-close" aria-hidden="true"></i><span>전체메뉴
						닫기</span></a>
			</div>
		</div>
		<!-- //fullmenu -->
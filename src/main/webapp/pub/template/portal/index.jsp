<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
		<% request.setCharacterEncoding("UTF-8"); %>

			<!DOCTYPE html>
			<html lang="ko">

			<head>
				<meta charset="utf-8">
				<meta http-equiv="X-UA-Compatible" content="IE=edge" />
				<meta name="viewport" content="width=device-width,initial-scale=1.0,minimum-scale=1.0,maximum-scale=1.0" />
				<title>${param.schoolName }</title>
				<link rel=" shortcut icon" href="/favicon.ico">
				<link rel="icon" href="/favicon.ico">

				<!-- 레이아웃 CSS -->
				<link rel="stylesheet" href="/css/sch/template/portal/layout.css" media="all"> <!-- 레이아웃 css -->
				<link rel="stylesheet" href="/css/sch/template/portal/main.css" media="all"> <!-- 메인 css -->
				<link rel="stylesheet" href="/css/sch/template/portal/sub.css" media="all"> <!-- 서브 css -->

				<!--[if lt IE 9]>
				<script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
				<script src="https://oss.maxcdn.com/libs/respond.js/1.3.0/respond.min.js"></script>
				<![endif]-->

				<!-- 공통파일 js -->
				<script src="/js/sch/template/portal/jquery.min.js"></script>
				<script src="/js/sch/template/portal/jquery.rwdImageMaps.min.js"></script>
				<script src="/js/sch/template/portal/slick.min.js"></script> <!--하단 배너 슬라이드 -->
				<script src="/js/sch/template/portal/common.js"></script>
				<script src="/js/sch/template/portal/main.js"></script>
			</head>

			<body>
				<!-- 바로가기 -->
				<div id="skipArea">
					<a href="#container">본문으로 바로가기</a>
					<a href="#gnb">메인메뉴 바로가기</a>
				</div>
				<!-- //바로가기 -->
				<div id="wrap">

					<c:import url="header.jsp"></c:import>

					<!-- sub_container -->
					<div id="container">

						<!-- container -->
						<div class="container">

							<!-- MC_wrap1 -->
							<div class="MC_wrap1">

								<div class="wrap_inner">

									<!-- SEARCH -->
									<div class="MC_serach">
										<h2 class="heading">SEARCH</h2>

										<div class="search_wrap">
											<form name="siteSearchForm" method="get">
												<div class="srch_box">
													<select name="fruits" class="select">
														<option value="전체">전체</option>
														<option value="검색어1">검색어1</option>
													</select>
													<label class="hid" for="topSearch_1">검색어를 입력해주세요</label>
													<input type="text" placeholder="검색어를 입력해주세요" id="topSearch_1" name="keyword">
												</div>
												<button><span class="hid">통합검색 버튼</span><i class="ri-search-line"
														aria-hidden="true"></i></button>
											</form>
										</div>

										<dl class="recommend">
											<dt><strong>추천</strong>검색어</dt>
											<dd>
												<a href="">#교육</a>
												<a href="">#학교찾기</a>
												<a href="">#스승찾기</a>
												<a href="">#학교급식정보센터</a>
												<a href="">#다자녀카드</a>
												<a href="">#늘봄</a>
												<a href="">#다자녀</a>
												<a href="">#교육공무직</a>
											</dd>
										</dl>
									</div>
									<!-- //SEARCH -->

									<!-- POPUP ZONE -->
									<div class="MC_popup">
										<div class="tit_wrap">
											<h2 class="heading">POPUP ZONE</h2>

											<div class="control">
												<p class="page"><strong></strong><span></span></p>
												<a href="" class="prev"><em class="hid">POPUP ZONE 이전</em><i class="ri-arrow-left-s-line"
														aria-hidden="true"></i></a>
												<a href="" class="stop"><em class="hid">POPUP ZONE 정지</em><i class="ri-pause-mini-line"
														aria-hidden="true"></i></a>
												<a href="" class="play"><em class="hid">POPUP ZONE 재생</em><i class="ri-play-mini-line"
														aria-hidden="true"></i></a>
												<a href="" class="next"><em class="hid">POPUP ZONE 다음</em><i class="ri-arrow-right-s-line"
														aria-hidden="true"></i></a>
												<a href="#allPop" class="all hash"><em class="hid">POPUP ZONE 전체보기</em><i
														class="ri-function-fill" aria-hidden="true"></i></a>
											</div>
										</div>

										<!-- popup_list -->
										<div class="popup_list" id="popSlide">
											<div class="item">
												<a href=""><img src="/images/sch/template/portal/main/pop_img_01.png"
														alt="2025년도 도민 적극행정 모니터단 모집"></a>
											</div>
											<div class="item">
												<a href=""><img src="/images/sch/template/portal/main/pop_img_02.png"
														alt="물에 들어가기 전 꼭 알아두세요!"></a>
											</div>
											<div class="item">
												<a href=""><img src="/images/sch/template/portal/main/pop_img_01.png"
														alt="2025년도 도민 적극행정 모니터단 모집"></a>
											</div>

											<div class="item">
												<a href=""><img src="/images/sch/template/portal/main/pop_img_02.png"
														alt="물에 들어가기 전 꼭 알아두세요!"></a>
											</div>
										</div>
										<!-- //popup_list -->

									</div>
									<!-- //POPUP ZONE -->

									<!-- 레이어 팝업 : POPUP리스트 -->
									<div class="lyrPopup" id="allPop">
										<div class="lyrWrap ">
											<div class="inner">
												<h3>POPUP ZONE</h3>

												<div class="cont">
													<!-- allpop_list -->
													<ul class="allpop_list">
														<li>
															<a href=""><img src="/images/sch/template/portal/main/pop_img_01.png"
																	alt="2025년도 도민 적극행정 모니터단 모집"></a>
														</li>
														<li>
															<a href=""><img src="/images/sch/template/portal/main/pop_img_02.png"
																	alt="물에 들어가기 전 꼭 알아두세요!"></a>
														</li>
														<li>
															<a href=""><img src="/images/sch/template/portal/main/pop_img_01.png"
																	alt="2025년도 도민 적극행정 모니터단 모집"></a>
														</li>
														<li>
															<a href=""><img src="/images/sch/template/portal/main/pop_img_02.png"
																	alt="물에 들어가기 전 꼭 알아두세요!"></a>
														</li>
														<li>
															<a href=""><img src="/images/sch/template/portal/main/pop_img_01.png"
																	alt="2025년도 도민 적극행정 모니터단 모집"></a>
														</li>
														<li>
															<a href=""><img src="/images/sch/template/portal/main/pop_img_02.png"
																	alt="물에 들어가기 전 꼭 알아두세요!"></a>
														</li>
														<li>
															<a href=""><img src="/images/sch/template/portal/main/pop_img_01.png"
																	alt="2025년도 도민 적극행정 모니터단 모집"></a>
														</li>
														<li>
															<a href=""><img src="/images/sch/template/portal/main/pop_img_02.png"
																	alt="물에 들어가기 전 꼭 알아두세요!"></a>
														</li>
														<li>
															<a href=""><img src="/images/sch/template/portal/main/pop_img_01.png"
																	alt="2025년도 도민 적극행정 모니터단 모집"></a>
														</li>
														<li>
															<a href=""><img src="/images/sch/template/portal/main/pop_img_02.png"
																	alt="물에 들어가기 전 꼭 알아두세요!"></a>
														</li>
														<li>
															<a href=""><img src="/images/sch/template/portal/main/pop_img_01.png"
																	alt="2025년도 도민 적극행정 모니터단 모집"></a>
														</li>
														<li>
															<a href=""><img src="/images/sch/template/portal/main/pop_img_02.png"
																	alt="물에 들어가기 전 꼭 알아두세요!"></a>
														</li>
													</ul>
													<!-- //allpop_list -->
												</div>

												<a href="#allPop" class="hashClose"><i class="xi-close-thin" aria-hidden="true"></i><span
														class="hid">POPUP ZONE 닫기</span></a>
											</div>
										</div>
									</div>
									<!-- //레이어 팝업 : POPUP리스트 -->

									<!-- 공지사항_로그인전_더보기랑 상세보기 레이어 팝업으로 처리 -->
									<div class="MC_notice">
										<div class="tit_wrap">
											<h2 class="heading">공지사항</h2>
										</div>

										<div class="tabWrap">
											<!-- 공지사항 -->
											<div class="list_box on" id="notice1">
												<ul>
													<li><a href="#noticePop" class="new hash"><!-- 새글 a 'new' class 추가-->
															<strong>[교육부 보도자료] 2026학년도 대학 수학능력시험 응시원서 접수 안내</strong>
															<p>2026학년도 수능 응시원서 접수가 8월 21일(목)부터 시작됩니다 - 8월 21일(목)부터 9월 5일(금)까지 12일간(토·일요일 제외) 접수 가능 -
																접수 마감 이후에는 응시원서를 수정할 수 없으므로 접수 시 기재 사항 반드시 확인</p>
															<span><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</span>
														</a></li>
													<li><a href="#noticePop" class="hash">
															<strong>봉사활동 운영 계획 안내 및 학생 개인 봉사활동 계획서</strong>
															<p>봉사활동 운영 계획 안내 및 학생 개인 봉사활동 계획서 제출관련해 안내봉사활동 운영 계획 안내 및 학생 개인 봉사활동 계획서 제출관련해 안내</p>
															<span><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</span>
														</a></li>
													<li><a href="#noticePop" class="hash">
															<strong>영어캠프(D.E.C.) 참가 학생 모집 안내</strong>
															<p>영어캠프의 참가학생을 아래와 같이 모집하니 참가 희망 학생은 첨부파일.영어캠프의 참가학생을 아래와 같이 모집하니 참가 희망 학생은 첨부파일.</p>
															<span><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</span>
														</a></li>
													<li><a href="#noticePop" class="hash">
															<strong>대한민국창의력 챔피언 대회 대전예선대회 개최 안내</strong>
															<p>대한민국창의력챔피언대회 대전예선 대회를 다음과 같이 개최하오니</p>
															<span><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</span>
														</a></li>
													<!-- 데이타가 없는경우 아래의 내용만 출력해주세요! -->
													<li class="no_data" style="display: none;">데이터가 없습니다.</li>
												</ul>
												<a href="#noticePop" class="btn_more hash"><em class="hid">공지사항 더보기</em><i class="xi-plus"
														aria-hidden="true"></i></a>
											</div>
											<!-- //공지사항 -->
										</div>
									</div>
									<!-- //공지사항_로그인전 -->

									<script>
										//공지사항 레이어 팝업 관련
										document.addEventListener('DOMContentLoaded', function () {
											// #noticeList 안의 모든 <a> 태그 선택
											const noticeLinks = document.querySelectorAll('#noticeList .tbl_list a');
											noticeLinks.forEach(link => {
												link.addEventListener('click', function (event) {
													event.preventDefault(); // 기본 링크 이동 방지
													document.getElementById('noticeList').style.display = 'none'; // #noticeList 숨김
													document.getElementById('noticeDetail').style.display = 'block'; // #noticeDetail 표시
												});
											});

											// .go_list 버튼 클릭 시 #noticeList로 돌아오기
											const goListButton = document.querySelector('#noticeDetail .go_list');
											if (goListButton) {
												goListButton.addEventListener('click', function (event) {
													event.preventDefault(); // 기본 링크 이동 방지
													document.getElementById('noticeDetail').style.display = 'none'; // #noticeDetail 숨김
													document.getElementById('noticeList').style.display = 'block'; // #noticeList 표시
												});
											}
										});
									</script>

									<!-- 레이어 팝업 : 공지사항 -->
									<div class="lyrPopup" id="noticePop">
										<div class="lyrWrap ">
											<div class="inner">
												<h3>공지사항</h3>

												<!-- cont -->
												<div class="cont">

													<!-- 공지사항리스트 -->
													<div id="noticeList">
														<!-- brd_top -->
														<div class="portal_brd_top">
															<ul class="brd_total">
																<li>전체게시글 <span><strong>5</strong>건</span></li>
																<li>현재 페이지 <span><strong>1</strong>/1</span></li>
															</ul>

															<!-- 검색영역 -->
															<div class="portal_brd_srch">
																<form action="#" method="get">
																	<fieldset>
																		<legend class="hid">게시판 검색영역</legend>
																		<select name="" id="" title="게시물 보기 개수 선택">
																			<option value="">10개씩 보기</option>
																			<option value="">20개씩 보기</option>
																		</select>
																		<select name="" id="" title="검색조건 선택">
																			<option value="">전체</option>
																			<option value="">기관명</option>
																		</select>
																		<input type="text" id="brd_srch" name="brd_srch" value="" title="검색어 입력"
																			placeholder="검색어를 입력하세요">
																		<button type="submit" title="검색">검색<i class="ri-search-line"
																				aria-hidden="true"></i></button>
																	</fieldset>
																</form>
															</div>
															<!-- //검색영역 -->
														</div>
														<!-- //brd_top -->

														<!-- tbl_st -->
														<div class="tbl_list tbl_st"> <!-- 리스트 화면일 경우 tbl_list 클래스 추가 -->
															<table>
																<colgroup>
																	<col style="width: 10%;">
																	<col>
																	<col style="width: 15%;">
																	<col style="width: 12%;">
																	<col style="width: 10%;">
																</colgroup>
																<thead>
																	<tr>
																		<th>번호</th>
																		<th>제목</th>
																		<th>부서명</th>
																		<th>등록일</th>
																		<th>조회수</th>
																	</tr>
																</thead>
																<tbody>
																	<tr>
																		<td class="modNone">412</td>
																		<td class="al">
																			<em class="mTit">제목</em>
																			<a href="">2026. 경상남도진주교육지원청영재교육원 영재교육대상자 선발 계획 영재교육대상자 선발 계획</a>
																		</td>
																		<td>
																			<em class="mTit">부서명</em>
																			행정지원과
																		</td>
																		<td>
																			<em class="mTit">등록일</em>
																			2025.09.15
																		</td>
																		<td>
																			<em class="mTit">조회수</em>
																			250
																		</td>
																	</tr>
																	<tr>
																		<td class="modNone">411</td>
																		<td class="al">
																			<em class="mTit">제목</em>
																			<a href="#">2026. 경상남도진주교육지원청영재교육원 영재교육대상자 선발 계획</a>
																		</td>
																		<td>
																			<em class="mTit">부서명</em>
																			진주학생문화나눔터다움
																		</td>
																		<td>
																			<em class="mTit">등록일</em>
																			2025.09.15
																		</td>
																		<td>
																			<em class="mTit">조회수</em>
																			250
																		</td>
																	</tr>
																	<tr>
																		<td class="modNone">410</td>
																		<td class="al">
																			<em class="mTit">제목</em>
																			<a href="#">2026. 경상남도진주교육지원청영재교육원 영재교육대상자 선발 계획</a>
																		</td>
																		<td>
																			<em class="mTit">부서명</em>
																			행정지원과
																		</td>
																		<td>
																			<em class="mTit">등록일</em>
																			2025.09.15
																		</td>
																		<td>
																			<em class="mTit">조회수</em>
																			250
																		</td>
																	</tr>
																	<tr>
																		<td class="modNone">409</td>
																		<td class="al">
																			<em class="mTit">제목</em>
																			<a href="#">2026. 경상남도진주교육지원청영재교육원 영재교육대상자 선발 계획</a>
																		</td>
																		<td>
																			<em class="mTit">부서명</em>
																			행정지원과
																		</td>
																		<td>
																			<em class="mTit">등록일</em>
																			2025.09.15
																		</td>
																		<td>
																			<em class="mTit">조회수</em>
																			250
																		</td>
																	</tr>
																	<tr>
																		<td class="modNone">408</td>
																		<td class="al">
																			<em class="mTit">제목</em>
																			<a href="#">2026. 경상남도진주교육지원청영재교육원 영재교육대상자 선발 계획</a>
																		</td>
																		<td>
																			<em class="mTit">부서명</em>
																			행정지원과
																		</td>
																		<td>
																			<em class="mTit">등록일</em>
																			2025.09.15
																		</td>
																		<td>
																			<em class="mTit">조회수</em>
																			250
																		</td>
																	</tr>
																	<tr>
																		<td class="modNone">407</td>
																		<td class="al">
																			<em class="mTit">제목</em>
																			<a href="#">경상남도진주교육지원청영재교육원 영재교육대상자 선발 계획</a>
																		</td>
																		<td>
																			<em class="mTit">부서명</em>
																			행정지원과
																		</td>
																		<td>
																			<em class="mTit">등록일</em>
																			2025.09.15
																		</td>
																		<td>
																			<em class="mTit">조회수</em>
																			250
																		</td>
																	</tr>
																	<tr>
																		<td class="modNone">406</td>
																		<td class="al">
																			<em class="mTit">제목</em>
																			<a href="#">2026. 경상남도진주교육지원청영재교육원 영재교육대상자 선발 계획</a>
																		</td>
																		<td>
																			<em class="mTit">부서명</em>
																			행정지원과
																		</td>
																		<td>
																			<em class="mTit">등록일</em>
																			2025.09.15
																		</td>
																		<td>
																			<em class="mTit">조회수</em>
																			250
																		</td>
																	</tr>
																	<tr>
																		<td class="modNone">405</td>
																		<td class="al">
																			<em class="mTit">제목</em>
																			<a href="#">2026. 경상남도진주교육지원청영재교육원 영재교육대상자 선발 계획</a>
																		</td>
																		<td>
																			<em class="mTit">부서명</em>
																			행정지원과
																		</td>
																		<td>
																			<em class="mTit">등록일</em>
																			2025.09.15
																		</td>
																		<td>
																			<em class="mTit">조회수</em>
																			250
																		</td>
																	</tr>
																	<tr>
																		<td class="modNone">404</td>
																		<td class="al">
																			<em class="mTit">제목</em>
																			<a href="#">2026. 경상남도진주교육지원청영재교육원 영재교육대상자 선발 계획</a>
																		</td>
																		<td>
																			<em class="mTit">부서명</em>
																			행정지원과
																		</td>
																		<td>
																			<em class="mTit">등록일</em>
																			2025.09.15
																		</td>
																		<td>
																			<em class="mTit">조회수</em>
																			250
																		</td>
																	</tr>
																	<tr>
																		<td class="modNone">403</td>
																		<td class="al">
																			<em class="mTit">제목</em>
																			<a href="#">2026. 경상남도진주교육지원청영재교육원 영재교육대상자 선발 계획</a>
																		</td>
																		<td>
																			<em class="mTit">부서명</em>
																			행정지원과
																		</td>
																		<td>
																			<em class="mTit">등록일</em>
																			2025.09.15
																		</td>
																		<td>
																			<em class="mTit">조회수</em>
																			250
																		</td>
																	</tr>
																</tbody>
															</table>
														</div>
														<!-- //tbl_st -->

														<!-- pagination -->
														<div class="bbs_pagerA">
															<a href="javascript:" onclick="goPaging()" class="bbs_arr pgeL2">첫 페이지</a>
															<a href="javascript:" onclick="goPaging()" class="bbs_arr w_paging pgeL1">이전 페이지</a>
															<div>
																<strong class="bbs_pge_num" title="현재페이지">1</strong>
																<a href="javascript:" onclick="goPaging()" class="bbs_pge_num">2</a>
																<a href="javascript:" onclick="goPaging()" class="bbs_pge_num">3</a>
																<a href="javascript:" onclick="goPaging()" class="bbs_pge_num">4</a>
																<a href="javascript:" onclick="goPaging()" class="bbs_pge_num">5</a>
																<a href="javascript:" onclick="goPaging()" class="bbs_pge_num">6</a>
																<a href="javascript:" onclick="goPaging()" class="bbs_pge_num">7</a>
																<a href="javascript:" onclick="goPaging()" class="bbs_pge_num">8</a>
																<a href="javascript:" onclick="goPaging()" class="bbs_pge_num">9</a>
																<a href="javascript:" onclick="goPaging()" class="bbs_pge_num">10</a>
															</div>
															<a href="javascript:" onclick="goPaging()" class="bbs_arr w_paging pgeR1">다음 페이지</a>
															<a href="javascript:" onclick="goPaging()" class="bbs_arr pgeR2">끝 페이지</a>
														</div>
														<!-- //pagination -->
													</div>
													<!-- //공지사항리스트 -->

													<!-- 공지사항상세보기 -->
													<div id="noticeDetail" style="display:none;">
														<div class="detail-content">
															<!-- tbl_st -->
															<div class="tbl_st">
																<table>
																	<colgroup>
																		<col style="width: 80px;">
																		<col>
																	</colgroup>
																	<tbody>
																		<tr>
																			<th colspan="2">2025. 하반기 진주학생문화나눔터 다움 전시실 일반대관 모집 안내</th>
																		</tr>
																		<tr>
																			<th class="th_white">부서명</th>
																			<td class="al">진주학생문화나눔터다움</td>
																		</tr>
																		<tr>
																			<th class="th_white">등록일</th>
																			<td class="al">2025.08.19</td>
																		</tr>
																		<tr>
																			<th class="th_white">부서명</th>
																			<td class="al">학생건강과</td>
																		</tr>
																		<tr>
																			<th class="th_white">연락처</th>
																			<td class="al">055-740-2042</td>
																		</tr>
																		<tr>
																			<td class="al" colspan="2">
																				<div class="bbsV_cont">
																					<p style="line-height: 1.9;"><span
																							style="color: rgb(51, 51, 51); font-family: SCDream; letter-spacing: -0.5px; background-color: rgb(255, 255, 255);">2025.
																							하반기 진주학생문화나눔터 다움 전시실 일반대관 모집 안내 상세 내용입니다. </span></p>
																					<p style="line-height: 1.9;"><span
																							style="color: rgb(51, 51, 51); font-family: SCDream; letter-spacing: -0.5px; background-color: rgb(255, 255, 255);">2025.
																							하반기 진주학생문화나눔터 다움 전시실 일반대관 모집 안내 상세 내용입니다.</span></p>
																				</div>
																			</td>
																		</tr>
																		<tr>
																			<th class="th_white">첨부파일</th>
																			<td class="al">
																				<ul class="portal_brd_file">
																					<li>
																						<a href="" class="file_down">
																							<p>(붙임1) 2025. 하반기 진주학생문화나눔터 다움 전시실 일반대관 모집 계획(탑재용) 하반기 진주학생문화나눔터 다움 전시실
																								일반대관 모집 계획(탑재용).pdf (24회)</p>
																							<i class="ri-download-line" aria-hidden="true"></i>
																						</a>
																						<a href="" class="portal_btn1 portal_bluefill">바로보기</a>
																					</li>
																					<li>
																						<a href="" class="file_down">
																							<p>(붙임2) 2025. 하반기 진주학생문화나눔터 다움 전시실 일반대관 신청서류(서식).hwp (21회)</p>
																							<i class="ri-download-line" aria-hidden="true"></i>
																						</a>
																						<a href="" class="portal_btn1 portal_bluefill">바로보기</a>
																					</li>
																				</ul>
																			</td>
																		</tr>
																	</tbody>
																</table>
															</div>
															<!-- //tbl_st -->
														</div>

														<div class="portal_brd_btns">
															<a href="" class="portal_btn3 portal_grayfill2 go_list">목록</a>
														</div>
													</div>
													<!-- //공지사항상세보기 -->

													<a href="#noticePop" class="hashClose"><i class="xi-close-thin" aria-hidden="true"></i><span
															class="hid">POPUP ZONE 닫기</span></a>

												</div>
												<!-- //cont -->

											</div>
										</div>
									</div>
									<!-- //레이어 팝업 : 공지사항리스트 -->

									<!-- 공지사항_로그인 후_더보기랑 상세보기 해당 게시판 페이지로 이동 -->
									<div class="MC_notice">
										<div class="tit_wrap">
											<h2 class="heading">공지사항</h2>

											<div class="titTab">
												<ul>
													<li><a href="#notice1" class="current" title="선택됨"><span>전체</span></a></li>
													<li><a href="#notice2" class=""><span>학교1</span></a></li>
													<li><a href="#notice3" class=""><span>학교2</span></a></li>
													<li><a href="#notice4" class=""><span>소속행정기관</span></a></li>
												</ul>
											</div>
										</div>

										<div class="tabWrap">
											<!-- 전체 -->
											<div class="list_box on" id="notice1">
												<ul>
													<li><a href="" class="new"><!-- 새글 a 'new' class 추가-->
															<strong>[교육부 보도자료] 2026학년도 대학 수학능력시험 응시원서 접수 안내</strong>
															<p>2026학년도 수능 응시원서 접수가 8월 21일(목)부터 시작됩니다 - 8월 21일(목)부터 9월 5일(금)까지 12일간(토·일요일 제외) 접수 가능 -
																접수 마감 이후에는 응시원서를 수정할 수 없으므로 접수 시 기재 사항 반드시 확인</p>
															<span><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</span>
														</a></li>
													<li><a href="">
															<strong>봉사활동 운영 계획 안내 및 학생 개인 봉사활동 계획서</strong>
															<p>봉사활동 운영 계획 안내 및 학생 개인 봉사활동 계획서 제출관련해 안내봉사활동 운영 계획 안내 및 학생 개인 봉사활동 계획서 제출관련해 안내</p>
															<span><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</span>
														</a></li>
													<li><a href="">
															<strong>영어캠프(D.E.C.) 참가 학생 모집 안내</strong>
															<p>영어캠프의 참가학생을 아래와 같이 모집하니 참가 희망 학생은 첨부파일.영어캠프의 참가학생을 아래와 같이 모집하니 참가 희망 학생은 첨부파일.</p>
															<span><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</span>
														</a></li>
													<li><a href="">
															<strong>대한민국창의력 챔피언 대회 대전예선대회 개최 안내</strong>
															<p>대한민국창의력챔피언대회 대전예선 대회를 다음과 같이 개최하오니</p>
															<span><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</span>
														</a></li>
													<!-- 데이타가 없는경우 아래의 내용만 출력해주세요! -->
													<li class="no_data" style="display: none;">데이터가 없습니다.</li>
												</ul>
												<a href="" class="btn_more"><em class="hid">전체 더보기</em><i class="xi-plus"
														aria-hidden="true"></i></a>
											</div>
											<!-- //전체 -->

											<!-- 학교1 -->
											<div class="list_box" id="notice2">
												<ul>
													<li><a href="" class="new"><!-- 새글 a 'new' class 추가-->
															<strong>&lt;세계 물의 날&gt; 금강 영상 공모전 안내&lt;세계 물의 날&gt; 금강 영상 공모전 안내&lt;세계 물의 날&gt; 금강 영상 공모전
																안내</strong>
															<p>세계 물의 날 금강 영상 공모전에 참가를 희망하시는 분은 첨부파일을 참고하여세계 물의 날 금강 영상 공모전에 참가를 희망하시는 분은 첨부파일을 참고하여세계
																물의 날 금강 영상 공모전에 참가를 희망하시는 분은 첨부파일을 참고하여</p>
															<span><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</span>
														</a></li>
													<li><a href="">
															<strong>봉사활동 운영 계획 안내 및 학생 개인 봉사활동 계획서</strong>
															<p>봉사활동 운영 계획 안내 및 학생 개인 봉사활동 계획서 제출관련해 안내봉사활동 운영 계획 안내 및 학생 개인 봉사활동 계획서 제출관련해 안내</p>
															<span><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</span>
														</a></li>
													<li><a href="">
															<strong>영어캠프(D.E.C.) 참가 학생 모집 안내</strong>
															<p>영어캠프의 참가학생을 아래와 같이 모집하니 참가 희망 학생은 첨부파일.영어캠프의 참가학생을 아래와 같이 모집하니 참가 희망 학생은 첨부파일.</p>
															<span><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</span>
														</a></li>
													<li><a href="">
															<strong>대한민국창의력 챔피언 대회 대전예선대회 개최 안내</strong>
															<p>대한민국창의력챔피언대회 대전예선 대회를 다음과 같이 개최하오니</p>
															<span><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</span>
														</a></li>
													<!-- 데이타가 없는경우 아래의 내용만 출력해주세요! -->
													<li class="no_data" style="display: none;">데이터가 없습니다.</li>
												</ul>
												<a href="" class="btn_more"><em class="hid">학교1 더보기</em><i class="xi-plus"
														aria-hidden="true"></i></a>
											</div>
											<!-- //학교1 -->

											<!-- 학교2 -->
											<div class="list_box" id="notice3">
												<ul>
													<!-- 데이타가 없는경우 아래의 내용만 출력해주세요! -->
													<li class="no_data">데이터가 없습니다.</li>
												</ul>
												<a href="" class="btn_more"><em class="hid">학교2 더보기</em><i class="xi-plus"
														aria-hidden="true"></i></a>
											</div>
											<!-- //학교2 -->

											<!-- 소속행정기관 -->
											<div class="list_box" id="notice4">
												<ul>
													<li><a href="" class="new"><!-- 새글 a 'new' class 추가-->
															<strong>&lt;세계 물의 날&gt; 금강 영상 공모전 안내&lt;세계 물의 날&gt; 금강 영상 공모전 안내&lt;세계 물의 날&gt; 금강 영상 공모전
																안내</strong>
															<p>2026학년도 수능 응시원서 접수가 8월 21일(목)부터 시작됩니다 - 8월 21일(목)부터 9월 5일(금)까지 12일간(토·일요일 제외) 접수 가능 -
																접수 마감 이후에는 응시원서를 수정할 수 없으므로 접수 시 기재 사항 반드시 확인</p>
															<span><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</span>
														</a></li>
													<li><a href="">
															<strong>봉사활동 운영 계획 안내 및 학생 개인 봉사활동 계획서</strong>
															<p>봉사활동 운영 계획 안내 및 학생 개인 봉사활동 계획서 제출관련해 안내봉사활동 운영 계획 안내 및 학생 개인 봉사활동 계획서 제출관련해 안내</p>
															<span><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</span>
														</a></li>
													<li><a href="">
															<strong>영어캠프(D.E.C.) 참가 학생 모집 안내</strong>
															<p>영어캠프의 참가학생을 아래와 같이 모집하니 참가 희망 학생은 첨부파일.영어캠프의 참가학생을 아래와 같이 모집하니 참가 희망 학생은 첨부파일.</p>
															<span><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</span>
														</a></li>
													<li><a href="">
															<strong>대한민국창의력 챔피언 대회 대전예선대회 개최 안내</strong>
															<p>대한민국창의력챔피언대회 대전예선 대회를 다음과 같이 개최하오니</p>
															<span><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</span>
														</a></li>
													<!-- 데이타가 없는경우 아래의 내용만 출력해주세요! -->
													<li class="no_data" style="display: none;">데이터가 없습니다.</li>
												</ul>
												<a href="" class="btn_more"><em class="hid">소속행정기관 더보기</em><i class="xi-plus"
														aria-hidden="true"></i></a>
											</div>
											<!-- //소속행정기관 -->
										</div>
									</div>
									<!-- //공지사항_로그인 후 -->

								</div>

							</div>
							<!-- //MC_wrap1 -->

							<!-- MC_wrap2 -->
							<div class="MC_wrap2">

								<!-- 포털소식_로그인시에만 표출 -->
								<div class="MC_gallery">

									<div class="tit_wrap">
										<h2 class="heading">포털소식</h2>

										<div class="titTab">
											<ul>
												<li><a href="#gallery1" class="current" title="선택됨"><span>포토갤러리</span></a></li>
												<li><a href="#gallery2" class=""><span>홍보영상</span></a></li>
											</ul>
										</div>
									</div>

									<div class="tabWrap">
										<!-- 포토갤러리 -->
										<div class="list_box on" id="gallery1">
											<ul>
												<li>
													<a href="">
														<p class="img"><img src="/images/sch/template/portal/main/news_img_01.png"
																alt="창의력을 높이는 블럭놀이"></p>
														<span>함양교육지원청, 2025. ‘책읽기-이음사업’ 북 툭톡 두드려보기 학부모 연수 운영 함양교육지원청, 2025. ‘책읽기-이음사업’ 북 툭톡 두드려보기
															학부모 연수 운영</span>
														<p class="date">
															<em><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</em>
															<em><i class="ri-eye-2-line" aria-hidden="true"></i>435</em>
														</p>
													</a>
												</li>
												<li>
													<a href="">
														<p class="img"><img src="/images/sch/template/portal/main/news_img_02.png"
																alt="창의력을 높이는 블럭놀이"></p>
														<span>함양교육지원청, 2025. ‘책읽기-이음사업’ 북 툭톡 두드려보기 학부모 연수 운영</span>
														<p class="date">
															<em><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</em>
															<em><i class="ri-eye-2-line" aria-hidden="true"></i>435</em>
														</p>
													</a>
												</li>
												<li>
													<a href="">
														<p class="img"><img src="/images/sch/template/portal/main/news_img_03.png"
																alt="창의력을 높이는 블럭놀이"></p>
														<span>함양교육지원청, 2025. ‘책읽기-이음사업’ 북 툭톡 두드려보기 학부모 연수 운영</span>
														<p class="date">
															<em><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</em>
															<em><i class="ri-eye-2-line" aria-hidden="true"></i>435</em>
														</p>
													</a>
												</li>
												<li>
													<a href="">
														<p class="img"><img src="/images/sch/template/portal/main/news_img_04.png"
																alt="창의력을 높이는 블럭놀이"></p>
														<span>함양교육지원청, 2025. ‘책읽기-이음사업’ 북 툭톡 두드려보기 학부모 연수 운영</span>
														<p class="date">
															<em><i class="ri-calendar-schedule-line" aria-hidden="true"></i>2025.07.01</em>
															<em><i class="ri-eye-2-line" aria-hidden="true"></i>435</em>
														</p>
													</a>
												</li>
												<!-- 데이터가 없는경우 아래의 내용만 출력해주세요! -->
												<li class="no_data" style="display:none;">
													<p>데이터가 없습니다</p>
												</li>
											</ul>
											<a href="" class="btn_more"><em class="hid">포토갤러리 더보기</em><i class="xi-plus"
													aria-hidden="true"></i></a>
										</div>
										<!-- //포토갤러리 -->

										<!-- 홍보영상 -->
										<div class="list_box" id="gallery2">
											<ul>
												<!-- 데이터가 없는경우 아래의 내용만 출력해주세요! -->
												<li class="no_data">
													<p>데이터가 없습니다</p>
												</li>
											</ul>
											<a href="" class="btn_more"><em class="hid">홍보영상 더보기</em><i class="xi-plus"
													aria-hidden="true"></i></a>
										</div>
										<!-- //홍보영상 -->
									</div>

								</div>
								<!-- //포털소식 -->

							</div>
							<!-- //MC_wrap2 -->

							<!-- MC_wrap3 -->
							<div class="MC_wrap3">

								<!-- wrap_inner -->
								<div class="wrap_inner">

									<!-- 누리집 현황 -->
									<div class="MC_homepage">
										<div class="map_area">
											<img src="/images/sch/template/portal/main/map_01.png" usemap="#image-map" class="imageMap"
												alt="거창군 구역 이미지 맵">

											<map name="image-map">
												<area class="area_01" target="" alt="거창군" title="거창군" href="#none"
													coords="104,157,114,114,101,116,70,86,58,91,44,74,65,48,100,27,112,23,127,40,141,39,158,52,173,51,163,67,178,105,148,143,134,169,132,179,116,170"
													shape="poly">
												<area class="area_02" target="" alt="함양군" title="함양군" href="#none"
													coords="35,77,33,109,21,127,25,137,12,163,30,192,32,208,38,214,21,249,33,267,52,258,75,202,95,165,102,134"
													shape="poly">
												<area class="area_03" target="" alt="산청군" title="산청군" href="#none"
													coords="106,172,94,182,91,201,81,212,72,233,61,259,46,277,48,291,64,297,72,310,92,312,104,293,118,300,143,290,171,267,179,254,167,241,135,198"
													shape="poly">
												<area class="area_04" target="" alt="합천군" title="합천군" href="#none"
													coords="194,55,216,84,221,107,206,126,227,134,267,131,278,145,276,182,232,191,221,219,196,240,181,231,149,206,147,177,184,110,179,69,187,63"
													shape="poly">
												<area class="area_05" target="" alt="창령군" title="창령군" href="#none"
													coords="284,147,284,177,309,199,297,216,321,239,354,237,378,239,377,226,355,193,357,156,343,132"
													shape="poly">
												<area class="area_06" target="" alt="밀양시" title="밀양시" href="#none"
													coords="369,161,369,191,370,207,389,217,393,241,415,249,432,257,458,235,477,214,506,182,516,148,475,140,443,166,394,156"
													shape="poly">
												<area class="area_07" target="" alt="의령군" title="의령군" href="#none"
													coords="194,259,208,248,226,240,233,220,235,200,265,188,301,197,289,214,296,229,308,240,290,260,256,274,248,294,226,293"
													shape="poly">
												<area class="area_08" target="" alt="함안군" title="함안군" href="#none"
													coords="257,298,270,272,300,258,321,246,341,244,354,254,361,287,331,291,321,311,325,323,306,334,276,317"
													shape="poly">
												<area class="area_09" target="" alt="양산시" title="양산시" href="#none"
													coords="473,244,500,196,526,183,549,197,572,222,585,241,575,254,562,258,554,269,539,283,519,292"
													shape="poly">
												<area class="area_10" target="" alt="하동군" title="하동군" href="#none"
													coords="19,263,39,277,50,301,76,320,109,306,114,325,123,341,109,350,122,382,122,413,105,434,73,440,76,395,14,321,3,278"
													shape="poly">
												<area class="area_11" target="" alt="진주시" title="진주시" href="#none"
													coords="121,313,184,266,205,274,220,300,258,303,283,332,273,354,219,371,133,347" shape="poly">
												<area class="area_12" target="" alt="창원시" title="창원시" href="#none"
													coords="287,324,304,337,329,321,333,291,368,289,360,242,381,243,402,246,429,256,401,275,414,325,434,343,452,359,431,374,366,334,371,361,377,384,353,369,331,367,314,379,281,361"
													shape="poly">
												<area class="area_13" target="" alt="김해시" title="김해시" href="#none"
													coords="408,278,443,255,463,245,487,264,516,297,505,312,471,323,464,342,443,344,418,321"
													shape="poly">
												<area class="area_14" target="" alt="사천시" title="사천시" href="#none"
													coords="115,355,137,352,162,359,191,367,213,375,217,390,192,443,172,440,145,424,133,408"
													shape="poly">
												<area class="area_15" target="" alt="고성군" title="고성군" href="#none"
													coords="197,455,209,420,223,387,226,373,274,361,302,378,323,388,332,410,310,424,275,437,253,453"
													shape="poly">
												<area class="area_16" target="" alt="통영시" title="통영시" href="#none"
													coords="273,442,316,426,307,464,322,462,313,481,315,493,305,517,287,498,278,489,263,459"
													shape="poly">
												<area class="area_17" target="" alt="남해군" title="남해군" href="#none"
													coords="117,438,99,458,85,486,94,526,113,533,166,539,181,480,161,449,129,473" shape="poly">
												<area class="area_18" target="" alt="거제시" title="거제시" href="#none"
													coords="324,478,342,447,377,456,367,427,401,399,411,406,411,455,419,480,416,499,396,496,383,537,365,537,363,491,337,495"
													shape="poly">
											</map>
										</div>

										<div class="list_area">
											<div class="tit_wrap">
												<h2 class="heading">경상남도 교육기관 및 학교 누리집 현황</h2>
												<p>
													<span>총 누리집 <strong>51</strong> 개</span>
													<a href="" class="all_down">다운로드<i class="ri-download-line" aria-hidden="true"></i></a>
												</p>
											</div>

											<div class="list_inner">

												<div class="map_srch">
													<form name="mapSearchForm" method="get">
														<div class="sel_box">
															<select name="maparea" id="maparea" class="select" title="지역 선택">
																<option value="1">거창군</option>
																<option value="2">함양군</option>
																<option value="3">산청군</option>
																<option value="4">합천군</option>
																<option value="5">창녕군</option>
																<option value="6">밀양시</option>
																<option value="7">의령군</option>
																<option value="8">함안군</option>
																<option value="9">양산시</option>
																<option value="10">하동군</option>
																<option value="11">진주시</option>
																<option value="12">창원시</option>
																<option value="13">김해시</option>
																<option value="14">사천시</option>
																<option value="15">고성군</option>
																<option value="16">통영시</option>
																<option value="17">남해군</option>
																<option value="18">거제시</option>
															</select>
															<select name="class" class="select" title="학교급별 선택">
																<option value="전체">유치원</option>
																<option value="학교급별">학교급별</option>
															</select>
														</div>
														<div class="input_box">
															<input type="text" placeholder="검색어를 입력해 보세요" title="검색어 입력" id="topSearch_1"
																name="keyword">
															<button><span class="hid">검색</span><i class="ri-arrow-right-long-line"
																	aria-hidden="true"></i></button>
														</div>
													</form>
												</div>

												<div class="hp_list_wrap">

													<!-- 거창군 -->
													<div class="hp_list" data-region="1">
														<p class="tit"><i class="ri-information-2-line" aria-hidden="true"></i> 거창군 소속현황</p>

														<div class="titTab tab1">
															<ul>
																<li><a href="#sch" class="current"
																		title="선택됨"><span><strong>학교현황</strong>(49개)</span></a>
																</li>
																<li><a href="#org" class=""><span><strong>행정기관</strong>(2개)</span></a></li>
															</ul>
														</div>

														<div class="tabWrap">
															<!-- 학교현황 -->
															<div class="list_box on" id="sch">
																<div class="titTab tab2">
																	<ul>
																		<li><a href="#sch1" class="current"
																				title="선택됨"><span><strong>유치원</strong>(16개)</span></a>
																		</li>
																		<li><a href="#sch2" class=""><span><strong>초등학교</strong>(17개)</span></a></li>
																		<li><a href="#sch3" class=""><span><strong>중학교</strong>(8개)</span></a></li>
																		<li><a href="#sch4" class=""><span><strong>고등학교</strong>(7개)</span></a></li>
																		<li><a href="#sch5" class=""><span><strong>특수학교</strong>(1개)</span></a></li>
																	</ul>
																</div>

																<div class="tabWrap">
																	<!-- 유치원 -->
																	<div class="list_box on" id="sch1">
																		<ul>
																			<li>
																				<a href="">
																					<p class="sch_name">
																						<span class="name">가조유치원</span>
																						<span class="view"><i class="ri-zoom-in-line" aria-hidden="true"></i></span>
																					</p>
																					<p class="sch_add">
																						<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로 1087
																					</p>
																				</a>
																			</li>
																			<li>
																				<a href="">
																					<p class="sch_name">
																						<span class="name">거창유치원</span>
																						<span class="view"><i class="ri-zoom-in-line" aria-hidden="true"></i></span>
																					</p>
																					<p class="sch_add">
																						<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로 1087
																					</p>
																				</a>
																			</li>
																			<li>
																				<a href="">
																					<p class="sch_name">
																						<span class="name">고제유치원</span>
																						<span class="view"><i class="ri-zoom-in-line" aria-hidden="true"></i></span>
																					</p>
																					<p class="sch_add">
																						<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로 1087
																					</p>
																				</a>
																			</li>
																			<li>
																				<a href="">
																					<p class="sch_name">
																						<span class="name">가조유치원</span>
																						<span class="view"><i class="ri-zoom-in-line" aria-hidden="true"></i></span>
																					</p>
																					<p class="sch_add">
																						<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로 1087
																					</p>
																				</a>
																			</li>
																			<li>
																				<a href="">
																					<p class="sch_name">
																						<span class="name">거창유치원</span>
																						<span class="view"><i class="ri-zoom-in-line" aria-hidden="true"></i></span>
																					</p>
																					<p class="sch_add">
																						<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로 1087
																					</p>
																				</a>
																			</li>
																			<li>
																				<a href="">
																					<p class="sch_name">
																						<span class="name">고제유치원</span>
																						<span class="view"><i class="ri-zoom-in-line" aria-hidden="true"></i></span>
																					</p>
																					<p class="sch_add">
																						<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로 1087
																					</p>
																				</a>
																			</li>
																		</ul>
																	</div>
																	<!-- //유치원 -->

																	<!-- 초등학교 -->
																	<div class="list_box" id="sch2">
																		<ul>
																			<li>
																				<a href="">
																					<p class="sch_name">
																						<span class="name">가조초등학교</span>
																						<span class="view"><i class="ri-zoom-in-line" aria-hidden="true"></i></span>
																					</p>
																					<p class="sch_add">
																						<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로 1087
																					</p>
																				</a>
																			</li>
																			<li>
																				<a href="">
																					<p class="sch_name">
																						<span class="name">거창초등학교</span>
																						<span class="view"><i class="ri-zoom-in-line" aria-hidden="true"></i></span>
																					</p>
																					<p class="sch_add">
																						<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로 1087
																					</p>
																				</a>
																			</li>
																			<li>
																				<a href="">
																					<p class="sch_name">
																						<span class="name">고제초등학교</span>
																						<span class="view"><i class="ri-zoom-in-line" aria-hidden="true"></i></span>
																					</p>
																					<p class="sch_add">
																						<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로 1087
																					</p>
																				</a>
																			</li>
																			<li>
																				<a href="">
																					<p class="sch_name">
																						<span class="name">가조초등학교</span>
																						<span class="view"><i class="ri-zoom-in-line" aria-hidden="true"></i></span>
																					</p>
																					<p class="sch_add">
																						<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로 1087
																					</p>
																				</a>
																			</li>
																			<li>
																				<a href="">
																					<p class="sch_name">
																						<span class="name">거창초등학교</span>
																						<span class="view"><i class="ri-zoom-in-line" aria-hidden="true"></i></span>
																					</p>
																					<p class="sch_add">
																						<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로 1087
																					</p>
																				</a>
																			</li>
																			<li>
																				<a href="">
																					<p class="sch_name">
																						<span class="name">고제초등학교</span>
																						<span class="view"><i class="ri-zoom-in-line" aria-hidden="true"></i></span>
																					</p>
																					<p class="sch_add">
																						<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로 1087
																					</p>
																				</a>
																			</li>
																		</ul>
																	</div>
																	<!-- //초등학교 -->
																</div>
															</div>
															<!-- //학교현황 -->

															<!-- 행정기관 -->
															<div class="list_box" id="org">

																<div class="tabWrap">
																	<!-- 리스트 -->
																	<div class="list_box on" id="sch1">
																		<ul>
																			<li>
																				<a href="">
																					<p class="sch_name">
																						<span class="name">거창교육지원청</span>
																						<span class="view"><i class="ri-zoom-in-line" aria-hidden="true"></i></span>
																					</p>
																					<p class="sch_add">
																						<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로 1087
																					</p>
																				</a>
																			</li>
																			<li>
																				<a href="">
																					<p class="sch_name">
																						<span class="name">거창유치원</span>
																						<span class="view"><i class="ri-zoom-in-line" aria-hidden="true"></i></span>
																					</p>
																					<p class="sch_add">
																						<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로 1087
																					</p>
																				</a>
																			</li>
																		</ul>
																	</div>
																	<!-- //리스트 -->
																</div>
															</div>
															<!-- //행정기관 -->
														</div>

													</div>
													<!-- //거창군 -->

													<!-- 함양군 -->
													<div class="hp_list" data-region="2" style="display: none;">
														<p class="tit"><i class="ri-information-2-line" aria-hidden="true"></i> 함양군 소속현황</p>
													</div>
													<!-- //함양군 -->

													<!-- 산청군 -->
													<div class="hp_list" data-region="3" style="display: none;">
														<p class="tit"><i class="ri-information-2-line" aria-hidden="true"></i> 산청군 소속현황</p>
													</div>
													<!-- //산청군 -->

													<!-- 합천군 -->
													<div class="hp_list" data-region="4" style="display: none;">
														<p class="tit"><i class="ri-information-2-line" aria-hidden="true"></i> 합천군 소속현황</p>
													</div>
													<!-- //합천군 -->

												</div>
											</div>

										</div>
									</div>
									<!-- //누리집 현황 -->

								</div>
								<!-- //wrap_inner -->

							</div>
							<!-- //MC_wrap3 -->

							<!-- MC_wrap4 -->
							<div class="MC_wrap4">

								<!-- 바로가기 -->
								<div class="MC_links">
									<ul>
										<li>
											<a href="">
												<p class="img"><img src="/images/sch/template/portal/main/link_icon_01.png" alt=""></p>
												<span class="txt">지원센터</span>
											</a>
										</li>
										<li>
											<a href="">
												<p class="img"><img src="/images/sch/template/portal/main/link_icon_02.png" alt=""></p>
												<span class="txt">통합예약포털</span>
											</a>
										</li>
										<li>
											<a href="">
												<p class="img"><img src="/images/sch/template/portal/main/link_icon_03.png" alt=""></p>
												<span class="txt">정보보호</span>
											</a>
										</li>
										<li>
											<a href="">
												<p class="img"><img src="/images/sch/template/portal/main/link_icon_04.png" alt=""></p>
												<span class="txt">통합공공도서관</span>
											</a>
										</li>
										<li>
											<a href="">
												<p class="img"><img src="/images/sch/template/portal/main/link_icon_05.png" alt=""></p>
												<span class="txt">온학교e지원</span>
											</a>
										</li>
										<li>
											<a href="">
												<p class="img"><img src="/images/sch/template/portal/main/link_icon_06.png" alt=""></p>
												<span class="txt">스승 찾기</span>
											</a>
										</li>
										<li>
											<a href="">
												<p class="img"><img src="/images/sch/template/portal/main/link_icon_07.png" alt=""></p>
												<span class="txt">전·입학안내</span>
											</a>
										</li>
										<li>
											<a href="">
												<p class="img"><img src="/images/sch/template/portal/main/link_icon_08.png" alt=""></p>
												<span class="txt">구인·구직포털</span>
											</a>
										</li>
									</ul>
								</div>
								<!-- //바로가기 -->

							</div>
							<!-- //MC_wrap4 -->

						</div>
						<!-- //container -->

					</div>
					<!-- //sub_container -->

					<c:import url="footer.jsp"></c:import>

				</div>
			</body>

			</html>
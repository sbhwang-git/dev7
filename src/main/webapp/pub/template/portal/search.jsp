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
				<link rel="stylesheet" href="/css/sch/template/portal/search_2025.css" media="all"> <!-- 통합검색 css -->

				<!--[if lt IE 9]>
				<script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
				<script src="https://oss.maxcdn.com/libs/respond.js/1.3.0/respond.min.js"></script>
				<![endif]-->

				<!-- 공통파일 js -->
				<script src="/js/sch/template/portal/jquery.min.js"></script>
				<script src="/js/sch/template/portal/common.js"></script>
			</head>

			<body>
				<!-- 바로가기 -->
				<div id="skipArea">
					<a href="#container">본문으로 바로가기</a>
					<a href="#gnb">메인메뉴 바로가기</a>
				</div>
				<!-- //바로가기 -->
				<div id="wrap">

					<!-- container -->
					<div id="container">

						<!-- MC_wrap1 -->
						<div class="Srch_wrap1">

							<!-- 상단검색 -->
							<div class="Srch_top">

								<h1><img src="/images/sch/template/portal/search_2025/logo.png" alt="경상남도교육청 교육정보원 사용자포털">통합검색
								</h1>

								<!-- search_wrap -->
								<div class="search_wrap">

									<form name="siteSearchForm" method="get">
										<div class="srch_box">
											<select name="fruits" class="select">
												<option value="전체">통합검색</option>
												<option value="검색어1">검색어1</option>
											</select>
											<label class="hid" for="topSearch_1">검색어를 입력해주세요</label>
											<input type="text" placeholder="검색어를 입력해주세요" id="topSearch_1" name="keyword">
											<button class="srch_btn"><span class="hid">통합검색 버튼</span><i class="ri-search-line"
													aria-hidden="true"></i></button>
										</div>
										<span class="resrch"><input type='checkbox' name='resrch' id="resrch" value='' /> <label
												for="resrch">결과 내 재검색</label></span>

										<!-- srch_range -->
										<div class="srch_range">
											<dl>
												<dt>검색범위</dt>
												<dd>
													<ul>
														<li><input type="radio" id="rangeAll" name="rangeAll"><label for="rangeAll">전체</label>
														</li>
														<li><input type="checkbox" id="range1" name="range1"><label for="range1">도교육청</label></li>
														<li><input type="checkbox" id="range2" name="range2"><label for="range2">교육지원청</label></li>
														<li><input type="checkbox" id="range3" name="range3"><label for="range3">직속/소속기관</label>
														</li>
														<li><input type="checkbox" id="range4" name="range4"><label for="range4">창원 교육지원청</label>
														</li>
													</ul>
												</dd>
											</dl>

											<div class="range_selects">
												<select name="range_select" title="">
													<option value="전체">정렬</option>
													<option value="최신순">최신순</option>
													<option value="관련도순">관련도순</option>
												</select>
												<select name="range_select" title="">
													<option value="기간">기간</option>
													<option value="전체">전체</option>
													<option value="1일">1일</option>
													<option value="1주">1주</option>
													<option value="1개월">1개월</option>
													<option value="1년">1년</option>
												</select>
												<select name="range_select" title="">
													<option value="영역">영역</option>
													<option value="전체">전체</option>
													<option value="제목">제목</option>
												</select>
											</div>
										</div>
										<!-- //srch_range -->

									</form>

								</div>
								<!-- //search_wrap -->

							</div>
							<!-- //상단검색 -->

						</div>
						<!-- //MC_wrap1 -->

						<!-- MC_wrap2 -->
						<div class="Srch_wrap2">

							<!-- container -->
							<div class="container">

								<!-- 왼쪽메뉴 -->
								<div class="srch_left">
									<ul>
										<li><a href="" class="active">통합검색</a></li>
										<li><a href="">메뉴검색</a></li>
										<li><a href="">직원/업무</a></li>
										<li><a href="">학교검색</a></li>
										<li><a href="">보도자료</a></li>
										<li><a href="">공지사항</a></li>
										<li><a href="">채용공고</a></li>
										<li><a href="">교육소식</a></li>
										<li><a href="">고시/공고</a></li>
										<li><a href="">시험안내</a></li>
										<li><a href="">게시판</a></li>
										<li><a href="">웹페이지</a></li>
										<li><a href="">첨부문서</a></li>
										<li><a href="">학교자료 검색</a></li>
									</ul>
								</div>
								<!-- //왼쪽메뉴 -->

								<!-- 검색결과 콘텐츠 -->
								<div class="srch_contents">

									<!-- srch_total -->
									<div class="srch_result_box total">
										<p class="total_num">검색어 <strong>“늘봄”</strong>에 대한 검색결과는 총 <strong>2,301</strong>건 입니다.</p>
										<div class="total_index">
											<div class="srch_tit_wrap">
												<h2 class="srch_heading">통합검색 <span>(총 <em>2,301</em>건)</span></h2>
											</div>

											<ul class="result_list1_1">
												<li>
													<a href="">메뉴검색(160)</a>
												</li>
												<li>
													<a href="">직원/업무(260)</a>
												</li>
												<li>
													<a href="">학교검색(102)</a>
												</li>
												<li>
													<a href="">보도자료(79)</a>
												</li>
												<li>
													<a href="">공지사항(160)</a>
												</li>
												<li>
													<a href="">채용공고(160)</a>
												</li>
												<li>
													<a href="">교육소식(80)</a>
												</li>
												<li>
													<a href="">고시/공고(160)</a>
												</li>
												<li>
													<a href="">시험안내(140)</a>
												</li>
												<li>
													<a href="">게시판(430)</a>
												</li>
												<li>
													<a href="">웹페이지(200)</a>
												</li>
												<li>
													<a href="">첨부문서(370)</a>
												</li>
											</ul>
										</div>
									</div>
									<!-- //srch_total -->

									<div class="link_list">
										<span class="tit">바로가기</span>
										<ul class="result_list1_2">
											<li><a href="" target="_blank" title="새창 열기"><span>통합예약포털</span></a></li>
											<li><a href="" target="_blank" title="새창 열기"><span>창원교육지원청</span></a></li>
											<li><a href="" target="_blank" title="새창 열기"><span>통합예약포털</span></a></li>
											<li><a href="" target="_blank" title="새창 열기"><span>창원교육지원청</span></a></li>
											<li><a href="" target="_blank" title="새창 열기"><span>통합예약포털</span></a></li>
											<li><a href="" target="_blank" title="새창 열기"><span>창원교육지원청</span></a></li>
										</ul>
									</div>

									<!-- 링크 새창연결 -->
									<div class="srch_result_box">
										<div class="srch_tit_wrap">
											<h2 class="srch_heading">링크 새창연결 <span>(총 <em>160</em>건)</span></h2>
											<a href="" class="srch_btn_more"><span class="hid">링크 새창연결 더보기</span><i class="ri-add-line"
													aria-hidden="true"></i></a>
										</div>

										<ul class="result_list1_3">
											<li>
												<a href="">[창원교육지원청] 학교통합지원센터 > 방과후·<span class="keyword">늘봄</span>지원센터 > 방과후·<span
														class="keyword">늘봄</span>지원센터</a>
											</li>
											<li>
												<a href="">[창원교육지원청] 학교통합지 원센터 > 거점통합돌봄센터 <span class="keyword">늘봄</span></a>
											</li>
											<li>
												<a href="">[창원교육지원청] 학교통합지원센터 > 방과후·<span class="keyword">늘봄</span>지원센터 > 공지사항 > 방과후·<span
														class="keyword">늘봄</span>지원센터 > 공지사항 > 방과후·<span class="keyword">늘봄</span>지원센터 > 공지사항</a>
											</li>
										</ul>
									</div>
									<!-- //링크 새창연결 -->

									<!-- 테이블형 -->
									<div class="srch_result_box">
										<div class="srch_tit_wrap">
											<h2 class="srch_heading">테이블형 <span>(총 <em>260</em>건)</span></h2>
											<a href="" class="srch_btn_more"><span class="hid">테이블형 더보기</span><i class="ri-add-line"
													aria-hidden="true"></i></a>
										</div>

										<!-- srch_tbl_st -->
										<div class="srch_tbl_st scroll_gr">
											<table>
												<colgroup>
													<col style="width: 18%;">
													<col style="width: 15.5%;">
													<col style="width: 13%;">
													<col style="width: 19.25%;">
													<col>
												</colgroup>
												<thead>
													<tr>
														<th>부서</th>
														<th>팀</th>
														<th>담당자</th>
														<th>전화번호</th>
														<th>담당업무</th>
													</tr>
												</thead>
												<tbody>
													<tr>
														<td>[밀양교육지원청] 행정지원과</td>
														<td>전산정보담당</td>
														<td>주무관</td>
														<td>350-1591</td>
														<td class="al">정보보안 및 개인정보보호 업무 사이버 침해사고 대응, 조사, 결과 처리 스쿨넷서비스 및 내부망 장비 운영 관리 학교 유·무선 인프라
															구축·운영 지원 공립유치원
															정보공시 업무 초·중학교 정보공시 업무 교육기본통계 조사 전산실 및 부대장비 관리 청내 네트워크 및 PC 유지관리 업무용 정품 소프트웨어 관리
															교육지원청 누리집 운영
															NEIS, K-에듀파인 권한 관리 교육행정전자서명 인증서 발급 관리 사이버보안진단의 날 운영</td>
													</tr>
													<tr>
														<td>[과학교육원우포 생태교육원]</td>
														<td></td>
														<td>교육공무직</td>
														<td>055-532-3892</td>
														<td class="al">[생태환경 교육] 체험학습 학생지도 및 교육원 운영 지원 방학 중 환경체험학습지도 대표누리집 관리 정보보안 개인정보보호 사이버보안진단의 날
															운영 스쿨넷서비스 관리 정보화기기·전산소모품 관리</td>
													</tr>
													<tr>
														<td>[과학교육원우포 생태교육원]</td>
														<td></td>
														<td>교육공무직</td>
														<td>055-532-3892</td>
														<td class="al">[생태환경 교육] 체험학습 학생지도 및 교육원 운영 지원 방학 중 환경체험학습지도 대표누리집 관리 정보보안 개인정보보호 사이버보안진단의 날
															운영 스쿨넷서비스 관리 정보화기기·전산소모품 관리</td>
													</tr>
												</tbody>
											</table>
										</div>
										<!-- //srch_tbl_st -->
									</div>
									<!-- //테이블형 -->

									<!-- 게시판 타이틀형 -->
									<div class="srch_result_box">
										<div class="srch_tit_wrap">
											<h2 class="srch_heading">게시판 타이틀형 <span>(총 <em>102</em>건)</span></h2>
											<a href="" class="srch_btn_more"><span class="hid">테이블형 더보기</span><i class="ri-add-line"
													aria-hidden="true"></i></a>
										</div>

										<ul class="result_list2">
											<li>
												<dl>
													<dt>
														<a href="">2025 방과후 <span class="keyword">늘봄</span>지원센터 <span class="keyword">늘봄</span>학교 지원
															자원봉사자 위촉 공고</a>
													</dt>
													<dd>
														<p class="location">
															<em><i class="ri-home-4-fill" aria-hidden="true"></i> [함양교육지원청]</em>
															<span>학교통합지원센터</span>
															<span>방과후·늘봄지원센터</span>
															<span>공지사항</span>
														</p>
													</dd>
												</dl>
											</li>
											<li>
												<dl>
													<dt>
														<a href="">2025학년도 <span class="keyword">늘봄</span>(선택형 교육), 방과후학교 프로그램 개인 위탁 외부강사 최종 합격자 및
															합격자 제출 서류 안내</a>
													</dt>
													<dd>
														<p class="location">
															<em><i class="ri-home-4-fill" aria-hidden="true"></i> [밀양교육지원청]</em>
															<span>알림·참여</span>
															<span>공지사항</span>
														</p>
													</dd>
												</dl>
											</li>
											<li>
												<dl>
													<dt>
														<a href="">2025 <span class="keyword">늘봄</span>학교 운영 길라잡이</a>
													</dt>
													<dd>
														<p class="location">
															<em><i class="ri-home-4-fill" aria-hidden="true"></i> [창원교육지원청]</em>
															<span>학교통합지원센터</span>
															<span>방과후·늘봄지원센터</span>
															<span>공지사항</span>
														</p>
													</dd>
												</dl>
											</li>
										</ul>
									</div>
									<!-- //게시판 타이틀형 -->

									<!-- 게시판 타이틀 + 내용형 -->
									<div class="srch_result_box">
										<div class="srch_tit_wrap">
											<h2 class="srch_heading">게시판 타이틀 + 내용형 <span>(총 <em>102</em>건)</span></h2>
											<a href="" class="srch_btn_more"><span class="hid">테이블형 더보기</span><i class="ri-add-line"
													aria-hidden="true"></i></a>
										</div>

										<ul class="result_list2">
											<li>
												<dl>
													<dt>
														<a href="">2025 방과후 <span class="keyword">늘봄</span>지원센터 <span class="keyword">늘봄</span>학교 지원
															자원봉사자 위촉 공고</a>
													</dt>
													<dd>
														<p class="txt"><span class="keyword">늘봄</span>학교 자원봉사자 위촉 공고 자원봉사활동기본법 제 7 조 ( 자원봉사활동의범위 ) 5
															항에 따라 함양교육지원청에서는 <span class="keyword">늘봄</span>학교 자원봉사자를
															다음과 같이 위촉 공고하니 지원 바랍니다. 1. 모집개요 가 . 활동분야 : 함양초등학교 돌봄교실 1 명 ( 봉사직 ) 나 . 공고 모집분야 다.</p>
														<p class="location">
															<em><i class="ri-home-4-fill" aria-hidden="true"></i> [함양교육지원청]</em>
															<span>학교통합지원센터</span>
															<span>방과후·늘봄지원센터</span>
															<span>공지사항</span>
														</p>
													</dd>
												</dl>
											</li>
											<li>
												<dl>
													<dt>
														<a href="">2025학년도 <span class="keyword">늘봄</span>(선택형 교육), 방과후학교 프로그램 개인 위탁 외부강사 최종 합격자 및
															합격자 제출 서류 안내</a>
													</dt>
													<dd>
														<p class="txt">2025학년도 <span class="keyword">늘봄</span>(선택형 교육), 방과후학교 프로그램 개인 위탁 외부강사 최종 합격자
															및 합격자 제출 서류에 대한 사항을 다음과 같이
															안내합니다. 1. 최종 합격자 명단: [붙임1] 참고 2. 최종 합격자 제출 서류: [붙임2] 참고 3. 서류 제출 방법: 계약 시 제출 4. 서류 제출
															기간: 해당 학교 안내에 따름</p>
														<p class="location">
															<em><i class="ri-home-4-fill" aria-hidden="true"></i> [밀양교육지원청]</em>
															<span>알림·참여</span>
															<span>공지사항</span>
														</p>
													</dd>
												</dl>
											</li>
											<li>
												<dl>
													<dt>
														<a href="">2025 <span class="keyword">늘봄</span>학교 운영 길라잡이</a>
													</dt>
													<dd>
														<p class="txt">2025 <span class="keyword">늘봄</span>학교 운영 길라잡이를 탑재하니 업무에 참고하여 주시기 바랍니다.</p>
														<p class="location">
															<em><i class="ri-home-4-fill" aria-hidden="true"></i> [창원교육지원청]</em>
															<span>학교통합지원센터</span>
															<span>방과후·늘봄지원센터</span>
															<span>공지사항</span>
														</p>
													</dd>
												</dl>
											</li>
										</ul>
									</div>
									<!-- //게시판 타이틀 + 내용형 -->

									<!-- 이미지+내용형 -->
									<div class="srch_result_box">
										<div class="srch_tit_wrap">
											<h2 class="srch_heading">이미지+내용형 <span>(총 <em>79</em>건)</span></h2>
											<a href="" class="srch_btn_more"><span class="hid">테이블형 더보기</span><i class="ri-add-line"
													aria-hidden="true"></i></a>
										</div>

										<ul class="result_list2 img_st">
											<li>
												<p class="img">
													<img src="/images/sch/template/portal/search_2025/thum_01.png"
														alt="경남교육청, 2025년 추경예산안 3,570억 원 증액">
												</p>
												<dl>
													<dt>
														<a href="">경남교육청, 2025년 추경예산안 3,570억 원 증액</a>
													</dt>
													<dd>
														<p class="txt">경남교육청, 2025년 추경예산안 3,570억 원 증액 지역사회 기반 교육 강화·<span
																class="keyword">늘봄</span>학교 정착 · 기초학력 향상에 집중 인공지능 기반
															미래교육 실현·안전하고 쾌적한 교육 환경 개선 등에 박차 경상남도교육청(교육감 박종훈)은 2025년 본예산 6조 8,037억 원 대비 3,570억 원(5.2%)을
															증액한 7조 1,607억 원 규모의 제1회 추가경정예산안을 편성해 경상남도의회에 제출했다.</p>
														<p class="location">
															<em><i class="ri-home-4-fill" aria-hidden="true"></i> [도교육청]</em>
															<span>HOME</span>
															<span>도교육청소식</span>
															<span>보도자료</span>
														</p>
													</dd>
												</dl>
											</li>
											<li>
												<p class="img">
													<img src="/images/sch/template/portal/search_2025/thum_02.png" alt="경남교육청, 돌봄센터 · 늘봄학교 운영 강화">
												</p>
												<dl>
													<dt>
														<a href="">경남교육청, 돌봄센터 · <span class="keyword">늘봄</span>학교 운영 강화</a>
													</dt>
													<dd>
														<p class="txt">경남교육청, 돌봄센터 · <span class="keyword">늘봄</span>학교 운영 강화 2025년도 제1회 추가경정예산 확정…
															‘아이좋아 마중자리’ 시범 운영 예정
															경상남도교육청(교육감 박종훈)은 2025년도 제1회 추가경정예산안이 지난 7월 17일 경상남도의회에</p>
														<p class="location">
															<em><i class="ri-home-4-fill" aria-hidden="true"></i> [도교육청]</em>
															<span>HOME</span>
															<span>도교육청소식</span>
															<span>보도자료</span>
														</p>
													</dd>
												</dl>
											</li>
											<li>
												<p class="img">
													<img src="/images/sch/template/portal/search_2025/thum_03.png"
														alt="경남교육청, 대학생과 함께하는 여름방학 늘봄학교 운영">
												</p>
												<dl>
													<dt>
														<a href="">경남교육청, 대학생과 함께하는 여름방학 <span class="keyword">늘봄</span>학교 운영</a>
													</dt>
													<dd>
														<p class="txt">경남교육청, 대학생과 함께하는 여름방학 <span class="keyword">늘봄</span>학교 운영 ‘대학생-청소년 교육 지원 사업’
															활용해 방학 중 돌봄 공백 최소화
															경상남도교육청(교육감 박종훈)은 여름방학 중 ‘<span class="keyword">늘봄</span>학교’의 안정적 운영을 위해 ‘2025년 대학생-청소년 교육
															지원 사업’을 활용하여 도내 초등학교에 대학생 보조
															강사를 연계·지원한다고 밝혔다.</p>
														<p class="location">
															<em><i class="ri-home-4-fill" aria-hidden="true"></i> [도교육청]</em>
															<span>HOME</span>
															<span>도교육청소식</span>
															<span>보도자료</span>
														</p>
													</dd>
												</dl>
											</li>
										</ul>
									</div>
									<!-- //이미지+내용형 -->

									<!-- 첨부파일형 -->
									<div class="srch_result_box">
										<div class="srch_tit_wrap">
											<h2 class="srch_heading">첨부파일형 <span>(총 <em>102</em>건)</span></h2>
											<a href="" class="srch_btn_more"><span class="hid">테이블형 더보기</span><i class="ri-add-line"
													aria-hidden="true"></i></a>
										</div>

										<ul class="result_list2">
											<li>
												<dl>
													<dt>
														<a href="">2025 방과후 <span class="keyword">늘봄</span>지원센터 <span class="keyword">늘봄</span>학교 지원
															자원봉사자 위촉 공고</a>
													</dt>
													<dd>
														<p class="txt"><span class="keyword">늘봄</span>학교 자원봉사자 위촉 공고 자원봉사활동기본법 제 7 조 ( 자원봉사활동의범위 ) 5
															항에 따라 함양교육지원청에서는 <span class="keyword">늘봄</span>학교 자원봉사자를
															다음과 같이 위촉 공고하니 지원 바랍니다. 1. 모집개요 가 . 활동분야 : 함양초등학교 돌봄교실 1 명 ( 봉사직 ) 나 . 공고 모집분야 다.</p>
														<a href="" class="file">
															<span>2025년 9월 2주간(2025. 9. 8.~2025. 9. 14.) 주간업무계획(게시).pdf</span>
															<i class="ri-download-line" aria-hidden="true"></i>
														</a>
														<p class="location">
															<em><i class="ri-home-4-fill" aria-hidden="true"></i> [함양교육지원청]</em>
															<span>학교통합지원센터</span>
															<span>방과후·늘봄지원센터</span>
															<span>공지사항</span>
														</p>
													</dd>
												</dl>
											</li>
											<li>
												<dl>
													<dt>
														<a href="">2025학년도 <span class="keyword">늘봄</span>(선택형 교육), 방과후학교 프로그램 개인 위탁 외부강사 최종 합격자 및
															합격자 제출 서류 안내</a>
													</dt>
													<dd>
														<p class="txt">진주교육지원청 9월 둘째주 주간업무 계획서[2025.9.11.(월)~2025.9.16.(토)]입니다. 해당 내용은 파일에 자세히
															기록해두었으니, 첨부파일 참조하시기 바랍니다.</p>
														<a href="" class="file">
															<span>2025년 9월 2주(9. 8.~9. 12.)주간업무 계획(전체 1.).pdf</span>
															<i class="ri-download-line" aria-hidden="true"></i>
														</a>
														<p class="location">
															<em><i class="ri-home-4-fill" aria-hidden="true"></i> [밀양교육지원청]</em>
															<span>알림·참여</span>
															<span>공지사항</span>
														</p>
													</dd>
												</dl>
											</li>
											<li>
												<dl>
													<dt>
														<a href="">2025 <span class="keyword">늘봄</span>학교 운영 길라잡이</a>
													</dt>
													<dd>
														<p class="txt">진주교육지원청 9월 둘째주 주간업무 계획서[2025.9.11.(월)~2025.9.16.(토)]입니다. 해당 내용은 파일에 자세히
															기록해두었으니, 첨부파일 참조하시기 바랍니다.</p>
														<a href="" class="file">
															<span>2025년 9월 둘째주 주간업무계획서-2025.8.11.(월)~2025.8.16.(토).pdf</span>
															<i class="ri-download-line" aria-hidden="true"></i>
														</a>
														<p class="location">
															<em><i class="ri-home-4-fill" aria-hidden="true"></i> [창원교육지원청]</em>
															<span>학교통합지원센터</span>
															<span>방과후·늘봄지원센터</span>
															<span>공지사항</span>
														</p>
													</dd>
												</dl>
											</li>
										</ul>
									</div>
									<!-- //첨부파일형 -->

								</div>
								<!-- //검색결과 콘텐츠 -->

								<!-- 오른쪽영역 -->
								<div class="srch_right">

									<!-- 인기검색어 -->
									<div class="popular_keyword">
										<h2 class="srch_heading">인기검색어</h2>

										<div class="titTab">
											<ul>
												<li><a href="#popular1" class="current" title="선택됨"><span>실시간</span></a></li>
												<li><a href="#popular2" class=""><span>일간</span></a></li>
												<li><a href="#popular3" class=""><span>주간</span></a></li>
												<li><a href="#popular4" class=""><span>월간</span></a></li>
											</ul>
										</div>

										<div class="tabWrap">
											<!-- 실시간 -->
											<div class="list_box on" id="popular1">
												<ol>
													<li><span>1</span><a href="">메신저</a></li>
													<li><span>2</span><a href="">채용</a></li>
													<li><span>3</span><a href="">스승찾기</a></li>
													<li><span>4</span><a href="">조리실무원</a></li>
													<li><span>5</span><a href="">예약방법</a></li>
													<li><span>6</span><a href="">검정고시</a></li>
													<li><span>7</span><a href="">교육소식</a></li>
													<li><span>8</span><a href="">방역</a></li>
													<li><span>9</span><a href="">교육봉사</a></li>
													<li><span>10</span><a href="">통합메신저</a></li>
												</ol>
											</div>
											<!-- //일간 -->

											<!-- 실시간 -->
											<div class="list_box" id="popular2">
												<ol>
													<li><span>1</span><a href="">일간</a></li>
													<li><span>2</span><a href="">채용</a></li>
													<li><span>3</span><a href="">스승찾기</a></li>
													<li><span>4</span><a href="">조리실무원</a></li>
													<li><span>5</span><a href="">예약방법</a></li>
													<li><span>6</span><a href="">검정고시</a></li>
													<li><span>7</span><a href="">교육소식</a></li>
													<li><span>8</span><a href="">방역</a></li>
													<li><span>9</span><a href="">교육봉사</a></li>
													<li><span>10</span><a href="">통합메신저</a></li>
												</ol>
											</div>
											<!-- //일간 -->

											<!-- 주간 -->
											<div class="list_box" id="popular3">
												<ol>
													<li><span>1</span><a href="">주간</a></li>
													<li><span>2</span><a href="">채용</a></li>
													<li><span>3</span><a href="">스승찾기</a></li>
													<li><span>4</span><a href="">조리실무원</a></li>
													<li><span>5</span><a href="">예약방법</a></li>
													<li><span>6</span><a href="">검정고시</a></li>
													<li><span>7</span><a href="">교육소식</a></li>
													<li><span>8</span><a href="">방역</a></li>
													<li><span>9</span><a href="">교육봉사</a></li>
													<li><span>10</span><a href="">통합메신저</a></li>
												</ol>
											</div>
											<!-- //주간 -->

											<!-- 월간 -->
											<div class="list_box" id="popular4">
												<ol>
													<li><span>1</span><a href="">월간</a></li>
													<li><span>2</span><a href="">채용</a></li>
													<li><span>3</span><a href="">스승찾기</a></li>
													<li><span>4</span><a href="">조리실무원</a></li>
													<li><span>5</span><a href="">예약방법</a></li>
													<li><span>6</span><a href="">검정고시</a></li>
													<li><span>7</span><a href="">교육소식</a></li>
													<li><span>8</span><a href="">방역</a></li>
													<li><span>9</span><a href="">교육봉사</a></li>
													<li><span>10</span><a href="">통합메신저</a></li>
												</ol>
											</div>
											<!-- //월간 -->

										</div>

									</div>
									<!-- //인기검색어 -->

									<!-- 내가 찾은 검색어 -->
									<div class="my_keyword">
										<h2 class="srch_heading">내가 찾은 검색어</h2>

										<div class="my_list">
											<span>
												<a href="">운영시간 안내</a>
												<button><i class="ri-close-line" aria-hidden="true"></i><em class="hid">삭제</em></button>
											</span>

											<span>
												<a href="">아이톡톡</a>
												<button><i class="ri-close-line" aria-hidden="true"></i><em class="hid">삭제</em></button>
											</span>

											<span>
												<a href="">전입학</a>
												<button><i class="ri-close-line" aria-hidden="true"></i><em class="hid">삭제</em></button>
											</span>

											<span>
												<a href="">스포츠클럽 신청</a>
												<button><i class="ri-close-line" aria-hidden="true"></i><em class="hid">삭제</em></button>
											</span>

											<span>
												<a href="">교육공무직</a>
												<button><i class="ri-close-line" aria-hidden="true"></i><em class="hid">삭제</em></button>
											</span>

											<span>
												<a href="">인력풀</a>
												<button><i class="ri-close-line" aria-hidden="true"></i><em class="hid">삭제</em></button>
											</span>

											<span>
												<a href="">교복 신청기간</a>
												<button><i class="ri-close-line" aria-hidden="true"></i><em class="hid">삭제</em></button>
											</span>

											<span>
												<a href="">방역</a>
												<button><i class="ri-close-line" aria-hidden="true"></i><em class="hid">삭제</em></button>
											</span>
										</div>
									</div>
									<!-- //내가 찾은 검색어 -->

								</div>
								<!-- //오른쪽영역 -->

							</div>
							<!-- //container -->

						</div>
						<!-- //MC_wrap2 -->

					</div>
					<!-- //sub_container -->

					<c:import url="footer.jsp"></c:import>

				</div>
			</body>

			</html>
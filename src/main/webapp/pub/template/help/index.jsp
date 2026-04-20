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


				<link href="/css/sch/template/help/common.css" rel="stylesheet"> <!-- 기존 공통 css -->
				<link rel="stylesheet" href="/css/sch/template/help/layout.css" media="all"> <!-- 레이아웃 css -->
				<link rel="stylesheet" href="/css/sch/template/help/main.css" media="all"> <!-- 메인 css -->

				<!--[if lt IE 9]>
				<script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
				<script src="https://oss.maxcdn.com/libs/respond.js/1.3.0/respond.min.js"></script>
				<![endif]-->

				<!-- 공통파일 js -->
				<script src="/js/sch/template/help/jquery.min.js"></script>
				<script src="/js/sch/template/help/slick.min.js"></script> <!--하단 배너 슬라이드 -->
				<script src="/js/sch/template/help/jquery.rwdImageMaps.min.js"></script> <!-- 반응형 이미지 맵 -->
				<script src="/js/sch/template/help/common.js"></script>

				<!-- 메인 js -->
				<script src="/js/sch/template/help/main.js"></script>
			</head>

			<body>
				<div>

					<c:import url="popup.jsp"></c:import> <!-- 방문통계 레이어 팝업 -->

					<c:import url="header.jsp" />

					<div id="gnbblind"></div> <!-- gnb shadow_gnb 오버시 나오는 검은 배경 -->

					<!-- 컨테이너_임시 -->
					<div id="container">

						<!-- container -->
						<div class="container">

							<!-- MC_wrap1 -->
							<div class="MC_wrap1">

								<div class="MC_box1">
									<!-- 메인비주얼 -->
									<div class="M_visual">
										<div class="slider-wrap">
											<div id="visualSlide">
												<div class="item">
													<img src="/images/sch/template/help/main/mvisual_01.png" alt="학교통합누리집 지원센터입니다">
												</div>
												<div class="item">
													<img src="/images/sch/template/help/main/mvisual_02.png" alt="학교통합누리집 지원센터입니다">
												</div>
											</div>
										</div>
									</div>
									<div class="control">
										<div class="page">
											<strong></strong>
											<p class="pro-bar pro-ani"></p>
											<span></span>
										</div>
										<a href="" class="prev"><span class="hid">비주얼 이전</span><i class="ri-arrow-left-s-line"
												aria-hidden="true"></i></a>
										<a href="" class="stop"><span class="hid">비주얼 정지</span><i class="ri-pause-mini-line"
												aria-hidden="true"></i></a>
										<a href="" class="play"><span class="hid">비주얼 재생</span><i class="ri-play-mini-fill"
												aria-hidden="true"></i></a>
										<a href="" class="next"><span class="hid">비주얼 다음</span><i class="ri-arrow-right-s-line"
												aria-hidden="true"></i></a>
									</div>
									<!-- 메인비주얼 -->
								</div>

								<div class="con_wrap">

									<div class="MC_box2">
										<!-- 게시판 -->
										<div class="M_notice">
											<div class="tit_wrap">
												<h2 class="heading">Notice</h2>

												<div class="titTab">
													<ul>
														<li><a href="#notice1" class="current" title="선택됨"><span>공지사항</span></a></li>
														<li><a href="#notice2" class=""><span>묻고 답하기</span></a></li>
														<li><a href="#notice3" class=""><span>개선사항안내</span></a></li>
													</ul>
												</div>
											</div>

											<div class="tabWrap">
												<div class="list_box on" id="notice1">
													<ul>
														<li>
															<a href="" class="noti"> <!-- 공지일시 noti 클래스 추가 -->
																<p>존중과 배려의 학교문화 조성을 위한 민원응대 방법 안내문 존중과 배려의 학교문화 조성을 위한 민원응대 방법 안내문</p>
																<span>2024.05.28</span>
															</a>
														</li>
														<li>
															<a href="" class="new"> <!-- 새글일시 new 클래스 추가 -->
																<p>통학버스 노선(지도) 안내</p>
																<span>2024.05.16</span>
															</a>
														</li>
														<li>
															<a href="">
																<p>가정 내 건강관리 기록지</p>
																<span>2024.05.02</span>
															</a>
														</li>
														<li>
															<a href="">
																<p>2024학년도 1학기 정기상담 결과보고</p>
																<span>2024.04.06</span>
															</a>
														</li>
														<li>
															<a href="">
																<p>2024학년도 유치원장 허가 교외체험학습 신청서 및 보고서, 질병결석확인서 등</p>
																<span>2024.03.08</span>
															</a>
														</li>
														<li>
															<a href="">
																만3세 신입추가모집 공고
																<span>2024.02.22</span>
															</a>
														</li>
														<!-- 데이타가 없는경우 아래의 내용만 출력해주세요! -->
														<li class="no_data" style="display: none;">데이터가 없습니다.</li>
													</ul>
													<a href="" class="btn_more"><i class="xi-plus" aria-hidden="true"></i><em class="hid">공지사항
															더보기</em></a>
												</div>

												<div class="list_box" id="notice2">
													<ul>
														<li>
															<a href="" class="noti"> <!-- 공지일시 noti 클래스 추가 -->
																<p>묻고 답하기 묻고 답하기 묻고 답하기 묻고 답하기</p>
																<span>2024.05.28</span>
															</a>
														</li>
														<li>
															<a href="" class="new"> <!-- 새글일시 new 클래스 추가 -->
																<p>통학버스 노선(지도) 안내</p>
																<span>2024.05.16</span>
															</a>
														</li>
														<li>
															<a href="">
																<p>가정 내 건강관리 기록지</p>
																<span>2024.05.02</span>
															</a>
														</li>
														<li>
															<a href="">
																<p>2024학년도 1학기 정기상담 결과보고</p>
																<span>2024.04.06</span>
															</a>
														</li>
														<li>
															<a href="">
																<p>2024학년도 유치원장 허가 교외체험학습 신청서 및 보고서, 질병결석확인서 등</p>
																<span>2024.03.08</span>
															</a>
														</li>
														<li>
															<a href="">
																만3세 신입추가모집 공고
																<span>2024.02.22</span>
															</a>
														</li>
														<!-- 데이타가 없는경우 아래의 내용만 출력해주세요! -->
														<li class="no_data" style="display: none;">데이터가 없습니다.</li>
													</ul>
													<a href="" class="btn_more"><i class="xi-plus" aria-hidden="true"></i><em class="hid">자유게시판
															더보기</em></a>
												</div>

												<div class="list_box" id="notice3">
													<ul>
														<!-- 데이타가 없는경우 아래의 내용만 출력해주세요! -->
														<li class="no_data">데이터가 없습니다.</li>
													</ul>
													<a href="" class="btn_more"><i class="xi-plus" aria-hidden="true"></i><em class="hid">게시판
															더보기</em></a>
												</div>
											</div>
										</div>
										<!-- //게시판 -->
									</div>

									<div class="MC_box3">
										<!-- 바로가기 -->
										<div class="M_link">
											<h2 class="hid">바로가기</h2>
											<ul>
												<li>
													<a href="">
														<p class="img"><img src="/images/sch/template/help/main/link_icon_01.png" alt=""></p>
														<p class="txt"><em>수정요청</em></p>
													</a>
												</li>
												<li>
													<a href="">
														<p class="img"><img src="/images/sch/template/help/main/link_icon_02.png" alt=""></p>
														<p class="txt"><em>묻고답하기</em></p>
													</a>
												</li>
												<li>
													<a href="">
														<p class="img"><img src="/images/sch/template/help/main/link_icon_03.png" alt=""></p>
														<p class="txt"><em>자주하는 질문</em></p>
													</a>
												</li>
												<li>
													<a href="">
														<p class="img"><img src="/images/sch/template/help/main/link_icon_04.png" alt=""></p>
														<p class="txt"><em>업무자료실</em></p>
													</a>
												</li>
											</ul>
										</div>
										<!-- //바로가기 -->
									</div>

								</div>

							</div>
							<!-- //MC_wrap1 -->

							<div class="MC_wrap2">

								<div class="MC_box4">
									<!-- 운영안내 -->
									<div class="M_info">
										<h2 class="heading">학교통합누리집 지원센터 운영안내</h2>

										<ul>
											<li>
												<strong>운영시간</strong>
												<p><span>평일 - AM 9:00 ~ PM 6:00</span><span>* 토 / 일 / 공휴일 휴무</span></p>
											</li>
											<li>
												<strong>기술지원</strong>
												<p><span>070-4018-1043 ~ 5</span></p>
											</li>
										</ul>
									</div>
									<!-- //운영안내 -->
								</div>

								<div class="MC_box5">
									<!-- 학교현황 -->
									<div class="MC_school">
										<h2 class="heading">현황 <a href="" class="btn_more"><i class="xi-plus" aria-hidden="true"></i></a>
										</h2>

										<div class="map_wrap">
											<div class="map_area">
												<img src="/images/sch/template/help/main/map_01.png" usemap="#image-map" class="imageMap"
													alt="거창군 구역 이미지 맵">

												<map name="image-map">
													<area class="area_01" target="" alt="거창군" title="거창군" href="#none"
														coords="42,56,55,33,77,26,94,9,108,16,124,27,153,34,144,50,152,85,126,120,113,146,95,125,98,102"
														shape="poly">
													<area class="area_02" target="" alt="함양군" title="함양군" href="#none"
														coords="31,58,49,79,61,80,79,100,91,105,75,129,85,135,44,224,27,227,19,206,41,148,28,180,9,137"
														shape="poly">
													<area class="area_03" target="" alt="산청군" title="산청군" href="#none"
														coords="91,141,94,155,120,163,130,191,152,201,158,220,118,254,104,259,96,249,82,262,64,264,44,245,41,237,65,190"
														shape="poly">
													<area class="area_04" target="" alt="합천군" title="합천군" href="#none"
														coords="124,148,140,109,170,84,152,61,152,48,165,38,192,67,193,84,183,97,204,109,231,103,244,107,244,129,240,147,248,155,221,154,196,164,197,179,191,189,189,197,166,207,136,178"
														shape="poly">
													<area class="area_05" target="" alt="창녕군" title="창녕군" href="#none"
														coords="259,156,248,144,248,119,263,119,280,106,297,108,315,127,312,148,309,167,314,178,331,185,334,206,322,199,309,206,292,199,279,203,256,180,266,176"
														shape="poly">
													<area class="area_06" target="" alt="밀양시" title="밀양시" href="#none"
														coords="321,170,324,153,325,132,343,123,362,136,381,138,393,130,408,124,411,112,437,114,450,124,439,138,439,149,434,159,437,175,420,182,410,194,383,210,374,218,351,205,341,205,341,191"
														shape="poly">
													<area class="area_07" target="" alt="의령군" title="의령군" href="#none"
														coords="169,218,194,205,200,189,209,175,215,167,227,160,243,163,257,166,252,177,256,191,269,205,255,222,233,209,222,242,211,253,194,244,192,221"
														shape="poly">
													<area class="area_08" target="" alt="함안군" title="함안군" href="#none"
														coords="225,254,239,220,261,227,274,209,294,207,312,214,315,245,281,249,285,276,270,284,266,273,242,275"
														shape="poly">
													<area class="area_09" target="" alt="양산시" title="양산시" href="#none"
														coords="414,205,445,165,426,187,453,156,475,163,492,179,502,189,512,195,509,210,482,213,479,228,455,245,439,221"
														shape="poly">
													<area class="area_10" target="" alt="하동군" title="하동군" href="#none"
														coords="16,216,6,240,17,257,18,280,38,299,47,317,65,337,69,354,65,366,69,372,94,370,108,337,97,316,93,296,102,279,91,270,58,272,40,252"
														shape="poly">
													<area class="area_11" target="" alt="진주시" title="진주시" href="#none"
														coords="106,272,158,228,185,222,194,258,217,257,247,278,241,301,212,300,193,314,151,299,123,284"
														shape="poly">
													<area class="area_12" target="" alt="창원시" title="창원시" href="#none"
														coords="248,303,255,281,268,291,287,285,291,271,291,252,326,252,318,221,323,208,335,213,352,212,369,222,347,233,360,269,366,285,390,302,394,315,368,321,355,293,336,297,326,266,310,288,321,308,325,327,313,332,304,306,271,320"
														shape="poly">
													<area class="area_13" target="" alt="김해시" title="김해시" href="#none"
														coords="407,288,383,291,371,283,366,264,356,237,407,204,436,227,451,247,446,261,412,269"
														shape="poly">
													<area class="area_14" target="" alt="사천시" title="사천시" href="#none"
														coords="102,297,132,296,133,310,151,305,177,314,188,334,165,384,147,376,153,323,137,346,129,363,112,347"
														shape="poly">
													<area class="area_15" target="" alt="고성군" title="고성군" href="#none"
														coords="170,390,200,324,200,313,230,306,254,315,265,329,279,332,290,350,260,353,238,372,223,387,209,370,195,392"
														shape="poly">
													<area class="area_16" target="" alt="통영시" title="통영시" href="#none"
														coords="242,377,268,358,273,380,276,391,276,408,260,415,231,398" shape="poly">
													<area class="area_17" target="" alt="남해군" title="남해군" href="#none"
														coords="100,376,111,393,108,415,115,427,137,419,152,424,146,465,121,462,103,442,120,438,102,458,82,450,76,411"
														shape="poly">
													<area class="area_18" target="" alt="거제시" title="거제시" href="#none"
														coords="288,414,288,400,300,386,330,391,324,367,353,343,361,346,365,378,357,403,366,430,346,429,338,441,337,462,322,462,318,438,322,410,297,423"
														shape="poly">
												</map>
											</div>

											<div class="list_area">
												<div class="list_inner">

													<div class="map_srch">
														<div class="tit_wrap">
															<h3>학교통합누리집 현황</h3>
															<span class="date">2025.10.01 기준</span>
														</div>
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
																							<span class="view"><i class="ri-zoom-in-line"
																									aria-hidden="true"></i></span>
																						</p>
																						<p class="sch_add">
																							<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로
																							1087
																						</p>
																					</a>
																				</li>
																				<li>
																					<a href="">
																						<p class="sch_name">
																							<span class="name">거창유치원</span>
																							<span class="view"><i class="ri-zoom-in-line"
																									aria-hidden="true"></i></span>
																						</p>
																						<p class="sch_add">
																							<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로
																							1087
																						</p>
																					</a>
																				</li>
																				<li>
																					<a href="">
																						<p class="sch_name">
																							<span class="name">고제유치원</span>
																							<span class="view"><i class="ri-zoom-in-line"
																									aria-hidden="true"></i></span>
																						</p>
																						<p class="sch_add">
																							<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로
																							1087
																						</p>
																					</a>
																				</li>
																				<li>
																					<a href="">
																						<p class="sch_name">
																							<span class="name">가조유치원</span>
																							<span class="view"><i class="ri-zoom-in-line"
																									aria-hidden="true"></i></span>
																						</p>
																						<p class="sch_add">
																							<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로
																							1087
																						</p>
																					</a>
																				</li>
																				<li>
																					<a href="">
																						<p class="sch_name">
																							<span class="name">거창유치원</span>
																							<span class="view"><i class="ri-zoom-in-line"
																									aria-hidden="true"></i></span>
																						</p>
																						<p class="sch_add">
																							<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로
																							1087
																						</p>
																					</a>
																				</li>
																				<li>
																					<a href="">
																						<p class="sch_name">
																							<span class="name">고제유치원</span>
																							<span class="view"><i class="ri-zoom-in-line"
																									aria-hidden="true"></i></span>
																						</p>
																						<p class="sch_add">
																							<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로
																							1087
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
																							<span class="view"><i class="ri-zoom-in-line"
																									aria-hidden="true"></i></span>
																						</p>
																						<p class="sch_add">
																							<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로
																							1087
																						</p>
																					</a>
																				</li>
																				<li>
																					<a href="">
																						<p class="sch_name">
																							<span class="name">거창초등학교</span>
																							<span class="view"><i class="ri-zoom-in-line"
																									aria-hidden="true"></i></span>
																						</p>
																						<p class="sch_add">
																							<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로
																							1087
																						</p>
																					</a>
																				</li>
																				<li>
																					<a href="">
																						<p class="sch_name">
																							<span class="name">고제초등학교</span>
																							<span class="view"><i class="ri-zoom-in-line"
																									aria-hidden="true"></i></span>
																						</p>
																						<p class="sch_add">
																							<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로
																							1087
																						</p>
																					</a>
																				</li>
																				<li>
																					<a href="">
																						<p class="sch_name">
																							<span class="name">가조초등학교</span>
																							<span class="view"><i class="ri-zoom-in-line"
																									aria-hidden="true"></i></span>
																						</p>
																						<p class="sch_add">
																							<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로
																							1087
																						</p>
																					</a>
																				</li>
																				<li>
																					<a href="">
																						<p class="sch_name">
																							<span class="name">거창초등학교</span>
																							<span class="view"><i class="ri-zoom-in-line"
																									aria-hidden="true"></i></span>
																						</p>
																						<p class="sch_add">
																							<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로
																							1087
																						</p>
																					</a>
																				</li>
																				<li>
																					<a href="">
																						<p class="sch_name">
																							<span class="name">고제초등학교</span>
																							<span class="view"><i class="ri-zoom-in-line"
																									aria-hidden="true"></i></span>
																						</p>
																						<p class="sch_add">
																							<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로
																							1087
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
																							<span class="view"><i class="ri-zoom-in-line"
																									aria-hidden="true"></i></span>
																						</p>
																						<p class="sch_add">
																							<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로
																							1087
																						</p>
																					</a>
																				</li>
																				<li>
																					<a href="">
																						<p class="sch_name">
																							<span class="name">거창유치원</span>
																							<span class="view"><i class="ri-zoom-in-line"
																									aria-hidden="true"></i></span>
																						</p>
																						<p class="sch_add">
																							<i class="ri-map-pin-2-fill" aria-hidden="true"></i> 경상남도 거창군 가조면 가조가야로
																							1087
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
															함양군 현황
														</div>
														<!-- //함양군 -->

														<!-- 산청군 -->
														<div class="hp_list" data-region="3" style="display: none;">
															산청군 현황
														</div>
														<!-- //산청군 -->

														<!-- 합천군 -->
														<div class="hp_list" data-region="4" style="display: none;">
															합천군 현황
														</div>
														<!-- //합천군 -->

													</div>
												</div>

											</div>
										</div>

									</div>
									<!-- //누리집 현황 -->
								</div>

							</div>

						</div>
						<!-- //container -->

					</div>
					<!-- // 컨테이너_임시 -->

					<c:import url="banner.jsp"></c:import>

					<c:import url="footer.jsp"></c:import>

				</div>
			</body>

			</html>
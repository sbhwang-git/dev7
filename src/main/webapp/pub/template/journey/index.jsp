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
				<link rel="stylesheet" href="/css/sch/template/journey/main.css" media="all"> <!-- 메인 css -->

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
				<script src="/js/sch/template/journey/journey.js"></script> <!--가이드맵 -->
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

					<!-- container -->
					<div id="container">

						<!-- MC_wrap1 -->
						<div class="MC_wrap1">

							<div class="container">

								<!-- visual -->
								<div class="MC_visual">
									<div class="tab_wrap">
										<div class="tit_wrap">
											<h2><span>경상남도교육청</span>교육정보원 가이드맵</h2>

											<div class="v-tab_tab-head">
												<ul>
													<li class="active" rel="vtab1">
														<strong>통합로그인 회원가입</strong>
														<span><em>한 번의 회원가입</em>으로 경상남도교육청, <br>경상남도 교육정보원에서 운영중인 누리집을 이용해보세요.</span>
													</li>
													<li rel="vtab2">
														<strong>통합로그인</strong>
														<span>경상남도교육청 경상남도 교육정보원 누리집 사용자는 <br>아래의 방법으로 <em>통합로그인 서비스</em>를 이용할 수 있습니다.</span>
													</li>
													<li rel="vtab3">
														<strong>자주하는 질문</strong>
														<span>누리집 이용자들이 <em>자주하는 질문</em>에 대한 답을 제공합니다.</span>
													</li>
													<!-- <li rel="vtab4">
														<strong>네번째 탭</strong>
														<span><em>한 번의 회원가입</em>으로 경상남도교육청, <br>경상남도 교육정보원에서 운영중인 누리집을 이용해보세요.</span>
													</li> -->
												</ul>
											</div>
										</div>
									</div>

									<div class="img"><img src="/images/sch/template/journey/main/box1_img_02.png" alt=""></div>

								</div>
								<!-- //visual -->

							</div>

						</div>
						<!-- //MC_wrap1 -->

						<div class="tab_content">

							<!-- vtab1 -->
							<div id="vtab1" class="v-tab_content">

								<!-- MC_wrap2 -->
								<div class="MC_wrap2">

									<div class="container">

										<!-- Guide Map -->
										<div class="MC_map">
											<h2>Guide Map<span>통합로그인 회원가입</span></h2>

											<ul>
												<li><img src="/images/sch/template/journey/main/box2_img_01.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box2_img_02.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box2_img_03.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box2_img_04.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box2_img_05.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box2_img_06.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box2_img_07.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box2_img_08.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box2_img_09.png" alt=""></li>
											</ul>
										</div>
										<!-- //Guide Map -->

									</div>

								</div>
								<!-- //MC_wrap2 -->

								<!-- MC_wrap3 -->
								<div class="MC_wrap3 container">

									<!-- 이용가능한 누리집 -->
									<div class="MC_siteinfo">
										<h2><span>경상남도교육청 교육정보원</span>통합로그인 회원가입으로 이용가능한 누리집</h2>

										<ul class="siteinfo_01">
											<li><img src="/images/sch/template/journey/main/box3_img_01.png" alt=""></li>
											<li><img src="/images/sch/template/journey/main/box3_img_02.png" alt=""></li>
										</ul>

										<ul class="siteinfo_02">
											<li><img src="/images/sch/template/journey/main/box3_img_03.png" alt=""></li>
											<li><img src="/images/sch/template/journey/main/box3_img_04.png" alt=""></li>
										</ul>

										<ul class="siteinfo_02">
											<li><img src="/images/sch/template/journey/main/box3_img_05.png" alt=""></li>
											<li><img src="/images/sch/template/journey/main/box3_img_06.png" alt=""></li>
										</ul>

									</div>
									<!-- //이용가능한 누리집 -->

								</div>
								<!-- //MC_wrap3 -->

							</div>
							<!-- //vtab1 -->

							<!-- vtab2 -->
							<div id="vtab2" class="v-tab_content">

								<!-- MC_wrap2 -->
								<div class="MC_wrap2">

									<div class="container">

										<!-- Guide Map -->
										<div class="MC_map">
											<h2>Guide Map<span>통합로그인</span></h2>

											<ul>
												<li><img src="/images/sch/template/journey/main/box4_img_01.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box4_img_02.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box4_img_03.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box4_img_04.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box4_img_05.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box4_img_06.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box4_img_07.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box4_img_08.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box4_img_09.png" alt=""></li>
											</ul>
										</div>
										<!-- //Guide Map -->

									</div>

								</div>
								<!-- //MC_wrap2 -->

								<!-- MC_wrap3 -->
								<div class="MC_wrap3 container">

									<!-- 이용가능한 누리집 -->
									<div class="MC_siteinfo">
										<!-- <h2><span>경상남도교육청 교육정보원</span>통합로그인 회원가입으로 이용가능한 누리집</h2> -->

										<ul class="siteinfo_02">
											<li><img src="/images/sch/template/journey/main/box5_img_01.png" alt=""></li>
											<li><img src="/images/sch/template/journey/main/box5_img_02.png" alt=""></li>
										</ul>

										<ul class="siteinfo_02">
											<li><img src="/images/sch/template/journey/main/box5_img_03.png" alt=""></li>
											<li><img src="/images/sch/template/journey/main/box5_img_04.png" alt=""></li>
										</ul>

									</div>
									<!-- //이용가능한 누리집 -->

								</div>
								<!-- //MC_wrap3 -->

							</div>
							<!-- //vtab2 -->

							<!-- vtab3 -->
							<div id="vtab3" class="v-tab_content">

								<!-- MC_wrap2 -->
								<div class="MC_wrap2">

									<div class="container">

										<!-- Guide Map -->
										<div class="MC_map">
											<h2>Guide Map<span>자주하는 질문</span></h2>

											<!-- 아코디언 메뉴 -->
											<ul class="accordion-list">
												<li class="accordion-item">
													<a href="#" class="accordion-link">
														<div class="accordion-name">
															<span class="icon">Q</span>
															<p>아이디를 모르겠어요. 어떻게 해야 하나요?</p>
														</div>
													</a>
													<div class="accordion-desc">
														<div class="answer_1">
															<span class="icon">A</span>
															<p>아이디를 찾을 수 있는 여러 가지 방법을 알려드립니다.</p>
														</div>
														<div class="answer_2">
															
															<!-- answerbox -->
															<div class="answerbox">
																<p class="box_num">01</p>
																<p class="box_tit">본인 명의(이름)로 가입된 휴대전화를 갖고 있는 경우</p>
																
																<ul class="box_content">
																	<li>
																		<p class="content_txt">
																			<em>01</em>
																			<span>통합로그인 화면에서 [아이디 찾기]를 클릭해 주세요.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_01.png" alt="">
																		</p>
																	</li>

																	<li>
																		<p class="content_txt">
																			<em>02</em>
																			<span>[PASS] 탭을 선택 후 [PASS 인증]을 클릭해 주세요.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_02.png" alt="">
																		</p>
																	</li>

																	<li>
																		<p class="content_txt">
																			<em>03</em>
																			<span>본인확인서비스 팝업창이 뜨면, 통신사를 선택한 후에 본인 인증을 진행합니다.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_03.png" alt="">
																		</p>
																	</li>

																	<li>
																		<p class="content_txt">
																			<em>04</em>
																			<span>본인 명의(이름)로 가입된 아이디를 확인할 수 있습니다. </span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_04.png" alt="">
																		</p>
																	</li>
																</ul>
															</div>
															<!-- //answerbox -->

															<!-- answerbox -->
															<div class="answerbox">
																<p class="box_num">02</p>
																<p class="box_tit">아이핀(I-PIN)으로 찾을 경우</p>
																
																<ul class="box_content">
																	<li>
																		<p class="content_txt">
																			<em>01</em>
																			<span>통합로그인 화면에서 [아이디 찾기]를 클릭해 주세요.<br>[아이핀] 탭을 선택해주세요.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_05.png" alt="">
																		</p>
																	</li>

																	<li>
																		<p class="content_txt">
																			<em>02</em>
																			<span>아이핀 팝업창이 뜨면, 아이핀 아이디와 비밀번호, 보안문자를 입력해 인증을 완료해 주세요. 본인 명의(이름)로 가입된 아이디를 확인할 수 있습니다.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_06.png" alt="">
																		</p>
																	</li>
																</ul>
															</div>
															<!-- //answerbox -->

															<!-- answerbox -->
															<div class="answerbox">
																<p class="box_num">03</p>
																<p class="box_tit">내 정보에 등록된 휴대전화번호로 찾을 경우</p>
																
																<ul class="box_content">
																	<li>
																		<p class="content_txt">
																			<em>01</em>
																			<span>통합로그인 화면에서 [아이디 찾기]를 클릭해 [휴대전화] 탭을 선택해주세요.<br>본인 명의(이름)의 휴대전화 번호를 입력하고 [인증] 버튼을 클릭해 주세요.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_07.png" alt="">
																		</p>
																	</li>

																	<li>
																		<p class="content_txt">
																			<em>02</em>
																			<span>휴대전화 문자메시지(SMS)로 전송된 인증번호를 입력 후 [아이디 찾기] 버튼을 클릭해 주세요. 본인 명의(이름)로 가입된 아이디를 확인할 수 있습니다.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_08.png" alt="">
																		</p>
																	</li>
																</ul>
															</div>
															<!-- //answerbox -->

															<!-- answerbox -->
															<div class="answerbox">
																<p class="box_num">04</p>
																<p class="box_tit">내 정보에 등록된 이메일 정보로 찾을 경우</p>
																
																<ul class="box_content">
																	<li>
																		<p class="content_txt">
																			<em>01</em>
																			<span>통합로그인 화면에서 [아이디 찾기]를 클릭해 [이메일] 탭을 선택해주세요.<br>이메일 정보, 이름을 정확히 입력하시고 [찾기]를 클릭해 주세요.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_09.png" alt="">
																		</p>
																	</li>

																	<li>
																		<p class="content_txt">
																			<em>02</em>
																			<span>회원가입시 등록한 이메일 정보를 정확히 입력하면 입력한 정보와 동일한 회원정보를 가진 아이디를 확인할 수 있습니다.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_10.png" alt="">
																		</p>
																	</li>
																</ul>

																<p class="infobox">
																	회원가입 시 등록한 이메일 정보를 정확히 입력해야 찾기가 가능하며, 이메일 정보를 등록하지 않은 이용자는 이용할 수 없습니다.<br>
																	이메일 정보로 아이디를 찾을 시 아이디 일부가 ** 처리되어 보여집니다. 아이디 전부를 확인하려면 휴대폰 본인인증 또는 아이핀(I-PIN)을 이용한 본인인증을 진행해 주세요.
																</p>
															</div>
															<!-- //answerbox -->

														</div>
													</div>
												</li>
												<li class="accordion-item">
													<a href="#" class="accordion-link">
														<div class="accordion-name">
															<span class="icon">Q</span>
															<p>비밀번호를 잊어버렸어요. 어떻게 해야 하나요?</p>
														</div>
													</a>
													<div class="accordion-desc">
														<div class="answer_1">
															<span class="icon">A</span>
															<p>비밀번호를 찾을 수 있는 여러 가지 방법을 알려드립니다.</p>
														</div>
														<div class="answer_2">
															
															<!-- answerbox -->
															<div class="answerbox">
																<p class="box_num">01</p>
																<p class="box_tit">본인 명의(이름)로 가입된 휴대전화를 갖고 있는 경우</p>
																
																<ul class="box_content">
																	<li>
																		<p class="content_txt">
																			<em>01</em>
																			<span>통합로그인 화면에서 [비밀번호 찾기]를 클릭해 주세요.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_11.png" alt="">
																		</p>
																	</li>

																	<li>
																		<p class="content_txt">
																			<em>02</em>
																			<span>비밀번호를 찾고자 하는 아이디, 이름을 입력 후 [이용자 확인하기] 버튼을 클릭해 주세요. 일치하는 정보가 없을 경우에는 아이디 먼저 찾아주세요.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_12.png" alt="">
																		</p>
																	</li>

																	<li>
																		<p class="content_txt">
																			<em>03</em>
																			<span>[PASS] 탭을 선택 후 [PASS 인증]을 클릭해 주세요.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_13.png" alt="">
																		</p>
																	</li>

																	<li>
																		<p class="content_txt">
																			<em>04</em>
																			<span>본인확인서비스 팝업창이 뜨면, 통신사를 선택한 후에 본인 인증을 진행합니다.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_14.png" alt="">
																		</p>
																	</li>

																	<li>
																		<p class="content_txt">
																			<em>05</em>
																			<span>회원 본인인증이 완료되면 비밀번호 변경 화면이 보여집니다.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_15.png" alt="">
																		</p>
																	</li>

																	<li>
																		<p class="content_txt">
																			<em>06</em>
																			<span>비밀번호 생성 규칙에 맞는 새로운 비밀번호를 등록하시고 [비밀번호 변경하기]를 클릭해 주세요.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_16.png" alt="">
																		</p>
																	</li>
																</ul>
															</div>
															<!-- //answerbox -->

															<!-- answerbox -->
															<div class="answerbox">
																<p class="box_num">02</p>
																<p class="box_tit">아이핀(I-PIN)으로 찾을 경우</p>
																
																<ul class="box_content">
																	<li>
																		<p class="content_txt">
																			<em>01</em>
																			<span>통합로그인 화면에서 [비밀번호 찾기]를 클릭해 주세요.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_17.png" alt="">
																		</p>
																	</li>

																	<li>
																		<p class="content_txt">
																			<em>02</em>
																			<span>아이핀 팝업창이 뜨면, 아이핀 아이디와 비밀번호, 보안문자를 입력해 인증을 완료해 주세요. 본인 명의(이름)로 가입된 비밀번호를 확인할 수 있습니다.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_18.png" alt="">
																		</p>
																	</li>
																</ul>
															</div>
															<!-- //answerbox -->

															<!-- answerbox -->
															<div class="answerbox">
																<p class="box_num">03</p>
																<p class="box_tit">내 정보에 등록된 휴대전화번호로 찾을 경우</p>
																
																<ul class="box_content">
																	<li>
																		<p class="content_txt">
																			<em>01</em>
																			<span>통합로그인 화면에서 [비밀번호 찾기]를 클릭해 [휴대전화] 탭을 선택해주세요.<br>
																				본인 명의(이름)의 휴대전화 번호를 입력하고 [인증] 버튼을 클릭해 주세요.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_19.png" alt="">
																		</p>
																	</li>

																	<li>
																		<p class="content_txt">
																			<em>02</em>
																			<span>휴대전화 문자메시지(SMS)로 전송된 인증번호를 입력 후 [비밀번호 찾기] 버튼을 클릭해 주세요. 본인 명의(이름)로 가입된 비밀번호를 확인할 수 있습니다.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_20.png" alt="">
																		</p>
																	</li>
																</ul>
															</div>
															<!-- //answerbox -->

															<!-- answerbox -->
															<div class="answerbox">
																<p class="box_num">04</p>
																<p class="box_tit">내 정보에 등록된 이메일 정보로 찾을 경우</p>
																
																<ul class="box_content">
																	<li>
																		<p class="content_txt">
																			<em>01</em>
																			<span>통합로그인 화면에서 비밀번호 찾기]를 클릭해 [이메일] 탭을 선택해주세요.<br>
																				이메일 정보, 이름을 정확히 입력하시고 [찾기]를 클릭해 주세요.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_21.png" alt="">
																		</p>
																	</li>

																	<li>
																		<p class="content_txt">
																			<em>02</em>
																			<span>회원가입시 등록한 이메일 정보를 정확히 입력하면 입력한 정보와 동일한 회원정보를 가진 아이디를 확인할 수 있습니다.</span>
																		</p>
																		<p class="content_img">
																			<img src="/images/sch/template/journey/main/answer_img_22.png" alt="">
																		</p>
																	</li>
																</ul>

																<p class="infobox">
																	회원가입 시 등록한 이메일 정보를 정확히 입력해야 찾기가 가능하며, 이메일 정보를 등록하지 않은 이용자는 이용할 수 없습니다.<br>
																	이메일 정보로 아이디를 찾을 시 아이디 일부가 ** 처리되어 보여집니다. 아이디 전부를 확인하려면 휴대폰 본인인증 또는 아이핀(I-PIN)을 이용한 본인인증을 진행해 주세요.
																</p>
															</div>
															<!-- //answerbox -->

														</div>
														
													</div>
												</li>
												<li class="accordion-item">
													<a href="#" class="accordion-link">
														<div class="accordion-name">
															<span class="icon">Q</span>
															<p>법정대리인(보호자) 동의는 왜 받아야 하나요?</p>
														</div>
													</a>
													<div class="accordion-desc">
														<div class="answer_1">
															<span class="icon">A</span>
															<p>만 14세 미만 아동이 누리집에 가입하려는 경우, 개인정보보호법 제22조에 따라 반드시 법정대리인(보호자)의 동의를 받아야 합니다. </p>
														</div>
														<div class="answer_2">
															<!-- answerbox -->
															<div class="answerbox">																
																
																<div class="answerbox_inner">
																	<p class="box_tit">개인정보보호법 제22조의2(아동의 개인정보 보호)</p>

																	<ul class="box_content">
																		<li>
																			<p class="content_txt">
																				<em>01</em>
																				<span>개인정보처리자는 만 14세 미만 아동의 개인정보를 처리하기 위하여 이 법에 따른 동의를 받아야 할 때에는 그 법정대리인의 동의를 받아야 하며, 법정 대리인이 동의하였는지를 확인하여야 한다.</span>
																			</p>
																		</li>

																		<li>
																			<p class="content_txt">
																				<em>02</em>
																				<span>제1항에도 불구하고 법정대리인의 동의를 받기 위하여 필요한 최소한의 정보로서 대통령령으로 정하는 정보는 법정대리인의 동의 없이 해당 아동으로부터 직접 수집할 수 있다.</span>
																			</p>
																		</li>
																	</ul>
																</div>

																<div class="box_txt">
																	통합로그인 서비스를 이용하거나, 개인정보 제공에 동의 등을 진행하려고 할 때 만 14세 미만의 경우 법정대리인(보호자) 동의를 거치게 됩니다.<br>
																	법정대리인(보호자) 동의 방법은 휴대폰 본인확인 또는 아이핀 확인 중 하나를 선택하여 진행됩니다.
																</div>
															</div>
															<!-- //answerbox -->
														</div>
													</div>
												</li>
												<li class="accordion-item">
													<a href="#" class="accordion-link">
														<div class="accordion-name">
															<span class="icon">Q</span>
															<p>본인확인 중 휴대폰 인증을 하면, 명의 정보가 일치하지 않는다고 나와요.</p>
														</div>
													</a>
													<div class="accordion-desc">
														<div class="answer_1">
															<span class="icon">A</span>
															<p>SKT, KT, LGT, 알뜰폰 통신사에 회원님의 이름, 주민등록번호로 가입된 휴대폰이 없으신가요?<br>
																가족명의 또는 법인명의로 가입된 휴대폰, 휴대폰 가입자를 알 수 없는 선불폰 등은 휴대폰 인증이 불가합니다.<br>
																휴대폰 인증 대신 아이핀(I-PIN)을 통한 확인을 이용해 주세요.</p>
														</div>
														<!-- <div class="answer_2"></div> -->
													</div>
												</li>
												<li class="accordion-item">
													<a href="#" class="accordion-link">
														<div class="accordion-name">
															<span class="icon">Q</span>
															<p>외국인도 아이핀(I-PIN)을 사용할 수 있나요?</p>
														</div>
													</a>
													<div class="accordion-desc">
														<div class="answer_1">
															<span class="icon">A</span>
															<p>출입국관리법에 의해 외국인등록증을 발급받은 외국인은 주민등록번호 대신 외국인등록번호와 외국인등록증의 성명을 입력하고 신원확인을 받으면 아이핀(I-PIN)을 발급받을 수 있습니다. 외국인등록번호가 없거나 신원확인 수단이 없을 경우에는 발급이 사실상 불가능함을 알려드립니다.</p>
														</div>

														<!-- <div class="answer_2"></div> -->
													</div>
												</li>
											</ul>
										</div>
										<!-- //Guide Map -->

										<a href="" class="faq_more">더 많은 질문 확인하기<i class="ri-arrow-right-line"></i></a>

									</div>

								</div>
								<!-- //MC_wrap2 -->

							</div>
							<!-- //vtab3 -->

							<!-- vtab4 -->
							<div id="vtab4" class="v-tab_content">

								<!-- MC_wrap2 -->
								<div class="MC_wrap2">

									<div class="container">

										<!-- Guide Map -->
										<div class="MC_map">
											<h2>Guide Map<span>네번째 탭</span></h2>

											<ul>
												<li><img src="/images/sch/template/journey/main/box2_img_01.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box2_img_02.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box2_img_03.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box2_img_04.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box2_img_05.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box2_img_06.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box2_img_07.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box2_img_08.png" alt=""></li>
												<li><img src="/images/sch/template/journey/main/box2_img_09.png" alt=""></li>
											</ul>
										</div>
										<!-- //Guide Map -->

									</div>

								</div>
								<!-- //MC_wrap2 -->

								<!-- MC_wrap3 -->
								<div class="MC_wrap3 container">

									<!-- 이용가능한 누리집 -->
									<div class="MC_siteinfo">
										<h2><span>경상남도교육청 교육정보원</span>통합로그인 회원가입으로 이용가능한 누리집</h2>

										<ul class="siteinfo_01">
											<li><img src="/images/sch/template/journey/main/box3_img_01.png" alt=""></li>
											<li><img src="/images/sch/template/journey/main/box3_img_02.png" alt=""></li>
										</ul>

										<ul class="siteinfo_02">
											<li><img src="/images/sch/template/journey/main/box3_img_03.png" alt=""></li>
											<li><img src="/images/sch/template/journey/main/box3_img_04.png" alt=""></li>
										</ul>

										<ul class="siteinfo_02">
											<li><img src="/images/sch/template/journey/main/box3_img_05.png" alt=""></li>
											<li><img src="/images/sch/template/journey/main/box3_img_06.png" alt=""></li>
										</ul>

									</div>
									<!-- //이용가능한 누리집 -->

								</div>
								<!-- //MC_wrap3 -->

							</div>
							<!-- //vtab4 -->

						</div>

					</div>
					<!-- //container -->

					<c:import url="footer.jsp"></c:import>

				</div>
			</body>

			</html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<% request.setCharacterEncoding("UTF-8"); %>

<c:set var="templateType" value="00402" />
<c:set var="schoolName" value="유_158" />

<!DOCTYPE html>
<html lang="ko">
<c:import url="/pub/template/metaTag.jsp">
	<c:param name="templateType" value="${templateType}"/>
	<c:param name="schoolName" value="${schoolName}" /> 
</c:import>
<%
	/* templateType : 템플릿 타입 설정 */
	/* schoolName : 레이아웃 타입 설정 */
%>
<body> 
<!-- 바로가기 -->
<div id="skipArea"> 
	<a href="#container">본문으로 바로가기</a>
	<a href="#gnb">메인메뉴 바로가기</a>
</div>
<!-- //바로가기 -->
<div id="wrap">
	
	<c:import url="/pub/template/header.jsp">
		<c:param name="templateType" value="${templateType}"/> 
		<c:param name="schoolName" value="${schoolName}"/> 
	</c:import>
	
	<div class="box_mot_1">
		<!-- 컨테이너 -->
		<div id="container">
			<!-- 퀵메뉴 -->
			<div class="w_quickArea hid">
				<div class="w_quick"><!-- 퀵메뉴 숨길때 class="hid" 추가-->
					<h2>퀵메뉴</h2>
					<ul>
						<li><a href="#">경남교육청</a></li>
						<li><a href="#">사이버학습</a></li>
						<li><a href="#">학교시설사용예약시스템</a></li>
						<li><a href="#">학부모서비스</a></li>
						<li><a href="#">학교홈페이지 지원센터</a></li>
					</ul>
				</div>
			</div>
			<!-- //퀵메뉴 -->

			<!-- 알림장 -->
			<div class="ann_tablet">
				<h2>알림장 즐겨찾기</h2>
				<ul class="ann_list">
					<li><a href="#"><img src="/css/template/00_common/images/sch/con_com/icon_ann1.png" alt=""><span>1학년 1반</span></a></li>
					<li><a href="#"><img src="/css/template/00_common/images/sch/con_com/icon_ann1.png" alt=""><span>1학년 2반</span></a></li>
					<li><a href="#"><img src="/css/template/00_common/images/sch/con_com/icon_ann1.png" alt=""><span>1학년 3반</span></a></li>
					<li><a href="#"><img src="/css/template/00_common/images/sch/con_com/icon_ann1.png" alt=""><span>1학년 4반</span></a></li>
					<li><a href="#"><img src="/css/template/00_common/images/sch/con_com/icon_ann1.png" alt=""><span>1학년 5반</span></a></li>
					<li><a href="#"><img src="/css/template/00_common/images/sch/con_com/icon_ann1.png" alt=""><span>1학년 6반</span></a></li>
					<li><a href="#"><img src="/css/template/00_common/images/sch/con_com/icon_ann1.png" alt=""><span>2학년 1반</span></a></li>
					<li><a href="#"><img src="/css/template/00_common/images/sch/con_com/icon_ann1.png" alt=""><span>2학년 2반</span></a></li>
					<li><a href="#"><img src="/css/template/00_common/images/sch/con_com/icon_ann1.png" alt=""><span>2학년 3반</span></a></li>
					<li><a href="#"><img src="/css/template/00_common/images/sch/con_com/icon_ann1.png" alt=""><span>2학년 4반</span></a></li>
					<li><a href="#"><img src="/css/template/00_common/images/sch/con_com/icon_ann1.png" alt=""><span>2학년 5반</span></a></li>
					<li><a href="#"><img src="/css/template/00_common/images/sch/con_com/icon_ann1.png" alt=""><span>2학년 6반</span></a></li>
				</ul>
				<a href="#" id="Ann_ListOpen" class="btn_more">알림장 추가</a>

				<!-- 리스트보기 클릭시 아래 div 스타일 display:block; 로 변경 -->
				<div class="ann_layer_box">
					<div class="ann_layer">
						<h3>알림장 즐겨찾기 리스트</h3>
						<ul class="ann_Tlist">
							<li><a href="" class="on"><span>1학년 1반</span></a></li>
							<li><a href=""><span>1학년 2반</span></a></li>
							<li><a href=""><span>1학년 3반</span></a></li>
							<li><a href=""><span>1학년 4반</span></a></li>
							<li><a href=""><span>1학년 5반</span></a></li>
							<li><a href=""><span>1학년 6반</span></a></li>
							<li><a href=""><span>2학년 1반</span></a></li>
							<li><a href=""><span>2학년 2반</span></a></li>
							<li><a href=""><span>2학년 3반</span></a></li>
							<li><a href=""><span>2학년 4반</span></a></li>
							<li><a href=""><span>2학년 5반</span></a></li>
							<li><a href=""><span>2학년 6반</span></a></li>
						</ul>
						<a href="#" class="ann_close" id="Ann_ListClose">닫기</a>
					</div>
				</div>
			</div>
			<!-- 알림장 -->
		
			<div class="MC_wrap1">
				<div class="container">
					<div class="MC_box1">
						<!-- 메인비주얼 -->
						<div class="MVisual00402 visual">
							<div class="slider" id="visualSlide">
								<p class="item">
									<img src="/images/sch/template/${templateType}/main/m_visual.png" alt="꿈과 슬기를 키우는 씩씩한 어린이">
								</p>
								<p class="item">
									<img src="/images/sch/template/${templateType}/main/m_visual.png" alt="꿈과 슬기를 키우는 씩씩한 어린이">
								</p>
							</div>
							<div class="control">
								<a href="" class="prev"><span class="hid">비주얼 이전</span><i class="xi-angle-left" aria-hidden="true"></i></a>
								<a href="" class="stop"><span class="hid">비주얼 정지</span><i class="xi-pause" aria-hidden="true"></i></a>
								<a href="" class="play"><span class="hid">비주얼 재생</span><i class="xi-play" aria-hidden="true"></i></a>
								<a href="" class="next"><span class="hid">비주얼 다음</span><i class="xi-angle-right" aria-hidden="true"></i></a>
							</div>
						</div>
						<!-- //메인비주얼 -->
					</div>

					<div class="MC_box2">		
						<!-- 팝업존 -->
						<div class="pop00402 popupZone">
							<div class="tit_wrap">
								<h2>팝업존</h2>
								<div class="control arwShow">
									<p class="page"><strong></strong> / <span></span></p>
									<a href="" class="prev"><span class="hid">팝업존 이전</span><i class="xi-angle-left" aria-hidden="true"></i></a>
									<a href="" class="stop"><span class="hid">팝업존 정지</span><i class="xi-pause" aria-hidden="true"></i></a>
									<a href="" class="play"><span class="hid">팝업존 재생</span><i class="xi-play" aria-hidden="true"></i></a>
									<a href="" class="next"><span class="hid">팝업존 다음</span><i class="xi-angle-right" aria-hidden="true"></i></a>
								</div>
							</div>
							<div class="pop_img" id="popupSlide">
								<p class="item">
									<a href="" target="_blank" title="새창">
										<img src="/images/sch/template/${templateType}/main/img_popup01.png" alt="우리 유치원에 오신 것을 환영합니다." />
									</a>
								</p>
								<p class="item">
									<a href="" target="_blank" title="새창">
										<img src="/images/sch/template/${templateType}/main/img_popup01.png" alt="우리 유치원에 오신 것을 환영합니다." />
									</a>
								</p>
							</div>
						</div>
						<!-- //팝업존 -->
					</div>
					
					<div class="MC_box3">
						<!-- 학급 바로가기 -->
						<div class="class00402">
<!-- 						<div class="golink_buttonWrap"> -->
<!-- 					<a href="" class="golink">바로가기 버튼</a> -->
<!-- 										<a href="" class="golink">바로가기 버튼</a> -->
<!-- 										<a href="" class="golink">바로가기 버튼</a> -->
<!-- 										<a href="" class="golink">바로가기 버튼</a> -->
<!-- 										<a href="" class="golink">바로가기 버튼</a> -->
<!-- 										<a href="" class="golink">바로가기 버튼</a> -->
<!-- 										<a href="" class="golink">바로가기 버튼</a> -->
<!-- 										<a href="" class="golink">바로가기 버튼</a> -->
<!-- 					</div> -->
							<h2 class="heading"><span>학급홈페이지</span></h2>
							<div class="class_box">
								<select name="grade">
									<option value="">학년</option>
									<option value="">학년</option>
									<option value="">학년</option>
									<option value="">학년</option>
									<option value="">학년</option>
								</select>
								<select name="class">
									<option value="">반</option>
									<option value="">반</option>
									<option value="">반</option>
									<option value="">반</option>
								</select>
								<a href="#" class="class_btn">
									<span>바로가기</span><i class="xi-long-arrow-right"></i></a> 
							</div>
						</div>
						<!-- //학급 바로가기 -->
					</div>
				</div>		
			</div>

			<div class="MC_wrap2 ">
				<div class="container">
					<div class="MC_box4">
							<!-- 바로가기1 -->
							<div class="M_link00402">
								<ul>
									<li>
										<a href="">
											<span class="img"><img src="/images/sch/template/${templateType}/main/00402_ico01_link01.png" alt=""></span>
											<p>교육목표</p>
										</a>
									</li>
									<li>
										<a href="">
											<span class="img"><img src="/images/sch/template/${templateType}/main/00402_ico01_link02.png" alt=""></span>
											<p>차량안내</p>
										</a>
									</li>
									<li>
										<a href="">
											<span class="img"><img src="/images/sch/template/${templateType}/main/00402_ico01_link03.png" alt=""></span>
											<p>학습자료실학습자료실학습자료실학습자료실학습자료실학습자료실학습자료실학습자료실학습자료실</p>
										</a>
									</li>
									<li>
										<a href="">
											<span class="img"><img src="/images/sch/template/${templateType}/main/00402_ico01_link04.png" alt=""></span>
											<p>사이버도서관</p>
										</a>
									</li>
									<li>
										<a href="">
											<span class="img"><img src="/images/sch/template/${templateType}/main/00402_ico01_link05.png" alt=""></span>
											<p>유치원알리미</p>
										</a>
									</li>
									<li>
										<a href="">
											<span class="img"><img src="/images/sch/template/${templateType}/main/00402_ico01_link06.png" alt=""></span>
											<p>정보공개</p>
										</a>
									</li>
									<li>
										<a href="">
											<span class="img"><img src="/images/sch/template/${templateType}/main/00402_ico01_link07.png" alt=""></span>
											<p>운영위원회</p>
										</a>
									</li>
								</ul>
							</div>
							<!-- //바로가기1 -->
					</div>
					<div class="MC_box5">
						<!-- 게시판1 -->
						<div class="notice00402  notice0040201">
							<div class="titTab">
								<ul>
									<li><a href="#notice1" class="current"><span>공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항</span></a></li>
									<li><a href="#notice2" class=""><span>자유게시판 </span></a></li>
									<li><a href="#notice3" class=""><span>게시판게시판</span></a></li>
								</ul>
							</div>
							
							<div class="tabWrap">
								<div class="list_box on" id="notice1">
									<a href="" class="topList">
										<dl class="new"><!-- 새글 dl 'new' class 추가-->
											<dt>개인형 이동장치(PM) 관련 도로교통법 변경 사항 안내개인형 이동장치(PM) 관련 도로교통법 변경 사항 안내개인형 이동장치(PM) 관련 도로교통법 변경 사항 안내</dt>
											<dd>
												<p>개인형 이동장치(PM) 관련 도로교통법 변경 사항을 안내합니다. 개인형 이동장치(PM) 관련 도로교통법 변경 사항을 안내합니다. 개인형 이동장치(PM) 관련 도로교통법 변경 사항을 안내합니다.</p>
												<div class="date"><p>22.02 <span>13</span></p></div>
											</dd>
										</dl>
									</a>
									<ul>
										<li>
											<!-- 새글 a 'new' class 추가-->
											<a href=""class="new">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
									</ul>
									<a href="" class="btn_more"><em class="hid">공지사항 더보기</em></a> 
								</div>
								
								<div class="list_box" id="notice2">
									<div href="" class="topList">
										<!-- 데이터가 없을 시, dl 'no_data' class 추가, .topList는 div로 변경-->
										<dl class="no_data">
											<dt>데이터가 없습니다</dt>
											<dd><div class="date"><p> - </p></div></dd>
										</dl>
									</div>
									<a href="" class="btn_more"><em class="hid">자유게시판 더보기</em></a> 
								</div>
								
								<div class="list_box" id="notice3">
									<a href="" class="topList">
										<dl class="new"><!-- 새글 dl 'new' class 추가-->
											<dt>3개인형 이동장치(PM) 관련 도로교통법 변경 사항 안내개인형 이동장치(PM) 관련 도로교통법 변경 사항 안내개인형 이동장치(PM) 관련 도로교통법 변경 사항 안내</dt>
											<dd>
												<p>개인형 이동장치(PM) 관련 도로교통법 변경 사항을 안내합니다. 개인형 이동장치(PM) 관련 도로교통법 변경 사항을 안내합니다. 개인형 이동장치(PM) 관련 도로교통법 변경 사항을 안내합니다.</p>
												<div class="date"><p>22.02 <span>13</span></p></div>
											</dd>
										</dl>
									</a>
									<ul>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
									</ul>
									<a href="" class="btn_more"><em class="hid">게시판 더보기</em></a> 
								</div>
							</div>
						</div>
						<!-- //게시판1 -->
					</div>
					
					<div class="MC_box6">
						<!-- 게시판2 -->
						<div class="notice00402  notice0040202">
							<div class="titTab">
								<ul>
									<li><a href="#notice4" class="current"><span>가정통신문가정통신문가정통신문가정통신문가정통신문가정통신문가정통신문가정통신문가정통신문가정통신문</span></a></li>
									<li><a href="#notice5" class=""><span>자료실 </span></a></li>
									<li><a href="#notice6" class=""><span>게시판게시판</span></a></li>
								</ul>
							</div>
							
							<div class="tabWrap">
								<div class="list_box on" id="notice4">
									<a href="" class="topList">
										<dl class="new"><!-- 새글 dl 'new' class 추가-->
											<dt>4개인형 이동장치(PM) 관련 도로교통법 변경 사항 안내개인형 이동장치(PM) 관련 도로교통법 변경 사항 안내개인형 이동장치(PM) 관련 도로교통법 변경 사항 안내</dt>
											<dd>
												<p>개인형 이동장치(PM) 관련 도로교통법 변경 사항을 안내합니다. 개인형 이동장치(PM) 관련 도로교통법 변경 사항을 안내합니다. 개인형 이동장치(PM) 관련 도로교통법 변경 사항을 안내합니다.</p>
												<div class="date"><p>22.02 <span>13</span></p></div>
											</dd>
										</dl>
									</a>
									<ul>
										<li>
											<!-- 새글 a 'new' class 추가-->
											<a href=""class="new">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
									</ul>
									<a href="" class="btn_more"><em class="hid">공지사항 더보기</em></a> 
								</div>
								
								<div class="list_box" id="notice5">
									<div href="" class="topList">
										<!-- 데이터가 없을 시, dl 'no_data' class 추가, .topList는 div로 변경-->
										<dl class="no_data">
											<dt>데이터가 없습니다</dt>
											<dd><div class="date"><p> - </p></div></dd>
										</dl>
									</div>
									<a href="" class="btn_more"><em class="hid">자유게시판 더보기</em></a> 
								</div>
								
								<div class="list_box" id="notice6">
									<a href="" class="topList">
										<dl class="new"><!-- 새글 dl 'new' class 추가-->
											<dt>6개인형 이동장치(PM) 관련 도로교통법 변경 사항 안내개인형 이동장치(PM) 관련 도로교통법 변경 사항 안내개인형 이동장치(PM) 관련 도로교통법 변경 사항 안내</dt>
											<dd>
												<p>개인형 이동장치(PM) 관련 도로교통법 변경 사항을 안내합니다. 개인형 이동장치(PM) 관련 도로교통법 변경 사항을 안내합니다. 개인형 이동장치(PM) 관련 도로교통법 변경 사항을 안내합니다.</p>
												<div class="date"><p>22.02 <span>13</span></p></div>
											</dd>
										</dl>
									</a>
									<ul>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항
												<span>2022.01.13</span>
											</a>
										</li>
									</ul>
									<a href="" class="btn_more"><em class="hid">게시판 더보기</em></a> 
								</div>
							</div>
						</div>
						<!-- //게시판2 -->
					</div>
				</div>
			</div>

			<div class="MC_wrap3">
				<div class="container">
		
					<div class="MC_box7">						
						<!-- 식단 -->
						<div class="meal_menu00402">
							<div class="tit_wrap">
								<h2>오늘의 식단</h2>
								<img src="/images/sch/template/00402/main/00402_img_meal.png" alt="">
							</div>
							<div class="inner">
								<ul>
									<li>
										<dl>
											<dt class="kcal"><span><strong>중식</strong><em><strong>984</strong>Kcal</em></span></dt>
											<dd class="meal_list">홍국쌀밥, 쇠고기미역국, 새송이호박볶음, 달걀야채말이, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기 </dd>
										</dl>
									</li>
									<li>
										<dl>
											<dt class="kcal"><span><strong>석식</strong><em>684 Kcal</em></span></dt>
											<dd class="meal_list">홍국쌀밥, 쇠고기미역국, 새송이호박볶음, 달걀야채말이, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기 </dd>
										</dl>
									</li>
									<!-- 식단 데이터가 없는경우 아래의 내용만 출력해주세요! -->
									<li class="no_data" style="display: none;">데이터가 없습니다.</li>
								</ul>
								<a href="" class="btn_more"><em class="hid">오늘의 식단 더보기</em></a> 
							</div>
						</div>
						<!-- //식단 -->
					</div>
				</div>
			</div>
			
			<div class="MC_wrap4">
				<div class="container">
					<div class="MC_box8">
						<!-- 캘린더 -->
						<div class="pop_schedule00402">
							<div class="sche_wrap">
								<p class="month">
									<a href="" class="prev"><span class="hid">이전달</span><i class="xi-arrow-left" aria-hidden="true"></i></a>
									<span>2022<em>02</em></span>
									<a href="" class="next"><span class="hid">다음달</span><i class="xi-arrow-right" aria-hidden="true"></i></a>
								</p>
									
								<div class="sche_table">
									<table>
										<caption>캘린더 : 월, 화, 수, 목, 금, 토, 일</caption>
										<colgroup>
										<col style="width:14.285%" span="7">
										</colgroup>
										<thead>
											<tr>
												<th scope="col" class="sun">일요일</th>
												<th scope="col">월요일</th>
												<th scope="col">화요일</th>
												<th scope="col">수요일</th>
												<th scope="col">목요일</th>
												<th scope="col">금요일</th>
												<th scope="col" class="sat">토요일</th>
											</tr>
										</thead>
										<tbody>
											<tr>
												<td><span class="sun">&nbsp;</span></td>
												<td><span>&nbsp;</span></td>
												<td><a href="" class="today">1</a></td>
												<td><span>2</span></td>
												<td><span>3</span></td>
												<td><span>4</span></td>
												<td><span class="sat">5</span></td>
											</tr>
											<tr>
												<td><span class="sun">6</span></td>
												<td><span>7</span></td>
												<td><span>8</span></td>
												<td><a href="" class="event">9</a></td>
												<td><a href="" class="event">10</a></td>
												<td><span>11</span></td>
												<td><span class="sat">12</span></td>
											</tr>
											<tr>
												<td><span class="sun">13</span></td>
												<td><span>14</span></td>
												<td><span>15</span></td>
												<td><span>16</span></td>
												<td><span>17</span></td>
												<td><span>18</span></td>
												<td><span class="sat">19</span></td>
											</tr>
											<tr>
												<td><span class="sun">20</span></td>
												<td><span>21</span></td>
												<td><span>22</span></td>
												<td><a href="" class="event">23</a></td>
												<td><a href="" class="event">24</a></td>
												<td><a href="" class="event">25</a></td>
												<td><span class="sat">26</span></td>
											</tr>
											<tr>
												<td><span class="sun">20</span></td>
												<td><span>28</span></td>
												<td><span>29</span></td>
												<td><span>30</span></td>
												<td><span>31</span></td>
												<td><span>&nbsp;</span></td>
												<td><span>&nbsp;</span></td>
											</tr>
											<tr>
												<td><span class="sun">20</span></td>
												<td><span>28</span></td>
												<td><span>29</span></td>
												<td><span>30</span></td>
												<td><span>31</span></td>
												<td><span>&nbsp;</span></td>
												<td><span>&nbsp;</span></td>
											</tr>
										</tbody>
									</table>
								</div>
								
								<div class="lst">
									<ul>
										<li><a href=""><span>02.01</span>직업체험활동 직업체험활동</a></li>
										<li><a href=""><span>02.09</span>소방안전교육의 날 소방안전교육의 날</a></li>
										<li><a href=""><span>04.10</span>특별활동의 날 특별활동의 날</a></li>
										<li><a href=""><span>04.23</span>특별활동의 날 특별활동의 날</a></li>
										<li><a href=""><span>04.24</span>특별활동의 날 특별활동의 날</a></li>
										<li><a href=""><span>04.25</span>특별활동의 날 특별활동의 날</a></li>
										<li class="no_data" style="display: none;">데이터가 없습니다.</li>
									</ul>
								</div>
							</div>
							<a href="" class="btn_more"><em class="hid">일정 더보기</em></a>
						</div>
						<!-- //캘린더 -->
					</div>
					
					<div class="MC_box9">
						<!-- 갤러리 -->
						<div class="gallery00402">
							<h2><span>포토갤러리포토갤러리포토갤러리포토갤러리포토갤러리포토갤러리포토갤러리포토갤러리포토갤러리</span></h2>
							<ul class="list_box">
								<li class="item">
										<a href="">
											<div class="img">
												<img src="/images/sch/template/${templateType}/main/00402_thumb_01.png" alt="">
											</div>
											<div class="txt">
												<strong>창의력을 높이는 블럭놀이 창의력을 높이는 블럭놀이 창의력을 높이는 블럭놀이 창의력을 높이는 블럭놀이 창의력을 높이는 블럭놀이 창의력을 높이는 블럭놀이</strong>
												<span>아이들과 블럭놀이 활동을 통해 창의력을 높이고 아이들과 블럭놀이 활동을 통해 창의력을 높이고 아이들과 블럭놀이 활동을 통해 창의력을 높이고 아이들과 블럭놀이 활동을 통해 창의력을 높이고</span>
												<em class="date">2022.01.14</em>
											</div>
										</a>
									</li>
									<li class="item">
										<a href="">
											<div class="img">
												<img src="/images/sch/template/${templateType}/main/00402_thumb_02.png" alt="">
											</div>
											<div class="txt">
												<strong>교외 현장 체험학습</strong>
												<span>교외 현장 체험학습을 통하여 어린이들의 다양한...</span>
												<em class="date">2022.01.14</em>
											</div>
										</a>
									</li>
									<!-- 데이터가 없는경우 아래의 내용만 출력해주세요! -->
									 <li class="item no_data" style="display:none;"><p>데이터가 없습니다</p></li>						
								</ul>
							<a href="" class="btn_more"><em class="hid">포토갤러리 더보기</em></a>
						</div>
						<!-- //갤러리 -->
					</div>
				</div>
			</div>

			<!-- 배너존 -->
			<div class="banner_zone">
				<div class="inner">
					<h2>배너모음</h2>
					<div class="btn">
						<a href="#bannerPrev" class="pre"><i class="xi-angle-left" aria-hidden="true"></i><span class="hid">이전</span></a>
						<a href="#bannerStop" class="stop"><i class="xi-pause" aria-hidden="true"></i><span class="hid">정지</span></a>
						<!-- <a href="#bannerStop" class="play"><i class="xi-play" aria-hidden="true"></i><span class="hid">재생</span></a> -->
						<a href="#bannerNext" class="next"><i class="xi-angle-right" aria-hidden="true"></i><span class="hid">다음</span></a>
						<a href="#bannerList" class="list dialogAllBannerList"><i class="xi-bars" aria-hidden="true"></i><span class="hid">리스트</span></a></div>
					<ul>
						<li><a href="#"><img src="/images/sch/template/${templateType}/main/ban_01.gif" alt=""></a></li>
						<li><a href="#"><img src="/images/sch/template/${templateType}/main/ban_02.gif" alt=""></a></li>
						<li><a href="#"><img src="/images/sch/template/${templateType}/main/ban_03.gif" alt=""></a></li>
						<li><a href="#"><img src="/images/sch/template/${templateType}/main/ban_04.gif" alt=""></a></li>
						<li><a href="#"><img src="/images/sch/template/${templateType}/main/ban_05.gif" alt=""></a></li>
					</ul>
				</div>
			</div>
			<!--// 배너존 --> 
		</div>
		<!-- // 컨테이너 --> 
	</div>
	
	<c:import url="/pub/template/footer.jsp">
		<c:param name="templateType" value="${templateType}"/> 
		<c:param name="schoolName" value="${schoolName}"/> 
	</c:import>

	
</div>
<script src="/js/sch/common-scroll.js"></script>
<script src="/js/sch/common.js"></script>
<script src="/js/sch/main.js"></script>
<script src="/js/sch/template/${templateType}/common.js"></script>
<script src="/js/sch/template/${templateType}/main.js"></script>
</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<% request.setCharacterEncoding("UTF-8"); %>

<c:set var="templateType" value="00441" />
<c:set var="schoolName" value="유_157" />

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
						<div class="MVisual00441 visual">
							<div class="slider" id="visualSlide">
								<p class="item">
									<img src="/images/sch/template/${templateType}/main/m_visual.png" alt="꿈&middot;끼&middot;사랑을 함께 나누는 행복한 어린이">
								</p>
								<p class="item">
									<img src="/images/sch/template/${templateType}/main/m_visual.png" alt="꿈&middot;끼&middot;사랑을 함께 나누는 행복한 어린이">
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
					<div class="box_wrap">
						<div class="MC_box2">
							<!-- 캘린더 -->
							<div class="pop_schedule00441">
								<p class="month">
									<a href="" class="prev"><span class="hid">캘린더 이전</span><i class="xi-arrow-left" aria-hidden="true"></i></a>
									<span>2024.<em>07</em></span>
									<a href="" class="prev"><span class="hid">캘린더 다음</span><i class="xi-arrow-right" aria-hidden="true"></i></a>
								</p>
								<div class="sche_wrap">		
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
													<td> &nbsp; </td>
													<td><span>1</span></td>
													<td><span>2</span></td>
													<td><span>3</span></td>
													<td><span>4</span></td>
													<td><span>5</span></td>
													<td><span class="sat">6</span></td>
												</tr>
												<tr>
													<td><span class="sun">7</span></td>
													<td><span>8</span></td>
													<td><span>9</span></td>
													<td><span>10</span></td>
													<td><span>11</span></td>
													<td><span>12</span></td>
													<td><span class="sat">13</span></td>
												</tr>
												<tr>
													<td><span class="sun">14</span></td>
													<td><span>15</span></td>
													<td><span>16</span></td>
													<td><span>17</span></td>
													<td><span>18</span></td>
													<td><span>19</span></td>
													<td><span class="sat">20</span></td>
												</tr>
												<tr>
													<td><span class="sun">21</span></td>
													<td><span>22</span></td>
													<td><span>23</span></td>
													<td><span>24</span></td>
													<td><span>25</span></td>
													<td><span>26</span></td>
													<td><span class="sat">27</span></td>
												</tr>
												<tr>
													<td><span class="sun">28</span></td>
													<td><span>29</span></td>
													<td><span>30</span></td>
													<td><span>31</span></td>
													<td> &nbsp; </td>
													<td> &nbsp; </td>
													<td> &nbsp; </td>
												</tr>
											</tbody>
										</table>
									</div>
									
									<div class="lst">
										<ul>
											<li><a href=""><span>01</span>직업체험활동 직업체험활동</a></li>
											<li><a href=""><span>09</span>소방안전교육의 날 소방안전교육의 날</a></li>
											<li><a href=""><span>10</span>특별활동의 날 특별활동의 날 특별활동의 날 특별활동의 날</a></li>
											<li><a href=""><span>23</span>특별활동의 날 특별활동의 날 특별활동의 날 특별활동의 날</a></li>
											<li><a href=""><span>24</span>특별활동의 날 특별활동의 날</a></li>
											<li><a href=""><span>25</span>특별활동의 날 특별활동의 날 특별활동의 날 특별활동의 날</a></li>
											<li class="no_data" style="display: none;">데이터가 없습니다.</li>
										</ul>
									</div>
								</div>
								<a href="" class="btn_more"><i class="xi-ellipsis-h"></i><em class="hid">캘린더 더보기</em></a>
							</div>
							<!-- //캘린더 -->
						</div>
					</div>
					

					
				</div>
			</div>

			<div class="MC_wrap2">
				<div class="container">
					<div class="MC_box4">
						<!-- 바로가기1 -->
						<div class="M_link00441">
							<ul>
								<li>
									<a href="">
										<p class="img"><img src="/images/sch/template/${templateType}/main/00441_link01_01.png" alt=""></p>
										<span>교육목표</span>
									</a>
								</li>
								<li>
									<a href="">
										<p class="img"><img src="/images/sch/template/${templateType}/main/00441_link01_02.png" alt=""></p>
										<span>차량안내</span>
									</a>
								</li>
								<li>
									<a href="">
										<p class="img"><img src="/images/sch/template/${templateType}/main/00441_link01_03.png" alt=""></p>
										<span>학습자료실학습자료실학습자료실학습자료실학습자료실학습자료실학습자료실학습자료실학습자료실</span>
									</a>
								</li>
								<li>
									<a href="">
										<p class="img"><img src="/images/sch/template/${templateType}/main/00441_link01_04.png" alt=""></p>
										<span>사이버도서관</span>
									</a>
								</li>
								<li>
									<a href="">
										<p class="img"><img src="/images/sch/template/${templateType}/main/00441_link01_05.png" alt=""></p>
										<span>유치원알리미</span>
									</a>
								</li>
								<li>
									<a href="">
										<p class="img"><img src="/images/sch/template/${templateType}/main/00441_link01_06.png" alt=""></p>
										<span>정보공개</span>
									</a>
								</li>
								<li>
									<a href="">
										<p class="img"><img src="/images/sch/template/${templateType}/main/00441_link01_07.png" alt=""></p>
										<span>운영위원회</span>
									</a>
								</li>
								<li>
									<a href="">
										<p class="img"><img src="/images/sch/template/${templateType}/main/00441_link01_08.png" alt=""></p>
										<span>운영위원회</span>
									</a>
								</li>
							</ul>
						</div>
						<!-- //바로가기1 -->
					</div>

					<div class="MC_box5">
						<!-- 게시판 -->
						<div class="notice00441">
							<div class="titTab">
								<ul>
									<li><a href="#notice1" class="current"><span>공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항공지사항</span></a></li>
									<li><a href="#notice2" class=""><span>자유게시판 </span></a></li>
									<li><a href="#notice3" class=""><span>게시판게시판</span></a></li>
								</ul>
							</div>
							
							<div class="tabWrap">
								<div class="list_box on" id="notice1">
									<ul>
										<li>
											<!-- 새글 a 'new' class 추가-->
											<a href=""class="new">
												<p> 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</p>
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">
												<p>공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</p>
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">
												<p>공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</p>
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">
												<p>공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</p>
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">
												<p>공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</p>
												<span>2022.01.13</span>
											</a>
										</li>
									</ul>
									<a href="" class="btn_more"><i class="xi-ellipsis-h"></i><em class="hid">공지사항 더보기</em></a> 
								</div>
								
								<div class="list_box" id="notice2">
									<ul>
										<!-- 데이터가 없을 시, li class "no_data" 처리 -->
										<li class="no_data">데이터가 없습니다.</li>
									</ul>
									<a href="" class="btn_more"><i class="xi-ellipsis-h"></i><em class="hid">자유게시판 더보기</em></a> 
								</div>
								
								<div class="list_box" id="notice3">
									<ul>
										<li>
											<a href="">
												<p>공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</p>
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">
												<p>공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</p>
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">
												<p>공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</p>
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">
												<p>공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</p>
												<span>2022.01.13</span>
											</a>
										</li>
										<li>
											<a href="">
												<p>공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</p>
												<span>2022.01.13</span>
											</a>
										</li>
									</ul>
									<a href="" class="btn_more"><i class="xi-ellipsis-h"></i><em class="hid">게시판 더보기</em></a> 
								</div>
							</div>
						</div>
						<!-- //게시판 -->
					</div>
					

					<div class="MC_box6">		
						<!-- 팝업존 -->
						<div class="pop00441 popupZone">
							<div class="tit_wrap">
								<h2 class="heading">팝업존</h2>
								<div class="control">
									<p class="page"><strong></strong><span></span></p>
									<a href="" class="prev"><span class="hid">팝업존 이전</span><i class="xi-angle-left-min" aria-hidden="true"></i></a>
									<a href="" class="stop"><span class="hid">팝업존 정지</span><i class="xi-pause" aria-hidden="true"></i></a>
									<a href="" class="play"><span class="hid">팝업존 재생</span><i class="xi-play" aria-hidden="true"></i></a>
									<a href="" class="next"><span class="hid">팝업존 다음</span><i class="xi-angle-right-min" aria-hidden="true"></i></a>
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
				</div>
			</div>

			<div class="MC_wrap3">
				<div class="container">
					<div class="MC_box7">						
						<!-- 식단 -->
						<div class="meal_menu00441">
							<h2 class="heading">오늘의 식단</h2>
							<div class="inner">
								<ul>
									<li>
										<dl>
											<dt class="kcal"><span>점심</span> <em>984 <strong>Kcal</strong></em></dt>
											<dd class="meal_list">홍국쌀밥, 쇠고기미역국, 새송이호박볶음, 달걀야채말이, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기 </dd>
										</dl>
									</li>
									<li>
										<dl>
											<dt class="kcal"><span>저녁</span> <em>684 <strong>Kcal</strong></em></dt>
											<dd class="meal_list">홍국쌀밥, 쇠고기미역국, 새송이호박볶음, 달걀야채말이, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기, 배추김치쇠고기 </dd>
										</dl>
									</li>
									<!-- 식단 데이터가 없는경우 아래의 내용만 출력해주세요! -->
									<li class="no_data" style="display: none;">데이터가 없습니다.</li>
								</ul>
							</div>
							<img src="/images/sch/template/${templateType}/main/00441_img_meal.png" alt="">
							<a href="" class="btn_more"><i class="xi-ellipsis-h"></i><em class="hid">오늘의 식단 더보기</em></a> 
						</div>
						<!-- //식단 -->
					</div>

					<div class="MC_box8">
						<!-- 갤러리 -->
						<div class="gallery00441">
							<h2 class="heading">포토갤러리포토갤러리포토갤러리포토갤러리포토갤러리포토갤러리포토갤러리포토갤러리포토갤러리</h2>
							<div class="list_box">
								<ul>
									<li>
										<a href="">
											<p class="img"><img src="/images/sch/template/${templateType}/main/00441_thumb_01.png" alt=""></p>
											<div class="txt">창의력을 높이는 블럭놀이 창의력을 높이는 블럭놀이 창의력을 높이는 블럭놀이 창의력을 높이는 블럭놀이 창의력을 높이는 블럭놀이 창의력을 높이는 블럭놀이</div>
										</a>
									</li>
									<li>
										<a href="">
											<p class="img"><img src="/images/sch/template/${templateType}/main/00441_thumb_02.png" alt=""></p>
											<div class="txt">교외 현장 체험학습</div>
										</a>
									</li>
									<li>
										<a href="">
											<p class="img"><img src="/images/sch/template/${templateType}/main/00441_thumb_03.png" alt=""></p>
											<div class="txt">교외 현장 체험학습</div>
										</a>
									</li>
									<!-- 데이터가 없는경우 아래의 내용만 출력해주세요! -->
									<li class="no_data" style="display:none;">
										<p>데이터가 없습니다</p>
									</li>						
								</ul>
							</div>
							<a href="" class="btn_more"><i class="xi-ellipsis-h"></i><em class="hid">포토갤러리 더보기</em></a> 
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
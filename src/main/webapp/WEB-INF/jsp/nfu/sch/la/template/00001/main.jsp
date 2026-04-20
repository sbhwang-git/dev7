<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

				<!-- visual -->
				<div class="mainVisual">
					<div class="mVisual">
						<div class="rollU one" style="left:0">
							<div class="obj">
								<p class="txt1">교직원의 <span>심신수련</span>과 <span>여가선용</span>의 장소</p>
								<p class="txt2">인천광역시교직원수련원</p>
							</div>
						</div>
						<div class="rollU two" style="left:100%">
							<div class="obj">
								<p class="txt1">교직원의 <span>심신수련</span>과 <span>여가선용</span>의 장소</p>
								<p class="txt2">인천광역시교직원수련원</p>
							</div>
						</div>
						<div class="rollU thr" style="left:100%">
							<div class="obj">
								<p class="txt1">교직원의 <span>심신수련</span>과 <span>여가선용</span>의 장소</p>
								<p class="txt2">인천광역시교직원수련원</p>
							</div>
						</div>

						<div class="btn_num_area">
							<a href="javascript:" class="btn_num"><img src="/images/sch/web/isptc/main/btn_M_visual_on.png" alt="첫번째 비주얼"></a>
							<a href="javascript:" class="btn_num"><img src="/images/sch/web/isptc/main/btn_M_visual_off.png" alt="두번째 비주얼"></a>
							<a href="javascript:" class="btn_num"><img src="/images/sch/web/isptc/main/btn_M_visual_off.png" alt="세번째 비주얼"></a>
							<a href="javascript:" class="play"><img src="/images/sch/web/isptc/main/btn_M_visual_stop.png" alt="stop"></a>
						</div>
					</div>
				</div>
                <!-- //visual -->

				<p class="main_tit"><span>"힐링의 공간"</span> 인천광역시교직원수련원입니다.</p>

				<!-- main_content -->
				<div class="main_content">
					
					<!-- 객실안내 -->
					<div class="m_link1">
						<a href="#">
							<h3>객실안내</h3>
							<p>숙박하실 객실내부를 평형별로 <br>확인 하실 수 있습니다.</p>
							<span class="btn_go">바로가기</span>
						</a>
					</div>
					<!-- //객실안내 -->

					<!-- 부대시설 및 편의시설 -->
					<div class="m_link1 else">
						<a href="#">
							<h3>부대시설 및 편의시설</h3>
							<p>숙박하실 객실내부를 평형별로 <br>확인 하실 수 있습니다.</p>
							<span class="btn_go">바로가기</span>
						</a>
					</div>
					<!-- //부대시설 및 편의시설 -->

					<!-- 바로가기 -->
					<div class="m_link2">
						<ul>
							<li class="link1"><a href="#"><span class="img_area"><img src="/images/sch/web/isptc/main/m_link3_1.png" alt="예약/신청"></span>예약/신청 <span class="btn_go">바로가기</span></a></li>
							<li class="link2"><a href="#"><span class="img_area"><img src="/images/sch/web/isptc/main/m_link3_2.png" alt="예약/신청조회"></span>예약/신청조회 <span class="btn_go">바로가기</span></a></li>
						</ul>
					</div>
					<!-- //바로가기 -->

					<!-- 로그인 -->
					<div class="m_login">
						<h3>로그인</h3>
						<ul class="m_login_tab">
							<li class="on"><a href="#">교직원</a></li>
							<li><a href="#">타시도/퇴직</a></li>
						</ul>

						<!-- 교직원 -->
						<div class="m_login1 on">
							<dl>
								<dt>교직원 전용 로그인</dt>
								<dd><a href="#">공인인증서 로그인</a></dd>
							</dl>							
						</div>
						<!-- //교직원 -->

						<!-- 타시도/퇴직 -->
						<div class="m_login2">
							<form name="frmLogin">
								<fieldset>
									<legend>로그인 입력폼</legend>
									<dl>
										<dt><label class="hid" for="userId">아이디 입력</label></dt>
										<dd class="login_id"><input name="userID" id="userId" type="text"></dd>
										<dt><label class="hid" for="pwd">비밀번호 입력</label></dt>
										<dd class="login_pw"><input name="pwd" id="pwd" type="password" style="color:#222;"></dd>
									</dl>
									<input type="submit" class="btn_login" value="LOGIN">
								</fieldset>
							</form>					
						</div>
						<!-- //타시도/퇴직 -->

						<!-- 버튼 -->
						<ul class="m_join">
							<li><a href="#">회원가입</a></li>
							<li><a href="#">ID/PW찾기</a></li>
						</ul>
						<!-- //버튼 -->
					</div>
					<!-- //로그인 -->

					<!-- 게시판 -->
					<div class="notice">
						<!-- 공지사항 -->
						<h2 class="tit_1"><a href="#" class="current" title="공지사항">공지사항</a></h2>
						<div class="list_box on">
							<ul>
								<li>
									<a href="#">
										<p>2017.03.<span>24</span></p>
										<dl>
											<dt><img src="/images/sch/web/isptc/main/icon_new.png" alt="새글" class="new">2017년도 반부패·청렴 정책 자체 추진 계획 안내 2017년도 반부패·청렴 정책 자체 추진 계획 안내 2017년도 반부패·청렴 정책 자체 추진 계획 안내</dt>
											<dd>2017년도 반부패·청렴 정책 자체 추진 계획을 실천하여 모두가 행복한 청렴 인천교육 달성에..</dd>
										</dl>
									</a>
								</li>
								<li>
									<a href="#">
										<p>2017.03.<span>24</span></p>
										<dl>
											<dt>2017년도 반부패·청렴 정책 자체 추진 계획 안내</dt>
											<dd>2017년도 반부패·청렴 정책 자체 추진 계획을 실천하여 모두가 행복한 청렴 인천교육 달성에..</dd>
										</dl>
									</a>
								</li>
							</ul>
							<a href="" class="btn_more" title="더보기">더보기</a>
						</div>
						<!-- //공지사항 -->
						<!-- 행사일정 -->
						<h2 class="tit_2"><a href="#" title="행사일정">행사일정</a></h2>
						<div class="list_box">
							<ul>
								<li>
									<a href="#">
										<p>2017.03.<span>24</span></p>
										<dl>
											<dt><img src="/images/sch/web/isptc/main/icon_new.png" alt="새글" class="new">22 2017년도 반부패·청렴 정책 자체 추진 계획 안내 2017년도 반부패·청렴 정책 자체 추진 계획 안내 2017년도 반부패·청렴 정책 자체 추진 계획 안내</dt>
											<dd>2017년도 반부패·청렴 정책 자체 추진 계획을 실천하여 모두가 행복한 청렴 인천교육 달성에..</dd>
										</dl>
									</a>
								</li>
								<li>
									<a href="#">
										<p>2017.03.<span>24</span></p>
										<dl>
											<dt>2017년도 반부패·청렴 정책 자체 추진 계획 안내</dt>
											<dd>2017년도 반부패·청렴 정책 자체 추진 계획을 실천하여 모두가 행복한 청렴 인천교육 달성에..</dd>
										</dl>
									</a>
								</li>
							</ul>
							<a href="" class="btn_more" title="더보기">더보기</a>
						</div>
						<!-- //행사일정 -->
					</div>
					<!-- //게시판 -->

					<!-- 수련원 상담전화 -->
					<div class="m_call">
						<h3>수련원 상담전화</h3>
						<div class="m_call_txt">
							<p class="txt1">평일 : 08:30 ~ 17:30 <span>032-627-1194</span></p>
							<p class="txt2"><span>농협</span>216037-51-015561</p>
							<p class="txt3">예금주 : 인천교직원수련원</p>
						</div>
					</div>
					<!-- //수련원 상담전화 -->
					
				</div>
				<!-- //main_content -->

				<!-- 퀵메뉴 -->
				<div class="Quick_mn">
					<div class="Qmn_scroll">
						<div class="Qmn1">
							<h2>주변관광지</h2>
							<ul>
								<li><a href="#">무의도</a></li>
								<li><a href="#">용유도</a></li>
								<li><a href="#">영종도</a></li>
								<li><a href="#">신도/시도</a></li>
							</ul>
						</div>
						<div class="Qmn2">
							<h2>교육청 및<br>직속기관 바로가기</h2>
							<ul>
								<li><a href="#" class="dep">교육청</a>
									<ul>
										<li><a href="http://www.ice.go.kr" target="_blank" title="새창으로 열립니다">인천광역시교육청</a></li>
										<li><a href="http://nambu.ice.go.kr" target="_blank" title="새창으로 열립니다">남부교육지원청</a></li>
										<li><a href="http://bukbu.ice.go.kr" target="_blank" title="새창으로 열립니다">북부교육지원청</a></li>
										<li><a href="http://dongbu.ice.go.kr" target="_blank" title="새창으로 열립니다">동부교육지원청</a></li>
										<li><a href="http://seobu.ice.go.kr" target="_blank" title="새창으로 열립니다">서부교육지원청</a></li>
										<li><a href="http://ganghwa.ice.go.kr" target="_blank" title="새창으로 열립니다">강화교육지원청</a></li>
									</ul>
								</li>
								<li><a href="#" class="dep">직속기관</a>
									<ul>
										<li><a href="http://www.ienet.re.kr" target="_blank" title="새창으로 열립니다">교육과학연구원</a></li>
										<li><a href="http://www.ieti.or.kr" target="_blank" title="새창으로 열립니다">인천교육연수원</a></li>
										<li><a href="http://www.iecs.go.kr" target="_blank" title="새창으로 열립니다">학생교육문화회관</a></li>
										<li><a href="http://www.istc.go.kr" target="_blank" title="새창으로 열립니다">인천학생교육원</a></li>
										<li><a href="http://isptc.ice.go.kr" target="_blank" title="새창으로 열립니다">인천교직원수련원</a></li>
										<li><a href="http://www.ilec.go.kr" target="_blank" title="새창으로 열립니다">평생학습관</a></li>
										<li><a href="http://www.ipl.go.kr" target="_blank" title="새창으로 열립니다">북구도서관</a></li>
										<li><a href="http://www.ijlib.or.kr" target="_blank" title="새창으로 열립니다">중앙도서관</a></li>
										<li><a href="http://www.bpl.go.kr" target="_blank" title="새창으로 열립니다">부평도서관</a></li>
										<li><a href="http://www.ijuanlib.or.kr" target="_blank" title="새창으로 열립니다">주안도서관</a></li>
										<li><a href="http://www.ihl.kr/" target="_blank" title="새창으로 열립니다">화도진도서관</a></li>
										<li><a href="http://sgl.go.kr" target="_blank" title="새창으로 열립니다">서구도서관</a></li>
										<li><a href="http://www.gyl.go.kr" target="_blank" title="새창으로 열립니다">계양도서관</a></li>
										<li><a href="http://www.yslib.go.kr" target="_blank" title="새창으로 열립니다">연수도서관</a></li>
									</ul>
								</li>
							</ul>
						</div>
						<ul class="Quick_btn">
							<li><a href="#" id="QuickOpen"><span>퀵메뉴 열기</span></a></li>
							<li><a href="#" id="QuickClose"><span>퀵메뉴 닫기</span></a></li>
						</ul>
						
						
					</div>
				</div>
				<!-- //퀵메뉴 -->		
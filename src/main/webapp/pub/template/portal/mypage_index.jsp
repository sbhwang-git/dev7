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
        <link rel="stylesheet" href="/css/sch/template/portal/mypage.css" media="all"> <!-- 마이페이지 메인 css -->

        <!--[if lt IE 9]>
				<script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
				<script src="https://oss.maxcdn.com/libs/respond.js/1.3.0/respond.min.js"></script>
				<![endif]-->

        <!-- 공통파일 js -->
        <script src="/js/sch/template/portal/jquery.min.js"></script>
        <script src="/js/sch/template/portal/slick.min.js"></script> <!--하단 배너 슬라이드 -->
        <script src="/js/sch/template/portal/common.js"></script>
        <script src="/js/sch/template/portal/mypage.js"></script>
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

                <!-- 사용자정보 -->
                <div class="MC_user">

                  <div class="user_info">
                    <span class="user_img"><img src="/images/sch/template/portal/mypage/user_img_stu_f.png"
                        alt=""></span>
                    <div class="user_txt">
                      <p class="user_nm"><strong>홍길동</strong> 님</p>
                      <ul>
                        <li><span>소속학교</span>초원고등학교</li>
                        <li><span>학년·반</span>1학년 4반</li>
                        <li><span>최근 접속</span>2025-08-04 16:12</li>
                      </ul>
                    </div>
                  </div>

                  <div class="user_btn">
                    <a href="" class="go_schl"><span><i class="ri-home-5-line" aria-hidden="true"></i></span>학교 바로가기</a>
                    <a href="" class="go_info"><span><i class="ri-user-smile-line" aria-hidden="true"></i></span>나의 회원
                      정보</a>
                  </div>

                </div>
                <!-- //사용자정보 -->

                <!-- 우리 학교 일정 -->
                <div class="MC_sche">
                  <div class="sche_calendar">
                    <div class="cLdtop">
                      <a href=""><span class="hid"></span><i class="xi-arrow-left" aria-hidden="true"></i></a>
                      <span>2025.08</span>
                      <a href=""><span class="hid"></span><i class="xi-arrow-right" aria-hidden="true"></i></a>
                    </div>
                    <div class="cLd">
                      <table>
                        <caption>캘린더 : 일, 월, 화, 수, 목, 금, 토</caption>
                        <colgroup>
                          <col style="width: calc(100% / 7);" span="7">
                        </colgroup>
                        <thead>
                          <tr>
                            <!-- [P] 일요일에는 "sun" 토요일엔 "sat" 클래스 부여해주세요. -->
                            <th>일</th>
                            <th>월</th>
                            <th>화</th>
                            <th>수</th>
                            <th>목</th>
                            <th>금</th>
                            <th>토</th>
                          </tr>
                        </thead>
                        <tbody>
                          <tr>
                            <td>
                              <span></span>
                            </td>
                            <td>
                              <span></span>
                            </td>
                            <td>
                              <span></span>
                            </td>
                            <td>
                              <span>1</span>
                            </td>
                            <td>
                              <span>2</span>
                            </td>
                            <td>
                              <span>3</span>
                            </td>
                            <td class="sat">
                              <span>4</span>
                            </td>
                          </tr>
                          <tr>
                            <td class="sun">
                              <!-- [P] 빨간 배경의 이벤트엔 "event" 파란배경엔 "event" 클래스 부여해주세요. -->
                              <a href="" class="event">
                                <span>5</span>
                              </a>
                            </td>
                            <td>
                              <span>6</span>
                            </td>
                            <td>
                              <span>7</span>
                            </td>
                            <td>
                              <a href="" class="event">
                                <span>8</span>
                              </a>
                            </td>
                            <td>
                              <span>9</span>
                            </td>
                            <td>
                              <!-- [P] 오늘 날짜에 "today" 클래스 부여해주세요. -->
                              <a href="" class="today">
                                <span>10</span>
                              </a>
                            </td>
                            <td class="sat">
                              <span>11</span>
                            </td>
                          </tr>
                          <tr>
                            <td class="sun">
                              <span>12</span>
                            </td>
                            <td>
                              <span>13</span>
                            </td>
                            <td>
                              <span>14</span>
                            </td>
                            <td>
                              <a href="" class="event">
                                <span>15</span>
                              </a>
                            </td>
                            <td>
                              <span>16</span>
                            </td>
                            <td>
                              <span>17</span>
                            </td>
                            <td class="sat">
                              <span>18</span>
                            </td>
                          </tr>
                          <tr>
                            <td class="sun">
                              <span>19</span>
                            </td>
                            <td>
                              <a href="" class="event">
                                <span>20</span>
                              </a>
                            </td>
                            <td>
                              <span>21</span>
                            </td>
                            <td>
                              <span>22</span>
                            </td>
                            <td>
                              <span>23</span>
                            </td>
                            <td>
                              <span>24</span>
                            </td>
                            <td class="sat">
                              <span>25</span>
                            </td>
                          </tr>
                          <tr>
                            <td class="sun">
                              <span>26</span>
                            </td>
                            <td>
                              <span>27</span>
                            </td>
                            <td>
                              <span>28</span>
                            </td>
                            <td>
                              <span>29</span>
                            </td>
                            <td>
                              <span>30</span>
                            </td>
                            <td>
                              <span>31</span>
                            </td>
                            <td>
                              <span></span>
                            </td>
                          </tr>
                        </tbody>
                      </table>
                    </div>
                  </div>
                  <div class="sche_list">
                    <div class="tit_wrap">
                      <h2 class="heading"><img src="/images/sch/template/portal/mypage/calendar_icon.png" alt="">우리 학교
                        일정</h2>
                      <p class="today"><strong>Today</strong>2025.08.21(월요일)</p>
                    </div>

                    <div class="calLst">
                      <ul>
                        <li>
                          <span class="badge badge1">학교</span>
                          <p>초원고등학교 제 1차 코딩대회</p>
                          <span class="date">2025.08.21</span>
                        </li>
                        <li>
                          <span class="badge badge1">학교</span>
                          <p>디지털 리터러시(Digital Literacy) 교육 디지털 리터러시(Digital Literacy) 교육 디지털 리터러시(Digital Literacy) 교육
                          </p>
                          <span class="date">2025.08.21</span>
                        </li>
                        <li>
                          <span class="badge badge2">우리 반</span>
                          <p>상반기 도서신청 기간</p>
                          <span class="date">2025.08.21</span>
                        </li>
                        <li>
                          <span class="badge  badge2">우리 반</span>
                          <p>상반기 수행평가 일정 모음</p>
                          <span class="date">2025.08.21</span>
                        </li>
                        <li>
                          <span class="badge badge1">학교</span>
                          <p>초원고등학교 제 1차 코딩대회</p>
                          <span class="date">2025.08.21</span>
                        </li>
                        <li>
                          <span class="badge badge1">학교</span>
                          <p>디지털 리터러시(Digital Literacy) 교육 디지털 리터러시(Digital Literacy) 교육 디지털 리터러시(Digital Literacy) 교육
                          </p>
                          <span class="date">2025.08.21</span>
                        </li>
                      </ul>
                      <!-- 일정이 없을 경우 아래내용 보여주세요. -->
                      <div class="no_data" style="display: none;">
                        <p>일정이 존재하지 않습니다.</p>
                      </div>
                    </div>
                    <!-- <a href="" class="btn_more"><i class="xi-plus-min" aria-hidden="ture"></i><span class="hid">행사일정
                        더보기</span></a> -->
                  </div>
                </div>
                <!-- //우리 학교 일정 -->

              </div>
              <!-- //MC_wrap1 -->

              <!-- MC_wrap2 -->
              <div class="MC_wrap2">
                <div class="MC_apply">
                  <div class="tit_wrap">
                    <h2 class="heading"><img src="/images/sch/template/portal/mypage/apply_icon.png" alt="">나의 신청현황
                    </h2>

                    <div class="control">
                      <a href="" class="prev"><em class="hid">나의 신청현황 이전</em><i class="ri-arrow-left-line"
                          aria-hidden="true"></i></a>
                      <a href="" class="next"><em class="hid">나의 신청현황 다음</em><i class="ri-arrow-right-line"
                          aria-hidden="true"></i></a>
                      <!-- <a href="" class="stop"><em class="hid">나의 신청현황 정지</em><i class="xi-pause" aria-hidden="true"></i></a>
						<a href="" class="play"><em class="hid">나의 신청현황 재생</em><i class="xi-play" aria-hidden="true"></i></a> -->
                      <a href="" class="btn_more1"><i class="ri-add-line" aria-hidden="ture"></i><span
                          class="hid">더보기</span></a>
                    </div>
                  </div>

                  <div class="apply_list_wrap" id="applySlide">

                    <!-- 최근 작성 게시글 -->
                    <div class="apply_box yellow">
                      <div class="tit_wrap">
                        <h3>최근 작성 게시글</h3>
                        <a href="" class="btn_more2"><i class="ri-arrow-right-line" aria-hidden="ture"></i><span
                            class="hid">더보기</span></a>
                      </div>
                      <div class="apply_list">
                        <ul>
                          <li><a href="">우리반 봄소풍 이야기</a></li>
                          <li><a href="">체험학습 신청 전 궁금사항이 있습니다.</a></li>
                          <li><a href="">공모전 같이 참석할 사람있나요?</a></li>
                          <li><a href="">마이페이지 100% 활용하기</a></li>
                        </ul>
                      </div>
                    </div>
                    <!-- //최근 작성 게시글 -->

                    <!-- 즐겨찾는 게시판 -->
                    <div class="apply_box blue">
                      <div class="tit_wrap">
                        <h3>즐겨찾는 게시판</h3>
                        <a href="" class="btn_more2"><i class="ri-arrow-right-line" aria-hidden="ture"></i><span
                            class="hid">더보기</span></a>
                      </div>
                      <div class="apply_list">
                        <ul>
                          <li><a href="">사회참여형 체험학습</a></li>
                          <li><a href="">진주복합문화도서관 이름 공모합니다.</a></li>
                          <li><a href="">2025년 한글 아이좋아 포스터 그리기 대회</a></li>
                          <li><a href="">지속가능한 식생활 실천 손 그림 그리기 대회</a></li>
                        </ul>
                      </div>
                    </div>
                    <!-- //즐겨찾는 게시판 -->

                    <!-- 스크랩한 게시물 -->
                    <div class="apply_box purple">
                      <div class="tit_wrap">
                        <h3>스크랩한 게시물</h3>
                        <a href="" class="btn_more2"><i class="ri-arrow-right-line" aria-hidden="ture"></i><span
                            class="hid">더보기</span></a>
                      </div>
                      <div class="apply_list">
                        <ul>
                          <li><a href="">우리반 봄소풍 이야기</a></li>
                          <li><a href="">체험학습 신청 전 궁금사항이 있습니다.</a></li>
                          <li><a href="">공모전 같이 참석할 사람있나요?</a></li>
                          <li><a href="">마이페이지 100% 활용하기</a></li>
                        </ul>
                      </div>
                    </div>
                    <!-- //스크랩한 게시물 -->

                    <!-- 예약현황 -->
                    <div class="apply_box pink">
                      <div class="tit_wrap">
                        <h3>예약현황</h3>
                        <a href="" class="btn_more2"><i class="ri-arrow-right-line" aria-hidden="ture"></i><span
                            class="hid">더보기</span></a>
                      </div>
                      <div class="apply_list">
                        <a href="" class="reserve">
                          <span class="date">
                            <em><i class="ri-calendar-check-fill" aria-hidden="ture"></i>예약일자</em>
                            <em>2025-06-27</em>
                          </span>
                          <p class="tit">방과후 강당 배드민턴 코트</p>
                          <span class="state">예약 대기중</span>
                        </a>
                      </div>
                    </div>
                    <!-- //예약현황 -->

                    <!-- 최근 작성 게시글 -->
                    <div class="apply_box yellow">
                      <div class="tit_wrap">
                        <h3>최근 작성 게시글</h3>
                        <a href="" class="btn_more2"><i class="ri-arrow-right-line" aria-hidden="ture"></i><span
                            class="hid">더보기</span></a>
                      </div>
                      <div class="apply_list">
                        <ul>
                          <li><a href="">우리반 봄소풍 이야기</a></li>
                          <li><a href="">체험학습 신청 전 궁금사항이 있습니다.</a></li>
                          <li><a href="">공모전 같이 참석할 사람있나요?</a></li>
                          <li><a href="">마이페이지 100% 활용하기</a></li>
                        </ul>
                      </div>
                    </div>
                    <!-- //최근 작성 게시글 -->

                    <!-- 즐겨찾는 게시판 -->
                    <div class="apply_box blue">
                      <div class="tit_wrap">
                        <h3>즐겨찾는 게시판</h3>
                        <a href="" class="btn_more2"><i class="ri-arrow-right-line" aria-hidden="ture"></i><span
                            class="hid">더보기</span></a>
                      </div>
                      <div class="apply_list">
                        <ul>
                          <li><a href="">사회참여형 체험학습</a></li>
                          <li><a href="">진주복합문화도서관 이름 공모합니다.</a></li>
                          <li><a href="">2025년 한글 아이좋아 포스터 그리기 대회</a></li>
                          <li><a href="">지속가능한 식생활 실천 손 그림 그리기 대회</a></li>
                        </ul>
                      </div>
                    </div>
                    <!-- //즐겨찾는 게시판 -->

                  </div>

                </div>
              </div>
              <!-- //MC_wrap2 -->

              <!-- MC_wrap3 -->
              <div class="MC_wrap3">

                <!-- 공지사항 -->
                <div class="MC_notice">
                  <div class="tit_wrap">
                    <h2 class="heading"><img src="/images/sch/template/portal/mypage/notice_icon.png" alt="">공지사항</h2>

                    <a href="" class="btn_more1"><i class="ri-add-line" aria-hidden="ture"></i><span
                        class="hid">더보기</span></a>
                  </div>

                  <!-- notice_list -->
                  <div class="notice_list">
                    <ul>
                      <li>
                        <a href="">
                          <span class="badge badge1 ">공지</span>
                          <p>마이페이지 오픈 안내</p>
                          <span class="date">2025.08.21</span>
                        </a>
                      </li>
                      <li>
                        <a href="">
                          <span class="badge badge2 ">NEW</span>
                          <p>시설 신청시 필수사항 안내 시설 신청시 필수사항 안내 시설 신청시 필수사항 안내 시설 신청시 필수사항 안내</p>
                          <span class="date">2025.08.21</span>
                        </a>
                      </li>
                      <li>
                        <a href="">
                          <p>상반기 학교폭력 예방 교육을 실시합니다.</p>
                          <span class="date">2025.08.21</span>
                        </a>
                      </li>
                    </ul>
                  </div>
                  <!-- //notice_list -->

                </div>
                <!-- //공지사항 -->

                <!-- 추천북마크 -->
                <div class="MC_bookmark">
                  <div class="tit_wrap">
                    <h2 class="heading"><img src="/images/sch/template/portal/mypage/bookmark_icon.png" alt="">추천북마크
                    </h2>

                    <a href="" class="btn_more1"><i class="ri-add-line" aria-hidden="ture"></i><span
                        class="hid">더보기</span></a>
                  </div>

                  <!-- bookmark_list -->
                  <div class="bookmark_list">
                    <ul>
                      <li>
                        <a href=""><img src="/images/sch/template/portal/mypage/bookmark_01.png" alt=""></a>
                      </li>
                      <li>
                        <a href=""><img src="/images/sch/template/portal/mypage/bookmark_02.png" alt=""></a>
                      </li>
                      <li>
                        <a href=""><img src="/images/sch/template/portal/mypage/bookmark_03.png" alt=""></a>
                      </li>
                      <li>
                        <a href=""><img src="/images/sch/template/portal/mypage/bookmark_04.png" alt=""></a>
                      </li>
                      <li>
                        <a href=""><img src="/images/sch/template/portal/mypage/bookmark_05.png" alt=""></a>
                      </li>
                      <li>
                        <a href=""><img src="/images/sch/template/portal/mypage/bookmark_06.png" alt=""></a>
                      </li>
                    </ul>
                  </div>
                  <!-- //bookmark_list -->

                </div>
                <!-- //추천북마크 -->

              </div>
              <!-- //MC_wrap3 -->

            </div>
            <!-- //container -->

          </div>
          <!-- //sub_container -->

          <c:import url="footer.jsp"></c:import>

        </div>
      </body>

      </html>
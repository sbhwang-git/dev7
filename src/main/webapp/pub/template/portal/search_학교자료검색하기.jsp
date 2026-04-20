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
                    <li><a href="">통합검색</a></li>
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
                    <li><a href="" class="active">학교자료 검색</a></li>
                  </ul>
                </div>
                <!-- //왼쪽메뉴 -->

                <!-- 검색결과 콘텐츠 -->
                <div class="srch_contents">

                  <!-- 학교자료 검색하기 -->
                  <div class="srch_school">
                    <p class="school_tit">학교자료 검색하기</p>
                    <div class="school_form">
                      <label for="sch_srch">학교선택</label>
                      <input type="text" id="sch_srch" name="sch_srch" value="마산중앙초등학교">
                      <button class="sch_srch_btn">검색</button>
                    </div>
                  </div>
                  <!-- //학교자료 검색하기 -->

                  <!-- srch_total -->
                  <div class="srch_result_box total">
                    <p class="total_num"><strong>“00학교”</strong>에서 검색된 자료는 총 <strong>14</strong>건 입니다.</p>
                    <div class="total_index">
                      <div class="srch_tit_wrap">
                        <h2 class="srch_heading">통합검색 <span>(총 <em>14</em>건)</span></h2>
                      </div>

                      <ul class="result_list1_1">
                        <li>
                          <a href="">메뉴검색(1)</a>
                        </li>
                        <li>
                          <a href="">게시판(8)</a>
                        </li>
                        <li>
                          <a href="">웹페이지(2)</a>
                        </li>
                        <li>
                          <a href="">첨부문서(3)</a>
                        </li>
                      </ul>
                    </div>
                  </div>
                  <!-- //srch_total -->

                  <!-- 메뉴검색 -->
                  <div class="srch_result_box">
                    <div class="srch_tit_wrap">
                      <h2 class="srch_heading">메뉴검색 <span>(총 <em>1</em>건)</span></h2>
                      <a href="" class="srch_btn_more"><span class="hid">메뉴검색 더보기</span><i class="ri-add-line"
                          aria-hidden="true"></i></a>
                    </div>

                    <ul class="result_list1_3">
                      <li>
                        <a href="">[창원시_마산중앙초등학교] > <span class="keyword">급식</span>소식 > 이달의 식단</a>
                      </li>
                    </ul>
                  </div>
                  <!-- //메뉴검색 -->

                  <!-- 게시판 -->
                  <div class="srch_result_box">
                    <div class="srch_tit_wrap">
                      <h2 class="srch_heading">게시판 <span>(총 <em>8</em>건)</span></h2>
                      <a href="" class="srch_btn_more"><span class="hid">게시판 더보기</span><i class="ri-add-line"
                          aria-hidden="true"></i></a>
                    </div>

                    <ul class="result_list2">
                      <li>
                        <dl>
                          <dt>
                            <a href="">2025년 9월 학교<span class="keyword">급식</span>납품업체 안내</a>
                          </dt>
                          <dd>
                            <p class="txt">정보공개/민원/학교폭력예방 학교폭력 예방 및 대책 운영계획 연1회 계획수립 후 즉시 홈페이지 정보공개/민원/학교폭력예방
                              정보공개/민원/학교회계현황 학교회계 예·결산서 연2회 확정 후 즉시 홈페이지 정보공개/민원/학교회계현황 정보공개/민원/학교발전기금 학교발전기금 운용계획 및
                              집행내역 반기별 확정 후 즉시 홈페이지 정보공개/민원/학교발전기금 정보공개/민원/학교운영위원회 학교운영위원회 회의록 수시 회의 후 10일 이내 홈페이지
                              정보공개/민원/학교운영위원회 정보공개/민원/학교평가 자체평가 결과 연1회 결과 확정 후 즉시 홈페이지 정보공개/민원/학교평가</p>
                            <p class="location">
                              <em><i class="ri-home-4-fill" aria-hidden="true"></i> [마산중앙초등학교]</em>
                              <span>정보공개/민원</span>
                            </p>
                          </dd>
                        </dl>
                      </li>
                      <li>
                        <dl>
                          <dt>
                            <a href="">2025년 9월 학교<span class="keyword">급식</span>납품업체 안내</a>
                          </dt>
                          <dd>
                            <p class="txt">정보공개/민원/학교폭력예방 학교폭력 예방 및 대책 운영계획 연1회 계획수립 후 즉시 홈페이지 정보공개/민원/학교폭력예방
                              정보공개/민원/학교회계현황 학교회계 예·결산서 연2회 확정 후 즉시 홈페이지 정보공개/민원/학교회계현황 정보공개/민원/학교발전기금 학교발전기금 운용계획 및
                              집행내역 반기별 확정 후 즉시 홈페이지 정보공개/민원/학교발전기금 정보공개/민원/학교운영위원회 학교운영위원회 회의록 수시 회의 후 10일 이내 홈페이지
                              정보공개/민원/학교운영위원회 정보공개/민원/학교평가 자체평가 결과 연1회 결과 확정 후 즉시 홈페이지 정보공개/민원/학교평가</p>
                            <p class="location">
                              <em><i class="ri-home-4-fill" aria-hidden="true"></i> [마산중앙초등학교]</em>
                              <span>정보공개/민원</span>
                            </p>
                          </dd>
                        </dl>
                      </li>
                      <li>
                        <dl>
                          <dt>
                            <a href="">2025년 7월 22일 메뉴 변경 안내</a>
                          </dt>
                          <dd>
                            <p class="txt">2025년 7월22일 메뉴 변경 안내입니다.<br><span class="keyword">급식</span>메뉴 블랙사파이어의 수급이
                              불가하여 샤인머스캣으로 대체되어 <span class="keyword">급식</span>됨을 안내드립니다.
                            </p>
                            <p class="location">
                              <em><i class="ri-home-4-fill" aria-hidden="true"></i> [마산중앙초등학교]</em>
                              <span>정보공개/민원</span>
                            </p>
                          </dd>
                        </dl>
                      </li>
                    </ul>
                  </div>
                  <!-- //게시판 -->

                  <!-- 웹페이지 -->
                  <div class="srch_result_box">
                    <div class="srch_tit_wrap">
                      <h2 class="srch_heading">웹페이지 <span>(총 <em>2</em>건)</span></h2>
                      <a href="" class="srch_btn_more"><span class="hid">웹페이지 더보기</span><i class="ri-add-line"
                          aria-hidden="true"></i></a>
                    </div>

                    <ul class="result_list2">
                      <li>
                        <dl>
                          <dt>
                            <a href="">사전공개대상공표목록</a>
                          </dt>
                          <dd>
                            <p class="txt">정보공개/민원/학교폭력예방 학교폭력 예방 및 대책 운영계획 연1회 계획수립 후 즉시 홈페이지 정보공개/민원/학교폭력예방
                              정보공개/민원/학교회계현황 학교회계 예·결산서 연2회 확정 후 즉시 홈페이지 정보공개/민원/학교회계현황 정보공개/민원/학교발전기금 학교발전기금 운용계획 및
                              집행내역 반기별 확정 후 즉시 홈페이지 정보공개/민원/학교발전기금 정보공개/민원/학교운영위원회 학교운영위원회 회의록 수시 회의 후 10일 이내 홈페이지
                              정보공개/민원/학교운영위원회 정보공개/민원/학교평가 자체평가 결과 연1회 결과 확정 후 즉시 홈페이지 정보공개/민원/학교평가</p>
                            <p class="location">
                              <em><i class="ri-home-4-fill" aria-hidden="true"></i> [마산중앙초등학교]</em>
                              <span>정보공개/민원</span>
                            </p>
                          </dd>
                        </dl>
                      </li>
                      <li>
                        <dl>
                          <dt>
                            <a href="">사전공개대상공표목록</a>
                          </dt>
                          <dd>
                            <p class="txt">정보공개/민원/학교폭력예방 학교폭력 예방 및 대책 운영계획 연1회 계획수립 후 즉시 홈페이지 정보공개/민원/학교폭력예방
                              정보공개/민원/학교회계현황 학교회계 예·결산서 연2회 확정 후 즉시 홈페이지 정보공개/민원/학교회계현황 정보공개/민원/학교발전기금 학교발전기금 운용계획 및
                              집행내역 반기별 확정 후 즉시 홈페이지 정보공개/민원/학교발전기금 정보공개/민원/학교운영위원회 학교운영위원회 회의록 수시 회의 후 10일 이내 홈페이지
                              정보공개/민원/학교운영위원회 정보공개/민원/학교평가 자체평가 결과 연1회 결과 확정 후 즉시 홈페이지 정보공개/민원/학교평가</p>
                            <p class="location">
                              <em><i class="ri-home-4-fill" aria-hidden="true"></i> [마산중앙초등학교]</em>
                              <span>정보공개/민원</span>
                            </p>
                          </dd>
                        </dl>
                      </li>
                    </ul>
                  </div>
                  <!-- //웹페이지 -->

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
                            <a href="">교육공무직원(조리실무사) 대체 인력 채용 계획 공고</a>
                          </dt>
                          <dd>
                            <p class="txt">및 담당업무 가. 채용분야 직 종 인 원 근로계약기간 근무장소 조리실무사 (대체인력) 1명 2025. 5. 7. ~ 2025. 7. 22.
                              마산중앙초등학교 <span class="keyword">급식</span>소 나. 담당업무 직종 담당업무 조리실무사 (대체인력) <span
                                class="keyword">급식</span>품의 위생적인 조리 및 배식 활동 <span class="keyword">급식</span>실 내·외부 청소 및
                              소독 <span class="keyword">급식</span>시설·설비 및
                            </p>
                            <a href="" class="file">
                              <span>2025년 9월 2주간(2025. 9. 8.~2025. 9. 14.) 주간업무계획(게시).pdf</span>
                              <i class="ri-download-line" aria-hidden="true"></i>
                            </a>
                            <p class="location">
                              <em><i class="ri-home-4-fill" aria-hidden="true"></i> [마산중앙초등학교]</em>
                              <span>정보공개/민원</span>
                            </p>
                          </dd>
                        </dl>
                      </li>
                      <li>
                        <dl>
                          <dt>
                            <a href="">운영위원회 규정 개정(안) 전문을 제공합니다</a>
                          </dt>
                          <dd>
                            <p class="txt">따른 공모 교장의 공모방법, 임용, 평가 등에 관한 사항 7.「교육공무원법」제31조제2항에 따른 초빙교사의 추천에 관한 사항 8.
                              학교<span class="keyword">급식</span>에 관한 사항 9. 학교운동부의 구성·운영에 관한 사항 10. 학교운영에 대한 제안 및 건의사항 11.
                              학생지도를 위한 지도 사항 12. 교복 및
                              체육복의..</p>
                            <a href="" class="file">
                              <span>2025년 9월 2주(9. 8.~9. 12.)주간업무 계획(전체 1.).pdf</span>
                              <i class="ri-download-line" aria-hidden="true"></i>
                            </a>
                            <p class="location">
                              <em><i class="ri-home-4-fill" aria-hidden="true"></i> [의령교육지[마산중앙초등학교] 정보공개/민원원청]</em>
                              <span>학교지원</span>
                              <span>주요업무계획</span>
                            </p>
                          </dd>
                        </dl>
                      </li>
                      <li>
                        <dl>
                          <dt>
                            <a href="">영양사 채용 안내</a>
                          </dt>
                          <dd>
                            <p class="txt">담당업무 가. 채용분야 채용분야 인원 근무처 영양사 대체인력 1명 마산중앙초등학교 (경남 창원시 마산회원구 팔용로 280) 나. 담당업무
                              ○ <span class="keyword">급식</span> 업무 총괄 ○ 식품영양정보의 제공 및 영양·식생활 상담 ○ 중식.간식 검수·검식 및 배식관리, 조리
                              총괄 ○ <span class="keyword">급식</span>소(조리장,식당 등)...</p>
                            <a href="" class="file">
                              <span>2025년 9월 둘째주 주간업무계획서-2025.8.11.(월)~2025.8.16.(토).pdf</span>
                              <i class="ri-download-line" aria-hidden="true"></i>
                            </a>
                            <p class="location">
                              <em><i class="ri-home-4-fill" aria-hidden="true"></i> [마산중앙초등학교]</em>
                              <span>정보공개/민원</span>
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
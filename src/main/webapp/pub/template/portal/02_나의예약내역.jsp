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
        <link rel="stylesheet" href="/css/sch/template/portal/sub.css" media="all"> <!-- 서브 css -->

        <!--[if lt IE 9]>
				<script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
				<script src="https://oss.maxcdn.com/libs/respond.js/1.3.0/respond.min.js"></script>
				<![endif]-->

        <!-- 공통파일 js -->
        <script src="/js/sch/template/portal/jquery.min.js"></script>
        <script src="/js/sch/template/portal/slick.min.js"></script> <!--하단 배너 슬라이드 -->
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

          <c:import url="header.jsp"></c:import>

          <!-- sub_container -->
          <div id="sub_container">

            <!-- container -->
            <div class="container">

              <!-- 왼쪽영역 -->
              <c:import url="left.jsp"></c:import>

              <!-- 오른쪽 영역 -->
              <div id="sub_content">

                <!-- 상단 1차 탭 영역 -->
                <c:import url="tab.jsp"></c:import>

                <!-- 상단 2차 탭 영역 -->
                <ul class="tab_list">
                  <li class="on"><a href="#">견학/체험</a></li>
                  <li><a href="#">시설대관</a></li>
                  <li><a href="#">공연</a></li>
                  <li><a href="#">교구대여</a></li>
                  <li><a href="#">교육/연수</a></li>
                  <li><a href="#">종합복지관 객실</a></li>
                  <li><a href="#">가야산독서당정글북</a></li>
                  <li><a href="#">학생교육원남해분원</a></li>
                  <li><a href="#">미숭산교직원휴양원</a></li>
                </ul>
                <!-- //상단 2차 탭 영역 -->

                <!-- 콘텐츠 내용 영역 -->
                <div class="content_wrap">

                  <!-- 검색영역 -->
                  <div class="portal_brd_srch">
                    <form action="#" method="get">
                      <fieldset>
                        <legend class="hid">게시판 검색영역</legend>
                        <select class="w1" name="" id="" title="게시물 보기 개수 선택">
                          <option value="">10개씩 보기</option>
                          <option value="">20개씩 보기</option>
                        </select>
                        <select class="w2" name="" id="" title="검색조건 선택">
                          <option value="">전체</option>
                          <option value="">기관명</option>
                        </select>
                        <input class="w3" type="text" id="brd_srch" name="brd_srch" value="" title="검색어 입력"
                          placeholder="검색어를 입력하세요">
                        <button type="submit" title="검색">검색<i class="ri-search-line" aria-hidden="true"></i></button>
                      </fieldset>
                    </form>
                  </div>
                  <!-- //검색영역 -->

                  <div class="portal_info_txt">
                    해당 예약을 클릭하시면 통합예약 홈페이지(새 창)로 이동합니다. 예약 취소는 통합예약 홈페이지에서만 가능합니다.
                  </div>

                  <!-- brd_top -->
                  <div class="portal_brd_top">
                    <ul class="brd_total">
                      <li>전체게시글 <span><strong>5</strong>건</span></li>
                      <li>현재 페이지 <span><strong>1</strong>/1</span></li>
                    </ul>

                    <!-- <div class="brd_topbtns">
                      <a href="#" class="btn_allDel">전체삭제</a>
                    </div> -->
                  </div>
                  <!-- //brd_top -->

                  <!-- tbl_st -->
                  <div class="tbl_list tbl_st"> <!-- 리스트 화면일 경우 tbl_list 클래스 추가 -->
                    <table>
                      <colgroup>
                        <col style="width: 7%;">
                        <col style="width: 17%;">
                        <col style="width: 18%;">
                        <col>
                        <col style="width: 12%;">
                        <col style="width: 12%;">
                      </colgroup>
                      <thead>
                        <tr>
                          <th>순번</th>
                          <th>예약번호</th>
                          <th>기관명</th>
                          <th>체험명</th>
                          <th>신청일자</th>
                          <th>예약상태</th>
                        </tr>
                      </thead>
                      <tbody>
                        <tr>
                          <td class="modNone">13</td>
                          <td>
                            <em class="mTit">예약번호</em>
                            <a href="" target="_blank" title="새창 열기" class="reser_num">202508071314</a>
                          </td>
                          <td>
                            <em class="mTit">기관명</em>
                            양산수학체험센터
                          </td>
                          <td class="bbs_tit">
                            <em class="mTit">체험명</em>
                            미래교육을 위한 고등학생 산업수학 캠프
                          </td>
                          <td>
                            <em class="mTit">신청일자</em>
                            2025.08.07
                          </td>
                          <td>
                            <em class="mTit">예약상태</em>
                            완료
                          </td>
                        </tr>
                        <tr>
                          <td class="modNone">12</td>
                          <td>
                            <em class="mTit">예약번호</em>
                            <a href="" target="_blank" title="새창 열기" class="reser_num">202508071289</a>
                          </td>
                          <td>
                            <em class="mTit">기관명</em>
                            진로교육원
                          </td>
                          <td class="bbs_tit">
                            <em class="mTit">체험명</em>
                            건강안전 - 범인의 지문을 찾아라 - 오전
                          </td>
                          <td>
                            <em class="mTit">신청일자</em>
                            2025.08.07
                          </td>
                          <td>
                            <em class="mTit">예약상태</em>
                            완료
                          </td>
                        </tr>
                        <tr>
                          <td class="modNone">11</td>
                          <td>
                            <em class="mTit">예약번호</em>
                            <a href="" target="_blank" title="새창 열기" class="reser_num">202508010440</a>
                          </td>
                          <td>
                            <em class="mTit">기관명</em>
                            밀양수학체험센터
                          </td>
                          <td class="bbs_tit">
                            <em class="mTit">체험명</em>
                            학교체험수학프로그램
                          </td>
                          <td>
                            <em class="mTit">신청일자</em>
                            2025.08.01
                          </td>
                          <td>
                            <em class="mTit">예약상태</em>
                            신청
                          </td>
                        </tr>
                        <tr>
                          <td class="modNone">10</td>
                          <td>
                            <em class="mTit">예약번호</em>
                            <a href="" target="_blank" title="새창 열기" class="reser_num">202508010420</a>
                          </td>
                          <td>
                            <em class="mTit">기관명</em>
                            거창수학체험센터
                          </td>
                          <td class="bbs_tit">
                            <em class="mTit">체험명</em>
                            202025. 학교SW체험프로그램
                          </td>
                          <td>
                            <em class="mTit">신청일자</em>
                            2025.07.31
                          </td>
                          <td>
                            <em class="mTit">예약상태</em>
                            취소
                          </td>
                        </tr>
                        <tr>
                          <td class="modNone">09</td>
                          <td>
                            <em class="mTit">예약번호</em>
                            <a href="" target="_blank" title="새창 열기" class="reser_num">202507310299</a>
                          </td>
                          <td>
                            <em class="mTit">기관명</em>
                            예술교육원해봄
                          </td>
                          <td class="bbs_tit">
                            <em class="mTit">체험명</em>
                            해봄 악기도서관관람
                          </td>
                          <td>
                            <em class="mTit">신청일자</em>
                            2025.07.31
                          </td>
                          <td>
                            <em class="mTit">예약상태</em>
                            신청
                          </td>
                        </tr>
                        <tr>
                          <td class="modNone">08</td>
                          <td>
                            <em class="mTit">예약번호</em>
                            <a href="" target="_blank" title="새창 열기" class="reser_num">202508071314</a>
                          </td>
                          <td>
                            <em class="mTit">기관명</em>
                            양산수학체험센터
                          </td>
                          <td class="bbs_tit">
                            <em class="mTit">체험명</em>
                            미래교육을 위한 고등학생 산업수학 캠프
                          </td>
                          <td>
                            <em class="mTit">신청일자</em>
                            2025.07.31
                          </td>
                          <td>
                            <em class="mTit">예약상태</em>
                            완료
                          </td>
                        </tr>
                        <tr>
                          <td class="modNone">07</td>
                          <td>
                            <em class="mTit">예약번호</em>
                            <a href="" target="_blank" title="새창 열기" class="reser_num">202508071289</a>
                          </td>
                          <td>
                            <em class="mTit">기관명</em>
                            진로교육원
                          </td>
                          <td class="bbs_tit">
                            <em class="mTit">체험명</em>
                            건강안전 - 범인의 지문을 찾아라 - 오전
                          </td>
                          <td>
                            <em class="mTit">신청일자</em>
                            2025.07.31
                          </td>
                          <td>
                            <em class="mTit">예약상태</em>
                            완료
                          </td>
                        </tr>
                        <tr>
                          <td class="modNone">06</td>
                          <td>
                            <em class="mTit">예약번호</em>
                            <a href="" target="_blank" title="새창 열기" class="reser_num">202508010440</a>
                          </td>
                          <td>
                            <em class="mTit">기관명</em>
                            밀양수학체험센터
                          </td>
                          <td class="bbs_tit">
                            <em class="mTit">체험명</em>
                            학교체험수학프로그램
                          </td>
                          <td>
                            <em class="mTit">신청일자</em>
                            2025.07.31
                          </td>
                          <td>
                            <em class="mTit">예약상태</em>
                            신청
                          </td>
                        </tr>
                        <tr>
                          <td class="modNone">05</td>
                          <td>
                            <em class="mTit">예약번호</em>
                            <a href="" target="_blank" title="새창 열기" class="reser_num">202508010420</a>
                          </td>
                          <td>
                            <em class="mTit">기관명</em>
                            거창수학체험센터
                          </td>
                          <td class="bbs_tit">
                            <em class="mTit">체험명</em>
                            2025. 학교SW체험프로그램
                          </td>
                          <td>
                            <em class="mTit">신청일자</em>
                            2025.07.31
                          </td>
                          <td>
                            <em class="mTit">예약상태</em>
                            취소
                          </td>
                        </tr>
                        <tr>
                          <td class="modNone">04</td>
                          <td>
                            <em class="mTit">예약번호</em>
                            <a href="" target="_blank" title="새창 열기" class="reser_num">202507310299</a>
                          </td>
                          <td>
                            <em class="mTit">기관명</em>
                            예술교육원해봄
                          </td>
                          <td class="bbs_tit">
                            <em class="mTit">체험명</em>
                            해봄 악기도서관관람
                          </td>
                          <td>
                            <em class="mTit">신청일자</em>
                            2025.07.31
                          </td>
                          <td>
                            <em class="mTit">예약상태</em>
                            신청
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
                <!-- //콘텐츠 내용 영역 -->

              </div>
              <!-- //오른쪽 영역 -->

            </div>
            <!-- // container -->

          </div>
          <!-- // sub_container -->

          <c:import url="footer.jsp"></c:import>

        </div>
      </body>

      </html>
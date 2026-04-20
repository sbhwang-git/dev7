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
                  <li><a href="#">학교누리집</a></li>
                  <li class="on"><a href="#">행정누리집</a></li>
                </ul>
                <!-- //상단 2차 탭 영역 -->

                <!-- 콘텐츠 내용 영역 -->
                <div class="content_wrap">

                  <!-- brd_top -->
                  <div class="portal_brd_top">
                    <ul class="brd_total">
                      <li>전체게시글 <span><strong>5</strong>건</span></li>
                      <li>현재 페이지 <span><strong>1</strong>/1</span></li>
                    </ul>

                    <div class="brd_topbtns">
                      <a href="#" class="btn_allDel">전체삭제</a>
                    </div>
                  </div>
                  <!-- //brd_top -->

                  <!-- scrap_list -->
                  <div class="portal_scrap_list">
                    <ul>

                      <li>
                        <div class="portal_scrap_box">
                          <div class="contents">
                            <span class="icon"><img src="/images/sch/template/portal/sub/scrap_icon.png" alt=""></span>
                            <div class="txts">
                              <span class="date"><em>2025-08-11</em><em>14:30</em></span>
                              <p class="tit"><span>[경남교육미디어센터]</span>2024. 경남교육영상공모대회 (대상) - 시소 2024. 경남교육영상공모대회 (대상) -
                                시소 2024. 경남교육영상공모대회 (대상) - 시소</p>
                              <ul class="index">
                                <li><span>영상공모수상작</span></li>
                                <li><span>학생작품</span></li>
                              </ul>
                            </div>
                          </div>

                          <div class="btns">
                            <a href="#" class="portal_btn1 portal_blue">바로가기<i class="ri-arrow-right-line"
                                aria-hidden="true"></i></a>
                            <a href="#" class="portal_btn1 portal_red">삭제하기<i class="ri-delete-bin-line"
                                aria-hidden="true"></i></a>
                          </div>
                        </div>
                      </li>

                      <li>
                        <div class="portal_scrap_box">
                          <div class="contents">
                            <span class="icon"><img src="/images/sch/template/portal/sub/scrap_icon.png" alt=""></span>
                            <div class="txts">
                              <span class="date"><em>2025-08-11</em><em>14:30</em></span>
                              <p class="tit"><span>[경남교육미디어센터]</span>2024. 경남교육영상공모대회 (대상) - 시소</p>
                              <ul class="index">
                                <li><span>운영 프로그램</span></li>
                                <li><span>학교단위 프로그램</span></li>
                                <li><span>학교SW체험프로그램</span></li>
                              </ul>
                            </div>
                          </div>

                          <div class="btns">
                            <a href="#" class="portal_btn1 portal_blue">바로가기<i class="ri-arrow-right-line"
                                aria-hidden="true"></i></a>
                            <a href="#" class="portal_btn1 portal_red">삭제하기<i class="ri-delete-bin-line"
                                aria-hidden="true"></i></a>
                          </div>
                        </div>
                      </li>

                      <li>
                        <div class="portal_scrap_box">
                          <div class="contents">
                            <span class="icon"><img src="/images/sch/template/portal/sub/scrap_icon.png" alt=""></span>
                            <div class="txts">
                              <span class="date"><em>2025-08-11</em><em>14:30</em></span>
                              <p class="tit"><span>[경남교육미디어센터]</span>2024. 경남교육영상공모대회 (대상) - 시소 2024. 경남교육영상공모대회 (대상) -
                                시소 2024. 경남교육영상공모대회 (대상) - 시소</p>
                              <ul class="index">
                                <li><span>영상공모수상작</span></li>
                                <li><span>학생작품</span></li>
                              </ul>
                            </div>
                          </div>

                          <div class="btns">
                            <a href="#" class="portal_btn1 portal_blue">바로가기<i class="ri-arrow-right-line"
                                aria-hidden="true"></i></a>
                            <a href="#" class="portal_btn1 portal_red">삭제하기<i class="ri-delete-bin-line"
                                aria-hidden="true"></i></a>
                          </div>
                        </div>
                      </li>

                      <li>
                        <div class="portal_scrap_box">
                          <div class="contents">
                            <span class="icon"><img src="/images/sch/template/portal/sub/scrap_icon.png" alt=""></span>
                            <div class="txts">
                              <span class="date"><em>2025-08-11</em><em>14:30</em></span>
                              <p class="tit"><span>[경남교육미디어센터]</span>2024. 경남교육영상공모대회 (대상) - 시소 2024. 경남교육영상공모대회 (대상) -
                                시소 2024. 경남교육영상공모대회 (대상) - 시소</p>
                              <ul class="index">
                                <li><span>영상공모수상작</span></li>
                                <li><span>학생작품</span></li>
                              </ul>
                            </div>
                          </div>

                          <div class="btns">
                            <a href="#" class="portal_btn1 portal_blue">바로가기<i class="ri-arrow-right-line"
                                aria-hidden="true"></i></a>
                            <a href="#" class="portal_btn1 portal_red">삭제하기<i class="ri-delete-bin-line"
                                aria-hidden="true"></i></a>
                          </div>
                        </div>
                      </li>
                    </ul>
                  </div>
                  <!-- //scrap_list -->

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
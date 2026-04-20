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

                <!-- 콘텐츠 내용 영역 -->
                <div class="content_wrap">

                  <!-- tbl_st -->
                  <div class="tbl_st scroll_gr"> <!-- 테이블 가로 스크롤 넣을시 scroll_gr 클래스 추가 -->
                    <table>
                      <colgroup>
                        <col style="width: 15%;">
                        <col>
                      </colgroup>
                      <tbody>
                        <tr>
                          <th>성명</th>
                          <td class="al">홍길동</td>
                        </tr>
                        <tr>
                          <th>학교정보</th>
                          <td class="al">초원고등학교</td>
                        </tr>
                        <tr>
                          <th>학년정보</th>
                          <td class="al">1학년 3반 16번</td>
                        </tr>
                        <tr>
                          <th>회원타입</th>
                          <td class="al">학부모</td>
                        </tr>
                        <tr>
                          <th>아이디</th>
                          <td class="al">hong0801</td>
                        </tr>
                        <tr>
                          <th rowspan="3">자녀정보</th>
                          <td class="al">초원고등학교 1학년 3반 16번 홍길동</td><!-- 이미 등록된 자녀 정도 -->
                        </tr>
                        <tr>
                          <td class="al">초원유치원 햇님반 이초롱</td><!-- 이미 등록된 자녀 정도 -->
                        </tr>
                        <tr>
                          <td class="al">
                            <!-- portal_forms_wrap -->
                            <div class="portal_forms_wrap">
                              <a href="" class="portal_btn2 portal_grayfill">자녀추가</a>
                              <p class="portal_info_txt2">자녀(학생)가 학교홈페이지에 가입되어 있어야 하고, 학년/반 정보가 일치하여야 ‘자녀 정보 확인’이 가능합니다.
                              </p>

                              <!-- portal_forms_line -->
                              <div class="portal_forms_line">
                                <select name="" id="" class="portal_form_sel w_01" title="">
                                  <option value="">선택</option>
                                </select>
                                <select name="" id="" class="portal_form_sel w_02" title="">
                                  <option value="">선택</option>
                                </select>
                                <span class="input_01">
                                  <label for="child_nm">성명</label>
                                  <input type="text" id="child_nm" value="홍길동" class="portal_form_input w_02">
                                </span>
                                <span class="form_btns">
                                  <a href="" class="portal_btn2 portal_blue">수정</a>
                                  <a href="" class="portal_btn2 portal_red">삭제</a>
                                </span>
                              </div>
                              <!-- //portal_forms_line -->

                              <!-- portal_forms_line -->
                              <div class="portal_forms_line">
                                <select name="" id="" class="portal_form_sel w_01" title="">
                                  <option value="">선택</option>
                                </select>
                                <select name="" id="" class="portal_form_sel w_02" title="">
                                  <option value="">선택</option>
                                </select>
                                <span class="input_01">
                                  <label for="child_nm">성명</label>
                                  <input type="text" id="child_nm" placeholder="예시) 홍길동" class="portal_form_input w_02">
                                </span>
                                <span class="form_btns">
                                  <a href="" class="portal_btn2 portal_blue">자녀정보 확인</a>
                                  <a href="" class="portal_btn2 portal_red">삭제</a>
                                </span>
                              </div>
                              <!-- //portal_forms_line -->

                            </div>
                            <!-- //portal_form_wrap -->
                          </td>
                        </tr>
                        <tr>
                          <th>소속 학교<br>홈페이지</th>
                          <td class="al">
                            <!-- portal_forms_line -->
                            <div class="portal_forms_line">
                              <select name="" id="" class="portal_form_sel w_01" title="">
                                <option value="">선택</option>
                              </select>
                              <span class="form_btns">
                                <a href="" class="portal_btn2 portal_grn">즐겨찾기 추가/해제</a>
                                <a href="" class="portal_btn2 portal_blue">바로가기</a>
                                <a href="" class="portal_btn2 portal_red">소속탈퇴</a>
                              </span>
                            </div>
                            <!-- //portal_forms_line -->
                          </td>
                        </tr>
                        <tr>
                          <th>통합로그인<br>정보수정</th>
                          <td class="al">
                            <!-- portal_forms_line -->
                            <div class="portal_forms_line">
                              <span class="form_btns">
                                <a href="" class="portal_btn2 portal_blue">바로가기</a>
                              </span>
                              <p class="portal_info_txt2">비밀번호 변경, 통합로그인 탈퇴 등을 할 수 있습니다.</p>
                            </div>
                            <!-- //portal_forms_line -->
                          </td>
                        </tr>
                        <tr>
                          <th>쪽지</th>
                          <td class="al">
                            <!-- portal_forms_line -->
                            <div class="portal_forms_line">
                              <span class="form_btns">
                                <a href="" class="portal_btn2 portal_blue">쪽지쓰기</a>
                                <a href="" class="portal_btn2 portal_blue">쪽지함</a>
                              </span>
                            </div>
                            <!-- //portal_forms_line -->
                          </td>
                        </tr>
                      </tbody>
                    </table>
                  </div>
                  <!-- //tbl_st -->

                  <div class="portal_btm_btns">
                    <a href="" class="portal_btn3 portal_bluefill">저장</a>
                    <a href="" class="portal_btn3 portal_grayfill2">취소</a>
                  </div>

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
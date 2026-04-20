<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

		<aside id="left">

			<div class="user_info">
				<p class="user_nm">
					<img src="/images/sch/template/portal/common/user_name_icon.png" alt="">
					<span><strong>홍길동</strong>님</span>
				</p>

				<p class="user_img">
					<img src="/images/sch/template/portal/common/user_img_stu_f.png" alt="여학생 이미지">
				</p>

				<p class="user_index">
					<span class="student">학생</span>초원고등학교 <!-- 교사일시 teacher 클래스, 학부모일시 parent 클래스 적용 -->
				</p>

				<p class="user_btns">
					<a href=""><span><i class="ri-home-5-line" aria-hidden="true"></i></span>학교 바로가기</a>
					<a href=""><span><i class="ri-user-smile-line" aria-hidden="true"></i></span>회원정보</a>
				</p>
			</div>

			<div class="sch_sche">
				<div class="tit_wrap">
					<h2>우리 학교 일정</h2>
					<div class="control">
						<p class="page"><strong></strong><span></span></p>
						<a href="" class="prev"><em class="hid">우리 학교 일정 이전</em><i class="xi-angle-left" aria-hidden="true"></i></a>
						<a href="" class="next"><em class="hid">우리 학교 일정 다음</em><i class="xi-angle-right"
								aria-hidden="true"></i></a>
						<!-- <a href="" class="stop"><em class="hid">우리 학교 일정 정지</em><i class="xi-pause" aria-hidden="true"></i></a>
						<a href="" class="play"><em class="hid">우리 학교 일정 재생</em><i class="xi-play" aria-hidden="true"></i></a> -->
					</div>
				</div>

				<div class="sche_list" id="schscheSlide">
					<p class="item">
						<a href="" target="_blank" title="새창">
							<span class="sche_index">우리 반</span>
							<span class="tit">2025학년도 2학기 - 꿈을 발전시키는 교내 디베이트 대회</span>
							<span class="date"><i class="ri-calendar-2-line" aria-hidden="true"></i>2025.07.10</span>
						</a>
					</p>

					<p class="item">
						<a href="" target="_blank" title="새창">
							<span class="sche_index">우리 반</span>
							<span class="tit">2025학년도 2학기 - 너무너무 즐겁고 신나고 재밌는 2학기 가을 체육대회</span>
							<span class="date"><i class="ri-calendar-2-line" aria-hidden="true"></i>2025.07.20</span>
						</a>
					</p>
				</div>
			</div>

		</aside>
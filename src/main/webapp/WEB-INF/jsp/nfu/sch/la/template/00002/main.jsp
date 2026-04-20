<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<script>
	
	$(document).on("click",".tit_1",function(){
		$(".tit_1>a").addClass("current");
		$(".tit_2>a").removeClass("current");  
		$(".notice .list_box:eq(0)").addClass("on");
    	$(".notice .list_box:eq(1)").removeClass("on");
    	
	});	
	$(document).on("click",".tit_2",function(){
		$(".tit_1>a").removeClass("current");
		$(".tit_2>a").addClass("current");  
		$(".notice .list_box:eq(0)").removeClass("on");
    	$(".notice .list_box:eq(1)").addClass("on");
	});
	
	$(document).ready(function(){
		<c:forEach var="pop" items="${popList }" varStatus="status">
		
		<c:set var="popWidth" value="${pop.popupWidth + 30}" />
		<c:set var="popHeight" value="${pop.popupHeight + 100}" />
		<c:if test="${!empty pop.atchmnflId && !empty pop.atchFileList }">
			<c:set var="fileCnt" value="${fn:length(pop.atchFileList)}" />
			<c:set var="fileHeight" value="${fileCnt*20 }" />
			<c:set var="popHeight" value="${popHeight + fileHeight}" />
		</c:if>
		var usePopYN = getCookie("popCookie${pop.popupSeq}");
		if(usePopYN != "hide") {
			$("#"+"popupNormal${pop.popupSeq}").dialog({
			    autoOpen: true,
			    modal: false,
			    resizeable : false,
			    title: "${pop.popupTitle}",
			    width: ${popWidth},
			    height: ${popHeight},
			    show:{
			  		effect:"blind",
			  		duration: 100
			    },
			    hide:{
			   	 	effect:"blind",
			   	 	duration: 100
			    },						    
			    position: {my:'left+${pop.widthLc} top+${pop.heightLc}', at: 'left top' }
			}).dialog('open');		
		}
		
		</c:forEach>
		
	});
	
</script>
				<div class="main_content">

						<!-- 공지사항 -->
                       <div class="notice01">
							<h2>공지사항</h2>
							<div class="list_box">
								<ul>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
								</ul>
								<a href="#" class="btn_more" title="더보기">더보기</a> 
							</div>
						</div>
						<!-- //공지사항 -->

						<!-- 가정통신문 -->
                       <div class="notice02">
							<h2>가정통신문</h2>
							<div class="list_box">
								<ul>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
								</ul>
								<a href="#" class="btn_more" title="더보기">더보기</a> 
							</div>
						</div>
						<!-- //가정통신문 -->

						<!-- 포토앨범 -->
						<div class="gallery">
							<h2>우리들의 추억</h2>
							<p class="gall_info">우리들의 추억</p>
							<ul class="gall_list">
								<li><a href="#"><p class="img"><img src="/images/sch/template/00002/main/thumb_01.jpg" alt=""></p> <span class="txt">제1회 학부모학교공개의 날 및 어쩌고 저쩌고</span> <span class="date">2017.00.00</span></a></li>
								<li><a href="#"><p class="img"><img src="/images/sch/template/00002/main/thumb_01.jpg" alt=""></p> <span class="txt">제1회 학부모학교공개의 날 및 어쩌고 저쩌고</span> <span class="date">2017.00.00</span></a></li>
							</ul>
							<a href="#" class="btn_more" title="더보기">더보기</a>
						</div>
						<!-- //포토앨범 -->

						<!-- 식단 -->
						<div class="meal_menu">
							<p class="meal_info">건강하고 맛있는 우리들의 식단</p>
							<h2>오늘의 식단</h2>
							<p class="kcal">785 kal</p>
							<p class="meal_list">혼합잡곡밥, 감자고추장찌개, 콩나물매운무침, 꽁치구이, 배추김치, 탕수육, 탕수육소스(칠리) 혼합잡곡밥, 감자고추장찌개, 콩나물매운무침, 꽁치구이, 배추김치, 탕수육, 탕수육소스(칠리)</p>
							<span class="imgBg"><img src="/images/sch/template/00002/main/img_lunch.png" alt="식단이미지"></span>
							<a href="#" class="btn_more">더보기</a> 
						</div>
						<!-- //식단 -->

						<!-- 바로가기01 -->
						<div class="M_link01">
							<ul>
								<li class="link_01"><a href="#"><img src="/images/sch/template/00002/main/link1_1.png" alt="학교알리미"><span>학교알리미</span></a></li>
								<li class="link_02"><a href="#"><img src="/images/sch/template/00002/main/link1_2.png" alt="방과후학교"><span>방과후학교</span></a></li>
								<li class="link_03"><a href="#"><img src="/images/sch/template/00002/main/link1_3.png" alt="교원능력개발평가"><span>교원능력개발평가</span></a></li>
								<li class="link_04"><a href="#"><img src="/images/sch/template/00002/main/link1_4.png" alt="학교폭력실태조사"><span>학교폭력실태조사</span></a></li>
								<li class="link_05"><a href="#"><img src="/images/sch/template/00002/main/link1_5.png" alt="대진학습자료실"><span>대진학습자료실</span></a></li>
								<li class="link_06"><a href="#"><img src="/images/sch/template/00002/main/link1_6.png" alt="학교시설물예약"><span>학교시설물예약</span></a></li>
							</ul>
						</div>
						<!-- //바로가기01 -->

						<!-- 학사일정 -->
						<div class="drawSchedule">
							<h2>학사일정</h2>
							<div class="date_view">
								<span class="year">2017</span><span class="ym_dot">년</span> <span class="month">04</span>월
								<a href="#" class="pre" title="이전">이전</a><a href="#" class="next" title="다음">다음</a>
							</div>
							<div class="inner">
								<table>
									<caption>학사일정</caption>
									<colgroup>
										<col style="width:15%">
										<col style="width:14%">
										<col style="width:14%">
										<col style="width:14%">
										<col style="width:14%">
										<col style="width:14%">
										<col style="width:15%">
									</colgroup>
									<thead>
										<tr>
											<th scope="col" class="sun">일</th>
											<th scope="col">월</th>
											<th scope="col">화</th>
											<th scope="col">수</th>
											<th scope="col">목</th>
											<th scope="col">금</th>
											<th scope="col" class="sat">토</th>
										</tr>
									</thead>
									<tbody>
										<tr>
											<td class="sun">&nbsp;</td>
											<td>&nbsp;</td>
											<td><a href="#" class="check">1</a></td>
											<td>2</td>
											<td>3</td>
											<td>4</td>
											<td class="sat">5</td>
										</tr>
										<tr>
											<td class="sun">6</td>
											<td>7</td>
											<td>8</td>
											<td><a href="#" class="check">9</a></td>
											<td><a href="#" class="check">10</a></td>
											<td>11</td>
											<td class="sat">12</td>
										</tr>
										<tr>
											<td class="sun">13</td>
											<td>14</td>
											<td>15</td>
											<td><a href="" class="today">16</a></td>
											<td>17</td>
											<td>18</td>
											<td class="sat">19</td>
										</tr>
										<tr>
											<td class="sun">20</td>
											<td>21</td>
											<td>22</td>
											<td>23</td>
											<td>24</td>
											<td>25</td>
											<td class="sat">26</td>
										</tr>
										<tr>
											<td class="sun">27</td>
											<td>28</td>
											<td>29</td>
											<td>30</td>
											<td>31</td>
											<td>&nbsp;</td>
											<td class="sat">&nbsp;</td>
										</tr>
									</tbody>
								</table>
							</div>
							<div class="sch_list">
								<ul>
									<li><a href="#"><span>00.00</span>일정이 어쩌고 저쩌고 일정이 어쩌고 저쩌고 일정이 어쩌고 저쩌고 일정이 어쩌고 저쩌고 일정이 어쩌고 저쩌고 일정이 어쩌고 저쩌고 일정이 어쩌고 저쩌고 일정이 어쩌고 저쩌고 일정이 어쩌고 저쩌고 일정이 어쩌고 저쩌고 일정이 어쩌고 저쩌고 일정이 어쩌고 저쩌고</a></li>
									<li><a href="#"><span>00.00</span>일정이 어쩌고 저쩌고</a></li>
									<li><a href="#"><span>00.00</span>일정이 어쩌고 저쩌고</a></li>
									<li><a href="#"><span>00.00</span>일정이 어쩌고 저쩌고</a></li>
									<li><a href="#"><span>00.00</span>일정이 어쩌고 저쩌고</a></li>
								</ul>
							</div>
							<a href="#" class="btn_more" title="더보기">더보기</a>
						</div>
						<!-- //학사일정 -->

						<!-- 우리반 바로가기 -->
						<div class="grade_class ">
							<h2>우리반 바로가기</h2>
							<p><img src="/images/sch/template/00002/main/img_class.png" alt="우리반 바로가기"></p>
							<form name="srchForm" method="post">
								<fieldset class="Sdata-srch">
									<div>
										<select name="searchType" title="학년선택" class="selTxt">
											<option value="">학년</option>
											<option value="1">1</option>
											<option value="2">2</option>
											<option value="3">3</option>
										</select>

										<select name="searchType" title="반선택" class="selTxt">
											<option value="">반</option>
											<option value="1">1</option>
											<option value="2">2</option>
											<option value="3">3</option>
										</select>
										<p class="info">학급홈페이지로 이동합니다.</p>
										<button type="submit" title="GO" class="btnSearch">GO</button>
									</div>
								</fieldset>
							</form>
							
						</div>
						<!-- //우리반 바로가기 -->

						<!-- 바로가기02 -->
						<div class="M_link02">
							<ul>
								<li class="link_01"><a href="#">내친구교육넷</a></li>
								<li class="link_02"><a href="#">교육뉴스</a></li>
								<li class="link_03"><a href="#">과제제출방</a></li>
								<li class="link_04"><a href="#">학습자료실</a></li>
								<li class="link_05"><a href="#">동아리활동</a></li>
								<li class="link_06"><a href="#">학교운동부</a></li>
							</ul>
						</div>
						<!-- //바로가기02 -->

						<!-- 팝업존 -->
						<div class="pop">
							<h2>팝업존</h2>
							<div class="nss_pg">
								<span><strong>3</strong>/11</span> 
								<a href="#" class="pre" title="이전페이지">이전페이지</a><a href="#" class="stop" title="일시정지">일시정지</a><!-- <a href="#" class="play" title="재생">재생</a> --><a href="#" class="next" title="다음페이지">다음페이지</a>
							</div>
							<ul class="pop_img">
								<li class="on"><a href="#" title="새창"><img src="/images/sch/template/00002/main/pop_img_01.jpg" alt="팝업"></a></li>
								<li><a href="#" title="새창"><img src="/images/sch/template/00002/main/pop_img_01.jpg" alt="팝업"></a></li>
							</ul>
						</div>
						<!-- //팝업존 -->


						<div style="display:none;">
						

						

						<!-- 공지사항 -->
						<div class="notice01">
							<h2 class="tit_1"><a href="#" class="current">공지사항</a></h2>
							<div class="list_box on">
								<ul>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
								</ul>
								<a href="#" class="btn_more" title="더보기">더보기</a>
							</div>
							<h2 class="tit_2"><a href="#">가정통신문</a></h2>
							<div class="list_box">
								<ul>
									<li><a href="#">2공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
								</ul>
								<a href="#" class="btn_more" title="더보기">더보기</a>
							</div>
							<h2 class="tit_3"><a href="#">행정소식</a></h2>
							<div class="list_box">
								<ul>
									<li><a href="#">3공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
									<li><a href="#">공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항 공지사항</a><span class="date">2017.00.00</span></li>
								</ul>
								<a href="#" class="btn_more" title="더보기">더보기</a>
							</div>
						</div>
						<!-- //공지사항 -->

						<!-- 포토앨범 -->
						<div class="gallery">
							<h2>포토앨범</h2>
							<p class="gall_info">우리들의 추억</p>
							<ul class="gall_list">
								<li><a href="#"><p class="img"><img src="/images/sch/template/00002/main/thumb_01.jpg" alt=""></p> <span class="txt">제1회 학부모학교공개의 날 및 어쩌고 저쩌고</span> <span class="date">2017.00.00</span></a></li>
							</ul>
							<a href="#" class="btn_more" title="더보기">더보기</a>
						</div>
						<!-- //포토앨범 -->
						</div>

					</div> 
					
				<!-- 배너존 -->
	            <c:import url="/sub/sch/common/commonBannerZone.jsp"/>
                <!-- 배너존 -->      
                    
                    
                  <!-- 팝업리스트 -->
				<c:forEach var="pop" items="${popList }" varStatus="status">
					<div id="popupNormal${pop.popupSeq }" style="display:none;">
					<c:if test="${pop.popupTemp eq 'A' }">
					 <a href="${pop.url }" <c:if test="${pop.url ne '#' }">target="_blank"</c:if> title="${pop.popupTitle }">
						<div id="popupBg${pop.popupSeq }" style="background:url('${pop.bcrnImagePath}') no-repeat; background-size:${pop.popupWidth}px ${pop.popupHeight}px; width:${pop.popupWidth}px; height:${pop.popupHeight}px">
							<div class="popupContent" style="margin:0 auto; width:88%; height:90%; padding-top:5%; overflow-y:auto;">
							${pop.popupCn }
							</div>
						</div>
					 </a>
					</c:if>
					<c:if test="${pop.popupTemp eq 'B'}">
					 <a href="${pop.url }" <c:if test="${pop.url ne '#' }">target="_blank"</c:if> title="${pop.popupTitle }">
						<div id="popupBg${pop.popupSeq }" style="background:url('${pop.fileStreCours}') no-repeat; background-size:${pop.popupWidth}px ${pop.popupHeight}px; width:${pop.popupWidth}px; height:${pop.popupHeight}px">
						<div class="popupContent" style="margin:0 auto; width:88%; height:90%; padding-top:5%; overflow-y:auto;">
							${pop.popupCn }
						</div>
					 </a>
					</c:if>
					<c:if test="${pop.popupTemp eq 'C' }">
					 <a href="${pop.url }" <c:if test="${pop.url ne '#' }">target="_blank"</c:if> title="${pop.popupTitle }">
						<img src="${pop.fileStreCours}" width="${pop.popupWidth}" height="${pop.popupHeight}" alt="${pop.popupTitle }" />
					 </a>
					</c:if>
					<c:if test="${!empty pop.atchmnflId && !empty pop.atchFileList }">
					<c:set var="fileCnt" value="${fn:length(pop.atchFileList)}" />
					<c:set var="fileHeight" value="${fileCnt*20 }" />
						<div style="height:${fileHeight}px;padding-top:10px; padding-left:20px; border:1px solid #ddd; ">
							<c:forEach var="files" items="${pop.atchFileList }" varStatus="status">
							첨부자료${status.count } : <a href="javascript:" onclick="javascript:mfn_fileDownload(${files.fileKey})" title="첨부자료 다운로드" style="padding-right:25px; background: url(/images/sch/ap/pm/icoFile.png) right center no-repeat;">${files.orignlFileNm }</a><br/>
							</c:forEach>
						</div>
					</c:if>
						<div style="background-color:#3b568f; height:20px; text-align:right; width:100%"><a href="javascript:" class="popupCookieSet" style="color:#fff" data-seq="${pop.popupSeq}" >하루동안 열지 않음 [ 클릭 ] </a></div>
					</div>
				</c:forEach>
				<!-- /팝업리스트 -->	
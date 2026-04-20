<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

				<footer>
					<div class="area_footer">
						<div class="box_footer">
							<div class="footer_link clearfix">
								<button type="button">Footer Link</button>
								<ul>
		                            <li class="point"><a href="/<c:out value="${ctx}"/>/iv/indvdlView/selectIndvdlView.do">개인정보처리방침</a></li>
		                            <li><a href="/<c:out value="${ctx}"/>/iv/indvdlView/selectCpyrhtView.do">저작권 신고 및 지침</a></li>
		                            <li><a href="#">이용약관</a></li>
		                            <li><a href="/<c:out value="${ctx}"/>/iv/indvdlView/selectEmailView.do">이메일무단수집거부</a></li>
                        		</ul>
							</div> 

							<!-- 방문자 통계 -->
							<div class="visitant">
								<h2>방문자 통계</h2>
								<ul>
									<li class="today"><img src="/images/sch/template/00002/common/img_today.gif" alt="Today"><strong>Today</strong>123명</li>
									<li class="total"><strong>Total</strong>123,456명</li>
								</ul>
							</div>
							<!-- //방문자 통계 -->

							<div class="box_info clearfix">
<!-- 								<address>[36746]경상북도 안동시 강남로 152(정하동385)<span>TEL 대표번호 054)840-2100 / FAX 054)859-4107</span></address> -->
									<c:import url="/WEB-INF/jsp/nfu/sch/ap/hi/hmpgInfoView.jsp" />
							</div>
							<p class="copyright">Copyright(c) 경북중학교 All rights reserved.</p>    
						</div>
					</div>
				</footer>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

			<div class="area_header"> 
				<!-- 헤더 -->
				<header>
					<!-- 웹로고 -->
					${headerTopLineWebLogoInfo }
					<!-- 웹로고 -->
					
					<!-- 웹 검색 -->
					${headerTopLineWebSearchInfo}
					<!-- //웹 검색 -->
					
					<!-- 로그인체크 -->
					<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
					<c:set var="appleInfo" value="${ssId }_SSmberInfo_apple" />
					<!-- //로그인체크 -->					
					
					<div class="top_menu">
						<ul>
							${headerTopLineStartAddInfo }
                            <c:if test="${empty sessionScope[loginInfo]}">
                            	${headerTopLineLogoutAddInfo}
                            </c:if>
                            <c:if test="${!empty sessionScope[loginInfo]}">
                            	${headerTopLineLoginAddInfo }
                            <c:if test="${!empty sessionScope[appleInfo]}">
                            	${headerTopLineLoginAdminAddInfo }
                            </c:if>
                            </c:if>
							${headerTopLineEndAddInfo }
						</ul>
					</div>
					<div id="web"> 
						<!--START-->
						<nav id="webNavi">
							<ul id="gnb">
							<li class="mNavi" data-id="200001983"><a href="/jschool10/gt/grt/selectGrtView.do?mi=200002063"  >학교소개</a>
								<ul class="box">
									<li data-id="200002063"><a href="/jschool10/gt/grt/selectGrtView.do?mi=200002063"  >인사말</a>
									<li data-id="200002143"><a href="/jschool10/ss/schulSymbol/selectSongSymbolInfo.do?mi=200002143"  >학교상징</a>
									<li data-id="200002223"><a href="/jschool10/jo/jobshare/selectJobShareView.do?mi=200002223"  >교직원소개</a>
									<li data-id="200002303"><a href="/jschool10/hm/hist/selectHistList.do?mi=200002303"  >학교연혁</a>
									<li data-id="200002383"><a href="/jschool10/lm/location/view.do?mi=200002383"  >오시는길</a>
								</ul>
							</li>
							<li class="mNavi" data-id="200002463"><a href="#?mi=200002463"  >열린마당</a>
								<ul class="box">
									<li data-id="200002543"><a href="/jschool10/na/ntt/selectNttList.do?mi=200002543&bbsId="  >공지사항</a>
									<li data-id="200002623"><a href="/jschool10/na/ntt/selectNttList.do?mi=200002623&bbsId="  >학교앨범</a>
								</ul>
							</li>
							<li class="mNavi" data-id="200002703"><a href="/jschool10/cv/clashmpg/selectChViewList.do?mi=200002703"  >학급소개</a>
							</li>
							<li class="mNavi" data-id="200002783"><a href="#?mi=200002783"  >기타메뉴</a>
								<ul class="box">
									<li data-id="200002863"><a href="/jschool10/sv/schdulView/schdulCalendarView.do?mi=200002863"  >학교일정</a>
									<li data-id="200002943"><a href="/jschool10/dv/dietView/selectDietCalendarView.do?mi=200002943"  >이달의 식단</a>
									<li data-id="200003023"><a href="/jschool10/ad/selectClPsexamInqireList.do?mi=200003023"  >합격자발표</a>
									<li data-id="200003103"><a href="/jschool10/ad/selectClClasInqireList.do?mi=200003103"  >반배정조회</a>
								</ul>
							</li>
							<li class="mNavi" data-id="200003501"><a href="/jschool10/na/ntt/selectNttList.do?mi=200003501&bbsId=4262"  >롤호</a>
							</li>
								</ul>
						</nav>
						<!--END-->
					</div>
				</header>
				<!-- 헤더--> 
			</div>
			<!-- //web --> 
			<!-- tablet, moblie -->
			<div id="tablet">
				<div id="mNavi">
					<div id="mtitle"><a href="#">메뉴닫기</a></div>
					<nav id="mgnb">
						<div class="snb">
							<ul>
								${headerTopLineStartAddInfo }
	                            <c:if test="${empty sessionScope[loginInfo]}">
	                            	${headerTopLineLogoutAddInfo}
	                            </c:if>
	                            <c:if test="${!empty sessionScope[loginInfo]}">
	                            	${headerTopLineLoginAddInfo }
		                            <c:if test="${!empty sessionScope[appleInfo]}">
		                            	${headerTopLineLoginAdminAddInfo }
		                            </c:if>
	                            </c:if>
								${headerTopLineEndAddInfo }
							</ul>
						</div>
						<!--M_START-->
							<ul>
							<li><a class="dep" href="/jschool10/gt/grt/selectGrtView.do?mi=200002063"  >학교소개</a>
									<ul>
										<li><a href="/jschool10/gt/grt/selectGrtView.do?mi=200002063"    class="dep2">인사말</a>
										<li><a href="/jschool10/ss/schulSymbol/selectSongSymbolInfo.do?mi=200002143"    class="dep2">학교상징</a>
										<li><a href="/jschool10/jo/jobshare/selectJobShareView.do?mi=200002223"    class="dep2">교직원소개</a>
										<li><a href="/jschool10/hm/hist/selectHistList.do?mi=200002303"    class="dep2">학교연혁</a>
										<li><a href="/jschool10/lm/location/view.do?mi=200002383"    class="dep2">오시는길</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="#?mi=200002463"  >열린마당</a>
									<ul>
										<li><a href="/jschool10/na/ntt/selectNttList.do?mi=200002543&bbsId="    class="dep2">공지사항</a>
										<li><a href="/jschool10/na/ntt/selectNttList.do?mi=200002623&bbsId="    class="dep2">학교앨범</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/jschool10/cv/clashmpg/selectChViewList.do?mi=200002703"  >학급소개</a>
								</li>
							<li><a class="dep" href="#?mi=200002783"  >기타메뉴</a>
									<ul>
										<li><a href="/jschool10/sv/schdulView/schdulCalendarView.do?mi=200002863"    class="dep2">학교일정</a>
										<li><a href="/jschool10/dv/dietView/selectDietCalendarView.do?mi=200002943"    class="dep2">이달의 식단</a>
										<li><a href="/jschool10/ad/selectClPsexamInqireList.do?mi=200003023"    class="dep2">합격자발표</a>
										<li><a href="/jschool10/ad/selectClClasInqireList.do?mi=200003103"    class="dep2">반배정조회</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/jschool10/na/ntt/selectNttList.do?mi=200003501&bbsId=4262"  >롤호</a>
								</li>
							</ul>
						<!--M_END-->
					</nav>
				</div>
				
				<!-- 모바일로고 -->
				${headerTopLineMobileLogoInfo }
				<!-- 모바일로고 -->
				
				<!-- 태블릿 검색 -->
				${headerTopLineMobileSearchInfo}
				<!-- 태블릿 검색 --> 
			</div>





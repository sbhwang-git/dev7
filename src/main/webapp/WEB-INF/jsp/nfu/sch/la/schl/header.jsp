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
							<li class="mNavi" data-id="520870"><a href="/schl/gt/grt/selectGrtView.do?mi=520876"  >학교소개</a>
								<ul class="box">
									<li data-id="520876"><a href="/schl/gt/grt/selectGrtView.do?mi=520876"  >인사말</a>
									<li data-id="520877"><a href="/schl/ss/schulSymbol/selectSchulSymbolInfo.do?mi=520877"  >학교상징</a>
									<li data-id="520878"><a href="/schl/jo/jobshare/selectJobShareView.do?mi=520878"  >업무분장</a>
									<li data-id="520879"><a href="/schl/hm/hist/selectHistList.do?mi=520879"  >연혁</a>
									<li data-id="520880"><a href="/schl/lm/location/view.do?mi=520880"  >오시는길</a>
								</ul>
							</li>
							<li class="mNavi" data-id="520871"><a href="/schl/na/ntt/selectNttList.do?mi=520881&bbsId=3002032"  >학교소식</a>
								<ul class="box">
									<li data-id="520881"><a href="/schl/na/ntt/selectNttList.do?mi=520881&bbsId=3002032"  >공지사항</a>
									<li data-id="520882"><a href="/schl/na/ntt/selectNttList.do?mi=520882&bbsId=3002033"  >가정통신문</a>
									<li data-id="520883"><a href="/schl/na/ntt/selectNttList.do?mi=520883&bbsId=3002034"  >학교앨범</a>
								</ul>
							</li>
							<li class="mNavi" data-id="520872"><a href="/schl/cv/clashmpg/selectChViewList.do?mi=520872"  >학급소개</a>
							</li>
							<li class="mNavi" data-id="520886"><a href="/schl/sv/schdulView/schdulCalendarView.do?mi=520887"  >기타메뉴</a>
								<ul class="box">
									<li data-id="520887"><a href="/schl/sv/schdulView/schdulCalendarView.do?mi=520887"  >학교일정</a>
									<li data-id="520888"><a href="/schl/dv/dietView/selectDietCalendarView.do?mi=520888"  >학교식단</a>
									<li data-id="521413"><a href="/schl/api/openApi.do?mi=521413"  >정보공개목록</a>
									<li data-id="521394"><a href="/schl/sc/dataSchdul/calList.do?mi=521394"  >업무공유</a>
									<li data-id="520889"><a href="/schl/ad/selectClPsexamInqireList.do?mi=520889"  >합격자발표</a>
									<li data-id="520890"><a href="/schl/ad/selectClClasInqireList.do?mi=520890"  >반배정조회</a>
									<li data-id="520892"><a href="/schl/vv/vote/selectVoteViewList.do?mi=520892"  >투표</a>
									<li data-id="521575"><a href="/schl/na/ntt/selectNttList.do?mi=521575&bbsId=3002415"  >주제게시판</a>
									<li data-id="521578"><a href="/schl/na/ntt/selectNttList.do?mi=521578&bbsId=3002417"  >주제게시판2</a>
									<li data-id="521713"><a href="/schl/na/ntt/selectNttList.do?mi=521713&bbsId=3002623"  >주제게시판3</a>
								</ul>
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
<!--                             <li><a href="/apple/main.do" target="_blank" title="관리자시스템">관리자시스템</a></li>	 -->
                            </c:if>
                            </c:if>
							${headerTopLineEndAddInfo }
						</ul>
							
						</div>
						<!--M_START-->
							<ul>
							<li><a class="dep" href="/schl/gt/grt/selectGrtView.do?mi=520876"  >학교소개</a>
									<ul>
										<li><a href="/schl/gt/grt/selectGrtView.do?mi=520876"    class="dep2">인사말</a>
										<li><a href="/schl/ss/schulSymbol/selectSchulSymbolInfo.do?mi=520877"    class="dep2">학교상징</a>
										<li><a href="/schl/jo/jobshare/selectJobShareView.do?mi=520878"    class="dep2">업무분장</a>
										<li><a href="/schl/hm/hist/selectHistList.do?mi=520879"    class="dep2">연혁</a>
										<li><a href="/schl/lm/location/view.do?mi=520880"    class="dep2">오시는길</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/schl/na/ntt/selectNttList.do?mi=520881&bbsId=3002032"  >학교소식</a>
									<ul>
										<li><a href="/schl/na/ntt/selectNttList.do?mi=520881&bbsId=3002032"    class="dep2">공지사항</a>
										<li><a href="/schl/na/ntt/selectNttList.do?mi=520882&bbsId=3002033"    class="dep2">가정통신문</a>
										<li><a href="/schl/na/ntt/selectNttList.do?mi=520883&bbsId=3002034"    class="dep2">학교앨범</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/schl/cv/clashmpg/selectChViewList.do?mi=520872"  >학급소개</a>
								</li>
							<li><a class="dep" href="/schl/sv/schdulView/schdulCalendarView.do?mi=520887"  >기타메뉴</a>
									<ul>
										<li><a href="/schl/sv/schdulView/schdulCalendarView.do?mi=520887"    class="dep2">학교일정</a>
										<li><a href="/schl/dv/dietView/selectDietCalendarView.do?mi=520888"    class="dep2">학교식단</a>
										<li><a href="/schl/api/openApi.do?mi=521413"    class="dep2">정보공개목록</a>
										<li><a href="/schl/sc/dataSchdul/calList.do?mi=521394"    class="dep2">업무공유</a>
										<li><a href="/schl/ad/selectClPsexamInqireList.do?mi=520889"    class="dep2">합격자발표</a>
										<li><a href="/schl/ad/selectClClasInqireList.do?mi=520890"    class="dep2">반배정조회</a>
										<li><a href="/schl/vv/vote/selectVoteViewList.do?mi=520892"    class="dep2">투표</a>
										<li><a href="/schl/na/ntt/selectNttList.do?mi=521575&bbsId=3002415"    class="dep2">주제게시판</a>
										<li><a href="/schl/na/ntt/selectNttList.do?mi=521578&bbsId=3002417"    class="dep2">주제게시판2</a>
										<li><a href="/schl/na/ntt/selectNttList.do?mi=521713&bbsId=3002623"    class="dep2">주제게시판3</a>
										</li>
									</ul>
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




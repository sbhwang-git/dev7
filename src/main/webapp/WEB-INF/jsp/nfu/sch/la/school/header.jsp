<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

			<div class="area_header"> 
				<!-- 헤더 -->
				<header>
					<div class="top_wrap">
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
					</div>
					<div id="web"> 
						<!--START-->
						<nav id="webNavi">
							<ul id="gnb">
							<li class="mNavi" data-id="540700"><a href="/school/na/ntt/selectNttList.do?mi=540700&bbsId="  >추가테스트</a>
							</li>
							<li class="mNavi" data-id="200003844"><a href="/school/sv/schdulView/schdulCalendarView.do?mi=200003844"  >일정</a>
								<ul class="box">
									<li data-id="200003931"><a href="/school/na/ntt/selectNttList.do?mi=200003931&bbsId=135234"  >게시판</a>
									<li data-id="200003971"><a href="/school/hm/hist/selectHistList.do?mi=200003971"  >연혁</a>
									<li data-id="200003991"><a href="/school/cm/cntnts/cntntsView.do?mi=200003991&cntntsId=1801"  >컨텐츠</a>
									<li data-id="200003992"><a href="/school/na/ntt/selectNttList.do?mi=200003992&bbsId=135254"  >비댓게시판</a>
									<li data-id="200004051"><a href="/school/el/exprn/selectExprnReqstList.do?mi=200004051"  >체험학습</a>
									<li data-id="200004052"><a href="/school/er/etrmt/selectErView.do"  >교외체험</a>
								</ul>
							</li>
							<li class="mNavi" data-id="200003848"><a href="/school/dv/dietView/selectDietCalendarView.do?mi=200003848"  >식단</a>
								<ul class="box">
									<li data-id="200003846"><a href="/school/na/ntt/selectNttList.do?mi=200003846&bbsId=135053"  >사진</a>
									<li data-id="200003849"><a href="/school/na/ntt/selectNttList.do?mi=200003849&bbsId=135088"  >1111</a>
								</ul>
							</li>
							<li class="mNavi" data-id="200003850"><a href="/school/na/ntt/selectNttList.do?mi=200003850&bbsId=135093"  >123213</a>
								<ul class="box">
									<li data-id="540200"><a href="#check" onclick="menuAccessCheck('540200', 'school')" >추가테스트12</a>
									<li data-id="200004012"><a href="/school/na/ntt/selectNttList.do?mi=200004012&bbsId=135275"  >테스트 게시판1</a>
									<li data-id="200003871"><a href="/school/ad/selectClPsexamInqireList.do?mi=200003871"  >1111</a>
								</ul>
							</li>
							<li class="mNavi" data-id="200003911"><a href="/school/na/ntt/selectNttList.do?mi=200003911&bbsId=135214"  >사진게시판</a>
							</li>
							<li class="mNavi" data-id="200003951"><a href="/school/ad/selectClPsexamInqireList.do?mi=200003951"  >합격자발표</a>
							</li>
							<li class="mNavi" data-id="200004011"><a href="/school/na/ntt/selectNttList.do?mi=200004011&bbsId=135274"  >사진일괄다운로드</a>
							</li>
							<li class="mNavi" data-id="200004013"><a href="/school/cv/clashmpg/selectChViewList.do?mi=200004013"  >학급</a>
							</li>
							<li class="mNavi" data-id="200004016"><a href="#?mi=200004016"  >1차메뉴</a>
								<ul class="box">
									<li data-id="200004017"><a href="/school/gt/grt/selectGrtView.do?mi=200004017"  >2차메뉴</a>
									<li data-id="200004031"><a href="/school/rm/reqst/main.do?mi=200004031"  >신청</a>
									<li data-id="200004091"><a href="/school/na/ntt/selectNttList.do?mi=200004091&bbsId=135275"  >2222</a>
									<li data-id="200004191"><a href="/school/common/rcritPblanc.do"  >채용연계</a>
								</ul>
							</li>
							<li class="mNavi" data-id="200004111"><a href="#?mi=200004111"  >기능테스트</a>
								<ul class="box">
									<li data-id="200004112"><a href="/school/gt/grt/selectGrtView.do?mi=200004112"  >인사말</a>
									<li data-id="200004113"><a href="/school/jo/jobshare/selectJobShareView.do?mi=200004113"  >업무분장</a>
									<li data-id="200004114"><a href="/school/hm/hist/selectHistList.do?mi=200004114"  >연혁</a>
									<li data-id="200004115"><a href="/school/ss/schulSymbol/selectSongSymbolInfo.do?mi=200004115"  >상징 및 교가</a>
									<li data-id="200004116"><a href="/school/cb/clubHmpg/selectCbHmpgInfo.do?mi=200004116&clubHmpgId=10002065"  >모임방</a>
									<li data-id="200004117"><a href="/school/cb/clubHmpg/selectCbHmpgList.do?mi=200004117"  >모임방 리스트_1</a>
									<li data-id="200004118"><a href="/school/common/openInfoSys.do?mi=200004118"  >정보공개안내</a>
									<li data-id="200004119"><a href="/school/api/openApi.do?mi=200004119"  >정보목록</a>
									<li data-id="200004120"><a href="/school/sv/schdulView/schdulCalendarView.do?mi=200004120"  >일정</a>
									<li data-id="200004121"><a href="/school/dv/dietView/selectDietCalendarView.do?mi=200004121"  >식단</a>
									<li data-id="200004122"><a href="/school/lm/location/view.do?mi=200004122"  >오시는길</a>
									<li data-id="200004123"><a href="/school/rf/rentfclts/rentFcltsView.do?mi=200004123"  >시설예약</a>
									<li data-id="200004124"><a href="/school/co/col/selectColctList.do?mi=200004124"  >모아보기</a>
									<li data-id="200004125"><a href="/school/el/exprn/selectExprnReqstList.do?mi=200004125"  >학교체험</a>
									<li data-id="200004126"><a href="#"  >교외체험</a>
									<li data-id="200004211"><a href="/school/cm/cntnts/cntntsView.do?mi=200004211&cntntsId=1821"  >빈컨텐츠</a>
								</ul>
							</li>
							<li class="mNavi" data-id="200004127"><a href="/school/cv/clashmpg/selectChViewList.do?mi=200004127"  >학급</a>
							</li>
							<li class="mNavi" data-id="200004128"><a href="#?mi=200004128"  >온라인신청투표발표</a>
								<ul class="box">
									<li data-id="200004129"><a href="/school/rm/reqst/main.do?mi=200004129"  >온라인신청</a>
									<li data-id="200004130"><a href="/school/vv/vote/selectVoteViewList.do?mi=200004130"  >투표</a>
									<li data-id="200004131"><a href="/school/ad/selectClClasInqireList.do?mi=200004131"  >반배정</a>
									<li data-id="200004132"><a href="/school/ad/selectClPsexamInqireList.do?mi=200004132"  >합격자</a>
									<li data-id="200004133"><a href="/school/qr/qrspns/selectQrspnsList.do?mi=200004133"  >설문</a>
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
							<li><a class="dep" href="/school/na/ntt/selectNttList.do?mi=540700&bbsId="  >추가테스트</a>
								</li>
							<li><a class="dep" href="/school/sv/schdulView/schdulCalendarView.do?mi=200003844"  >일정</a>
									<ul>
										<li><a href="/school/na/ntt/selectNttList.do?mi=200003931&bbsId=135234"    class="dep2">게시판</a>
										<li><a href="/school/hm/hist/selectHistList.do?mi=200003971"    class="dep2">연혁</a>
										<li><a href="/school/cm/cntnts/cntntsView.do?mi=200003991&cntntsId=1801"    class="dep2">컨텐츠</a>
										<li><a href="/school/na/ntt/selectNttList.do?mi=200003992&bbsId=135254"    class="dep2">비댓게시판</a>
										<li><a href="/school/el/exprn/selectExprnReqstList.do?mi=200004051"    class="dep2">체험학습</a>
										<li><a href="/school/er/etrmt/selectErView.do"    class="dep2">교외체험</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/school/dv/dietView/selectDietCalendarView.do?mi=200003848"  >식단</a>
									<ul>
										<li><a href="/school/na/ntt/selectNttList.do?mi=200003846&bbsId=135053"    class="dep2">사진</a>
											<ul>
												<li><a href="/school/na/ntt/selectNttList.do?mi=200003845&bbsId=135094"   class="dep3">게시판</a>
											</ul>
										</li>
										<li><a href="/school/na/ntt/selectNttList.do?mi=200003849&bbsId=135088"    class="dep2">1111</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/school/na/ntt/selectNttList.do?mi=200003850&bbsId=135093"  >123213</a>
									<ul>
										<li><a href="#check"  onclick="menuAccessCheck('540200', 'school')"  class="dep2">추가테스트12</a>
										<li><a href="/school/na/ntt/selectNttList.do?mi=200004012&bbsId=135275"    class="dep2">테스트 게시판1</a>
										<li><a href="/school/ad/selectClPsexamInqireList.do?mi=200003871"    class="dep2">1111</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/school/na/ntt/selectNttList.do?mi=200003911&bbsId=135214"  >사진게시판</a>
								</li>
							<li><a class="dep" href="/school/ad/selectClPsexamInqireList.do?mi=200003951"  >합격자발표</a>
								</li>
							<li><a class="dep" href="/school/na/ntt/selectNttList.do?mi=200004011&bbsId=135274"  >사진일괄다운로드</a>
								</li>
							<li><a class="dep" href="/school/cv/clashmpg/selectChViewList.do?mi=200004013"  >학급</a>
								</li>
							<li><a class="dep" href="#?mi=200004016"  >1차메뉴</a>
									<ul>
										<li><a href="/school/gt/grt/selectGrtView.do?mi=200004017"    class="dep2">2차메뉴</a>
										<li><a href="/school/rm/reqst/main.do?mi=200004031"    class="dep2">신청</a>
										<li><a href="/school/na/ntt/selectNttList.do?mi=200004091&bbsId=135275"    class="dep2">2222</a>
										<li><a href="/school/common/rcritPblanc.do"    class="dep2">채용연계</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="#?mi=200004111"  >기능테스트</a>
									<ul>
										<li><a href="/school/gt/grt/selectGrtView.do?mi=200004112"    class="dep2">인사말</a>
										<li><a href="/school/jo/jobshare/selectJobShareView.do?mi=200004113"    class="dep2">업무분장</a>
										<li><a href="/school/hm/hist/selectHistList.do?mi=200004114"    class="dep2">연혁</a>
										<li><a href="/school/ss/schulSymbol/selectSongSymbolInfo.do?mi=200004115"    class="dep2">상징 및 교가</a>
										<li><a href="/school/cb/clubHmpg/selectCbHmpgInfo.do?mi=200004116&clubHmpgId=10002065"    class="dep2">모임방</a>
										<li><a href="/school/cb/clubHmpg/selectCbHmpgList.do?mi=200004117"    class="dep2">모임방 리스트_1</a>
										<li><a href="/school/common/openInfoSys.do?mi=200004118"    class="dep2">정보공개안내</a>
										<li><a href="/school/api/openApi.do?mi=200004119"    class="dep2">정보목록</a>
										<li><a href="/school/sv/schdulView/schdulCalendarView.do?mi=200004120"    class="dep2">일정</a>
										<li><a href="/school/dv/dietView/selectDietCalendarView.do?mi=200004121"    class="dep2">식단</a>
										<li><a href="/school/lm/location/view.do?mi=200004122"    class="dep2">오시는길</a>
										<li><a href="/school/rf/rentfclts/rentFcltsView.do?mi=200004123"    class="dep2">시설예약</a>
										<li><a href="/school/co/col/selectColctList.do?mi=200004124"    class="dep2">모아보기</a>
										<li><a href="/school/el/exprn/selectExprnReqstList.do?mi=200004125"    class="dep2">학교체험</a>
										<li><a href="#"    class="dep2">교외체험</a>
										<li><a href="/school/cm/cntnts/cntntsView.do?mi=200004211&cntntsId=1821"    class="dep2">빈컨텐츠</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/school/cv/clashmpg/selectChViewList.do?mi=200004127"  >학급</a>
								</li>
							<li><a class="dep" href="#?mi=200004128"  >온라인신청투표발표</a>
									<ul>
										<li><a href="/school/rm/reqst/main.do?mi=200004129"    class="dep2">온라인신청</a>
										<li><a href="/school/vv/vote/selectVoteViewList.do?mi=200004130"    class="dep2">투표</a>
										<li><a href="/school/ad/selectClClasInqireList.do?mi=200004131"    class="dep2">반배정</a>
										<li><a href="/school/ad/selectClPsexamInqireList.do?mi=200004132"    class="dep2">합격자</a>
										<li><a href="/school/qr/qrspns/selectQrspnsList.do?mi=200004133"    class="dep2">설문</a>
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




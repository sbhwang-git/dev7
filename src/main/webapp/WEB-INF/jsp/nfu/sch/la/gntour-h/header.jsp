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
							<li class="mNavi" data-id="101676"><a href="#?mi=140007"  >학교소개</a>
								<ul class="box">
									<li data-id="101677"><a href="/gntour-h/gt/grt/selectGrtView.do?mi=101677"  >학교장인사말</a>
									<li data-id="101678"><a href="/gntour-h/hm/hist/selectHistList.do?mi=139999"  >학교안내</a>
									<li data-id="140003"><a href="/gntour-h/jo/jobshare/selectJobShareView.do?mi=140004"  >교직원소개</a>
									<li data-id="140007"><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=572841&cntntsId=23754"  >학과소개</a>
									<li data-id="140008"><a href="/gntour-h/lm/location/view.do?mi=140008"  >찾아오시는 길</a>
									<li data-id="242448"><a href="/gntour-h/common/schlState.do?mi=242448"  >학교알리미</a>
								</ul>
							</li>
							<li class="mNavi" data-id="101695"><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=101696&cntntsId=22533"  >입학안내</a>
								<ul class="box">
									<li data-id="101696"><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=101696&cntntsId=22533"  >모집요강</a>
									<li data-id="140104"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140104&bbsId=119720"  >홍보자료</a>
									<li data-id="140095"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140098&bbsId=119715"   target="_blank" >커뮤니티</a>
									<li data-id="140106"><a href="/gntour-h/ad/selectClPsexamInqireList.do?mi=140106"  >합격자발표</a>
									<li data-id="580078"><a href="/gntour-h/ad/selectClClasInqireList.do?mi=580078"  >반배정발표(신입생)</a>
								</ul>
							</li>
							<li class="mNavi" data-id="101679"><a href="/gntour-h/na/ntt/selectNttList.do?mi=101680&bbsId=86476"  >알림마당</a>
								<ul class="box">
									<li data-id="101680"><a href="/gntour-h/na/ntt/selectNttList.do?mi=101680&bbsId=86476"  >공지사항</a>
									<li data-id="101682"><a href="/gntour-h/sv/schdulView/schdulCalendarView.do?mi=101682"  >이달의행사</a>
									<li data-id="101681"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140024&bbsId=119648"  >포토뉴스</a>
									<li data-id="101686"><a href="/gntour-h/na/ntt/selectNttList.do?mi=101686&bbsId=86478"  >보건실</a>
									<li data-id="101683"><a href="/gntour-h/na/ntt/selectNttList.do?mi=101684&bbsId=86477"  >급식게시판</a>
									<li data-id="140042"><a href="/gntour-h/common/civCompInfo.do?mi=140043"  >전자민원창구</a>
									<li data-id="101692"><a href="/gntour-h/vb/visitorsbookList.do?mi=270517"  >학부모 공간</a>
									<li data-id="140027"><a href="/gntour-h/na/ntt/selectNttList.do?mi=503221&bbsId=148710"  >행정실</a>
									<li data-id="182612"><a href="/gntour-h/na/ntt/selectNttList.do?mi=182613&bbsId=162491"  >학생·학부모가 참여하는 학교 예산편성</a>
									<li data-id="187819"><a href="/gntour-h/na/ntt/selectNttList.do?mi=187821&bbsId=167594"  >창성글빛터</a>
								</ul>
							</li>
							<li class="mNavi" data-id="101691"><a href="/gntour-h/na/ntt/selectNttList.do?mi=575882&bbsId=5278261"  >정보공개방</a>
								<ul class="box">
									<li data-id="140040"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140040&bbsId=119662"  >학교규칙안내</a>
									<li data-id="140041"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140041&bbsId=119663"  >학교교육계획</a>
									<li data-id="140037"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140038&bbsId=119660"  >학교운영위원회</a>
									<li data-id="140127"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140127&bbsId=119743"  >법인현황</a>
									<li data-id="144512"><a href="/gntour-h/na/ntt/selectNttList.do?mi=144512&bbsId=124090"  >학교회계현황</a>
									<li data-id="140129"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140129&bbsId=119745"  >업무추진비공개방</a>
									<li data-id="168698"><a href="/gntour-h/api/openApi.do?mi=168698"  >정보목록</a>
									<li data-id="168700"><a href="/gntour-h/na/ntt/selectNttList.do?mi=168700&bbsId=148709"  >사전정보공개</a>
									<li data-id="168731"><a href="/gntour-h/common/infoApply.do?mi=168731"  >정보공개청구</a>
									<li data-id="240667"><a href="/gntour-h/common/openInfoSys.do?mi=240667"  >정보공개제도안내</a>
									<li data-id="256016"><a href="/gntour-h/na/ntt/selectNttList.do?mi=256016&bbsId=235002"  >상품권구매공개방</a>
									<li data-id="257854"><a href="/gntour-h/na/ntt/selectNttList.do?mi=257854&bbsId=236742"  >기관장출장공개</a>
									<li data-id="532470"><a href="/gntour-h/common/rcritPblanc.do?mi=532470"  >채용정보</a>
									<li data-id="575882"><a href="/gntour-h/na/ntt/selectNttList.do?mi=575882&bbsId=5278261"  >교원인사위원회</a>
									<li data-id="582909"><a href="/gntour-h/na/ntt/selectNttList.do?mi=582909&bbsId=5303495"  >방과후 학교</a>
								</ul>
							</li>
							<li class="mNavi" data-id="101687"><a href="/gntour-h/vv/vote/selectVoteViewList.do?mi=501352"  >학생마당</a>
								<ul class="box">
									<li data-id="501352"><a href="/gntour-h/vv/vote/selectVoteViewList.do?mi=501352"  >학생마당</a>
									<li data-id="140029"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140029&bbsId=119652"  >학교생활안내</a>
									<li data-id="192281"><a href="#check" onclick="menuAccessCheck('192281', 'gntour-h')" >학교폭력 신고함</a>
									<li data-id="194977"><a href="/gntour-h/vv/vote/selectVoteViewList.do?mi=194977"  >학생회 선거</a>
									<li data-id="542196"><a href="/gntour-h/na/ntt/selectNttList.do?mi=544455&bbsId=5104944"  >Wee-class</a>
									<li data-id="545901"><a href="/gntour-h/na/ntt/selectNttList.do?mi=545850&bbsId=5108182"  >학습인성</a>
								</ul>
							</li>
							<li class="mNavi" data-id="566333"><a href="/gntour-h/na/ntt/selectNttList.do?mi=566333&bbsId=119652"  >학부모 공간</a>
								<ul class="box">
									<li data-id="566334"><a href="/gntour-h/na/ntt/selectNttList.do?mi=566334&bbsId=119649"  >가정통신문</a>
									<li data-id="566335"><a href="/gntour-h/na/ntt/selectNttList.do?mi=566335&bbsId=119659"  >학부모Q&amp;A</a>
								</ul>
							</li>
							<li class="mNavi" data-id="101689"><a href="#check" onclick="menuAccessCheck('101689', 'gntour-h')" >선생님마당</a>
								<ul class="box">
									<li data-id="101690"><a href="#check" onclick="menuAccessCheck('101690', 'gntour-h')" >전달사항</a>
									<li data-id="140030"><a href="#check" onclick="menuAccessCheck('140030', 'gntour-h')" >부서별게시판</a>
									<li data-id="140031"><a href="#check" onclick="menuAccessCheck('140031', 'gntour-h')" >연수자료실</a>
									<li data-id="140032"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140032&bbsId=119655"  >수업나눔</a>
									<li data-id="582764"><a href="/gntour-h/na/ntt/selectNttList.do?mi=582828&bbsId=5303429"  >전문적학습공동체</a>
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
		                            </c:if>
	                            </c:if>
								${headerTopLineEndAddInfo }
							</ul>
						</div>
						<!--M_START-->
							<ul>
							<li><a class="dep" href="#?mi=140007"  >학교소개</a>
									<ul>
										<li><a href="/gntour-h/gt/grt/selectGrtView.do?mi=101677"    class="dep2">학교장인사말</a>
										<li><a href="/gntour-h/hm/hist/selectHistList.do?mi=139999"    class="dep2">학교안내</a>
											<ul>
												<li><a href="/gntour-h/hm/hist/selectHistList.do?mi=139999"   class="dep3">학교연혁</a>
												<li><a href="/gntour-h/ss/schulSymbol/selectSchulSymbolInfo.do?mi=140000"   class="dep3">학교상징</a>
												<li><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=140001&cntntsId=7730"   class="dep3">교육목표</a>
												<li><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=140002&cntntsId=7731"   class="dep3">학교현황</a>
											</ul>
										</li>
										<li><a href="/gntour-h/jo/jobshare/selectJobShareView.do?mi=140004"    class="dep2">교직원소개</a>
											<ul>
												<li><a href="/gntour-h/jo/jobshare/selectJobShareView.do?mi=140004"   class="dep3">교직원조직</a>
												<li><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=140005&cntntsId=15115"   class="dep3">학급담임배정표</a>
											</ul>
										</li>
										<li><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=572841&cntntsId=23754"    class="dep2">학과소개</a>
											<ul>
												<li><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=572841&cntntsId=23754"   class="dep3">관광조리과</a>
												<li><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=572842&cntntsId=23755"   class="dep3">호텔제과제빵과</a>
												<li><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=572843&cntntsId=23756"   class="dep3">관광호텔과</a>
												<li><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=572844&cntntsId=23757"   class="dep3">관광경영과</a>
											</ul>
										</li>
										<li><a href="/gntour-h/lm/location/view.do?mi=140008"    class="dep2">찾아오시는 길</a>
										<li><a href="/gntour-h/common/schlState.do?mi=242448"    class="dep2">학교알리미</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/gntour-h/cm/cntnts/cntntsView.do?mi=101696&cntntsId=22533"  >입학안내</a>
									<ul>
										<li><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=101696&cntntsId=22533"    class="dep2">모집요강</a>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140104&bbsId=119720"    class="dep2">홍보자료</a>
											<ul>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140104&bbsId=119720"   class="dep3">홍보영상</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=566310&bbsId=119658"   class="dep3">자료실</a>
											</ul>
										</li>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140098&bbsId=119715"    target="_blank"  class="dep2">커뮤니티</a>
											<ul>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140098&bbsId=119715"   class="dep3">공지사항</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140099&bbsId=119716"   class="dep3">입학Q&A</a>
											</ul>
										</li>
										<li><a href="/gntour-h/ad/selectClPsexamInqireList.do?mi=140106"    class="dep2">합격자발표</a>
										<li><a href="/gntour-h/ad/selectClClasInqireList.do?mi=580078"    class="dep2">반배정발표(신입생)</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/gntour-h/na/ntt/selectNttList.do?mi=101680&bbsId=86476"  >알림마당</a>
									<ul>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=101680&bbsId=86476"    class="dep2">공지사항</a>
										<li><a href="/gntour-h/sv/schdulView/schdulCalendarView.do?mi=101682"    class="dep2">이달의행사</a>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140024&bbsId=119648"    class="dep2">포토뉴스</a>
											<ul>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140024&bbsId=119648"   class="dep3">사진방</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=256113&bbsId=235096"   class="dep3">영상방</a>
											</ul>
										</li>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=101686&bbsId=86478"    class="dep2">보건실</a>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=101684&bbsId=86477"    class="dep2">급식게시판</a>
											<ul>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=101684&bbsId=86477"   class="dep3">급식게시판</a>
												<li><a href="/gntour-h/dv/dietView/selectDietCalendarView.do?mi=101685"   class="dep3">이달의식단</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=260250&bbsId=239083"   class="dep3">급식사진방</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140026&bbsId=119650"   class="dep3">영양상담실</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=547824&bbsId=5112835"   class="dep3">축산물 이력번호 조회</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=550044&bbsId=5116272"   class="dep3">급식건의함</a>
											</ul>
										</li>
										<li><a href="/gntour-h/common/civCompInfo.do?mi=140043"    class="dep2">전자민원창구</a>
											<ul>
												<li><a href="/gntour-h/common/civCompInfo.do?mi=140043"   class="dep3">민원안내</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140045&bbsId=119666"   class="dep3">민원 묻고답하기</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=170501&bbsId=150627"   class="dep3">학생선수 고충처리센터</a>
											</ul>
										</li>
										<li><a href="/gntour-h/vb/visitorsbookList.do?mi=270517"    class="dep2">학부모 공간</a>
											<ul>
												<li><a href="/gntour-h/vb/visitorsbookList.do?mi=270517"   class="dep3">수업공개참관신청</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140035&bbsId=119658"   class="dep3">자료실</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140036&bbsId=119659"   class="dep3">Q&A</a>
											</ul>
										</li>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=503221&bbsId=148710"    class="dep2">행정실</a>
											<ul>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=503221&bbsId=148710"   class="dep3">행정실</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=174524&bbsId=154732"   class="dep3">부패신고</a>
											</ul>
										</li>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=182613&bbsId=162491"    class="dep2">학생·학부모가 참여하는 학교 예산편성</a>
											<ul>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=182613&bbsId=162491"   class="dep3">학교예산 학생·학부모 참여방</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=182614&bbsId=162492"   class="dep3">학생·학부모 의견 수렴 결과방</a>
											</ul>
										</li>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=187821&bbsId=167594"    class="dep2">창성글빛터</a>
											<ul>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=187821&bbsId=167594"   class="dep3">도서관소식</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=187822&bbsId=167598"   class="dep3">활동상황(참여&결과)</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=187823&bbsId=167596"   class="dep3">도서관앨범</a>
											</ul>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/gntour-h/na/ntt/selectNttList.do?mi=575882&bbsId=5278261"  >정보공개방</a>
									<ul>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140040&bbsId=119662"    class="dep2">학교규칙안내</a>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140041&bbsId=119663"    class="dep2">학교교육계획</a>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140038&bbsId=119660"    class="dep2">학교운영위원회</a>
											<ul>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140038&bbsId=119660"   class="dep3">학교운영위원회소개</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140039&bbsId=119661"   class="dep3">자료실</a>
											</ul>
										</li>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140127&bbsId=119743"    class="dep2">법인현황</a>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=144512&bbsId=124090"    class="dep2">학교회계현황</a>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140129&bbsId=119745"    class="dep2">업무추진비공개방</a>
										<li><a href="/gntour-h/api/openApi.do?mi=168698"    class="dep2">정보목록</a>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=168700&bbsId=148709"    class="dep2">사전정보공개</a>
										<li><a href="/gntour-h/common/infoApply.do?mi=168731"    class="dep2">정보공개청구</a>
										<li><a href="/gntour-h/common/openInfoSys.do?mi=240667"    class="dep2">정보공개제도안내</a>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=256016&bbsId=235002"    class="dep2">상품권구매공개방</a>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=257854&bbsId=236742"    class="dep2">기관장출장공개</a>
										<li><a href="/gntour-h/common/rcritPblanc.do?mi=532470"    class="dep2">채용정보</a>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=575882&bbsId=5278261"    class="dep2">교원인사위원회</a>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=582909&bbsId=5303495"    class="dep2">방과후 학교</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/gntour-h/vv/vote/selectVoteViewList.do?mi=501352"  >학생마당</a>
									<ul>
										<li><a href="/gntour-h/vv/vote/selectVoteViewList.do?mi=501352"    class="dep2">학생마당</a>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140029&bbsId=119652"    class="dep2">학교생활안내</a>
										<li><a href="#check"  onclick="menuAccessCheck('192281', 'gntour-h')"  class="dep2">학교폭력 신고함</a>
										<li><a href="/gntour-h/vv/vote/selectVoteViewList.do?mi=194977"    class="dep2">학생회 선거</a>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=544455&bbsId=5104944"    class="dep2">Wee-class</a>
											<ul>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=544455&bbsId=5104944"   class="dep3">공지사항</a>
												<li><a href="#check" onclick="menuAccessCheck('542197', 'gntour-h')"  class="dep3">상담실</a>
											</ul>
										</li>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=545850&bbsId=5108182"    class="dep2">학습인성</a>
											<ul>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140092&bbsId=119707"   class="dep3">정보통신교육</a>
												<li><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=140093&cntntsId=14936"   class="dep3">사이버학습</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140094&bbsId=119709"   class="dep3">금연코너</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140091&bbsId=119706"   class="dep3">학습도움사이트</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=178140&bbsId=158270"   class="dep3">방과후 학교</a>
												<li><a href=""   class="dep3">동아리(CA)</a>
											<ul>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=545850&bbsId=5108182"  >공지(Q&amp;amp;amp;amp;A)</a></li>
											</ul>
										</li>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=539178&bbsId=5089362"   class="dep3">교과별자료실</a>
											<ul>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=539178&bbsId=5089362"  >공지(Q&amp;amp;A)</a></li>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140058&bbsId=119678"  >국어</a></li>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140060&bbsId=119680"  >수학</a></li>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140062&bbsId=119694"  >영어</a></li>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140076&bbsId=119676"  >한국사</a></li>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140077&bbsId=119692"  >사회/과학</a></li>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140079&bbsId=5083557"  >일본어</a></li>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140089&bbsId=119704"  >경영/금융</a></li>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140080&bbsId=119695"  >정보</a></li>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140086&bbsId=119700"  >관광</a></li>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140088&bbsId=119702"  >조리</a></li>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=538241&bbsId=5083556"  >식품가공</a></li>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=538242&bbsId=5083559"  >예체능</a></li>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=538256&bbsId=5079483"  >기타</a></li>
									</ul>
										</li>
									</ul>
										</li>
									</ul>
										</li>
								</li>
							<li><a class="dep" href="/gntour-h/na/ntt/selectNttList.do?mi=566333&bbsId=119652"  >학부모 공간</a>
									<ul>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=566334&bbsId=119649"    class="dep2">가정통신문</a>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=566335&bbsId=119659"    class="dep2">학부모Q&amp;A</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="#check"  >선생님마당</a>
									<ul>
										<li><a href="#check"  onclick="menuAccessCheck('101690', 'gntour-h')"  class="dep2">전달사항</a>
										<li><a href="#check"  onclick="menuAccessCheck('140030', 'gntour-h')"  class="dep2">부서별게시판</a>
										<li><a href="#check"  onclick="menuAccessCheck('140031', 'gntour-h')"  class="dep2">연수자료실</a>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=140032&bbsId=119655"    class="dep2">수업나눔</a>
										<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=582828&bbsId=5303429"    class="dep2">전문적학습공동체</a>
											<ul>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=582828&bbsId=5303429"   class="dep3">교과형 전문적학습공동체</a>
												<li><a href="/gntour-h/na/ntt/selectNttList.do?mi=582829&bbsId=5303430"   class="dep3">자율형 전문적학습공동체</a>
											</ul>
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





<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 101676}">
										<h1>학교소개</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="101677"><a href="/gntour-h/gt/grt/selectGrtView.do?mi=101677"  >학교장인사말</a>													</li>
													<li data-id="101678"><a href="/gntour-h/hm/hist/selectHistList.do?mi=139999"  >학교안내</a>														<ul>
															<li data-id="139999"><a href="/gntour-h/hm/hist/selectHistList.do?mi=139999"  >학교연혁</a></li>															<li data-id="140000"><a href="/gntour-h/ss/schulSymbol/selectSchulSymbolInfo.do?mi=140000"  >학교상징</a></li>															<li data-id="140001"><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=140001&cntntsId=7730"  >교육목표</a></li>															<li data-id="140002"><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=140002&cntntsId=7731"  >학교현황</a></li>														</ul>
													</li>
													<li data-id="140003"><a href="/gntour-h/jo/jobshare/selectJobShareView.do?mi=140004"  >교직원소개</a>														<ul>
															<li data-id="140004"><a href="/gntour-h/jo/jobshare/selectJobShareView.do?mi=140004"  >교직원조직</a></li>															<li data-id="140005"><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=140005&cntntsId=15115"  >학급담임배정표</a></li>														</ul>
													</li>
													<li data-id="140007"><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=572841&cntntsId=23754"  >학과소개</a>														<ul>
															<li data-id="572841"><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=572841&cntntsId=23754"  >관광조리과</a></li>															<li data-id="572842"><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=572842&cntntsId=23755"  >호텔제과제빵과</a></li>															<li data-id="572843"><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=572843&cntntsId=23756"  >관광호텔과</a></li>															<li data-id="572844"><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=572844&cntntsId=23757"  >관광경영과</a></li>														</ul>
													</li>
													<li data-id="140008"><a href="/gntour-h/lm/location/view.do?mi=140008"  >찾아오시는 길</a>													</li>
													<li data-id="242448"><a href="/gntour-h/common/schlState.do?mi=242448"  >학교알리미</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 101695}">
										<h1>입학안내</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="101696"><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=101696&cntntsId=22533"  >모집요강</a>													</li>
													<li data-id="140104"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140104&bbsId=119720"  >홍보자료</a>														<ul>
															<li data-id="566309"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140104&bbsId=119720"  >홍보영상</a></li>															<li data-id="566310"><a href="/gntour-h/na/ntt/selectNttList.do?mi=566310&bbsId=119658"  >자료실</a></li>														</ul>
													</li>
													<li data-id="140095"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140098&bbsId=119715"   target="_blank" >커뮤니티</a>														<ul>
															<li data-id="140098"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140098&bbsId=119715"  >공지사항</a></li>															<li data-id="140099"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140099&bbsId=119716"  >입학Q&A</a></li>														</ul>
													</li>
													<li data-id="140106"><a href="/gntour-h/ad/selectClPsexamInqireList.do?mi=140106"  >합격자발표</a>													</li>
													<li data-id="580078"><a href="/gntour-h/ad/selectClClasInqireList.do?mi=580078"  >반배정발표(신입생)</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 101679}">
										<h1>알림마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="101680"><a href="/gntour-h/na/ntt/selectNttList.do?mi=101680&bbsId=86476"  >공지사항</a>													</li>
													<li data-id="101682"><a href="/gntour-h/sv/schdulView/schdulCalendarView.do?mi=101682"  >이달의행사</a>													</li>
													<li data-id="101681"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140024&bbsId=119648"  >포토뉴스</a>														<ul>
															<li data-id="140024"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140024&bbsId=119648"  >사진방</a></li>															<li data-id="256113"><a href="/gntour-h/na/ntt/selectNttList.do?mi=256113&bbsId=235096"  >영상방</a></li>														</ul>
													</li>
													<li data-id="101686"><a href="/gntour-h/na/ntt/selectNttList.do?mi=101686&bbsId=86478"  >보건실</a>													</li>
													<li data-id="101683"><a href="/gntour-h/na/ntt/selectNttList.do?mi=101684&bbsId=86477"  >급식게시판</a>														<ul>
															<li data-id="101684"><a href="/gntour-h/na/ntt/selectNttList.do?mi=101684&bbsId=86477"  >급식게시판</a></li>															<li data-id="101685"><a href="/gntour-h/dv/dietView/selectDietCalendarView.do?mi=101685"  >이달의식단</a></li>															<li data-id="260250"><a href="/gntour-h/na/ntt/selectNttList.do?mi=260250&bbsId=239083"  >급식사진방</a></li>															<li data-id="140026"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140026&bbsId=119650"  >영양상담실</a></li>															<li data-id="547824"><a href="/gntour-h/na/ntt/selectNttList.do?mi=547824&bbsId=5112835"  >축산물 이력번호 조회</a></li>															<li data-id="550044"><a href="/gntour-h/na/ntt/selectNttList.do?mi=550044&bbsId=5116272"  >급식건의함</a></li>														</ul>
													</li>
													<li data-id="140042"><a href="/gntour-h/common/civCompInfo.do?mi=140043"  >전자민원창구</a>														<ul>
															<li data-id="140043"><a href="/gntour-h/common/civCompInfo.do?mi=140043"  >민원안내</a></li>															<li data-id="140045"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140045&bbsId=119666"  >민원 묻고답하기</a></li>															<li data-id="170501"><a href="/gntour-h/na/ntt/selectNttList.do?mi=170501&bbsId=150627"  >학생선수 고충처리센터</a></li>														</ul>
													</li>
													<li data-id="101692"><a href="/gntour-h/vb/visitorsbookList.do?mi=270517"  >학부모 공간</a>														<ul>
															<li data-id="270517"><a href="/gntour-h/vb/visitorsbookList.do?mi=270517"  >수업공개참관신청</a></li>															<li data-id="140035"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140035&bbsId=119658"  >자료실</a></li>															<li data-id="140036"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140036&bbsId=119659"  >Q&A</a></li>														</ul>
													</li>
													<li data-id="140027"><a href="/gntour-h/na/ntt/selectNttList.do?mi=503221&bbsId=148710"  >행정실</a>														<ul>
															<li data-id="503221"><a href="/gntour-h/na/ntt/selectNttList.do?mi=503221&bbsId=148710"  >행정실</a></li>															<li data-id="174524"><a href="/gntour-h/na/ntt/selectNttList.do?mi=174524&bbsId=154732"  >부패신고</a></li>														</ul>
													</li>
													<li data-id="182612"><a href="/gntour-h/na/ntt/selectNttList.do?mi=182613&bbsId=162491"  >학생·학부모가 참여하는 학교 예산편성</a>														<ul>
															<li data-id="182613"><a href="/gntour-h/na/ntt/selectNttList.do?mi=182613&bbsId=162491"  >학교예산 학생·학부모 참여방</a></li>															<li data-id="182614"><a href="/gntour-h/na/ntt/selectNttList.do?mi=182614&bbsId=162492"  >학생·학부모 의견 수렴 결과방</a></li>														</ul>
													</li>
													<li data-id="187819"><a href="/gntour-h/na/ntt/selectNttList.do?mi=187821&bbsId=167594"  >창성글빛터</a>														<ul>
															<li data-id="187821"><a href="/gntour-h/na/ntt/selectNttList.do?mi=187821&bbsId=167594"  >도서관소식</a></li>															<li data-id="187822"><a href="/gntour-h/na/ntt/selectNttList.do?mi=187822&bbsId=167598"  >활동상황(참여&결과)</a></li>															<li data-id="187823"><a href="/gntour-h/na/ntt/selectNttList.do?mi=187823&bbsId=167596"  >도서관앨범</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 101691}">
										<h1>정보공개방</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="140040"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140040&bbsId=119662"  >학교규칙안내</a>													</li>
													<li data-id="140041"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140041&bbsId=119663"  >학교교육계획</a>													</li>
													<li data-id="140037"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140038&bbsId=119660"  >학교운영위원회</a>														<ul>
															<li data-id="140038"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140038&bbsId=119660"  >학교운영위원회소개</a></li>															<li data-id="140039"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140039&bbsId=119661"  >자료실</a></li>														</ul>
													</li>
													<li data-id="140127"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140127&bbsId=119743"  >법인현황</a>													</li>
													<li data-id="144512"><a href="/gntour-h/na/ntt/selectNttList.do?mi=144512&bbsId=124090"  >학교회계현황</a>													</li>
													<li data-id="140129"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140129&bbsId=119745"  >업무추진비공개방</a>													</li>
													<li data-id="168698"><a href="/gntour-h/api/openApi.do?mi=168698"  >정보목록</a>													</li>
													<li data-id="168700"><a href="/gntour-h/na/ntt/selectNttList.do?mi=168700&bbsId=148709"  >사전정보공개</a>													</li>
													<li data-id="168731"><a href="/gntour-h/common/infoApply.do?mi=168731"  >정보공개청구</a>													</li>
													<li data-id="240667"><a href="/gntour-h/common/openInfoSys.do?mi=240667"  >정보공개제도안내</a>													</li>
													<li data-id="256016"><a href="/gntour-h/na/ntt/selectNttList.do?mi=256016&bbsId=235002"  >상품권구매공개방</a>													</li>
													<li data-id="257854"><a href="/gntour-h/na/ntt/selectNttList.do?mi=257854&bbsId=236742"  >기관장출장공개</a>													</li>
													<li data-id="532470"><a href="/gntour-h/common/rcritPblanc.do?mi=532470"  >채용정보</a>													</li>
													<li data-id="575882"><a href="/gntour-h/na/ntt/selectNttList.do?mi=575882&bbsId=5278261"  >교원인사위원회</a>													</li>
													<li data-id="582909"><a href="/gntour-h/na/ntt/selectNttList.do?mi=582909&bbsId=5303495"  >방과후 학교</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 101687}">
										<h1>학생마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="501352"><a href="/gntour-h/vv/vote/selectVoteViewList.do?mi=501352"  >학생마당</a>													</li>
													<li data-id="140029"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140029&bbsId=119652"  >학교생활안내</a>													</li>
													<li data-id="192281"><a href="#check" onclick="menuAccessCheck('192281', 'gntour-h')" >학교폭력 신고함</a>													</li>
													<li data-id="194977"><a href="/gntour-h/vv/vote/selectVoteViewList.do?mi=194977"  >학생회 선거</a>													</li>
													<li data-id="542196"><a href="/gntour-h/na/ntt/selectNttList.do?mi=544455&bbsId=5104944"  >Wee-class</a>														<ul>
															<li data-id="544455"><a href="/gntour-h/na/ntt/selectNttList.do?mi=544455&bbsId=5104944"  >공지사항</a></li>															<li data-id="542197"><a href="#check" onclick="menuAccessCheck('542197', 'gntour-h')" >상담실</a></li>														</ul>
													</li>
													<li data-id="545901"><a href="/gntour-h/na/ntt/selectNttList.do?mi=545850&bbsId=5108182"  >학습인성</a>														<ul>
															<li data-id="140092"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140092&bbsId=119707"  >정보통신교육</a></li>															<li data-id="140093"><a href="/gntour-h/cm/cntnts/cntntsView.do?mi=140093&cntntsId=14936"  >사이버학습</a></li>															<li data-id="140094"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140094&bbsId=119709"  >금연코너</a></li>															<li data-id="140091"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140091&bbsId=119706"  >학습도움사이트</a></li>															<li data-id="178140"><a href="/gntour-h/na/ntt/selectNttList.do?mi=178140&bbsId=158270"  >방과후 학교</a></li>															<li data-id="545849"><a href=""  >동아리(CA)</a></li>															<li data-id="101694"><a href="/gntour-h/na/ntt/selectNttList.do?mi=539178&bbsId=5089362"  >교과별자료실</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 566333}">
										<h1>학부모 공간</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="566334"><a href="/gntour-h/na/ntt/selectNttList.do?mi=566334&bbsId=119649"  >가정통신문</a>													</li>
													<li data-id="566335"><a href="/gntour-h/na/ntt/selectNttList.do?mi=566335&bbsId=119659"  >학부모Q&amp;A</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 101689}">
										<h1>선생님마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="101690"><a href="#check" onclick="menuAccessCheck('101690', 'gntour-h')" >전달사항</a>													</li>
													<li data-id="140030"><a href="#check" onclick="menuAccessCheck('140030', 'gntour-h')" >부서별게시판</a>													</li>
													<li data-id="140031"><a href="#check" onclick="menuAccessCheck('140031', 'gntour-h')" >연수자료실</a>													</li>
													<li data-id="140032"><a href="/gntour-h/na/ntt/selectNttList.do?mi=140032&bbsId=119655"  >수업나눔</a>													</li>
													<li data-id="582764"><a href="/gntour-h/na/ntt/selectNttList.do?mi=582828&bbsId=5303429"  >전문적학습공동체</a>														<ul>
															<li data-id="582828"><a href="/gntour-h/na/ntt/selectNttList.do?mi=582828&bbsId=5303429"  >교과형 전문적학습공동체</a></li>															<li data-id="582829"><a href="/gntour-h/na/ntt/selectNttList.do?mi=582829&bbsId=5303430"  >자율형 전문적학습공동체</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
	                	<!--END-->
	                </section>



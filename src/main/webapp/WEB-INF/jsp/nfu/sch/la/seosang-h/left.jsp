<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 113027}">
										<h1>학교소개</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/seosang-h/gt/grt/selectGrtView.do?mi=113028"  >학교장인사말</a>													</li>
													<li><a href="/seosang-h/hm/hist/selectHistList.do?mi=113029"  >학교연혁</a>													</li>
													<li><a href="/seosang-h/ss/schulSymbol/selectSchulSymbolInfo.do?mi=123304"  >학교상징</a>													</li>
													<li><a href="/seosang-h/cm/cntnts/cntntsView.do?mi=123308&cntntsId=5366"  >학교현황</a>													</li>
													<li><a href="/seosang-h/jo/jobshare/selectJobShareView.do?mi=123311"  >교직원소개</a>													</li>
													<li><a href="/seosang-h/lm/location/view.do?mi=123313"  >오시는 길</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 113030}">
										<h1>학교소식</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=113031&bbsId=95490"  >공지사항</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=113032&bbsId=104406"  >가정통신문</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123326&bbsId=140826"  >새소식</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=149946&bbsId=139229"  >급식소식</a>														<ul>
															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=149946&bbsId=139229"  >급식게시판</a></li>															<li><a href="/seosang-h/dv/dietView/selectDietCalendarView.do?mi=149947"  >식단표</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=171882&bbsId=152004"  >영양상담과 급식질문</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=259445&bbsId=238261"  >오늘의 급식</a></li>														</ul>
													<li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=220006&bbsId=199233"  >방과후활동</a>													</li>
													<li><a href="/seosang-h/sv/schdulView/schdulCalendarView.do?mi=160828"  >학사일정</a>													</li>
													<li><a href="/seosang-h/common/coming.do?mi=150032"  >연간학사일정(중.고)</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161042&bbsId=142745"  >행사앨범</a>														<ul>
															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161042&bbsId=142745"  >동영상</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=160966&bbsId=140819"  >꽃과 야생화</a></li>														</ul>
													<li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=231951&bbsId=211239"  >행사파일모음</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 228928}">
										<h1>입학안내</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=228929&bbsId=208361"  >홍보자료</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=228930&bbsId=208362"  >입학자료</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 113038}">
										<h1>서상인마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/seosang-h/cm/cntnts/cntntsView.do?mi=123348&cntntsId=5364"  >학생회(중.고)</a>													</li>
													<li><a href="/seosang-h/cv/clashmpg/selectChViewList.do?mi=149597"  >학급홈페이지(중)</a>														<ul>
															<li><a href="/seosang-h/cv/clashmpg/selectChViewList.do?mi=149597"  >중학교 1학년</a></li>															<li><a href="/seosang-h/cv/clashmpg/selectChViewList.do?mi=149598"  >중학교 2학년</a></li>															<li><a href="/seosang-h/cv/clashmpg/selectChViewList.do?mi=149612"  >중학교 3학년</a></li>														</ul>
													<li>
													<li><a href="/seosang-h/cv/clashmpg/selectChViewList.do?mi=149613"  >학급홈페이지(고)</a>														<ul>
															<li><a href="/seosang-h/cv/clashmpg/selectChViewList.do?mi=149613"  >고등학교 1학년</a></li>															<li><a href="/seosang-h/cv/clashmpg/selectChViewList.do?mi=149614"  >고등학교 2학년</a></li>															<li><a href="/seosang-h/cv/clashmpg/selectChViewList.do?mi=149615"  >고등학교 3학년</a></li>														</ul>
													<li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161182&bbsId=141036"  >양성평등</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=149618&bbsId=129262"  >자유게시판</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=192216&bbsId=171800"  >학교폭력신고</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=211712&bbsId=191306"  >학부모가 참여하는 학교예산 편성</a>														<ul>
															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=211712&bbsId=191306"  >학교예산 학부모 참여방</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=211713&bbsId=191307"  >학부모의견수렴결과방</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 113040}">
										<h1>학습자료마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161140&bbsId=141002"  >교수학습도움센터(고)</a>														<ul>
															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161140&bbsId=141002"  >교과운영계획</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161141&bbsId=141003"  >교과평가계획</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161143&bbsId=141004"  >수능공부방</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161149&bbsId=141010"  >2011학년도 대입전략</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161151&bbsId=141011"  >국어</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161155&bbsId=141014"  >영어</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161159&bbsId=141017"  >수학</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161163&bbsId=141020"  >사회</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161167&bbsId=141023"  >과학</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161170&bbsId=141026"  >일본어</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161171&bbsId=141027"  >윤리</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161172&bbsId=141028"  >음악</a></li>														</ul>
													<li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161174&bbsId=141029"  >교수학습도움센터(중)</a>														<ul>
															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161174&bbsId=141029"  >교과별운영계획</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161175&bbsId=141030"  >교과별평가계획</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161176&bbsId=141031"  >1학년공부방</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161177&bbsId=141032"  >2학년공부방</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161178&bbsId=141033"  >3학년공부방</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161155&bbsId=141014"  >학습자료실</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161180&bbsId=141035"  >교과추천사이트</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 113046}">
										<h1>교직원마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=113047&bbsId=104511"  >연수자료실</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123437&bbsId=104520"  >공지사항</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123429&bbsId=104513"  >업무자료실</a>														<ul>
															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123429&bbsId=104513"  >정보통신윤리교육</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123430&bbsId=104514"  >성교육</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123431&bbsId=104515"  >학교폭력예방교육</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123432&bbsId=104516"  >진로상담</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123433&bbsId=104517"  >보건</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 252404}">
										<h1>자유학기</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=252406&bbsId=231427"  >연수 및 홍보</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=252407&bbsId=231424"  >교과 활동</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=252408&bbsId=231425"  >자유학기제 활동</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 113044}">
										<h1>정보공개-민원창구</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=113045&bbsId=95493"  >학교규칙</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123377&bbsId=104459"  >교육과정운영계획</a>													</li>
													<li><a href="/seosang-h/dv/dietView/selectDietCalendarView.do?mi=123378"  >학교급식</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123384&bbsId=104466"  >학교운영위원회</a>														<ul>
															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123384&bbsId=104466"  >운영위공지사항</a></li>															<li><a href="/seosang-h/cm/cntnts/cntntsView.do?mi=123385&cntntsId=5363"  >운영위원회명단</a></li>															<li><a href="/seosang-h/cm/cntnts/cntntsView.do?mi=123412&cntntsId=5362"  >운영위원회규정</a></li>															<li><a href="/seosang-h/cm/cntnts/cntntsView.do?mi=123413&cntntsId=5361"  >어머니회임원명단</a></li>															<li><a href="/seosang-h/common/coming.do?mi=169827"  >사이버학교운영위원회</a></li>														</ul>
													<li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123414&bbsId=104497"  >학교회계현황</a>													</li>
													<li><a href="/seosang-h/cm/cntnts/cntntsView.do?mi=123415&cntntsId=5360"  >행정정보공표</a>													</li>
													<li><a href="/seosang-h/cm/cntnts/cntntsView.do?mi=123416&cntntsId=5359"  >정보공개제도 안내</a>													</li>
													<li><a href="/seosang-h/api/openApi.do?mi=123417"  >정보목록</a>													</li>
													<li><a href="/seosang-h/common/infoApply.do?mi=123418"  >정보공개청구</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123419&bbsId=104502"  >업무추진비 공개</a>													</li>
													<li><a href="#?mi=123421"  >예산편성</a>														<ul>
															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123424&bbsId=104507"  >학부모가참여하는학교예산편성(중)</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123426&bbsId=104509"  >학부모가참여하는예산편성(고)</a></li>														</ul>
													<li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123454&bbsId=104535"  >입찰/계약</a>													</li>
													<li><a href="/seosang-h/cm/cntnts/cntntsView.do?mi=160971&cntntsId=5358"  >전자민원창구</a>														<ul>
															<li><a href="/seosang-h/cm/cntnts/cntntsView.do?mi=160971&cntntsId=5358"  >민원안내</a></li>															<li><a href="/seosang-h/cm/cntnts/cntntsView.do?mi=160972&cntntsId=5357"  >홈에듀민원서비스</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=160973&bbsId=140825"  >묻고답하기</a></li>														</ul>
													<li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=258835&bbsId=237716"  >기관장출장공개(고)</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=258857&bbsId=237738"  >기관장출장공개(중)</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=272762&bbsId=251246"  >상품권구매공개</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=275361&bbsId=253700"  >학교시설안전점검결과</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=280181&bbsId=258538"  >학부모 참여방</a>														<ul>
															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=280181&bbsId=258538"  >학교예산 학부모 참여방</a></li>															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=280182&bbsId=258539"  >학부모 의견수렴 결과방</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 161183}">
										<h1>동문회소식란</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161185&bbsId=141038"  >고등학교동문회소식</a>														<ul>
															<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161185&bbsId=141038"  >추억의 앨범</a></li>														</ul>
													<li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161186&bbsId=141039"  >중학교동문회소식</a>													</li>
													<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161187&bbsId=141040"  >영상송림제</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 259717}">
										<h1>소통의 자리</h1>
</c:if>
<c:if test="${baseMenuId eq 280183}">
										<h1>학생·학부모가참여하는학교예산편성</h1>
</c:if>
	                	<!--END-->
	                </section>



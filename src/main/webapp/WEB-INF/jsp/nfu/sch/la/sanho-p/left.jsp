<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 17038}">
										<h1>학교소개</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/sanho-p/gt/grt/selectGrtView.do?mi=17039"  >학교장인사말</a>													</li>
													<li><a href="/sanho-p/cm/cntnts/cntntsView.do?mi=58814&cntntsId=5252"  >교육목표</a>													</li>
													<li><a href="/sanho-p/ss/schulSymbol/selectSongSymbolInfo.do?mi=148941"  >학교상징</a>													</li>
													<li><a href="/sanho-p/hm/hist/selectHistList.do?mi=17035"  >학교연혁</a>													</li>
													<li><a href="/sanho-p/common/coming.do?mi=58812"  >학교현황</a>													</li>
													<li><a href="/sanho-p/jo/jobshare/selectJobShareView.do?mi=58813"  >교직원소개</a>													</li>
													<li><a href="/sanho-p/cm/cntnts/cntntsView.do?mi=58815&cntntsId=5254"  >일과운영</a>													</li>
													<li><a href="/sanho-p/cm/cntnts/cntntsView.do?mi=58818&cntntsId=5257"  >학교안내도</a>													</li>
													<li><a href="/sanho-p/lm/location/view.do?mi=58819"  >오시는 길</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 58821}">
										<h1>알림마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=186826&bbsId=166670"  >공지사항</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58841&bbsId=49939"  >산호앨범</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58823&bbsId=49924"  >산호신문</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=181788&bbsId=161763"  >학교장훈화</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58824&bbsId=49925"  >가정통신문</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58825&bbsId=49926"  >보건소식</a>														<ul>
															<li><a href="/sanho-p/common/coming.do?mi=235023"  >성교육</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=235024&bbsId=214620"  >금연교육</a></li>														</ul>
													<li>
													<li><a href="/sanho-p/dv/dietView/selectDietCalendarView.do?mi=59598"  >급식소식</a>														<ul>
															<li><a href="/sanho-p/dv/dietView/selectDietCalendarView.do?mi=59598"  >이달의식단</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=260949&bbsId=239748"  >우리가먹는식단</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=252184&bbsId=231186"  >오늘의식단</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58865&bbsId=49957"  >학교급식안내</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=209076&bbsId=188516"  >사이버영양상담실</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=252181&bbsId=231181"  >묻고답하기</a></li>														</ul>
													<li>
													<li><a href="/sanho-p/sv/schdulView/schdulCalendarView.do?mi=58828"  >이달의 행사</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=280518&bbsId=258867"  >진로소식</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 58830}">
										<h1>우리들마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/sanho-p/cv/clashmpg/selectChViewList.do?mi=58831"  >학급홈페이지</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58833&bbsId=49933"  >전교어린이회</a>													</li>
													<li><a href="/sanho-p/common/coming.do?mi=58842"  >스스로 배움터</a>														<ul>
															<li><a href="/sanho-p/common/coming.do?mi=58842"  >새미학습</a></li>															<li><a href="/sanho-p/common/coming.do?mi=58843"  >에듀넷</a></li>														</ul>
													<li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58837&bbsId=49936"  >자유게시판</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 58844}">
										<h1>선생님마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58879&bbsId=49972"  >부서별자료실</a>														<ul>
															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58879&bbsId=49972"  >교무부</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58880&bbsId=49973"  >연구부</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=150658&bbsId=130326"  >정보부</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58882&bbsId=49975"  >인성부</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=181848&bbsId=161931"  >방과후부</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58884&bbsId=49977"  >체육부</a></li>														</ul>
													<li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58886&bbsId=49979"  >학년자료실</a>														<ul>
															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58886&bbsId=49979"  >특수반</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58887&bbsId=49980"  >유치반</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58888&bbsId=49981"  >1학년</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58889&bbsId=49982"  >2학년</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58890&bbsId=49983"  >3학년</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58891&bbsId=49985"  >4학년</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58892&bbsId=49986"  >5학년</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58893&bbsId=49987"  >6학년</a></li>														</ul>
													<li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58855&bbsId=49949"  >연수자료실</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58856&bbsId=49950"  >선생님게시판</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=150654&bbsId=130322"  >PC수리요청</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=193896&bbsId=173549"  >시설수리요청</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=220000&bbsId=199226"  >실습협력학교</a>														<ul>
															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=220000&bbsId=199226"  >실습운영계획방</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=220002&bbsId=199228"  >운영자료방</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=222089&bbsId=201266"  >학급 안내방</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=220003&bbsId=199229"  >실습 앨범방</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=220004&bbsId=199232"  >실습 동영상방</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=220005&bbsId=199231"  >실습생방</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 58857}">
										<h1>학부모마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=179666&bbsId=159784"  >학부모게시판</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58858&bbsId=49951"  >학부모회</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58859&bbsId=49952"  >교육정보나눔터</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=203351&bbsId=182624"  >학교예산 학부모참여</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 58861}">
										<h1>정보공개방</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/sanho-p/cm/cntnts/cntntsView.do?mi=58862&cntntsId=5260"  >정보공개제도안내</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58863&bbsId=255663"  >학교규칙</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58866&bbsId=49958"  >학교운영위원회</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58867&bbsId=49959"  >학교회계현황</a>													</li>
													<li><a href="/sanho-p/api/openApi.do?mi=58868"  >정보목록</a>													</li>
													<li><a href="/sanho-p/common/infoApply.do?mi=58869"  >정보공개청구</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58870&bbsId=49962"  >수익자부담경비</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58871&bbsId=49963"  >업무부서별 공개자료실</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58872&bbsId=49964"  >업무추진비 공개방</a>													</li>
													<li><a href="/sanho-p/cm/cntnts/cntntsView.do?mi=58873&cntntsId=5261"  >사전정보공표</a>													</li>
													<li><a href="/sanho-p/cm/cntnts/cntntsView.do?mi=193696&cntntsId=5263"  >비공개대상정보 세부기준</a>													</li>
													<li><a href="/sanho-p/cm/cntnts/cntntsView.do?mi=150663&cntntsId=5267"  >전자민원창구</a>														<ul>
															<li><a href="/sanho-p/cm/cntnts/cntntsView.do?mi=150663&cntntsId=5267"  >민원안내</a></li>															<li><a href="/sanho-p/cm/cntnts/cntntsView.do?mi=150664&cntntsId=5268"  >홈에듀민원서비스</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=150665&bbsId=130331"  >묻고답하기</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=251093&bbsId=229999"  >민원예약하기</a></li>														</ul>
													<li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=255360&bbsId=234333"  >상품권구매공개방</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=258208&bbsId=237095"  >기관장출장공개</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 178213}">
										<h1>방과후학교</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=178214&bbsId=158342"  >방과후학교 게시판</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=178216&bbsId=158343"  >방과후학교 프로그램</a>														<ul>
															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=178216&bbsId=158343"  >로봇과학</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=178217&bbsId=158344"  >미술</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=178218&bbsId=158345"  >영어</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=178221&bbsId=158348"  >클레이아트</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=178223&bbsId=158349"  >독서논술</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=178224&bbsId=158350"  >한자속독</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=178225&bbsId=158351"  >컴퓨터</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=214263&bbsId=195505"  >요리</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=259534&bbsId=238353"  >드론</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=259535&bbsId=238354"  >바둑</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=259536&bbsId=238355"  >방송댄스</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=259537&bbsId=238356"  >큐브</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=274667&bbsId=253051"  >건축교실</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=274668&bbsId=253052"  >즐거운 수학 교실</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=274670&bbsId=253053"  >밴드</a></li>														</ul>
													<li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=178228&bbsId=158354"  >방과후학교 활동모습</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=272537&bbsId=251012"  >초등돌봄교실</a>														<ul>
															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=272537&bbsId=251012"  >초등돌봄교실게시판</a></li>															<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=272539&bbsId=251014"  >초등돌봄교실활동모습</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 276034}">
										<h1>농구부</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=276192&bbsId=254568"  >농구부활동모습</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=276193&bbsId=254569"  >각종대회출전계획</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=276194&bbsId=254570"  >위원회운영공지</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=276195&bbsId=254571"  >예산집행내역공개</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=276196&bbsId=254572"  >연수 및 간담회</a>													</li>
													<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=276197&bbsId=254573"  >공지사항</a>													</li>
												</ul>
											</nav>
</c:if>
	                	<!--END-->
	                </section>



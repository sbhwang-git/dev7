<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 17378}">
										<h1>학교 소개</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="17379"><a href="/sangil-p/gt/grt/selectGrtView.do?mi=17379"  >학교장 인사말</a>													</li>
													<li data-id="17375"><a href="/sangil-p/hm/hist/selectHistList.do?mi=17375"  >학교 연혁</a>													</li>
													<li data-id="46104"><a href="/sangil-p/ss/schulSymbol/selectSongSymbolInfo.do?mi=46104"  >학교 상징</a>													</li>
													<li data-id="46105"><a href="/sangil-p/cm/cntnts/cntntsView.do?mi=46105&cntntsId=10211"  >교육 목표</a>													</li>
													<li data-id="46106"><a href="#check" onclick="menuAccessCheck('46106', 'sangil-p')" >교직원 소개</a>													</li>
													<li data-id="46107"><a href="/sangil-p/cm/cntnts/cntntsView.do?mi=46107&cntntsId=10212"  >학교 현황</a>													</li>
													<li data-id="46108"><a href="/sangil-p/lm/location/view.do?mi=46108"  >찾아 오시는 길</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 46098}">
										<h1>교육 마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="46109"><a href="/sangil-p/na/ntt/selectNttList.do?mi=46109&bbsId=38755"  >공지사항</a>													</li>
													<li data-id="209073"><a href="/sangil-p/na/ntt/selectNttList.do?mi=209073&bbsId=188513"  >가정통신문</a>													</li>
													<li data-id="46111"><a href="/sangil-p/sv/schdulView/schdulCalendarView.do?mi=46111"  >학사 예고</a>													</li>
													<li data-id="46112"><a href="/sangil-p/dv/dietView/selectDietCalendarView.do?mi=46113"  >학교급식</a>														<ul>
															<li data-id="46113"><a href="/sangil-p/dv/dietView/selectDietCalendarView.do?mi=46113"  >월간 식단표</a></li>															<li data-id="46114"><a href="/sangil-p/na/ntt/selectNttList.do?mi=46114&bbsId=38759"  >급식 소식</a></li>															<li data-id="161698"><a href="/sangil-p/na/ntt/selectNttList.do?mi=161698&bbsId=141573"  >영양 상담란</a></li>															<li data-id="275804"><a href="/sangil-p/na/ntt/selectNttList.do?mi=275804&bbsId=254188"  >오늘 이렇게 먹었어요</a></li>														</ul>
													</li>
													<li data-id="46115"><a href="/sangil-p/na/ntt/selectNttList.do?mi=501566&bbsId=38760"  >보건소식</a>														<ul>
															<li data-id="501566"><a href="/sangil-p/na/ntt/selectNttList.do?mi=501566&bbsId=38760"  >보건소식</a></li>															<li data-id="186451"><a href="/sangil-p/na/ntt/selectNttList.do?mi=186451&bbsId=166269"  >성교육</a></li>															<li data-id="183504"><a href="/sangil-p/cm/cntnts/cntntsView.do?mi=183505&cntntsId=10213"  >금연</a></li>														</ul>
													</li>
													<li data-id="184909"><a href="/sangil-p/na/ntt/selectNttList.do?mi=184910&bbsId=164889"  >학교 폭력 예방</a>														<ul>
															<li data-id="184910"><a href="/sangil-p/na/ntt/selectNttList.do?mi=184910&bbsId=164889"  >자료실</a></li>															<li data-id="184911"><a href="/sangil-p/na/ntt/selectNttList.do?mi=184911&bbsId=164890"  >학교폭력 신고함</a></li>														</ul>
													</li>
													<li data-id="263602"><a href="/sangil-p/cm/cntnts/cntntsView.do?mi=505203&cntntsId=10214"  >안전알지</a>														<ul>
															<li data-id="505203"><a href="/sangil-p/cm/cntnts/cntntsView.do?mi=505203&cntntsId=10214"  >안전알지</a></li>															<li data-id="263616"><a href="/sangil-p/na/ntt/selectNttList.do?mi=263616&bbsId=242389"  >자료실</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 46099}">
										<h1>학생 마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="46117"><a href="/sangil-p/na/ntt/selectNttList.do?mi=46117&bbsId=38762"  >상일 갤러리</a>													</li>
													<li data-id="46118"><a href="/sangil-p/na/ntt/selectNttList.do?mi=46118&bbsId=38763"  >상일 동영상</a>													</li>
													<li data-id="46119"><a href="/sangil-p/cm/cntnts/cntntsView.do?mi=46121&cntntsId=10215"  >방과후 학교</a>														<ul>
															<li data-id="46121"><a href="/sangil-p/cm/cntnts/cntntsView.do?mi=46121&cntntsId=10215"  >프로그램</a></li>															<li data-id="46123"><a href="/sangil-p/na/ntt/selectNttList.do?mi=124346&bbsId=105346"  >게시판</a></li>															<li data-id="176279"><a href="/sangil-p/na/ntt/selectNttList.do?mi=176279&bbsId=156450"  >갤러리</a></li>															<li data-id="182971"><a href="/sangil-p/na/ntt/selectNttList.do?mi=182971&bbsId=162838"  >동영상</a></li>														</ul>
													</li>
													<li data-id="46124"><a href="/sangil-p/cm/cntnts/cntntsView.do?mi=46127&cntntsId=10216"  >돌봄 교실</a>														<ul>
															<li data-id="46127"><a href="/sangil-p/cm/cntnts/cntntsView.do?mi=46127&cntntsId=10216"  >프로그램</a></li>															<li data-id="46129"><a href="/sangil-p/na/ntt/selectNttList.do?mi=46129&bbsId=38772"  >돌봄 교실 1</a></li>															<li data-id="46130"><a href="/sangil-p/na/ntt/selectNttList.do?mi=46130&bbsId=38773"  >돌봄 교실 2</a></li>															<li data-id="177427"><a href="/sangil-p/na/ntt/selectNttList.do?mi=177427&bbsId=157577"  >갤러리</a></li>														</ul>
													</li>
													<li data-id="261858"><a href="/sangil-p/na/ntt/selectNttList.do?mi=261858&bbsId=240634"  >전교학생회</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 46100}">
										<h1>교사 마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="46133"><a href="#check" onclick="menuAccessCheck('46133', 'sangil-p')" >교무 알림방</a>														<ul>
															<li data-id="124231"><a href="#check" onclick="menuAccessCheck('124231', 'sangil-p')" >행정</a></li>															<li data-id="124232"><a href="#check" onclick="menuAccessCheck('124232', 'sangil-p')" >교무</a></li>														</ul>
													</li>
													<li data-id="46140"><a href="#check" onclick="menuAccessCheck('46140', 'sangil-p')" >업무 자료실</a>														<ul>
															<li data-id="124239"><a href="#check" onclick="menuAccessCheck('124239', 'sangil-p')" >교무기획부</a></li>															<li data-id="124240"><a href="#check" onclick="menuAccessCheck('124240', 'sangil-p')" >연구기획부</a></li>															<li data-id="199769"><a href="#check" onclick="menuAccessCheck('199769', 'sangil-p')" >인성안전부</a></li>															<li data-id="124242"><a href="#check" onclick="menuAccessCheck('124242', 'sangil-p')" >정보과학부</a></li>															<li data-id="124246"><a href="#check" onclick="menuAccessCheck('124246', 'sangil-p')" >체육문화부</a></li>															<li data-id="199771"><a href="#check" onclick="menuAccessCheck('199771', 'sangil-p')" >방과후교육부</a></li>															<li data-id="124247"><a href="#check" onclick="menuAccessCheck('124247', 'sangil-p')" >행정지원부</a></li>														</ul>
													</li>
													<li data-id="214141"><a href="/sangil-p/na/ntt/selectNttList.do?mi=214141&bbsId=193574"  >정보기기 AS 신청</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 46101}">
										<h1>커뮤니티</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="46142"><a href="/sangil-p/cv/clashmpg/selectChViewList.do?mi=46142"  >학급 홈페이지</a>													</li>
													<li data-id="46146"><a href="/sangil-p/na/ntt/selectNttList.do?mi=46146&bbsId=38788"  >자유 게시판</a>													</li>
													<li data-id="46144"><a href="/sangil-p/na/ntt/selectNttList.do?mi=46144&bbsId=38786"  >칭찬합시다</a>													</li>
													<li data-id="185379"><a href="/sangil-p/na/ntt/selectNttList.do?mi=185379&bbsId=165315"  >해양소년단</a>													</li>
													<li data-id="46147"><a href="/sangil-p/na/ntt/selectNttList.do?mi=46147&bbsId=38789"  >상담실</a>													</li>
													<li data-id="184013"><a href="/sangil-p/na/ntt/selectNttList.do?mi=184013&bbsId=163987"  >드림레터</a>													</li>
													<li data-id="46149"><a href="/sangil-p/vb/visitorsbookList.do?mi=46149"  >방명록</a>													</li>
													<li data-id="153970"><a href="/sangil-p/na/ntt/selectNttList.do?mi=153970&bbsId=133667"  >졸업생 마당</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 46102}">
										<h1>정보 공개 청구</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="46110"><a href="/sangil-p/na/ntt/selectNttList.do?mi=46110&bbsId=177379"  >학교 규칙</a>													</li>
													<li data-id="46156"><a href="/sangil-p/na/ntt/selectNttList.do?mi=46202&bbsId=38839"  >학교운영위원회</a>														<ul>
															<li data-id="154703"><a href="/sangil-p/common/coming.do?mi=154703"  >운영위원회 소개</a></li>															<li data-id="46202"><a href="/sangil-p/na/ntt/selectNttList.do?mi=46202&bbsId=38839"  >운영위원회 게시판</a></li>														</ul>
													</li>
													<li data-id="154700"><a href="/sangil-p/na/ntt/selectNttList.do?mi=154700&bbsId=134433"  >학생 학부모가 참여하는 학교예산 편성</a>													</li>
													<li data-id="46203"><a href="/sangil-p/na/ntt/selectNttList.do?mi=500901&bbsId=38840"  >학교회계현황</a>														<ul>
															<li data-id="500901"><a href="/sangil-p/na/ntt/selectNttList.do?mi=500901&bbsId=38840"  >학교회계현황</a></li>															<li data-id="194931"><a href="/sangil-p/na/ntt/selectNttList.do?mi=194931&bbsId=174607"  >학부모 예산 참여방</a></li>														</ul>
													</li>
													<li data-id="46211"><a href="/sangil-p/na/ntt/selectNttList.do?mi=46211&bbsId=38847"  >업무추진비공개방</a>													</li>
													<li data-id="255467"><a href="/sangil-p/na/ntt/selectNttList.do?mi=255467&bbsId=234435"  >상품권구매공개방</a>													</li>
													<li data-id="46204"><a href="/sangil-p/common/civCompInfo.do?mi=154701"  >전자민원창구</a>														<ul>
															<li data-id="154701"><a href="/sangil-p/common/civCompInfo.do?mi=154701"  >민원안내</a></li>															<li data-id="154702"><a href="/sangil-p/common/infoedu.do?mi=154702"  >홈에듀민원서비스</a></li>															<li data-id="187603"><a href="/sangil-p/na/ntt/selectNttList.do?mi=187603&bbsId=167369"  >민원상담(묻고답하기)</a></li>														</ul>
													</li>
													<li data-id="46206"><a href="/sangil-p/common/openInfoSys.do?mi=46205"  >정보공개방</a>														<ul>
															<li data-id="46205"><a href="/sangil-p/common/openInfoSys.do?mi=46205"  >정보공개제도안내</a></li>															<li data-id="46208"><a href="/sangil-p/na/ntt/selectNttList.do?mi=46208&bbsId=38844"  >정보공개관련서식</a></li>															<li data-id="46207"><a href="/sangil-p/api/openApi.do?mi=46207"  >정보목록</a></li>															<li data-id="281840"><a href="/sangil-p/na/ntt/selectNttList.do?mi=281840&bbsId=260127"  >사전정보공표목록</a></li>															<li data-id="193270"><a href="/sangil-p/cm/cntnts/cntntsView.do?mi=193270&cntntsId=10217"  >정보공개담당자안내</a></li>														</ul>
													</li>
													<li data-id="46212"><a href="/sangil-p/na/ntt/selectNttList.do?mi=46212&bbsId=38848"  >학교업무혁신방</a>													</li>
													<li data-id="46213"><a href="/sangil-p/cm/cntnts/cntntsView.do?mi=46213&cntntsId=13797"  >저작권신고</a>													</li>
													<li data-id="46215"><a href="/sangil-p/common/infoApply.do?mi=46215"  >정보공개청구</a>													</li>
													<li data-id="168796"><a href="/sangil-p/na/ntt/selectNttList.do?mi=168796&bbsId=148826"  >공무원부패신고</a>													</li>
													<li data-id="240978"><a href="/sangil-p/na/ntt/selectNttList.do?mi=240978&bbsId=220041"  >영상정보처리기기운영방침</a>													</li>
													<li data-id="252672"><a href="/sangil-p/na/ntt/selectNttList.do?mi=252672&bbsId=231697"  >학사계획공개</a>													</li>
													<li data-id="258248"><a href="/sangil-p/na/ntt/selectNttList.do?mi=258248&bbsId=237132"  >기관장출장공개</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 223705}">
										<h1>감성키움교육</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="504813"><a href="/sangil-p/common/dataing.do?mi=504813"  >감성키움교육</a>													</li>
													<li data-id="223706"><a href="/sangil-p/common/dataing.do?mi=504210"  >배려의 감성</a>														<ul>
															<li data-id="504210"><a href="/sangil-p/common/dataing.do?mi=504210"  >배려의 감성</a></li>															<li data-id="223707"><a href="/sangil-p/vb/visitorsbookList.do?mi=223707"  >나만의 배려 사전</a></li>															<li data-id="223708"><a href="/sangil-p/vb/visitorsbookList.do?mi=223708"  >힘이 되는 따뜻한 말 한마디</a></li>														</ul>
													</li>
													<li data-id="186189"><a href="#check" onclick="menuAccessCheck('186189', 'sangil-p')" >가족사랑 갤러리</a>													</li>
												</ul>
											</nav>
</c:if>
	                	<!--END-->
	                </section>



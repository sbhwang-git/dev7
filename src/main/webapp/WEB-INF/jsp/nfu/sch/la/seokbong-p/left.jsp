<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 24994}">
										<h1>학교소개</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/seokbong-p/gt/grt/selectGrtView.do?mi=24995"  >학교장인사말</a>													</li>
													<li><a href="/seokbong-p/hm/hist/selectHistList.do?mi=24991"  >학교연혁</a>													</li>
													<li><a href="/seokbong-p/ss/schulSymbol/selectSchulSymbolInfo.do?mi=52726"  >학교상징</a>													</li>
													<li><a href="/seokbong-p/cm/cntnts/cntntsView.do?mi=52727&cntntsId=5025"  >학교현황</a>													</li>
													<li><a href="/seokbong-p/cm/cntnts/cntntsView.do?mi=129990&cntntsId=5030"  >교육목표</a>													</li>
													<li><a href="/seokbong-p/ss/schulSong/selectSchulSongView.do?mi=129992"  >교가</a>													</li>
													<li><a href="/seokbong-p/jo/jobshare/selectJobShareView.do?mi=52728"  >교직원소개</a>													</li>
													<li><a href="/seokbong-p/lm/location/view.do?mi=52729"  >오시는 길</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=75365&bbsId=64334"  >공지사항</a>													</li>
													<li><a href="/seokbong-p/sv/schdulView/schdulCalendarView.do?mi=82119"  >학사운영안내</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=82130&bbsId=70499"  >석봉교육앨범</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 52730}">
										<h1>우리들세상</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/seokbong-p/cv/clashmpg/selectChViewList.do?mi=52731"  >학급홈페이지</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=231319&bbsId=210644"  >어린이회 활동</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=275412&bbsId=253751"  >Wee클래스</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52735&bbsId=44448"  >청소년 단체</a>													</li>
													<li><a href="/seokbong-p/cm/cntnts/cntntsView.do?mi=184619&cntntsId=5040"  >방과후 학교</a>														<ul>
															<li><a href="/seokbong-p/cm/cntnts/cntntsView.do?mi=184619&cntntsId=5040"  >비전 및 목표</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=184621&bbsId=164596"  >공지사항</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=227998&bbsId=207326"  >강좌안내</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=184625&bbsId=164600"  >돌봄교실 1</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=184627&bbsId=164602"  >돌봄교실 2</a></li>														</ul>
													<li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52737&bbsId=44450"  >SBS 방송부</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=155364&bbsId=135110"  >자유게시판</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 52739}">
										<h1>교직원 마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52740&bbsId=44452"  >일과운영</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52741&bbsId=44453"  >일과반영자료</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=136512&bbsId=116246"  >자료제출</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52742&bbsId=44454"  >업무자료실</a>														<ul>
															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=227723&bbsId=207046"  >교감</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=227724&bbsId=207047"  >교무운영부</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=227725&bbsId=207048"  >연구기획부</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=227726&bbsId=207049"  >인성안전부</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=227727&bbsId=207050"  >과학정보부</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=227728&bbsId=207051"  >예체능부</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=227729&bbsId=207052"  >방과후교육부</a></li>														</ul>
													<li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52748&bbsId=44460"  >행정실</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=259162&bbsId=238026"  >학년 자료실</a>														<ul>
															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=259162&bbsId=238026"  >1학년</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=259164&bbsId=238028"  >2학년</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=259165&bbsId=238029"  >3학년</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=259166&bbsId=238030"  >4학년</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=259167&bbsId=238031"  >5학년</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=259168&bbsId=242571"  >6학년</a></li>														</ul>
													<li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=275761&bbsId=254129"  >연수지명번호</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=242061&bbsId=221189"  >출장 복명</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=155326&bbsId=135072"  >연수자료실</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=247952&bbsId=226898"  >포상추천 대상자 공개</a>													</li>
													<li><a href="/seokbong-p/common/coming.do?mi=52746"  >정보기기보수</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 52750}">
										<h1>학부모 마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52751&bbsId=44462"  >월교육과정운영안내</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52752&bbsId=44463"  >가정통신문</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=177981&bbsId=159267"  >학교홍보</a>														<ul>
															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=177981&bbsId=159267"  >홍보자료제출</a></li>														</ul>
													<li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=234245&bbsId=213365"  >학부모광장</a>														<ul>
															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=234245&bbsId=213365"  >건의합니다</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=153208&bbsId=132878"  >학부모회 활동</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=234418&bbsId=213583"  >교원능력개발평가</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 52758}">
										<h1>좋은수업도움센터</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52759&bbsId=138843"  >좋은 수업 지원센터</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 52763}">
										<h1>연구학교</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/seokbong-p/cm/cntnts/cntntsView.do?mi=216708&cntntsId=5047"  >2014.나라사랑교육</a>														<ul>
															<li><a href="/seokbong-p/cm/cntnts/cntntsView.do?mi=216708&cntntsId=5047"  >운영 개요</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=216709&bbsId=196003"  >운영계획서 및 보고서</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=222779&bbsId=202304"  >추진 과정</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=222785&bbsId=201955"  >ROAD 프로젝트</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=225921&bbsId=205208"  >활동자료실</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=222794&bbsId=201962"  >나라사랑 사진방</a></li>															<li><a href="/seokbong-p/common/coming.do?mi=222430"  >독도사랑 Live</a></li>														</ul>
													<li>
													<li><a href="#?mi=208339"  >2013독도교육거점학교</a>														<ul>
															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=208340&bbsId=187767"  >사이버과제</a></li>														</ul>
													<li>
													<li><a href="/seokbong-p/cm/cntnts/cntntsView.do?mi=155346&cntntsId=5047"  >2011-2012정책연구학교</a>														<ul>
															<li><a href="/seokbong-p/cm/cntnts/cntntsView.do?mi=155346&cntntsId=5047"  >운영개요</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=151153&bbsId=130796"  >운영자료실</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=160915&bbsId=140771"  >연수자료실</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=186549&bbsId=166367"  >활동자료실</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=160891&bbsId=140749"  >활동앨범</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=186550&bbsId=166365"  >학년자료실</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=162993&bbsId=142966"  >자유탐구교실</a></li>															<li><a href="/seokbong-p/common/coming.do?mi=161896"  >에너지교실</a></li>															<li><a href="/seokbong-p/common/coming.do?mi=160893"  >SESE나라 동아리</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=173958&bbsId=154168"  >사이버과제</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=186467&bbsId=166285"  >석봉에너지소식지</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=182432&bbsId=162321"  >학부모마당</a></li>														</ul>
													<li>
													<li><a href="/seokbong-p/common/coming.do?mi=52799"  >2010-2011 녹색학교</a>														<ul>
															<li><a href="/seokbong-p/common/coming.do?mi=52799"  >운영소개</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52800&bbsId=44509"  >운영자료방</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52801&bbsId=130270"  >학년별자료방</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=156740&bbsId=136469"  >교육과정연계활동</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52802&bbsId=44510"  >활동사진방</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=156699&bbsId=136411"  >석봉의사계</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=156704&bbsId=136415"  >학교숲동아리</a></li>														</ul>
													<li>
													<li><a href="/seokbong-p/common/coming.do?mi=52765"  >2010선도학교</a>														<ul>
															<li><a href="/seokbong-p/common/coming.do?mi=52765"  >선도학교 운영개요(2010)</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52766&bbsId=44476"  >선도학교 운영자료실(2010)</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52775&bbsId=44486"  >선도학교활동자료실(2010)</a></li>														</ul>
													<li>
													<li><a href="/seokbong-p/common/coming.do?mi=52771"  >2009시범학교</a>														<ul>
															<li><a href="/seokbong-p/common/coming.do?mi=52771"  >시범학교 운영개요(2009)</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52772&bbsId=44482"  >시범학교 운영자료실(2009)</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52774&bbsId=44484"  >시범학교 사진자료실(2009)</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=160868&bbsId=140731"  >교수학습지도안</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 52785}">
										<h1>정보공개방</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52786&bbsId=44497"  >학교규칙</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52788&bbsId=44499"  >학교급식안내</a>														<ul>
															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=172855&bbsId=152983"  >사이버영양상담실</a></li>															<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=172856&bbsId=152984"  >질문과 답변</a></li>															<li><a href="/seokbong-p/dv/dietView/selectDietCalendarView.do?mi=82120"  >오늘의 식단</a></li>														</ul>
													<li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=225659&bbsId=204938"  >학교보건안내</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52789&bbsId=44500"  >학교운영위원회</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52790&bbsId=117433"  >학교회계현황</a>													</li>
													<li><a href="/seokbong-p/common/coming.do?mi=52791"  >사전정보공표</a>													</li>
													<li><a href="/seokbong-p/common/coming.do?mi=52792"  >정보공개제도안내</a>													</li>
													<li><a href="/seokbong-p/api/openApi.do?mi=52793"  >정보목록</a>													</li>
													<li><a href="/seokbong-p/common/infoApply.do?mi=136513"  >정보공개창구</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52795&bbsId=44505"  >업무추진비</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=258268&bbsId=237152"  >기관장출장공개</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=273864&bbsId=252275"  >CCTV</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 181640}">
										<h1>병설유치원</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/seokbong-p/cm/cntnts/cntntsView.do?mi=191039&cntntsId=5057"  >유치원소개</a>													</li>
													<li><a href="/seokbong-p/common/coming.do?mi=181641"  >나눔반</a>													</li>
													<li><a href="/seokbong-p/common/coming.do?mi=181644"  >고운반</a>													</li>
													<li><a href="/seokbong-p/common/coming.do?mi=181645"  >도움반</a>													</li>
													<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=209863&bbsId=213583"  >교원능력개발평가</a>													</li>
												</ul>
											</nav>
</c:if>
	                	<!--END-->
	                </section>



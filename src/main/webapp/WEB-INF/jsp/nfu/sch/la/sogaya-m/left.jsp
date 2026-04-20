<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 243584}">
										<h1>학교소개</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/sogaya-m/gt/grt/selectGrtView.do?mi=243585"  >학교장인사말</a>													</li>
													<li><a href="/sogaya-m/hm/hist/selectHistList.do?mi=243586"  >학교연혁</a>													</li>
													<li><a href="/sogaya-m/cm/cntnts/cntntsView.do?mi=244770&cntntsId=5117"  >학교현황</a>													</li>
													<li><a href="/sogaya-m/ss/schulSymbol/selectSongSymbolInfo.do?mi=247822"  >학교상징</a>													</li>
													<li><a href="/sogaya-m/common/coming.do?mi=244878"  >교육목표 및 특색사업</a>													</li>
													<li><a href="/sogaya-m/jo/jobshare/selectJobShareView.do?mi=244771"  >교직원현황</a>													</li>
													<li><a href="/sogaya-m/cm/cntnts/cntntsView.do?mi=244877&cntntsId=5130"  >오시는 길 및 학습동배치도</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 243587}">
										<h1>학교소식</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243588&bbsId=222707"  >공지사항</a>													</li>
													<li><a href="/sogaya-m/sv/schdulView/schdulCalendarView.do?mi=243590"  >월중행사</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243605&bbsId=222715"  >가정통신문</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243597&bbsId=230820"  >소가야소식</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243592&bbsId=222713"  >급식소식</a>														<ul>
															<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243592&bbsId=222713"  >급식게시판</a></li>															<li><a href="/sogaya-m/dv/dietView/selectDietCalendarView.do?mi=243593"  >식단표</a></li>															<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=250820&bbsId=229704"  >급식사진</a></li>														</ul>
													<li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243595&bbsId=222714"  >보건소식</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243589&bbsId=222664"  >행사사진</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243596&bbsId=222718"  >행사동영상</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=270900&bbsId=249463"  >청렴홍보</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 243598}">
										<h1>학생마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=255175&bbsId=234150"  >학교폭력 예방 및 신고</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244884&bbsId=223889"  >학생 상담실</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244887&bbsId=223892"  >진로진학정보</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244881&bbsId=230794"  >전교 학생회</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243603&bbsId=222712"  >동아리방</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=272288&bbsId=250761"  >자유주제발표방</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=275695&bbsId=254059"  >학습자료</a>														<ul>
															<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=275695&bbsId=254059"  >과학 3학년</a></li>															<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=282611&bbsId=260862"  >수학 3학년</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 243600}">
										<h1>선생님마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244885&bbsId=223890"  >업무 및 연수 자료실</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 272057}">
										<h1>소프트웨어교육</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=272058&bbsId=250503"  >자료실</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=272059&bbsId=250504"  >사진방</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 243602}">
										<h1>자유학기제</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251821&bbsId=230787"  >자료실</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251822&bbsId=230788"  >사진방</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 243606}">
										<h1>방과후학교</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243607&bbsId=230012"  >게시판</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251826&bbsId=230795"  >사진방</a>														<ul>
															<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251826&bbsId=230795"  >교과</a></li>															<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251827&bbsId=230796"  >예술</a></li>															<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251828&bbsId=230797"  >체육</a></li>															<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251829&bbsId=230798"  >기타</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 244772}">
										<h1>정보공개방</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244889&bbsId=223894"  >학교규칙</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244890&bbsId=228604"  >교육과정운영계획</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244891&bbsId=223895"  >학교운영위원회</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244892&bbsId=223896"  >학교회계현황</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=249755&bbsId=235256"  >개인정보처리방침</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=273839&bbsId=252250"  >영상정보처리지침</a>													</li>
													<li><a href="/sogaya-m/common/coming.do?mi=253729"  >정보공개</a>														<ul>
															<li><a href="/sogaya-m/common/coming.do?mi=253729"  >정보공개제도</a></li>															<li><a href="/sogaya-m/api/openApi.do?mi=249031"  >정보공개목록</a></li>															<li><a href="/sogaya-m/common/coming.do?mi=254046"  >사전정보공표</a></li>															<li><a href="/sogaya-m/common/coming.do?mi=253581"  >정보공개포털</a></li>															<li><a href="/sogaya-m/common/coming.do?mi=256306"  >비공개정보대상목록</a></li>														</ul>
													<li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244896&bbsId=223897"  >업무추진비 공개</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251831&bbsId=230800"  >발전기금 공개</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251833&bbsId=230801"  >전자민원 창구</a>														<ul>
															<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251833&bbsId=230801"  >민원처리 안내</a></li>															<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251834&bbsId=230802"  >홈에듀민원서비스</a></li>															<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251835&bbsId=230803"  >민원상담</a></li>														</ul>
													<li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=258284&bbsId=237168"  >기관장출장공개</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=276232&bbsId=254602"  >기타공개자료</a>													</li>
													<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=278068&bbsId=256427"  >학생/학부모가 참여하는 학교예산편성</a>													</li>
												</ul>
											</nav>
</c:if>
	                	<!--END-->
	                </section>



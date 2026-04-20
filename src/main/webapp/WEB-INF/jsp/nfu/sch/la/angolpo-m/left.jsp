<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 90592}">
										<h1>학교안내</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/angolpo-m/gt/grt/selectGrtView.do?mi=90593"  >학교장인사말</a>													</li>
													<li><a href="/angolpo-m/hm/hist/selectHistList.do?mi=90594"  >학교연혁</a>													</li>
													<li><a href="/angolpo-m/ss/schulSymbol/selectSongSymbolInfo.do?mi=121079"  >학교상징</a>													</li>
													<li><a href="/angolpo-m/cm/cntnts/cntntsView.do?mi=502290&cntntsId=11256"  >학교현황</a>														<ul>
															<li><a href="/angolpo-m/cm/cntnts/cntntsView.do?mi=502290&cntntsId=11256"  >학교현황</a></li>															<li><a href="/angolpo-m/cm/cntnts/cntntsView.do?mi=242454&cntntsId=13242"  >학교알리미</a></li>														</ul>
													</li>
													<li><a href="/angolpo-m/cm/cntnts/cntntsView.do?mi=121081&cntntsId=11257"  >교육의 기본방향</a>													</li>
													<li><a href="/angolpo-m/cm/cntnts/cntntsView.do?mi=157287&cntntsId=11258"  >교육정책방향 및 실천내용</a>													</li>
													<li><a href="/angolpo-m/cm/cntnts/cntntsView.do?mi=121082&cntntsId=11259"  >특색교육활동</a>													</li>
													<li><a href="/angolpo-m/cm/cntnts/cntntsView.do?mi=121101&cntntsId=11260"  >교실위치안내도</a>													</li>
													<li><a href="/angolpo-m/ss/schulSong/selectSchulSongView.do?mi=121100"  >교가듣기</a>													</li>
													<li><a href="/angolpo-m/jo/jobshare/selectJobShareView.do?mi=121103"  >교직원소개</a>													</li>
													<li><a href="/angolpo-m/lm/location/view.do?mi=121104"  >오시는 길</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 90603}">
										<h1>학생마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121109&bbsId=102351"  >학생회게시판</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121111&bbsId=230863"  >방과후 학교</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121148&bbsId=102386"  >교수학습도움센터</a>														<ul>
															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121148&bbsId=102386"  >교과자료실</a></li>															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121181&bbsId=102415"  >Native Speake</a></li>															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121182&bbsId=102416"  >1일 한자</a></li>															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121185&bbsId=102418"  >추천사이트</a></li>														</ul>
													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=155983&bbsId=135740"  >진로진학마당</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=171488&bbsId=151605"  >Wee 클래스</a>														<ul>
															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=171488&bbsId=151605"  >사이버상담실</a></li>															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=171489&bbsId=151604"  >상담게시판</a></li>														</ul>
													</li>
													<li><a href="/angolpo-m/cv/clashmpg/selectChViewList.do?mi=233560"  >우리교실</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=182977&bbsId=162873"  >안골포중영재학급</a>														<ul>
															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=182977&bbsId=162873"  >공지사항</a></li>															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=182975&bbsId=162942"  >과제제출방</a></li>															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=182976&bbsId=162875"  >자료실</a></li>															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=182974&bbsId=162874"  >게시판</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 90609}">
										<h1>학부모마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121205&bbsId=102434"  >가정통신문</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121206&bbsId=102435"  >의견함</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121207&bbsId=102436"  >불법찬조금신고센터</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121208&bbsId=102437"  >학교예산학부모참여방</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 90605}">
										<h1>교사마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=90606&bbsId=77676"  >교사나눔터</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=190145&bbsId=169742"  >정보화기기유지보수신청</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121265&bbsId=102491"  >교사연수자료</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 90595}">
										<h1>알림방</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=90596&bbsId=77672"  >학교소식</a>														<ul>
															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=90596&bbsId=77672"  >공지사항</a></li>															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=90597&bbsId=77628"  >행사앨범</a></li>														</ul>
													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121230&bbsId=102456"  >행사보도자료</a>													</li>
													<li><a href="/angolpo-m/sv/schdulView/schdulCalendarView.do?mi=90598"  >행사일정</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121233&bbsId=102459"  >봉사활동안내</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121235&bbsId=102461"  >행정실공지</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=90600&bbsId=77673"  >학교급식안내</a>														<ul>
															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=90600&bbsId=77673"  >급식게시판</a></li>															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=169702&bbsId=149793"  >사이버 영양상담실</a></li>															<li><a href="/angolpo-m/dv/dietView/selectDietCalendarView.do?mi=90601"  >식단표</a></li>															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=155984&bbsId=135741"  >묻고 답하기</a></li>															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=254509&bbsId=233455"  >급식사진방</a></li>														</ul>
													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121237&bbsId=102463"  >보건실공지</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=268362&bbsId=246885"  >학교발전기금현황</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=268363&bbsId=246886"  >업무추진비공개</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=268364&bbsId=246887"  >상품권구매공개</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=268365&bbsId=246888"  >학부모참여학교예산편성</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 90607}">
										<h1>정보공개방</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121240&bbsId=102466"  >학교규칙</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121241&bbsId=102467"  >교육과정운영계획</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121242&bbsId=102468"  >학교운영위원회</a>													</li>
													<li><a href="/angolpo-m/common/intCivComp.do?mi=121249"  >전자민원창구</a>														<ul>
															<li><a href="/angolpo-m/common/intCivComp.do?mi=121249"  >전자민원창구안내</a></li>															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=172546&bbsId=152671"  >묻고답하기</a></li>															<li><a href="/angolpo-m/common/infoedu.do?mi=121254"  >홈에듀민원서비스</a></li>														</ul>
													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=172538&bbsId=152665"  >학교회계현황</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=503212&bbsId=256613"  >정보공개</a>														<ul>
															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=503212&bbsId=256613"  >정보공개</a></li>															<li><a href="/angolpo-m/common/openInfoSys.do?mi=121245"  >정보공개제도안내</a></li>															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=270832&bbsId=256614"  >사전정보공표</a></li>															<li><a href="/angolpo-m/api/openApi.do?mi=121244"  >정보공개목록</a></li>															<li><a href="/angolpo-m/common/infoApply.do?mi=172541"  >정보공개창구</a></li>															<li><a href="/angolpo-m/cm/cntnts/cntntsView.do?mi=193995&cntntsId=11262"  >정보공개 담당자 안내</a></li>														</ul>
													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=254887&bbsId=233851"  >입찰공고</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=258336&bbsId=237221"  >기관장출장공개</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=121243&bbsId=102469"  >업무추진비공개</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 192458}">
										<h1>학교폭력예방</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=192460&bbsId=172041"  >학교폭력예방교육자료</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=192459&bbsId=172040"  >학교폭력신고</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 224706}">
										<h1>자유학기제</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=504204&bbsId=203978"  >자유학기제</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=240502&bbsId=219556"  >운영계획</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=240503&bbsId=219557"  >교과수업</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=504555&bbsId=219558"  >자유학기활동</a>														<ul>
															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=504555&bbsId=219558"  >자유학기활동</a></li>															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=252144&bbsId=231138"  >진로탐색활동</a></li>															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=252145&bbsId=231139"  >주제선택활동</a></li>															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=252146&bbsId=231140"  >예술체육활동</a></li>															<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=252147&bbsId=231141"  >동아리활동</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 278190}">
										<h1>정다운학교(연구시범)</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=278191&bbsId=256612"  >운영계획</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=278192&bbsId=256566"  >체험활동</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=278193&bbsId=256567"  >교과활동</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=278194&bbsId=256569"  >교사동아리</a>													</li>
													<li><a href="/angolpo-m/na/ntt/selectNttList.do?mi=278749&bbsId=257126"  >함께누리</a>													</li>
												</ul>
											</nav>
</c:if>
	                	<!--END-->
	                </section>



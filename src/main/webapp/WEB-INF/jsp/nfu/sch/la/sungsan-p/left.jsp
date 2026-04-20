<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 39070}">
										<h1>학교소개</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="39071"><a href="/sungsan-p/gt/grt/selectGrtView.do?mi=39071"  >학교장인사말</a>													</li>
													<li data-id="39067"><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=62829&cntntsId=5199"  >교육방향</a>														<ul>
															<li data-id="62829"><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=62829&cntntsId=5199"  >교육목표</a></li>															<li data-id="62830"><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=62830&cntntsId=5200"  >학교장 경영관</a></li>														</ul>
													</li>
													<li data-id="62755"><a href="/sungsan-p/hm/hist/selectHistList.do?mi=62755"  >학교연혁</a>													</li>
													<li data-id="62756"><a href="/sungsan-p/ss/schulSymbol/selectSchulSymbolInfo.do?mi=500123"  >학교상징</a>														<ul>
															<li data-id="500123"><a href="/sungsan-p/ss/schulSymbol/selectSchulSymbolInfo.do?mi=500123"  >학교상징</a></li>															<li data-id="72104"><a href="/sungsan-p/ss/schulSong/selectSchulSongView.do?mi=72104"  >교가</a></li>															<li data-id="170025"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=170025&bbsId=150135"  >교가 악보</a></li>														</ul>
													</li>
													<li data-id="275214"><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=275214&cntntsId=5203"  >학교현황</a>													</li>
													<li data-id="275215"><a href="/sungsan-p/jo/jobshare/selectJobShareView.do?mi=275215"  >교직원소개</a>													</li>
													<li data-id="62828"><a href="/sungsan-p/lm/location/view.do?mi=62828"  >오시는 길</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 62834}">
										<h1>학교소식</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="62835"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62835&bbsId=53255"  >공지사항</a>													</li>
													<li data-id="62836"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62836&bbsId=53256"  >가정통신문</a>													</li>
													<li data-id="62838"><a href="/sungsan-p/dv/dietView/selectDietCalendarView.do?mi=62848"  >급식실</a>														<ul>
															<li data-id="62848"><a href="/sungsan-p/dv/dietView/selectDietCalendarView.do?mi=62848"  >이달의 식단</a></li>															<li data-id="260720"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=260720&bbsId=239594"  >급식운영</a></li>															<li data-id="260722"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=260722&bbsId=239599"  >급식사진방</a></li>															<li data-id="260717"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=260717&bbsId=239596"  >급식의견함</a></li>															<li data-id="260719"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=260719&bbsId=239597"  >영양상담실</a></li>															<li data-id="62847"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62847&bbsId=53263"  >급식 게시판(~2016)</a></li>														</ul>
													</li>
													<li data-id="62840"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62841&bbsId=53257"  >학교앨범</a>														<ul>
															<li data-id="62841"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62841&bbsId=53257"  >앨범 자료</a></li>															<li data-id="62844"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62844&bbsId=53260"  >동영상 자료</a></li>														</ul>
													</li>
													<li data-id="63095"><a href="/sungsan-p/sv/schdulView/schdulCalendarView.do?mi=63095"  >행사일정</a>													</li>
													<li data-id="205863"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=205864&bbsId=185209"  >방과후 학교</a>														<ul>
															<li data-id="205864"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=205864&bbsId=185209"  >게시판</a></li>															<li data-id="205865"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=205865&bbsId=185210"  >앨범</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 62851}">
										<h1>학생마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="62852"><a href="/sungsan-p/cv/clashmpg/selectChViewList.do?mi=62852"  >학급홈페이지</a>													</li>
													<li data-id="62853"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62853&bbsId=53268"  >이야기 나누기</a>													</li>
													<li data-id="62854"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62854&bbsId=53269"  >학생생활규정</a>													</li>
													<li data-id="62856"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62856&bbsId=53271"  >건의함</a>													</li>
													<li data-id="62858"><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=62859&cntntsId=5469"  >자율학습센터</a>														<ul>
															<li data-id="62859"><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=62859&cntntsId=5469"  >새미학습</a></li>															<li data-id="62860"><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=62860&cntntsId=5470"  >에듀넷</a></li>														</ul>
													</li>
													<li data-id="192145"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=192145&bbsId=171712"  >학교폭력신고</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 62929}">
										<h1>교사마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="62930"><a href="#check" onclick="menuAccessCheck('62930', 'sungsan-p')" >자유게시판</a>													</li>
													<li data-id="62931"><a href="#check" onclick="menuAccessCheck('62931', 'sungsan-p')" >업무자료실</a>														<ul>
															<li data-id="62932"><a href="#check" onclick="menuAccessCheck('62932', 'sungsan-p')" >계별업무계획</a></li>															<li data-id="62933"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62933&bbsId=53331"  >각종양식</a></li>														</ul>
													</li>
													<li data-id="62934"><a href="#check" onclick="menuAccessCheck('62934', 'sungsan-p')" >교육연수자료실</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 62935}">
										<h1>열린마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="167844"><a href="/sungsan-p/common/civCompInfo.do?mi=167844"  >전자민원 서비스 안내</a>													</li>
													<li data-id="62937"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62937&bbsId=53334"  >학부모 게시판</a>													</li>
													<li data-id="62936"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62936&bbsId=53333"  >묻고답하기(학생-학부모)</a>													</li>
													<li data-id="62938"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62938&bbsId=53335"  >동문회 게시판</a>													</li>
													<li data-id="62939"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=500128&bbsId=53336"  >학교운영위원회</a>														<ul>
															<li data-id="500128"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=500128&bbsId=53336"  >학교운영위원회</a></li>															<li data-id="208700"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=208700&bbsId=188161"  >학교운영위원회 회의록</a></li>														</ul>
													</li>
													<li data-id="167843"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=167843&bbsId=147857"  >부패신고(클린신고센터)</a>													</li>
													<li data-id="272562"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=272563&bbsId=251034"  >학부모참여예산방</a>														<ul>
															<li data-id="272563"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=272563&bbsId=251034"  >학부모참여예산방</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 62940}">
										<h1>정보공개방</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="229047"><a href="/sungsan-p/common/openInfoSys.do?mi=229047"  >정보공개제도 안내</a>													</li>
													<li data-id="189476"><a href="/sungsan-p/api/openApi.do?mi=189476"  >정보공개목록</a>													</li>
													<li data-id="62941"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62941&bbsId=53337"  >교육과정 운영계획</a>													</li>
													<li data-id="62942"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62942&bbsId=53338"  >수행평가 계획</a>													</li>
													<li data-id="62943"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62943&bbsId=53339"  >학교규칙</a>													</li>
													<li data-id="62944"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62944&bbsId=53340"  >학교회계예결산</a>													</li>
													<li data-id="62945"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62945&bbsId=53341"  >업무추진비 공개방</a>													</li>
													<li data-id="174791"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=174791&bbsId=155003"  >신용카드 사용 공개방</a>													</li>
													<li data-id="62946"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62946&bbsId=53342"  >학교발전기금현황</a>													</li>
													<li data-id="170393"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=170393&bbsId=150495"  >수의계약 공개</a>													</li>
													<li data-id="195353"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=195353&bbsId=174964"  >개인정보처리방침</a>													</li>
													<li data-id="228903"><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=228903&cntntsId=14975"  >사전정보공표</a>													</li>
													<li data-id="229052"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=229052&bbsId=208494"  >상품권 구매내역 공개</a>													</li>
													<li data-id="229061"><a href="/sungsan-p/common/infoApply.do?mi=229061"  >정보공개청구</a>													</li>
													<li data-id="258301"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=258301&bbsId=237185"  >기관장출장공개</a>													</li>
												</ul>
											</nav>
</c:if>
	                	<!--END-->
	                </section>



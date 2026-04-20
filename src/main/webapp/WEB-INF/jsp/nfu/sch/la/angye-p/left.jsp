<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 18058}">
										<h1>학교소개</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="18059"><a href="/angye-p/gt/grt/selectGrtView.do?mi=18059"  >학교장인사말</a>													</li>
													<li data-id="56654"><a href="/angye-p/hm/hist/selectHistList.do?mi=56654"  >학교연혁</a>													</li>
													<li data-id="56655"><a href="/angye-p/ss/schulSymbol/selectSchulSymbolInfo.do?mi=56655"  >학교상징</a>													</li>
													<li data-id="56656"><a href="/angye-p/cm/cntnts/cntntsView.do?mi=56656&cntntsId=7704"  >안계교육목표</a>													</li>
													<li data-id="56657"><a href="/angye-p/cm/cntnts/cntntsView.do?mi=56657&cntntsId=7705"  >학교현황</a>													</li>
													<li data-id="56658"><a href="/angye-p/jo/jobshare/selectJobShareView.do?mi=56658"  >교직원소개</a>													</li>
													<li data-id="56659"><a href="/angye-p/lm/location/view.do?mi=56659"  >오시는 길</a>													</li>
													<li data-id="242634"><a href="/angye-p/cm/cntnts/cntntsView.do?mi=242634&cntntsId=13256"  >학교알리미</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 56660}">
										<h1>알림마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="56661"><a href="/angye-p/na/ntt/selectNttList.do?mi=56661&bbsId=47964"  >공지사항</a>													</li>
													<li data-id="56662"><a href="/angye-p/na/ntt/selectNttList.do?mi=501283&bbsId=47965"  >학교앨범</a>														<ul>
															<li data-id="501283"><a href="/angye-p/na/ntt/selectNttList.do?mi=501283&bbsId=47965"  >학교앨범</a></li>															<li data-id="199300"><a href="/angye-p/na/ntt/selectNttList.do?mi=199300&bbsId=178581"  >학교행사동영상</a></li>														</ul>
													</li>
													<li data-id="56663"><a href="/angye-p/sv/schdulView/schdulCalendarView.do?mi=56663"  >학사일정</a>													</li>
													<li data-id="56664"><a href="/angye-p/na/ntt/selectNttList.do?mi=56664&bbsId=47967"  >안계소식</a>													</li>
													<li data-id="56665"><a href="/angye-p/na/ntt/selectNttList.do?mi=56665&bbsId=47968"  >학교홍보</a>													</li>
													<li data-id="207397"><a href="/angye-p/na/ntt/selectNttList.do?mi=207397&bbsId=186807"  >가정통신문</a>													</li>
													<li data-id="56666"><a href="/angye-p/na/ntt/selectNttList.do?mi=501596&bbsId=47970"  >보건실</a>														<ul>
															<li data-id="501596"><a href="/angye-p/na/ntt/selectNttList.do?mi=501596&bbsId=47970"  >보건실</a></li>														</ul>
													</li>
													<li data-id="56671"><a href="/angye-p/cm/cntnts/cntntsView.do?mi=503026&cntntsId=7707"  >방과후학교</a>														<ul>
															<li data-id="175926"><a href="/angye-p/cm/cntnts/cntntsView.do?mi=503026&cntntsId=7707"  >방과후교실</a></li>															<li data-id="175927"><a href="/angye-p/cm/cntnts/cntntsView.do?mi=502359&cntntsId=7708"  >돌봄교실</a></li>														</ul>
													</li>
													<li data-id="56672"><a href="/angye-p/na/ntt/selectNttList.do?mi=56672&bbsId=47975"  >토요마당</a>													</li>
													<li data-id="209269"><a href="/angye-p/na/ntt/selectNttList.do?mi=209269&bbsId=188704"  >대외·체험행사 안내</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 56673}">
										<h1>학생마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="259220"><a href="/angye-p/cv/clashmpg/selectChViewList.do?mi=259220"  >학급홈페이지</a>													</li>
													<li data-id="56675"><a href="/angye-p/na/ntt/selectNttList.do?mi=56679&bbsId=47981"  >영재학급</a>														<ul>
															<li data-id="56679"><a href="/angye-p/na/ntt/selectNttList.do?mi=56679&bbsId=47981"  >영재학습안내</a></li>															<li data-id="56681"><a href="/angye-p/na/ntt/selectNttList.do?mi=56681&bbsId=47983"  >영재학급앨범</a></li>														</ul>
													</li>
													<li data-id="198011"><a href="/angye-p/na/ntt/selectNttList.do?mi=198011&bbsId=177404"  >안계학생회</a>													</li>
													<li data-id="198012"><a href="/angye-p/na/ntt/selectNttList.do?mi=198012&bbsId=177926"  >이달의 동요</a>													</li>
													<li data-id="205037"><a href="/angye-p/na/ntt/selectNttList.do?mi=205037&bbsId=184375"  >청소년단체</a>													</li>
													<li data-id="273326"><a href="/angye-p/na/ntt/selectNttList.do?mi=273326&bbsId=251713"  >영어표현대회</a>													</li>
													<li data-id="199883"><a href="/angye-p/na/ntt/selectNttList.do?mi=199883&bbsId=179156"  >안계책마당</a>													</li>
													<li data-id="56676"><a href="/angye-p/na/ntt/selectNttList.do?mi=56676&bbsId=47978"  >영어나라</a>													</li>
													<li data-id="192143"><a href="#check" onclick="menuAccessCheck('192143', 'angye-p')" >학교폭력신고</a>													</li>
													<li data-id="280723"><a href="/angye-p/na/ntt/selectNttList.do?mi=280723&bbsId=259084"  >스마트폰 없는 가족 시간</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 75790}">
										<h1>학부모마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="75792"><a href="/angye-p/na/ntt/selectNttList.do?mi=75792&bbsId=64724"  >학부모회</a>													</li>
													<li data-id="75793"><a href="/angye-p/na/ntt/selectNttList.do?mi=75793&bbsId=64725"  >이야기나눔터</a>													</li>
													<li data-id="117876"><a href="/angye-p/na/ntt/selectNttList.do?mi=117876&bbsId=99412"  >학부모참여예산편성</a>													</li>
													<li data-id="278825"><a href="/angye-p/na/ntt/selectNttList.do?mi=278825&bbsId=257199"  >학부모독서동아리방</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 56682}">
										<h1>교사마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="56683"><a href="#check" onclick="menuAccessCheck('56683', 'angye-p')" >자료실</a>														<ul>
															<li data-id="56686"><a href="#check" onclick="menuAccessCheck('56686', 'angye-p')" >교무기획부</a></li>															<li data-id="56687"><a href="#check" onclick="menuAccessCheck('56687', 'angye-p')" >교육연구부</a></li>															<li data-id="56688"><a href="#check" onclick="menuAccessCheck('56688', 'angye-p')" >안전인성부</a></li>															<li data-id="56689"><a href="#check" onclick="menuAccessCheck('56689', 'angye-p')" >정보과학부</a></li>															<li data-id="260512"><a href="/angye-p/na/ntt/selectNttList.do?mi=260512&bbsId=239369"  >미래인재부</a></li>															<li data-id="197512"><a href="#check" onclick="menuAccessCheck('197512', 'angye-p')" >수석교사실</a></li>														</ul>
													</li>
													<li data-id="220747"><a href="/angye-p/na/ntt/selectNttList.do?mi=220747&bbsId=199943"  >고쳐주세요</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 56708}">
										<h1>정보공개방</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="56709"><a href="/angye-p/na/ntt/selectNttList.do?mi=56709&bbsId=48004"  >학교규칙</a>													</li>
													<li data-id="56710"><a href="/angye-p/na/ntt/selectNttList.do?mi=56710&bbsId=48005"  >교육과정운영계획</a>													</li>
													<li data-id="56667"><a href="/angye-p/na/ntt/selectNttList.do?mi=500778&bbsId=64738"  >학교급식안내</a>														<ul>
															<li data-id="500778"><a href="/angye-p/na/ntt/selectNttList.do?mi=500778&bbsId=64738"  >학교급식안내</a></li>															<li data-id="56670"><a href="/angye-p/dv/dietView/selectDietCalendarView.do?mi=56670"  >이달의 식단</a></li>															<li data-id="254853"><a href="/angye-p/na/ntt/selectNttList.do?mi=254853&bbsId=233808"  >식단 사진</a></li>															<li data-id="521377"><a href="/angye-p/na/ntt/selectNttList.do?mi=521377&bbsId=3002317"  >급식상담실</a></li>														</ul>
													</li>
													<li data-id="75791"><a href="/angye-p/na/ntt/selectNttList.do?mi=75791&bbsId=64723"  >학교운영위원회</a>													</li>
													<li data-id="56711"><a href="/angye-p/na/ntt/selectNttList.do?mi=56711&bbsId=48006"  >학교회계현황</a>													</li>
													<li data-id="171276"><a href="/angye-p/na/ntt/selectNttList.do?mi=171276&bbsId=151389"  >행정실업무</a>													</li>
													<li data-id="171277"><a href="/angye-p/common/openInfoSys.do?mi=171277"  >정보공개제도안내</a>													</li>
													<li data-id="171278"><a href="/angye-p/common/infoApply.do?mi=171278"  >정보공개 청구</a>													</li>
													<li data-id="171279"><a href="/angye-p/cm/cntnts/cntntsView.do?mi=171279&cntntsId=7706"  >사전정보공표</a>													</li>
													<li data-id="75789"><a href="/angye-p/api/openApi.do?mi=75789"  >정보목록</a>													</li>
													<li data-id="171280"><a href="/angye-p/na/ntt/selectNttList.do?mi=171280&bbsId=151394"  >업무추진비 공개방</a>													</li>
													<li data-id="224745"><a href="/angye-p/na/ntt/selectNttList.do?mi=224745&bbsId=204022"  >상품권구매 공개방</a>													</li>
													<li data-id="258335"><a href="/angye-p/na/ntt/selectNttList.do?mi=258335&bbsId=237220"  >기관장출장공개</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 56702}">
										<h1>열린마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="56703"><a href="/angye-p/common/civCompInfo.do?mi=56705"  >전자민원창구</a>														<ul>
															<li data-id="56705"><a href="/angye-p/common/civCompInfo.do?mi=56705"  >민원안내</a></li>															<li data-id="56707"><a href="/angye-p/na/ntt/selectNttList.do?mi=56707&bbsId=48003"  >묻고 답하기</a></li>															<li data-id="168084"><a href="/angye-p/na/ntt/selectNttList.do?mi=168084&bbsId=148091"  >부패신고</a></li>														</ul>
													</li>
													<li data-id="56704"><a href="/angye-p/vb/visitorsbookList.do?mi=56704"  >발자취남기기</a>													</li>
												</ul>
											</nav>
</c:if>
	                	<!--END-->
	                </section>



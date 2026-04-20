<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 34922}">
										<h1>학교소개</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="34923"><a href="/ssanggye-p/gt/grt/selectGrtView.do?mi=34923"  >학교장인사</a>													</li>
													<li data-id="34919"><a href="/ssanggye-p/ss/schulSymbol/selectSongSymbolInfo.do?mi=34919"  >학교상징</a>													</li>
													<li data-id="72608"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=72608&cntntsId=11309"  >학교연혁 및 현황</a>													</li>
													<li data-id="72609"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=72609&cntntsId=11310"  >교육목표</a>													</li>
													<li data-id="72610"><a href="/ssanggye-p/jo/jobshare/selectJobShareView.do?mi=72610"  >교직원소개</a>													</li>
													<li data-id="72611"><a href="/ssanggye-p/lm/location/view.do?mi=500846"  >오시는 길</a>														<ul>
															<li data-id="500846"><a href="/ssanggye-p/lm/location/view.do?mi=500846"  >오시는 길</a></li>															<li data-id="194534"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=194534&cntntsId=13999"  >길찾기</a></li>														</ul>
													</li>
													<li data-id="72612"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=500847&cntntsId=11311"  >역사관</a>														<ul>
															<li data-id="500847"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=500847&cntntsId=11311"  >역사관</a></li>															<li data-id="194373"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=194373&bbsId=174026"  >졸업생</a></li>															<li data-id="194535"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=194535&bbsId=174199"  >역대교장</a></li>														</ul>
													</li>
													<li data-id="192062"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=192062&cntntsId=11314"  >특색-다례교육</a>													</li>
													<li data-id="72613"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=72613&cntntsId=11316"  >특색-STAR교육</a>													</li>
													<li data-id="242292"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=242292&cntntsId=13871"  >학교알리미</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 34924}">
										<h1>학교소식</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="34925"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=34925&bbsId=29081"  >공지사항</a>													</li>
													<li data-id="222107"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=222107&bbsId=201282"  >쌍계소식</a>													</li>
													<li data-id="199261"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=199261&cntntsId=11318"  >연간학사일정</a>													</li>
													<li data-id="190333"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=190333&bbsId=169921"  >가정통신문</a>													</li>
													<li data-id="34926"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=34926&bbsId=29037"  >학교사진앨범</a>													</li>
													<li data-id="189440"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=189440&bbsId=169161"  >학교영상앨범</a>													</li>
													<li data-id="201153"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=201153&bbsId=180392"  >드림레터</a>													</li>
													<li data-id="76287"><a href="/ssanggye-p/sv/schdulView/schdulCalendarView.do?mi=76287"  >이달의행사</a>													</li>
													<li data-id="34927"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=34927&bbsId=61802"  >보건소식</a>													</li>
													<li data-id="34931"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=34931&bbsId=167823"  >개인정보처리방침</a>													</li>
													<li data-id="72619"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=72619&cntntsId=12968"  >이메일집단수집거부</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 34934}">
										<h1>선생님마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="34920"><a href="#check" onclick="menuAccessCheck('34920', 'ssanggye-p')" >교사게시판</a>													</li>
													<li data-id="72620"><a href="#check" onclick="menuAccessCheck('72620', 'ssanggye-p')" >업무자료실</a>													</li>
													<li data-id="72621"><a href="#check" onclick="menuAccessCheck('72621', 'ssanggye-p')" >행정자료실</a>													</li>
													<li data-id="72622"><a href="#check" onclick="menuAccessCheck('72622', 'ssanggye-p')" >교수학습지원실</a>													</li>
													<li data-id="268153"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=504509&bbsId=246683"  >체육활성화</a>														<ul>
															<li data-id="504509"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=504509&bbsId=246683"  >체육활성화</a></li>															<li data-id="268155"><a href="#check" onclick="menuAccessCheck('268155', 'ssanggye-p')" >활동모습</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 34932}">
										<h1>우리들마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="213808"><a href="/ssanggye-p/cv/clashmpg/selectChViewList.do?mi=213808"  >학급홈페이지</a>													</li>
													<li data-id="179479"><a href="#check" onclick="menuAccessCheck('179479', 'ssanggye-p')" >꿈꾸는 독서왕</a>													</li>
													<li data-id="72624"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=72624&bbsId=61810"  >칭찬합니다</a>													</li>
													<li data-id="204232"><a href="#check" onclick="menuAccessCheck('204232', 'ssanggye-p')" >학교폭력 신고합니다</a>													</li>
													<li data-id="140750"><a href="#check" onclick="menuAccessCheck('140750', 'ssanggye-p')" >전자선거시스템</a>													</li>
													<li data-id="236513"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=503837&cntntsId=12969"  >금연교육실천학교</a>														<ul>
															<li data-id="503837"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=503837&cntntsId=12969"  >금연교육실천학교</a></li>															<li data-id="236514"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=236514&bbsId=215553"  >-금연 Think about</a></li>															<li data-id="236516"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=236516&bbsId=215555"  >-자료실</a></li>															<li data-id="236517"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=236517&bbsId=215556"  >-활동모습</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 221827}">
										<h1>행복학교</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="221828"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=221828&cntntsId=11320"  >운영개요</a>													</li>
													<li data-id="222224"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=222224&bbsId=201399"  >운영자료실</a>													</li>
													<li data-id="221829"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=221829&bbsId=201018"  >학력신장 자료실</a>													</li>
													<li data-id="221848"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=221848&bbsId=201035"  >인성교육 자료실</a>													</li>
													<li data-id="221830"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=221841&bbsId=201027"  >쌍계 STAR 교육</a>														<ul>
															<li data-id="221841"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=221841&bbsId=201027"  >노래하는 도토리</a></li>															<li data-id="202587"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=202587&bbsId=181855"  >운동하는 도토리</a></li>															<li data-id="221843"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=221843&bbsId=201029"  >책읽는 도토리</a></li>															<li data-id="221844"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=221844&bbsId=201030"  >차사랑다례교육</a></li>															<li data-id="221845"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=221845&bbsId=201031"  >기타교육활동</a></li>														</ul>
													</li>
													<li data-id="221832"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=221832&bbsId=201021"  >쌍계 행복 교육 자료실</a>													</li>
													<li data-id="223680"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=223680&bbsId=202903"  >신문 속의 도토리</a>													</li>
													<li data-id="221833"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=221833&bbsId=201022"  >예비꿈갤러리</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 216805}">
										<h1>방과후학교</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="72623"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=72623&bbsId=61809"  >방과후 학교 자료실</a>													</li>
													<li data-id="216812"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=216812&bbsId=196104"  >돌봄교실 알림방</a>													</li>
													<li data-id="216813"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=216813&bbsId=196105"  >활동모습</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 34935}">
										<h1>연구·시범학교</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="245527"><a href="/ssanggye-p/common/coming.do?mi=245527"  >2016.기초학력정책연구학교</a>														<ul>
															<li data-id="245528"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=245528&cntntsId=11331"  >연구학교 운영의 개요</a></li>															<li data-id="245529"><a href="/ssanggye-p/sv/schdulView/schdulCalendarView.do?mi=245529"  >월별추진계획</a></li>															<li data-id="245530"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=245530&bbsId=224535"  >운영일지</a></li>															<li data-id="251165"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=251165&bbsId=230076"  >운영자료실</a></li>															<li data-id="251112"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=251112&bbsId=230023"  >연구과제1</a></li>															<li data-id="251113"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=251113&bbsId=230024"  >연구과제2</a></li>															<li data-id="251114"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=251114&bbsId=230025"  >연구과제3</a></li>															<li data-id="245533"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=245533&bbsId=224538"  >연구학교 연수자료</a></li>															<li data-id="245535"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=245535&bbsId=224540"  >연구학교 갤러리</a></li>														</ul>
													</li>
													<li data-id="214151"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=214152&cntntsId=11334"  >2014다문화지역중심학교</a>														<ul>
															<li data-id="214152"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=214152&cntntsId=11334"  >운영개요</a></li>															<li data-id="214153"><a href="/ssanggye-p/sv/schdulView/schdulCalendarView.do?mi=214153"  >운영일정</a></li>															<li data-id="214154"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=214155&bbsId=193586"  >활동자료실</a></li>															<li data-id="214158"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=214159&bbsId=193589"  >활동모습</a></li>															<li data-id="223661"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=223661&bbsId=202884"  >도토리 이야기</a></li>														</ul>
													</li>
													<li data-id="201154"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=201161&cntntsId=15242"  >2013과제중점학교</a>														<ul>
															<li data-id="201155"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=201161&cntntsId=15242"  >국제이해교육</a></li>															<li data-id="201156"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=201163&cntntsId=15239"  >뒤처짐 없는 학교</a></li>														</ul>
													</li>
													<li data-id="178845"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=178848&cntntsId=11339"  >2012 도농협동교육과정 정책연구학교</a>														<ul>
															<li data-id="178848"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=178848&cntntsId=11339"  >운영의 개요</a></li>															<li data-id="184987"><a href="/ssanggye-p/sv/schdulView/schdulCalendarView.do?mi=184987"  >연구학교 행사안내</a></li>															<li data-id="178850"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=502019&bbsId=158969"  >자료실</a></li>															<li data-id="178852"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=178852&bbsId=158972"  >갤러리</a></li>															<li data-id="178853"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=178853&cntntsId=15223"  >정촌초등학교로 go!</a></li>															<li data-id="178854"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=178854&bbsId=158974"  >쌍계골 체험속으로 go!</a></li>															<li data-id="179507"><a href="/ssanggye-p/vb/visitorsbookList.do?mi=179507"  >도토리와 희망이방</a></li>															<li data-id="186565"><a href="/ssanggye-p/vb/visitorsbookList.do?mi=186565"  >연구학교 방명록</a></li>														</ul>
													</li>
													<li data-id="72636"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=72637&bbsId=61821"  >2011.기초학력책임지도</a>														<ul>
															<li data-id="72637"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=72637&bbsId=61821"  >기초학력책임지도     중심학교</a></li>														</ul>
													</li>
													<li data-id="34961"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=501183&cntntsId=15238"  >2010 학교특성화교육 시범학교</a>														<ul>
															<li data-id="501183"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=501183&cntntsId=15238"  >2010 학교특성화교육 시범학교</a></li>															<li data-id="72632"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=72632&bbsId=61817"  >배움터 조성</a></li>															<li data-id="72633"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=72633&bbsId=61818"  >특성화 프로그램</a></li>															<li data-id="72634"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=72634&bbsId=61819"  >교육공동체활동</a></li>															<li data-id="121267"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=121267&bbsId=102493"  >쌍계 행복 이야기</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 34936}">
										<h1>열린마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="34937"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=34937&bbsId=29084"  >학부모게시판</a>													</li>
													<li data-id="72641"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=72641&bbsId=61825"  >졸업생게시판</a>													</li>
													<li data-id="72642"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=72642&bbsId=61841"  >학교예산학생학부모참여방</a>													</li>
													<li data-id="72657"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=72657&bbsId=61840"  >학부모의견 수렴결과방</a>													</li>
													<li data-id="72643"><a href="/ssanggye-p/common/civCompInfo.do?mi=72644"  >전자민원창구</a>														<ul>
															<li data-id="72644"><a href="/ssanggye-p/common/civCompInfo.do?mi=72644"  >민원안내</a></li>															<li data-id="72645"><a href="/ssanggye-p/common/infoedu.do?mi=72645"  >홈에듀민원서비스</a></li>															<li data-id="72646"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=72646&bbsId=61828"  >민원신청</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 34958}">
										<h1>정보공개</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="72651"><a href="/ssanggye-p/common/openInfoSys.do?mi=72651"  >정보공개제도안내</a>													</li>
													<li data-id="72654"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=72654&cntntsId=11328"  >사전정보공표목록</a>													</li>
													<li data-id="72655"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=72655&bbsId=61838"  >업무추진비공개방</a>													</li>
													<li data-id="72650"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=72650&bbsId=61833"  >학교회계현황</a>													</li>
													<li data-id="72649"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=500735&bbsId=61832"  >학교운영위원회</a>														<ul>
															<li data-id="500735"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=500735&bbsId=61832"  >학교운영위원회</a></li>															<li data-id="241975"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=241975&bbsId=221099"  >학교운영위원회</a></li>															<li data-id="241974"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=241974&bbsId=221098"  >학교발전기금</a></li>														</ul>
													</li>
													<li data-id="72652"><a href="/ssanggye-p/api/openApi.do?mi=72652"  >정보목록</a>													</li>
													<li data-id="72653"><a href="/ssanggye-p/common/infoApply.do?mi=72653"  >정보공개창구</a>													</li>
													<li data-id="34960"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=34960&bbsId=61829"  >학교규칙</a>													</li>
													<li data-id="72647"><a href="#check" onclick="menuAccessCheck('72647', 'ssanggye-p')" >교육과정운영계획</a>													</li>
													<li data-id="72648"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=500734&bbsId=61831"  >학교급식안내</a>														<ul>
															<li data-id="500734"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=500734&bbsId=61831"  >학교급식안내</a></li>															<li data-id="157612"><a href="/ssanggye-p/dv/dietView/selectDietCalendarView.do?mi=157612"  >이달의 식단</a></li>															<li data-id="278567"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=278567&bbsId=256941"  >오늘의 식단</a></li>															<li data-id="157613"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=157613&bbsId=137445"  >묻고 답하기</a></li>															<li data-id="240453"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=240453&bbsId=219508"  >영양상담</a></li>														</ul>
													</li>
													<li data-id="214074"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=214074&bbsId=193504"  >반부패청렴방</a>													</li>
													<li data-id="72656"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=72656&bbsId=61839"  >업무혁신방</a>													</li>
													<li data-id="245348"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=245348&bbsId=224356"  >학교폭력예방</a>													</li>
													<li data-id="258326"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=258326&bbsId=237211"  >기관장출장공개</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 507134}">
										<h1>쌍계초살리기운동</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="507135"><a href="/ssanggye-p/cm/cntnts/cntntsView.do?mi=507135&cntntsId=15240"  >쌍계초살리기 운영개요</a>													</li>
													<li data-id="507678"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=507678&bbsId=261427"  >쌍계초살리기 활동자료실</a>													</li>
													<li data-id="507679"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=507679&bbsId=3000874"  >쌍계초살리기 활동모습</a>													</li>
													<li data-id="507680"><a href="/ssanggye-p/na/ntt/selectNttList.do?mi=507680&bbsId=261431"  >쌍계초살리기 자유게시판</a>													</li>
												</ul>
											</nav>
</c:if>
	                	<!--END-->
	                </section>



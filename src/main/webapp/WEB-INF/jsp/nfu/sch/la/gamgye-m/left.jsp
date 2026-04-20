<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 243440}">
										<h1>학교소개</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="243441"><a href="/gamgye-m/gt/grt/selectGrtView.do?mi=243441"  >학교장인사말</a>													</li>
													<li data-id="243442"><a href="/gamgye-m/hm/hist/selectHistList.do?mi=243442"  >학교연혁</a>													</li>
													<li data-id="243992"><a href="/gamgye-m/ss/schulSymbol/selectSongSymbolInfo.do?mi=243992"  >학교상징및교가</a>													</li>
													<li data-id="243993"><a href="/gamgye-m/cm/cntnts/cntntsView.do?mi=243993&cntntsId=20513"  >학교현황</a>													</li>
													<li data-id="243994"><a href="/gamgye-m/cm/cntnts/cntntsView.do?mi=243994&cntntsId=11695"  >학교교육목표</a>													</li>
													<li data-id="243995"><a href="/gamgye-m/jo/jobshare/selectJobShareView.do?mi=243995"  >교직원소개</a>													</li>
													<li data-id="243996"><a href="/gamgye-m/lm/location/view.do?mi=243996"  >찾아오시는 길</a>													</li>
													<li data-id="558342"><a href="/gamgye-m/common/schlState.do?mi=558342"  >학교알리미</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 243443}">
										<h1>학교소식</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="574443"><a href="/gamgye-m/ad/selectClClasInqireList.do?mi=574443"  >반배정 결과 조회</a>													</li>
													<li data-id="243444"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243444&bbsId=222591"  >공지사항</a>													</li>
													<li data-id="243445"><a href="/gamgye-m/sv/schdulView/schdulCalendarView.do?mi=243445"  >학사일정</a>													</li>
													<li data-id="243452"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243452&bbsId=223042"  >감계갤러리</a>													</li>
													<li data-id="243451"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243451&bbsId=222598"  >보건소식</a>													</li>
													<li data-id="243447"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243448&bbsId=222597"  >급식소식</a>														<ul>
															<li data-id="243448"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243448&bbsId=222597"  >급식게시판</a></li>															<li data-id="243449"><a href="/gamgye-m/dv/dietView/selectDietCalendarView.do?mi=243449"  >식단표</a></li>															<li data-id="243450"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243450&bbsId=222603"  >급식사진</a></li>															<li data-id="251316"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=251316&bbsId=230238"  >영양상담실</a></li>															<li data-id="570209"><a href="#check" onclick="menuAccessCheck('570209', 'gamgye-m')" >축산물이력번호조회</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 243454}">
										<h1>학생마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="243455"><a href="/gamgye-m/cv/clashmpg/selectChViewList.do?mi=243455"  >학급홈페이지</a>													</li>
													<li data-id="244005"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244005&bbsId=223050"  >전교학생회</a>													</li>
													<li data-id="244006"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244006&bbsId=223051"  >동아리마당</a>													</li>
													<li data-id="244199"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244199&bbsId=223245"  >방과후학교</a>													</li>
													<li data-id="540561"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540558&bbsId=5094566"  >교과별 게시판</a>														<ul>
															<li data-id="276137"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=276137&bbsId=254522"  >교과별 게시판</a></li>															<li data-id="540506"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540506&bbsId=5094407"  >국어</a></li>															<li data-id="540507"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540507&bbsId=5094409"  >수학</a></li>															<li data-id="540508"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540508&bbsId=5094410"  >사회</a></li>															<li data-id="540509"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540509&bbsId=5094411"  >과학</a></li>															<li data-id="540510"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540510&bbsId=5094412"  >영어</a></li>															<li data-id="540538"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540538&bbsId=5094537"  >기술가정</a></li>															<li data-id="540566"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540566&bbsId=5094572"  >도덕</a></li>															<li data-id="540567"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540567&bbsId=5094573"  >정보</a></li>															<li data-id="540568"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540568&bbsId=5094574"  >체육</a></li>															<li data-id="540569"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540569&bbsId=5094575"  >음악</a></li>															<li data-id="540570"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540570&bbsId=5094576"  >미술</a></li>															<li data-id="540571"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540571&bbsId=5094577"  >진로와 직업</a></li>															<li data-id="540583"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540583&bbsId=5094591"  >창의적 체험활동</a></li>															<li data-id="540603"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540603&bbsId=5094616"  >자유학년제 주제선택방</a></li>															<li data-id="540604"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540604&bbsId=5094618"  >자유학년제 동아리 활동(스포츠)</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 243456}">
										<h1>교직원마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="243457"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243457&bbsId=222592"  >교직원공지사항</a>													</li>
													<li data-id="244008"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244008&bbsId=223053"  >업무자료실</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 243458}">
										<h1>학부모 공간</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="243459"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243459&bbsId=222596"  >가정통신문</a>													</li>
													<li data-id="244013"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244013&bbsId=223058"  >학부모게시판</a>													</li>
													<li data-id="244014"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244014&bbsId=223059"  >진로진학정보</a>													</li>
													<li data-id="527542"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=527545&bbsId=5034671"  >학생.학부모가 참여하는 학교예산편성</a>														<ul>
															<li data-id="527545"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=527545&bbsId=5034671"  >학교예산편성</a></li>															<li data-id="527546"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=527546&bbsId=5034672"  >의견수렴결과</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 243460}">
										<h1>정보공개방</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="244016"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244016&bbsId=223061"  >학교규칙</a>													</li>
													<li data-id="244017"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244017&bbsId=223062"  >교육과정운영계획</a>													</li>
													<li data-id="244019"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244019&bbsId=223064"  >학교운영위원회</a>													</li>
													<li data-id="244020"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244020&bbsId=223065"  >학교회계현황</a>													</li>
													<li data-id="550897"><a href="/gamgye-m/api/openApi.do?mi=550897"  >정보목록</a>													</li>
													<li data-id="243461"><a href="/gamgye-m/common/openInfoSys.do?mi=243461"  >정보공개제도안내</a>													</li>
													<li data-id="254659"><a href="/gamgye-m/cm/cntnts/cntntsView.do?mi=254659&cntntsId=11697"  >정보공개공표목록</a>													</li>
													<li data-id="558096"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=558096&bbsId=5165297"  >비공개대상정보세부기준</a>													</li>
													<li data-id="244022"><a href="/gamgye-m/common/infoApply.do?mi=244022"  >정보공개청구</a>													</li>
													<li data-id="244021"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244021&bbsId=223066"  >공개정보자료</a>													</li>
													<li data-id="244023"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=504582&bbsId=223068"  >민원창구</a>														<ul>
															<li data-id="504582"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=504582&bbsId=223068"  >민원창구</a></li>															<li data-id="248042"><a href="/gamgye-m/common/civCompInfo.do?mi=248042"  >민원안내</a></li>														</ul>
													</li>
													<li data-id="244200"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244200&bbsId=223246"  >개인정보처리방침</a>													</li>
													<li data-id="554612"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=554612&bbsId=5158985"  >개인정보처리위탁</a>													</li>
													<li data-id="255290"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=255290&bbsId=234264"  >상품권구매공개방</a>													</li>
													<li data-id="255291"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=255291&bbsId=234265"  >업무추진비공개방</a>													</li>
													<li data-id="257820"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=257820&bbsId=236708"  >기관장출장공개</a>													</li>
													<li data-id="533206"><a href="/gamgye-m/common/rcritPblanc.do?mi=533206"  >채용정보</a>													</li>
													<li data-id="576767"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=576767&bbsId=5279725"  >학교시설 개방실적</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 582583}">
										<h1>교육실습협력학교 </h1>
</c:if>
	                	<!--END-->
	                </section>



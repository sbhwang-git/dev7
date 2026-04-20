<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 111367}">
										<h1>학교소개</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="111368"><a href="/sinju-m/gt/grt/selectGrtView.do?mi=111368"  >학교장인사말</a>													</li>
													<li data-id="111369"><a href="/sinju-m/ss/schulSymbol/selectSongSymbolInfo.do?mi=111369"  >교훈및상징</a>													</li>
													<li data-id="135545"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=135545&cntntsId=7565"  >교육목표 및 구현방향</a>													</li>
													<li data-id="135546"><a href="/sinju-m/hm/hist/selectHistList.do?mi=135546"  >학교연혁</a>													</li>
													<li data-id="135550"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=135550&cntntsId=7566"  >학교특색</a>													</li>
													<li data-id="203735"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=203735&cntntsId=7567"  >중점운영과제</a>													</li>
													<li data-id="135555"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=502183&cntntsId=7568"  >학교현황</a>														<ul>
															<li data-id="502183"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=502183&cntntsId=7568"  >학교현황</a></li>															<li data-id="242250"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=242250&cntntsId=14558"  >학교알리미</a></li>														</ul>
													</li>
													<li data-id="135556"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=135556&cntntsId=15549"  >교직원현황</a>													</li>
													<li data-id="135557"><a href="/sinju-m/lm/location/view.do?mi=135557"  >오시는길</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 111370}">
										<h1>신주마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="111371"><a href="/sinju-m/na/ntt/selectNttList.do?mi=111371&bbsId=94171"  >공지사항</a>													</li>
													<li data-id="111372"><a href="/sinju-m/na/ntt/selectNttList.do?mi=111372&bbsId=115381"  >계기교육</a>													</li>
													<li data-id="111373"><a href="/sinju-m/sv/schdulView/schdulCalendarView.do?mi=111373"  >이달의행사</a>													</li>
													<li data-id="111374"><a href="/sinju-m/na/ntt/selectNttList.do?mi=111375&bbsId=115383"  >포토갤러리</a>														<ul>
															<li data-id="111375"><a href="/sinju-m/na/ntt/selectNttList.do?mi=111375&bbsId=115383"  >행사 갤러리</a></li>															<li data-id="111376"><a href="/sinju-m/na/ntt/selectNttList.do?mi=111376&bbsId=115384"  >일반 갤러리</a></li>														</ul>
													</li>
													<li data-id="135566"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135620&bbsId=115436"  >급식안내</a>													</li>
													<li data-id="135578"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135578&bbsId=115397"  >행정실게시판</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 111378}">
										<h1>학생마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="214992"><a href="/sinju-m/na/ntt/selectNttList.do?mi=214992&bbsId=194402"  >학습클리닉</a>													</li>
													<li data-id="135582"><a href="/sinju-m/na/ntt/selectNttList.do?mi=503090&bbsId=115401"  >공부합시다</a>														<ul>
															<li data-id="135583"><a href="/sinju-m/na/ntt/selectNttList.do?mi=503090&bbsId=115401"  >학습자료실</a></li>														</ul>
													</li>
													<li data-id="135590"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135590&bbsId=115408"  >학생자유게시판</a>													</li>
													<li data-id="135592"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135593&bbsId=115410"  >독서마당</a>														<ul>
															<li data-id="135593"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135593&bbsId=115410"  >알림마당</a></li>														</ul>
													</li>
													<li data-id="135599"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135599&bbsId=115415"  >봉사활동</a>													</li>
													<li data-id="229461"><a href="/sinju-m/na/ntt/selectNttList.do?mi=229461&bbsId=208941"  >보건</a>													</li>
													<li data-id="174036"><a href="/sinju-m/vv/vote/selectVoteViewList.do?mi=174036"  >온라인 전자선거</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 111380}">
										<h1>교직원마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="111381"><a href="#check" onclick="menuAccessCheck('111381', 'sinju-m')" >연수자료실</a>													</li>
													<li data-id="135606"><a href="/sinju-m/na/ntt/selectNttList.do?mi=503118&bbsId=115422"  >업무자료실</a>														<ul>
															<li data-id="503118"><a href="/sinju-m/na/ntt/selectNttList.do?mi=503118&bbsId=115422"  >업무자료실</a></li>															<li data-id="176389"><a href="/sinju-m/na/ntt/selectNttList.do?mi=176389&bbsId=156560"  >교무기획부</a></li>															<li data-id="197208"><a href="/sinju-m/na/ntt/selectNttList.do?mi=197208&bbsId=177813"  >교육과정부</a></li>															<li data-id="176393"><a href="/sinju-m/na/ntt/selectNttList.do?mi=176393&bbsId=156564"  >인성안전부</a></li>															<li data-id="176391"><a href="/sinju-m/na/ntt/selectNttList.do?mi=176391&bbsId=156562"  >학년부</a></li>															<li data-id="176396"><a href="/sinju-m/na/ntt/selectNttList.do?mi=176396&bbsId=156567"  >교육평가부</a></li>															<li data-id="176390"><a href="/sinju-m/na/ntt/selectNttList.do?mi=176390&bbsId=156561"  >교육연구부</a></li>															<li data-id="176392"><a href="/sinju-m/na/ntt/selectNttList.do?mi=176392&bbsId=156563"  >진로교육부</a></li>															<li data-id="176394"><a href="/sinju-m/na/ntt/selectNttList.do?mi=176394&bbsId=156565"  >정보과학부</a></li>															<li data-id="176395"><a href="/sinju-m/na/ntt/selectNttList.do?mi=176395&bbsId=156566"  >환경보건부</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 214508}">
										<h1>열린마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="111383"><a href="/sinju-m/na/ntt/selectNttList.do?mi=111383&bbsId=94179"  >가정통신문</a>													</li>
													<li data-id="135607"><a href="#check" onclick="menuAccessCheck('135607', 'sinju-m')" >방과후교육활동</a>													</li>
													<li data-id="187539"><a href="/sinju-m/na/ntt/selectNttList.do?mi=187540&bbsId=167310"  >영재학급</a>														<ul>
															<li data-id="187540"><a href="/sinju-m/na/ntt/selectNttList.do?mi=187540&bbsId=167310"  >영재학급 알림방</a></li>															<li data-id="187541"><a href="/sinju-m/na/ntt/selectNttList.do?mi=187541&bbsId=167311"  >앨범</a></li>															<li data-id="187542"><a href="/sinju-m/na/ntt/selectNttList.do?mi=187542&bbsId=167312"  >지식창고</a></li>															<li data-id="187543"><a href="/sinju-m/na/ntt/selectNttList.do?mi=187543&bbsId=167313"  >Q & A 게시판</a></li>															<li data-id="187544"><a href="/sinju-m/vb/visitorsbookList.do?mi=187544"  >한줄수다</a></li>														</ul>
													</li>
													<li data-id="198171"><a href="/sinju-m/na/ntt/selectNttList.do?mi=198171&bbsId=177547"  >주5일제</a>													</li>
													<li data-id="135610"><a href="/sinju-m/na/ntt/selectNttList.do?mi=214556&bbsId=193967"  >진로/성교육/상담</a>														<ul>
															<li data-id="214556"><a href="/sinju-m/na/ntt/selectNttList.do?mi=214556&bbsId=193967"  >진로교육</a></li>															<li data-id="214760"><a href="/sinju-m/na/ntt/selectNttList.do?mi=214760&bbsId=194181"  >성교육</a></li>															<li data-id="111384"><a href="/sinju-m/na/ntt/selectNttList.do?mi=111385&bbsId=94174"  >상담실</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 214507}">
										<h1>행정정보</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="214524"><a href="/sinju-m/common/civCompInfo.do?mi=135634"  >전자민원창구</a>														<ul>
															<li data-id="135634"><a href="/sinju-m/common/civCompInfo.do?mi=135634"  >학교민원안내</a></li>															<li data-id="214528"><a href="/sinju-m/na/ntt/selectNttList.do?mi=214528&bbsId=193939"  >묻고답하기</a></li>															<li data-id="168535"><a href="/sinju-m/na/ntt/selectNttList.do?mi=168535&bbsId=148512"  >부패신고</a></li>															<li data-id="196047"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=196047&cntntsId=14575"  >내 자녀바로알기</a></li>															<li data-id="214546"><a href="/sinju-m/na/ntt/selectNttList.do?mi=214546&bbsId=193957"  >민원예약(발급상담)서비스</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 111386}">
										<h1>정보공개방</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="111387"><a href="/sinju-m/na/ntt/selectNttList.do?mi=111387&bbsId=115433"  >학교규칙</a>													</li>
													<li data-id="135617"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135617&bbsId=115434"  >교육과정운영계획</a>													</li>
													<li data-id="135618"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135619&bbsId=115435"  >학교급식안내</a>														<ul>
															<li data-id="135619"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135619&bbsId=115435"  >영양상담실</a></li>															<li data-id="135620"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135620&bbsId=115436"  >급식게시판</a></li>															<li data-id="275962"><a href="/sinju-m/na/ntt/selectNttList.do?mi=275962&bbsId=254341"  >우리학교상차림</a></li>														</ul>
													</li>
													<li data-id="135621"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135621&bbsId=115437"  >학교운영위원회</a>													</li>
													<li data-id="135622"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135622&bbsId=115438"  >학교회계</a>													</li>
													<li data-id="135623"><a href="/sinju-m/common/openInfoSys.do?mi=135624"  >정보공개제도</a>														<ul>
															<li data-id="135624"><a href="/sinju-m/common/openInfoSys.do?mi=135624"  >정보공개제도안내</a></li>															<li data-id="135625"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=135625&cntntsId=7569"  >정보공표목록</a></li>															<li data-id="135626"><a href="/sinju-m/api/openApi.do?mi=135626"  >정보목록</a></li>															<li data-id="135627"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135627&bbsId=115442"  >정보공개자료실</a></li>															<li data-id="135628"><a href="/sinju-m/common/infoApply.do?mi=135628"  >정보공개청구</a></li>														</ul>
													</li>
													<li data-id="135629"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135630&bbsId=115444"  >학교예산학생학부모 참여마당</a>														<ul>
															<li data-id="135630"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135630&bbsId=115444"  >학교예산학생학부모참여마당</a></li>															<li data-id="135631"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135631&bbsId=115445"  >학부모의견수렴결과</a></li>														</ul>
													</li>
													<li data-id="135632"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135632&bbsId=115446"  >업무추진비 공개방</a>													</li>
													<li data-id="195370"><a href="/sinju-m/na/ntt/selectNttList.do?mi=195370&bbsId=174978"  >개인정보처리방침</a>													</li>
													<li data-id="258319"><a href="/sinju-m/na/ntt/selectNttList.do?mi=258319&bbsId=237204"  >기관장출장공개</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 213431}">
										<h1>자유학기제</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="227157"><a href="/sinju-m/na/ntt/selectNttList.do?mi=227157&bbsId=206472"  >운영자료</a>													</li>
													<li data-id="225218"><a href="/sinju-m/na/ntt/selectNttList.do?mi=225218&bbsId=204519"  >기본교과</a>													</li>
													<li data-id="225219"><a href="/sinju-m/na/ntt/selectNttList.do?mi=229275&bbsId=208746"  >자율과정</a>														<ul>
															<li data-id="229275"><a href="/sinju-m/na/ntt/selectNttList.do?mi=229275&bbsId=208746"  >선택프로그램</a></li>															<li data-id="229276"><a href="/sinju-m/na/ntt/selectNttList.do?mi=229276&bbsId=208747"  >진로탐색</a></li>															<li data-id="229277"><a href="/sinju-m/na/ntt/selectNttList.do?mi=229277&bbsId=208748"  >자율동아리</a></li>															<li data-id="229278"><a href="/sinju-m/na/ntt/selectNttList.do?mi=229278&bbsId=208749"  >예체능</a></li>														</ul>
													</li>
													<li data-id="225220"><a href="/sinju-m/na/ntt/selectNttList.do?mi=225220&bbsId=204521"  >연수 및 홍보</a>													</li>
													<li data-id="225222"><a href="/sinju-m/na/ntt/selectNttList.do?mi=225222&bbsId=204523"  >Q＆A</a>													</li>
													<li data-id="225223"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=225223&cntntsId=14579"  >자유학기제온라인지원센터</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 233667}">
										<h1>행복맞이학교</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="233676"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=233676&cntntsId=7570"  >운영개요</a>													</li>
													<li data-id="233677"><a href="/sinju-m/na/ntt/selectNttList.do?mi=233677&bbsId=212825"  >운영게시판</a>													</li>
													<li data-id="233679"><a href="/sinju-m/na/ntt/selectNttList.do?mi=233679&bbsId=212826"  >운영앨범</a>													</li>
												</ul>
											</nav>
</c:if>
	                	<!--END-->
	                </section>



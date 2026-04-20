<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

			<div class="area_header"> 
				<!-- 헤더 -->
				<header>
					<!-- 웹로고 -->
					${headerTopLineWebLogoInfo }
					<!-- 웹로고 -->
					
					<!-- 웹 검색 -->
					${headerTopLineWebSearchInfo}
					<!-- //웹 검색 -->
					
					<!-- 로그인체크 -->
					<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
					<c:set var="appleInfo" value="${ssId }_SSmberInfo_apple" />
					<!-- //로그인체크 -->					
					
					<div class="top_menu">
					
						<ul>
							${headerTopLineStartAddInfo }
                            <c:if test="${empty sessionScope[loginInfo]}">
                            	${headerTopLineLogoutAddInfo}
                            </c:if>
                            <c:if test="${!empty sessionScope[loginInfo]}">
                            	${headerTopLineLoginAddInfo }
                            <c:if test="${!empty sessionScope[appleInfo]}">
                            	${headerTopLineLoginAdminAddInfo }
                            </c:if>
                            </c:if>
							${headerTopLineEndAddInfo }
						</ul>
					</div>
					<div id="web"> 
						<!--START-->
						<nav id="webNavi">
							<ul id="gnb">
							<li class="mNavi" data-id="243440"><a href="/gamgye-m/gt/grt/selectGrtView.do?mi=243441"  >학교소개</a>
								<ul class="box">
									<li data-id="243441"><a href="/gamgye-m/gt/grt/selectGrtView.do?mi=243441"  >학교장인사말</a>
									<li data-id="243442"><a href="/gamgye-m/hm/hist/selectHistList.do?mi=243442"  >학교연혁</a>
									<li data-id="243992"><a href="/gamgye-m/ss/schulSymbol/selectSongSymbolInfo.do?mi=243992"  >학교상징및교가</a>
									<li data-id="243993"><a href="/gamgye-m/cm/cntnts/cntntsView.do?mi=243993&cntntsId=20513"  >학교현황</a>
									<li data-id="243994"><a href="/gamgye-m/cm/cntnts/cntntsView.do?mi=243994&cntntsId=11695"  >학교교육목표</a>
									<li data-id="243995"><a href="/gamgye-m/jo/jobshare/selectJobShareView.do?mi=243995"  >교직원소개</a>
									<li data-id="243996"><a href="/gamgye-m/lm/location/view.do?mi=243996"  >찾아오시는 길</a>
									<li data-id="558342"><a href="/gamgye-m/common/schlState.do?mi=558342"  >학교알리미</a>
								</ul>
							</li>
							<li class="mNavi" data-id="243443"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243444&bbsId=222591"  >학교소식</a>
								<ul class="box">
									<li data-id="574443"><a href="/gamgye-m/ad/selectClClasInqireList.do?mi=574443"  >반배정 결과 조회</a>
									<li data-id="243444"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243444&bbsId=222591"  >공지사항</a>
									<li data-id="243445"><a href="/gamgye-m/sv/schdulView/schdulCalendarView.do?mi=243445"  >학사일정</a>
									<li data-id="243452"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243452&bbsId=223042"  >감계갤러리</a>
									<li data-id="243451"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243451&bbsId=222598"  >보건소식</a>
									<li data-id="243447"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243448&bbsId=222597"  >급식소식</a>
								</ul>
							</li>
							<li class="mNavi" data-id="243454"><a href="/gamgye-m/cv/clashmpg/selectChViewList.do?mi=243455"  >학생마당</a>
								<ul class="box">
									<li data-id="243455"><a href="/gamgye-m/cv/clashmpg/selectChViewList.do?mi=243455"  >학급홈페이지</a>
									<li data-id="244005"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244005&bbsId=223050"  >전교학생회</a>
									<li data-id="244006"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244006&bbsId=223051"  >동아리마당</a>
									<li data-id="244199"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244199&bbsId=223245"  >방과후학교</a>
									<li data-id="540561"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540558&bbsId=5094566"  >교과별 게시판</a>
								</ul>
							</li>
							<li class="mNavi" data-id="243456"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243457&bbsId=222592"  >교직원마당</a>
								<ul class="box">
									<li data-id="243457"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243457&bbsId=222592"  >교직원공지사항</a>
									<li data-id="244008"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244008&bbsId=223053"  >업무자료실</a>
								</ul>
							</li>
							<li class="mNavi" data-id="243458"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243459&bbsId=222596"  >학부모 공간</a>
								<ul class="box">
									<li data-id="243459"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243459&bbsId=222596"  >가정통신문</a>
									<li data-id="244013"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244013&bbsId=223058"  >학부모게시판</a>
									<li data-id="244014"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244014&bbsId=223059"  >진로진학정보</a>
									<li data-id="527542"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=527545&bbsId=5034671"  >학생.학부모가 참여하는 학교예산편성</a>
								</ul>
							</li>
							<li class="mNavi" data-id="243460"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244016&bbsId=223061"  >정보공개방</a>
								<ul class="box">
									<li data-id="244016"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244016&bbsId=223061"  >학교규칙</a>
									<li data-id="244017"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244017&bbsId=223062"  >교육과정운영계획</a>
									<li data-id="244019"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244019&bbsId=223064"  >학교운영위원회</a>
									<li data-id="244020"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244020&bbsId=223065"  >학교회계현황</a>
									<li data-id="550897"><a href="/gamgye-m/api/openApi.do?mi=550897"  >정보목록</a>
									<li data-id="243461"><a href="/gamgye-m/common/openInfoSys.do?mi=243461"  >정보공개제도안내</a>
									<li data-id="254659"><a href="/gamgye-m/cm/cntnts/cntntsView.do?mi=254659&cntntsId=11697"  >정보공개공표목록</a>
									<li data-id="558096"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=558096&bbsId=5165297"  >비공개대상정보세부기준</a>
									<li data-id="244022"><a href="/gamgye-m/common/infoApply.do?mi=244022"  >정보공개청구</a>
									<li data-id="244021"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244021&bbsId=223066"  >공개정보자료</a>
									<li data-id="244023"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=504582&bbsId=223068"  >민원창구</a>
									<li data-id="244200"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244200&bbsId=223246"  >개인정보처리방침</a>
									<li data-id="554612"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=554612&bbsId=5158985"  >개인정보처리위탁</a>
									<li data-id="255290"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=255290&bbsId=234264"  >상품권구매공개방</a>
									<li data-id="255291"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=255291&bbsId=234265"  >업무추진비공개방</a>
									<li data-id="257820"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=257820&bbsId=236708"  >기관장출장공개</a>
									<li data-id="533206"><a href="/gamgye-m/common/rcritPblanc.do?mi=533206"  >채용정보</a>
									<li data-id="576767"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=576767&bbsId=5279725"  >학교시설 개방실적</a>
								</ul>
							</li>
							<li class="mNavi" data-id="582583"><a href="/gamgye-m/na/ntt/selectNttList.do?mi=582583&bbsId=5303097"  >교육실습협력학교 </a>
							</li>
								</ul>
						</nav>
						<!--END-->
					</div>
				</header>
				<!-- 헤더--> 
			</div>
			<!-- //web --> 
			<!-- tablet, moblie -->
			<div id="tablet">
				<div id="mNavi">
					<div id="mtitle"><a href="#">메뉴닫기</a></div>
					<nav id="mgnb">
						<div class="snb">
						<ul>
							${headerTopLineStartAddInfo }
                            <c:if test="${empty sessionScope[loginInfo]}">
                            	${headerTopLineLogoutAddInfo}
                            </c:if>
                            <c:if test="${!empty sessionScope[loginInfo]}">
                            	${headerTopLineLoginAddInfo }
                            <c:if test="${!empty sessionScope[appleInfo]}">
                            	${headerTopLineLoginAdminAddInfo }
<!--                             <li><a href="/apple/main.do" target="_blank" title="관리자시스템">관리자시스템</a></li>	 -->
                            </c:if>
                            </c:if>
							${headerTopLineEndAddInfo }
						</ul>
							
						</div>
						<!--M_START-->
							<ul>
							<li><a class="dep" href="/gamgye-m/gt/grt/selectGrtView.do?mi=243441"  >학교소개</a>
									<ul>
										<li><a href="/gamgye-m/gt/grt/selectGrtView.do?mi=243441"    class="dep2">학교장인사말</a>
										<li><a href="/gamgye-m/hm/hist/selectHistList.do?mi=243442"    class="dep2">학교연혁</a>
										<li><a href="/gamgye-m/ss/schulSymbol/selectSongSymbolInfo.do?mi=243992"    class="dep2">학교상징및교가</a>
										<li><a href="/gamgye-m/cm/cntnts/cntntsView.do?mi=243993&cntntsId=20513"    class="dep2">학교현황</a>
										<li><a href="/gamgye-m/cm/cntnts/cntntsView.do?mi=243994&cntntsId=11695"    class="dep2">학교교육목표</a>
										<li><a href="/gamgye-m/jo/jobshare/selectJobShareView.do?mi=243995"    class="dep2">교직원소개</a>
										<li><a href="/gamgye-m/lm/location/view.do?mi=243996"    class="dep2">찾아오시는 길</a>
										<li><a href="/gamgye-m/common/schlState.do?mi=558342"    class="dep2">학교알리미</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/gamgye-m/na/ntt/selectNttList.do?mi=243444&bbsId=222591"  >학교소식</a>
									<ul>
										<li><a href="/gamgye-m/ad/selectClClasInqireList.do?mi=574443"    class="dep2">반배정 결과 조회</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243444&bbsId=222591"    class="dep2">공지사항</a>
										<li><a href="/gamgye-m/sv/schdulView/schdulCalendarView.do?mi=243445"    class="dep2">학사일정</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243452&bbsId=223042"    class="dep2">감계갤러리</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243451&bbsId=222598"    class="dep2">보건소식</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243448&bbsId=222597"    class="dep2">급식소식</a>
											<ul>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243448&bbsId=222597"   class="dep3">급식게시판</a>
												<li><a href="/gamgye-m/dv/dietView/selectDietCalendarView.do?mi=243449"   class="dep3">식단표</a>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243450&bbsId=222603"   class="dep3">급식사진</a>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=251316&bbsId=230238"   class="dep3">영양상담실</a>
												<li><a href="#check" onclick="menuAccessCheck('570209', 'gamgye-m')"  class="dep3">축산물이력번호조회</a>
											</ul>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/gamgye-m/cv/clashmpg/selectChViewList.do?mi=243455"  >학생마당</a>
									<ul>
										<li><a href="/gamgye-m/cv/clashmpg/selectChViewList.do?mi=243455"    class="dep2">학급홈페이지</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244005&bbsId=223050"    class="dep2">전교학생회</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244006&bbsId=223051"    class="dep2">동아리마당</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244199&bbsId=223245"    class="dep2">방과후학교</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540558&bbsId=5094566"    class="dep2">교과별 게시판</a>
											<ul>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=276137&bbsId=254522"   class="dep3">교과별 게시판</a>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540506&bbsId=5094407"   class="dep3">국어</a>
											<ul>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540558&bbsId=5094566"  >1학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540506&bbsId=5094407"  >2학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540506&bbsId=5094407"  >3학년</a></li>
											</ul>
										</li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540507&bbsId=5094409"   class="dep3">수학</a>
											<ul>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540573&bbsId=5094580"  >1학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540574&bbsId=5094581"  >2학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540575&bbsId=5094582"  >3학년</a></li>
											</ul>
										</li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540508&bbsId=5094410"   class="dep3">사회</a>
											<ul>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540576&bbsId=5094583"  >1학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540577&bbsId=5094584"  >2학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540578&bbsId=5094585"  >3학년</a></li>
											</ul>
										</li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540509&bbsId=5094411"   class="dep3">과학</a>
											<ul>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540579&bbsId=5094586"  >1학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540580&bbsId=5094587"  >2학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540581&bbsId=5094588"  >3학년</a></li>
											</ul>
										</li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540510&bbsId=5094412"   class="dep3">영어</a>
											<ul>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540582&bbsId=5094589"  >1학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540584&bbsId=5094592"  >2학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540585&bbsId=5094593"  >3학년</a></li>
											</ul>
										</li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540538&bbsId=5094537"   class="dep3">기술가정</a>
											<ul>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540587&bbsId=5094594"  >1학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540588&bbsId=5094595"  >2학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540589&bbsId=5094596"  >3학년</a></li>
											</ul>
										</li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540566&bbsId=5094572"   class="dep3">도덕</a>
											<ul>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540590&bbsId=5094597"  >1학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540591&bbsId=5094598"  >2학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540592&bbsId=5094599"  >3학년</a></li>
											</ul>
										</li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540567&bbsId=5094573"   class="dep3">정보</a>
											<ul>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540593&bbsId=5094600"  >1학년</a></li>
											</ul>
										</li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540568&bbsId=5094574"   class="dep3">체육</a>
											<ul>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540594&bbsId=5094601"  >1학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540595&bbsId=5094602"  >2학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540596&bbsId=5094603"  >3학년</a></li>
											</ul>
										</li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540569&bbsId=5094575"   class="dep3">음악</a>
											<ul>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540597&bbsId=5094605"  >1학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540598&bbsId=5094606"  >2학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540599&bbsId=5094607"  >3학년</a></li>
											</ul>
										</li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540570&bbsId=5094576"   class="dep3">미술</a>
											<ul>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540600&bbsId=5094608"  >1학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540601&bbsId=5094609"  >2학년</a></li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540602&bbsId=5094610"  >3학년</a></li>
											</ul>
										</li>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540571&bbsId=5094577"   class="dep3">진로와 직업</a>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540583&bbsId=5094591"   class="dep3">창의적 체험활동</a>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540603&bbsId=5094616"   class="dep3">자유학년제 주제선택방</a>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=540604&bbsId=5094618"   class="dep3">자유학년제 동아리 활동(스포츠)</a>
											</ul>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/gamgye-m/na/ntt/selectNttList.do?mi=243457&bbsId=222592"  >교직원마당</a>
									<ul>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243457&bbsId=222592"    class="dep2">교직원공지사항</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244008&bbsId=223053"    class="dep2">업무자료실</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/gamgye-m/na/ntt/selectNttList.do?mi=243459&bbsId=222596"  >학부모 공간</a>
									<ul>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=243459&bbsId=222596"    class="dep2">가정통신문</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244013&bbsId=223058"    class="dep2">학부모게시판</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244014&bbsId=223059"    class="dep2">진로진학정보</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=527545&bbsId=5034671"    class="dep2">학생.학부모가 참여하는 학교예산편성</a>
											<ul>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=527545&bbsId=5034671"   class="dep3">학교예산편성</a>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=527546&bbsId=5034672"   class="dep3">의견수렴결과</a>
											</ul>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/gamgye-m/na/ntt/selectNttList.do?mi=244016&bbsId=223061"  >정보공개방</a>
									<ul>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244016&bbsId=223061"    class="dep2">학교규칙</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244017&bbsId=223062"    class="dep2">교육과정운영계획</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244019&bbsId=223064"    class="dep2">학교운영위원회</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244020&bbsId=223065"    class="dep2">학교회계현황</a>
										<li><a href="/gamgye-m/api/openApi.do?mi=550897"    class="dep2">정보목록</a>
										<li><a href="/gamgye-m/common/openInfoSys.do?mi=243461"    class="dep2">정보공개제도안내</a>
										<li><a href="/gamgye-m/cm/cntnts/cntntsView.do?mi=254659&cntntsId=11697"    class="dep2">정보공개공표목록</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=558096&bbsId=5165297"    class="dep2">비공개대상정보세부기준</a>
										<li><a href="/gamgye-m/common/infoApply.do?mi=244022"    class="dep2">정보공개청구</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244021&bbsId=223066"    class="dep2">공개정보자료</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=504582&bbsId=223068"    class="dep2">민원창구</a>
											<ul>
												<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=504582&bbsId=223068"   class="dep3">민원창구</a>
												<li><a href="/gamgye-m/common/civCompInfo.do?mi=248042"   class="dep3">민원안내</a>
											</ul>
										</li>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=244200&bbsId=223246"    class="dep2">개인정보처리방침</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=554612&bbsId=5158985"    class="dep2">개인정보처리위탁</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=255290&bbsId=234264"    class="dep2">상품권구매공개방</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=255291&bbsId=234265"    class="dep2">업무추진비공개방</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=257820&bbsId=236708"    class="dep2">기관장출장공개</a>
										<li><a href="/gamgye-m/common/rcritPblanc.do?mi=533206"    class="dep2">채용정보</a>
										<li><a href="/gamgye-m/na/ntt/selectNttList.do?mi=576767&bbsId=5279725"    class="dep2">학교시설 개방실적</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/gamgye-m/na/ntt/selectNttList.do?mi=582583&bbsId=5303097"  >교육실습협력학교 </a>
								</li>
							</ul>
						<!--M_END-->
					</nav>
				</div>
				
				<!-- 모바일로고 -->
				${headerTopLineMobileLogoInfo }
				<!-- 모바일로고 -->
				
				<!-- 태블릿 검색 -->
					${headerTopLineMobileSearchInfo}
				<!-- 태블릿 검색 --> 
			</div>




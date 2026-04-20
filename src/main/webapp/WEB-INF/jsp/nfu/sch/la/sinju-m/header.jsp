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
							<li class="mNavi" data-id="111367"><a href="/sinju-m/gt/grt/selectGrtView.do?mi=111368"  >학교소개</a>
								<ul class="box">
									<li data-id="111368"><a href="/sinju-m/gt/grt/selectGrtView.do?mi=111368"  >학교장인사말</a>
									<li data-id="111369"><a href="/sinju-m/ss/schulSymbol/selectSongSymbolInfo.do?mi=111369"  >교훈및상징</a>
									<li data-id="135545"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=135545&cntntsId=7565"  >교육목표 및 구현방향</a>
									<li data-id="135546"><a href="/sinju-m/hm/hist/selectHistList.do?mi=135546"  >학교연혁</a>
									<li data-id="135550"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=135550&cntntsId=7566"  >학교특색</a>
									<li data-id="203735"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=203735&cntntsId=7567"  >중점운영과제</a>
									<li data-id="135555"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=502183&cntntsId=7568"  >학교현황</a>
									<li data-id="135556"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=135556&cntntsId=15549"  >교직원현황</a>
									<li data-id="135557"><a href="/sinju-m/lm/location/view.do?mi=135557"  >오시는길</a>
								</ul>
							</li>
							<li class="mNavi" data-id="111370"><a href="/sinju-m/na/ntt/selectNttList.do?mi=111371&bbsId=94171"  >신주마당</a>
								<ul class="box">
									<li data-id="111371"><a href="/sinju-m/na/ntt/selectNttList.do?mi=111371&bbsId=94171"  >공지사항</a>
									<li data-id="111372"><a href="/sinju-m/na/ntt/selectNttList.do?mi=111372&bbsId=115381"  >계기교육</a>
									<li data-id="111373"><a href="/sinju-m/sv/schdulView/schdulCalendarView.do?mi=111373"  >이달의행사</a>
									<li data-id="111374"><a href="/sinju-m/na/ntt/selectNttList.do?mi=111375&bbsId=115383"  >포토갤러리</a>
									<li data-id="135566"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135620&bbsId=115436"  >급식안내</a>
									<li data-id="135578"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135578&bbsId=115397"  >행정실게시판</a>
								</ul>
							</li>
							<li class="mNavi" data-id="111378"><a href="/sinju-m/na/ntt/selectNttList.do?mi=214992&bbsId=194402"  >학생마당</a>
								<ul class="box">
									<li data-id="214992"><a href="/sinju-m/na/ntt/selectNttList.do?mi=214992&bbsId=194402"  >학습클리닉</a>
									<li data-id="135582"><a href="/sinju-m/na/ntt/selectNttList.do?mi=503090&bbsId=115401"  >공부합시다</a>
									<li data-id="135590"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135590&bbsId=115408"  >학생자유게시판</a>
									<li data-id="135592"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135593&bbsId=115410"  >독서마당</a>
									<li data-id="135599"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135599&bbsId=115415"  >봉사활동</a>
									<li data-id="229461"><a href="/sinju-m/na/ntt/selectNttList.do?mi=229461&bbsId=208941"  >보건</a>
									<li data-id="174036"><a href="/sinju-m/vv/vote/selectVoteViewList.do?mi=174036"  >온라인 전자선거</a>
								</ul>
							</li>
							<li class="mNavi" data-id="111380"><a href="#check" onclick="menuAccessCheck('111380', 'sinju-m')" >교직원마당</a>
								<ul class="box">
									<li data-id="111381"><a href="#check" onclick="menuAccessCheck('111381', 'sinju-m')" >연수자료실</a>
									<li data-id="135606"><a href="/sinju-m/na/ntt/selectNttList.do?mi=503118&bbsId=115422"  >업무자료실</a>
								</ul>
							</li>
							<li class="mNavi" data-id="214508"><a href="/sinju-m/na/ntt/selectNttList.do?mi=111383&bbsId=94179"  >열린마당</a>
								<ul class="box">
									<li data-id="111383"><a href="/sinju-m/na/ntt/selectNttList.do?mi=111383&bbsId=94179"  >가정통신문</a>
									<li data-id="135607"><a href="#check" onclick="menuAccessCheck('135607', 'sinju-m')" >방과후교육활동</a>
									<li data-id="187539"><a href="/sinju-m/na/ntt/selectNttList.do?mi=187540&bbsId=167310"  >영재학급</a>
									<li data-id="198171"><a href="/sinju-m/na/ntt/selectNttList.do?mi=198171&bbsId=177547"  >주5일제</a>
									<li data-id="135610"><a href="/sinju-m/na/ntt/selectNttList.do?mi=214556&bbsId=193967"  >진로/성교육/상담</a>
								</ul>
							</li>
							<li class="mNavi" data-id="214507"><a href="/sinju-m/common/civCompInfo.do?mi=135634"  >행정정보</a>
								<ul class="box">
									<li data-id="214524"><a href="/sinju-m/common/civCompInfo.do?mi=135634"  >전자민원창구</a>
								</ul>
							</li>
							<li class="mNavi" data-id="111386"><a href="/sinju-m/na/ntt/selectNttList.do?mi=111387&bbsId=115433"  >정보공개방</a>
								<ul class="box">
									<li data-id="111387"><a href="/sinju-m/na/ntt/selectNttList.do?mi=111387&bbsId=115433"  >학교규칙</a>
									<li data-id="135617"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135617&bbsId=115434"  >교육과정운영계획</a>
									<li data-id="135618"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135619&bbsId=115435"  >학교급식안내</a>
									<li data-id="135621"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135621&bbsId=115437"  >학교운영위원회</a>
									<li data-id="135622"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135622&bbsId=115438"  >학교회계</a>
									<li data-id="135623"><a href="/sinju-m/common/openInfoSys.do?mi=135624"  >정보공개제도</a>
									<li data-id="135629"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135630&bbsId=115444"  >학교예산학생학부모 참여마당</a>
									<li data-id="135632"><a href="/sinju-m/na/ntt/selectNttList.do?mi=135632&bbsId=115446"  >업무추진비 공개방</a>
									<li data-id="195370"><a href="/sinju-m/na/ntt/selectNttList.do?mi=195370&bbsId=174978"  >개인정보처리방침</a>
									<li data-id="258319"><a href="/sinju-m/na/ntt/selectNttList.do?mi=258319&bbsId=237204"  >기관장출장공개</a>
								</ul>
							</li>
							<li class="mNavi" data-id="213431"><a href="/sinju-m/na/ntt/selectNttList.do?mi=227157&bbsId=206472"  >자유학기제</a>
								<ul class="box">
									<li data-id="227157"><a href="/sinju-m/na/ntt/selectNttList.do?mi=227157&bbsId=206472"  >운영자료</a>
									<li data-id="225218"><a href="/sinju-m/na/ntt/selectNttList.do?mi=225218&bbsId=204519"  >기본교과</a>
									<li data-id="225219"><a href="/sinju-m/na/ntt/selectNttList.do?mi=229275&bbsId=208746"  >자율과정</a>
									<li data-id="225220"><a href="/sinju-m/na/ntt/selectNttList.do?mi=225220&bbsId=204521"  >연수 및 홍보</a>
									<li data-id="225222"><a href="/sinju-m/na/ntt/selectNttList.do?mi=225222&bbsId=204523"  >Q＆A</a>
									<li data-id="225223"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=225223&cntntsId=14579"  >자유학기제온라인지원센터</a>
								</ul>
							</li>
							<li class="mNavi" data-id="233667"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=233676&cntntsId=7570"  >행복맞이학교</a>
								<ul class="box">
									<li data-id="233676"><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=233676&cntntsId=7570"  >운영개요</a>
									<li data-id="233677"><a href="/sinju-m/na/ntt/selectNttList.do?mi=233677&bbsId=212825"  >운영게시판</a>
									<li data-id="233679"><a href="/sinju-m/na/ntt/selectNttList.do?mi=233679&bbsId=212826"  >운영앨범</a>
								</ul>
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
							<li><a class="dep" href="/sinju-m/gt/grt/selectGrtView.do?mi=111368"  >학교소개</a>
									<ul>
										<li><a href="/sinju-m/gt/grt/selectGrtView.do?mi=111368"    class="dep2">학교장인사말</a>
										<li><a href="/sinju-m/ss/schulSymbol/selectSongSymbolInfo.do?mi=111369"    class="dep2">교훈및상징</a>
										<li><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=135545&cntntsId=7565"    class="dep2">교육목표 및 구현방향</a>
										<li><a href="/sinju-m/hm/hist/selectHistList.do?mi=135546"    class="dep2">학교연혁</a>
										<li><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=135550&cntntsId=7566"    class="dep2">학교특색</a>
										<li><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=203735&cntntsId=7567"    class="dep2">중점운영과제</a>
										<li><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=502183&cntntsId=7568"    class="dep2">학교현황</a>
											<ul>
												<li><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=502183&cntntsId=7568"  >학교현황</a></li>
												<li><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=242250&cntntsId=14558"  >학교알리미</a></li>
											</ul>
										</li>
										<li><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=135556&cntntsId=15549"    class="dep2">교직원현황</a>
										<li><a href="/sinju-m/lm/location/view.do?mi=135557"    class="dep2">오시는길</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/sinju-m/na/ntt/selectNttList.do?mi=111371&bbsId=94171"  >신주마당</a>
									<ul>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=111371&bbsId=94171"    class="dep2">공지사항</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=111372&bbsId=115381"    class="dep2">계기교육</a>
										<li><a href="/sinju-m/sv/schdulView/schdulCalendarView.do?mi=111373"    class="dep2">이달의행사</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=111375&bbsId=115383"    class="dep2">포토갤러리</a>
											<ul>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=111375&bbsId=115383"  >행사 갤러리</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=111376&bbsId=115384"  >일반 갤러리</a></li>
											</ul>
										</li>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=135620&bbsId=115436"    class="dep2">급식안내</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=135578&bbsId=115397"    class="dep2">행정실게시판</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/sinju-m/na/ntt/selectNttList.do?mi=214992&bbsId=194402"  >학생마당</a>
									<ul>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=214992&bbsId=194402"    class="dep2">학습클리닉</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=503090&bbsId=115401"    class="dep2">공부합시다</a>
											<ul>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=503090&bbsId=115401"  >학습자료실</a></li>
											</ul>
										</li>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=135590&bbsId=115408"    class="dep2">학생자유게시판</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=135593&bbsId=115410"    class="dep2">독서마당</a>
											<ul>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=135593&bbsId=115410"  >알림마당</a></li>
											</ul>
										</li>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=135599&bbsId=115415"    class="dep2">봉사활동</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=229461&bbsId=208941"    class="dep2">보건</a>
										<li><a href="/sinju-m/vv/vote/selectVoteViewList.do?mi=174036"    class="dep2">온라인 전자선거</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="#check" onclick="menuAccessCheck('111380', 'sinju-m')" >교직원마당</a>
									<ul>
										<li><a href="#check"  onclick="menuAccessCheck('111381', 'sinju-m')"  class="dep2">연수자료실</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=503118&bbsId=115422"    class="dep2">업무자료실</a>
											<ul>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=503118&bbsId=115422"  >업무자료실</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=176389&bbsId=156560"  >교무기획부</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=197208&bbsId=177813"  >교육과정부</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=176393&bbsId=156564"  >인성안전부</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=176391&bbsId=156562"  >학년부</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=176396&bbsId=156567"  >교육평가부</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=176390&bbsId=156561"  >교육연구부</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=176392&bbsId=156563"  >진로교육부</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=176394&bbsId=156565"  >정보과학부</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=176395&bbsId=156566"  >환경보건부</a></li>
											</ul>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/sinju-m/na/ntt/selectNttList.do?mi=111383&bbsId=94179"  >열린마당</a>
									<ul>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=111383&bbsId=94179"    class="dep2">가정통신문</a>
										<li><a href="#check"  onclick="menuAccessCheck('135607', 'sinju-m')"  class="dep2">방과후교육활동</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=187540&bbsId=167310"    class="dep2">영재학급</a>
											<ul>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=187540&bbsId=167310"  >영재학급 알림방</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=187541&bbsId=167311"  >앨범</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=187542&bbsId=167312"  >지식창고</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=187543&bbsId=167313"  >Q & A 게시판</a></li>
												<li><a href="/sinju-m/vb/visitorsbookList.do?mi=187544"  >한줄수다</a></li>
											</ul>
										</li>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=198171&bbsId=177547"    class="dep2">주5일제</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=214556&bbsId=193967"    class="dep2">진로/성교육/상담</a>
											<ul>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=214556&bbsId=193967"  >진로교육</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=214760&bbsId=194181"  >성교육</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=111385&bbsId=94174"  >상담실</a></li>
											</ul>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/sinju-m/common/civCompInfo.do?mi=135634"  >행정정보</a>
									<ul>
										<li><a href="/sinju-m/common/civCompInfo.do?mi=135634"    class="dep2">전자민원창구</a>
											<ul>
												<li><a href="/sinju-m/common/civCompInfo.do?mi=135634"  >학교민원안내</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=214528&bbsId=193939"  >묻고답하기</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=168535&bbsId=148512"  >부패신고</a></li>
												<li><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=196047&cntntsId=14575"  >내 자녀바로알기</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=214546&bbsId=193957"  >민원예약(발급상담)서비스</a></li>
											</ul>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/sinju-m/na/ntt/selectNttList.do?mi=111387&bbsId=115433"  >정보공개방</a>
									<ul>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=111387&bbsId=115433"    class="dep2">학교규칙</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=135617&bbsId=115434"    class="dep2">교육과정운영계획</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=135619&bbsId=115435"    class="dep2">학교급식안내</a>
											<ul>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=135619&bbsId=115435"  >영양상담실</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=135620&bbsId=115436"  >급식게시판</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=275962&bbsId=254341"  >우리학교상차림</a></li>
											</ul>
										</li>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=135621&bbsId=115437"    class="dep2">학교운영위원회</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=135622&bbsId=115438"    class="dep2">학교회계</a>
										<li><a href="/sinju-m/common/openInfoSys.do?mi=135624"    class="dep2">정보공개제도</a>
											<ul>
												<li><a href="/sinju-m/common/openInfoSys.do?mi=135624"  >정보공개제도안내</a></li>
												<li><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=135625&cntntsId=7569"  >정보공표목록</a></li>
												<li><a href="/sinju-m/api/openApi.do?mi=135626"  >정보목록</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=135627&bbsId=115442"  >정보공개자료실</a></li>
												<li><a href="/sinju-m/common/infoApply.do?mi=135628"  >정보공개청구</a></li>
											</ul>
										</li>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=135630&bbsId=115444"    class="dep2">학교예산학생학부모 참여마당</a>
											<ul>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=135630&bbsId=115444"  >학교예산학생학부모참여마당</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=135631&bbsId=115445"  >학부모의견수렴결과</a></li>
											</ul>
										</li>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=135632&bbsId=115446"    class="dep2">업무추진비 공개방</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=195370&bbsId=174978"    class="dep2">개인정보처리방침</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=258319&bbsId=237204"    class="dep2">기관장출장공개</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/sinju-m/na/ntt/selectNttList.do?mi=227157&bbsId=206472"  >자유학기제</a>
									<ul>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=227157&bbsId=206472"    class="dep2">운영자료</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=225218&bbsId=204519"    class="dep2">기본교과</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=229275&bbsId=208746"    class="dep2">자율과정</a>
											<ul>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=229275&bbsId=208746"  >선택프로그램</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=229276&bbsId=208747"  >진로탐색</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=229277&bbsId=208748"  >자율동아리</a></li>
												<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=229278&bbsId=208749"  >예체능</a></li>
											</ul>
										</li>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=225220&bbsId=204521"    class="dep2">연수 및 홍보</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=225222&bbsId=204523"    class="dep2">Q＆A</a>
										<li><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=225223&cntntsId=14579"    class="dep2">자유학기제온라인지원센터</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/sinju-m/cm/cntnts/cntntsView.do?mi=233676&cntntsId=7570"  >행복맞이학교</a>
									<ul>
										<li><a href="/sinju-m/cm/cntnts/cntntsView.do?mi=233676&cntntsId=7570"    class="dep2">운영개요</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=233677&bbsId=212825"    class="dep2">운영게시판</a>
										<li><a href="/sinju-m/na/ntt/selectNttList.do?mi=233679&bbsId=212826"    class="dep2">운영앨범</a>
										</li>
									</ul>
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




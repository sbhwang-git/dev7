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
							<li class="mNavi"><a href="/sanho-p/gt/grt/selectGrtView.do?mi=17039"  >학교소개</a>
								<ul class="box">
									<li><a href="/sanho-p/gt/grt/selectGrtView.do?mi=17039"  >학교장인사말</a>
									<li><a href="/sanho-p/cm/cntnts/cntntsView.do?mi=58814&cntntsId=5252"  >교육목표</a>
									<li><a href="/sanho-p/ss/schulSymbol/selectSongSymbolInfo.do?mi=148941"  >학교상징</a>
									<li><a href="/sanho-p/hm/hist/selectHistList.do?mi=17035"  >학교연혁</a>
									<li><a href="/sanho-p/common/coming.do?mi=58812"  >학교현황</a>
									<li><a href="/sanho-p/jo/jobshare/selectJobShareView.do?mi=58813"  >교직원소개</a>
									<li><a href="/sanho-p/cm/cntnts/cntntsView.do?mi=58815&cntntsId=5254"  >일과운영</a>
									<li><a href="/sanho-p/cm/cntnts/cntntsView.do?mi=58818&cntntsId=5257"  >학교안내도</a>
									<li><a href="/sanho-p/lm/location/view.do?mi=58819"  >오시는 길</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/sanho-p/na/ntt/selectNttList.do?mi=186826&bbsId=166670"  >알림마당</a>
								<ul class="box">
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=186826&bbsId=166670"  >공지사항</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58841&bbsId=49939"  >산호앨범</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58823&bbsId=49924"  >산호신문</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=181788&bbsId=161763"  >학교장훈화</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58824&bbsId=49925"  >가정통신문</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58825&bbsId=49926"  >보건소식</a>
									<li><a href="/sanho-p/dv/dietView/selectDietCalendarView.do?mi=59598"  >급식소식</a>
									<li><a href="/sanho-p/sv/schdulView/schdulCalendarView.do?mi=58828"  >이달의 행사</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=280518&bbsId=258867"  >진로소식</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/sanho-p/cv/clashmpg/selectChViewList.do?mi=58831"  >우리들마당</a>
								<ul class="box">
									<li><a href="/sanho-p/cv/clashmpg/selectChViewList.do?mi=58831"  >학급홈페이지</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58833&bbsId=49933"  >전교어린이회</a>
									<li><a href="/sanho-p/common/coming.do?mi=58842"  >스스로 배움터</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58837&bbsId=49936"  >자유게시판</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/sanho-p/na/ntt/selectNttList.do?mi=58879&bbsId=49972"  >선생님마당</a>
								<ul class="box">
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58879&bbsId=49972"  >부서별자료실</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58886&bbsId=49979"  >학년자료실</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58855&bbsId=49949"  >연수자료실</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58856&bbsId=49950"  >선생님게시판</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=150654&bbsId=130322"  >PC수리요청</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=193896&bbsId=173549"  >시설수리요청</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=220000&bbsId=199226"  >실습협력학교</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/sanho-p/na/ntt/selectNttList.do?mi=179666&bbsId=159784"  >학부모마당</a>
								<ul class="box">
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=179666&bbsId=159784"  >학부모게시판</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58858&bbsId=49951"  >학부모회</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58859&bbsId=49952"  >교육정보나눔터</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=203351&bbsId=182624"  >학교예산 학부모참여</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/sanho-p/cm/cntnts/cntntsView.do?mi=58862&cntntsId=5260"  >정보공개방</a>
								<ul class="box">
									<li><a href="/sanho-p/cm/cntnts/cntntsView.do?mi=58862&cntntsId=5260"  >정보공개제도안내</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58863&bbsId=255663"  >학교규칙</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58866&bbsId=49958"  >학교운영위원회</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58867&bbsId=49959"  >학교회계현황</a>
									<li><a href="/sanho-p/api/openApi.do?mi=58868"  >정보목록</a>
									<li><a href="/sanho-p/common/infoApply.do?mi=58869"  >정보공개청구</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58870&bbsId=49962"  >수익자부담경비</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58871&bbsId=49963"  >업무부서별 공개자료실</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=58872&bbsId=49964"  >업무추진비 공개방</a>
									<li><a href="/sanho-p/cm/cntnts/cntntsView.do?mi=58873&cntntsId=5261"  >사전정보공표</a>
									<li><a href="/sanho-p/cm/cntnts/cntntsView.do?mi=193696&cntntsId=5263"  >비공개대상정보 세부기준</a>
									<li><a href="/sanho-p/cm/cntnts/cntntsView.do?mi=150663&cntntsId=5267"  >전자민원창구</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=255360&bbsId=234333"  >상품권구매공개방</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=258208&bbsId=237095"  >기관장출장공개</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/sanho-p/na/ntt/selectNttList.do?mi=178214&bbsId=158342"  >방과후학교</a>
								<ul class="box">
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=178214&bbsId=158342"  >방과후학교 게시판</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=178216&bbsId=158343"  >방과후학교 프로그램</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=178228&bbsId=158354"  >방과후학교 활동모습</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=272537&bbsId=251012"  >초등돌봄교실</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/sanho-p/na/ntt/selectNttList.do?mi=276192&bbsId=254568"  >농구부</a>
								<ul class="box">
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=276192&bbsId=254568"  >농구부활동모습</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=276193&bbsId=254569"  >각종대회출전계획</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=276194&bbsId=254570"  >위원회운영공지</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=276195&bbsId=254571"  >예산집행내역공개</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=276196&bbsId=254572"  >연수 및 간담회</a>
									<li><a href="/sanho-p/na/ntt/selectNttList.do?mi=276197&bbsId=254573"  >공지사항</a>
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
							<li><a class="dep" href="/sanho-p/gt/grt/selectGrtView.do?mi=17039">학교소개</a>
								<ul>
									<li><a class="dep2" href="/sanho-p/gt/grt/selectGrtView.do?mi=17039">학교장인사말</a>
									<li><a class="dep2" href="/sanho-p/cm/cntnts/cntntsView.do?mi=58814&cntntsId=5252">교육목표</a>
									<li><a class="dep2" href="/sanho-p/ss/schulSymbol/selectSongSymbolInfo.do?mi=148941">학교상징</a>
									<li><a class="dep2" href="/sanho-p/hm/hist/selectHistList.do?mi=17035">학교연혁</a>
									<li><a class="dep2" href="?mi=58812&cntntsId=2188">학교현황</a>
									<li><a class="dep2" href="/sanho-p/jo/jobshare/selectJobShareView.do?mi=58813">교직원소개</a>
									<li><a class="dep2" href="/sanho-p/cm/cntnts/cntntsView.do?mi=58815&cntntsId=5254">일과운영</a>
									<li><a class="dep2" href="/sanho-p/cm/cntnts/cntntsView.do?mi=58818&cntntsId=5257">학교안내도</a>
									<li><a class="dep2" href="/sanho-p/lm/location/view.do?mi=58819">오시는 길</a>
								</ul>
							</li>
							<li><a class="dep" href="/sanho-p/na/ntt/selectNttList.do?mi=186826&bbsId=166670">알림마당</a>
								<ul>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=186826&bbsId=166670">공지사항</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58841&bbsId=49939">산호앨범</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58823&bbsId=49924">산호신문</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=181788&bbsId=161763">학교장훈화</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58824&bbsId=49925">가정통신문</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58825&bbsId=49926">보건소식</a>
									<li><a class="dep2" href="/sanho-p/dv/dietView/selectDietCalendarView.do?mi=59598">급식소식</a>
									<li><a class="dep2" href="/sanho-p/sv/schdulView/schdulCalendarView.do?mi=58828">이달의 행사</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=280518&bbsId=258867">진로소식</a>
								</ul>
							</li>
							<li><a class="dep" href="/sanho-p/cv/clashmpg/selectChViewList.do?mi=58831">우리들마당</a>
								<ul>
									<li><a class="dep2" href="/sanho-p/cv/clashmpg/selectChViewList.do?mi=58831">학급홈페이지</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58833&bbsId=49933">전교어린이회</a>
									<li><a class="dep2" href="null?mi=58842&cntntsId=2188">스스로 배움터</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58837&bbsId=49936">자유게시판</a>
								</ul>
							</li>
							<li><a class="dep" href="/sanho-p/na/ntt/selectNttList.do?mi=58879&bbsId=49972">선생님마당</a>
								<ul>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58879&bbsId=49972">부서별자료실</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58886&bbsId=49979">학년자료실</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58855&bbsId=49949">연수자료실</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58856&bbsId=49950">선생님게시판</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=150654&bbsId=130322">PC수리요청</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=193896&bbsId=173549">시설수리요청</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=220000&bbsId=199226">실습협력학교</a>
								</ul>
							</li>
							<li><a class="dep" href="/sanho-p/na/ntt/selectNttList.do?mi=179666&bbsId=159784">학부모마당</a>
								<ul>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=179666&bbsId=159784">학부모게시판</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58858&bbsId=49951">학부모회</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58859&bbsId=49952">교육정보나눔터</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=203351&bbsId=182624">학교예산 학부모참여</a>
								</ul>
							</li>
							<li><a class="dep" href="/sanho-p/cm/cntnts/cntntsView.do?mi=58862&cntntsId=5260">정보공개방</a>
								<ul>
									<li><a class="dep2" href="/sanho-p/cm/cntnts/cntntsView.do?mi=58862&cntntsId=5260">정보공개제도안내</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58863&bbsId=255663">학교규칙</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58866&bbsId=49958">학교운영위원회</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58867&bbsId=49959">학교회계현황</a>
									<li><a class="dep2" href="/sanho-p/api/openApi.do?mi=58868">정보목록</a>
									<li><a class="dep2" href="?mi=58869&cntntsId=2188">정보공개청구</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58870&bbsId=49962">수익자부담경비</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58871&bbsId=49963">업무부서별 공개자료실</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=58872&bbsId=49964">업무추진비 공개방</a>
									<li><a class="dep2" href="/sanho-p/cm/cntnts/cntntsView.do?mi=58873&cntntsId=5261">사전정보공표</a>
									<li><a class="dep2" href="/sanho-p/cm/cntnts/cntntsView.do?mi=193696&cntntsId=5263">비공개대상정보 세부기준</a>
									<li><a class="dep2" href="/sanho-p/cm/cntnts/cntntsView.do?mi=150663&cntntsId=5267">전자민원창구</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=255360&bbsId=234333">상품권구매공개방</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=258208&bbsId=237095">기관장출장공개</a>
								</ul>
							</li>
							<li><a class="dep" href="/sanho-p/na/ntt/selectNttList.do?mi=178214&bbsId=158342">방과후학교</a>
								<ul>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=178214&bbsId=158342">방과후학교 게시판</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=178216&bbsId=158343">방과후학교 프로그램</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=178228&bbsId=158354">방과후학교 활동모습</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=272537&bbsId=251012">초등돌봄교실</a>
								</ul>
							</li>
							<li><a class="dep" href="/sanho-p/na/ntt/selectNttList.do?mi=276192&bbsId=254568">농구부</a>
								<ul>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=276192&bbsId=254568">농구부활동모습</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=276193&bbsId=254569">각종대회출전계획</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=276194&bbsId=254570">위원회운영공지</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=276195&bbsId=254571">예산집행내역공개</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=276196&bbsId=254572">연수 및 간담회</a>
									<li><a class="dep2" href="/sanho-p/na/ntt/selectNttList.do?mi=276197&bbsId=254573">공지사항</a>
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




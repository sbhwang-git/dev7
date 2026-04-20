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
							<li class="mNavi"><a href="/seosang-h/gt/grt/selectGrtView.do?mi=113028"  >학교소개</a>
								<ul class="box">
									<li><a href="/seosang-h/gt/grt/selectGrtView.do?mi=113028"  >학교장인사말</a>
									<li><a href="/seosang-h/hm/hist/selectHistList.do?mi=113029"  >학교연혁</a>
									<li><a href="/seosang-h/ss/schulSymbol/selectSchulSymbolInfo.do?mi=123304"  >학교상징</a>
									<li><a href="/seosang-h/cm/cntnts/cntntsView.do?mi=123308&cntntsId=5366"  >학교현황</a>
									<li><a href="/seosang-h/jo/jobshare/selectJobShareView.do?mi=123311"  >교직원소개</a>
									<li><a href="/seosang-h/lm/location/view.do?mi=123313"  >오시는 길</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/seosang-h/na/ntt/selectNttList.do?mi=113031&bbsId=95490"  >학교소식</a>
								<ul class="box">
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=113031&bbsId=95490"  >공지사항</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=113032&bbsId=104406"  >가정통신문</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123326&bbsId=140826"  >새소식</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=149946&bbsId=139229"  >급식소식</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=220006&bbsId=199233"  >방과후활동</a>
									<li><a href="/seosang-h/sv/schdulView/schdulCalendarView.do?mi=160828"  >학사일정</a>
									<li><a href="/seosang-h/common/coming.do?mi=150032"  >연간학사일정(중.고)</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161042&bbsId=142745"  >행사앨범</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=231951&bbsId=211239"  >행사파일모음</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/seosang-h/na/ntt/selectNttList.do?mi=228929&bbsId=208361"  >입학안내</a>
								<ul class="box">
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=228929&bbsId=208361"  >홍보자료</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=228930&bbsId=208362"  >입학자료</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/seosang-h/cm/cntnts/cntntsView.do?mi=123348&cntntsId=5364"  >서상인마당</a>
								<ul class="box">
									<li><a href="/seosang-h/cm/cntnts/cntntsView.do?mi=123348&cntntsId=5364"  >학생회(중.고)</a>
									<li><a href="/seosang-h/cv/clashmpg/selectChViewList.do?mi=149597"  >학급홈페이지(중)</a>
									<li><a href="/seosang-h/cv/clashmpg/selectChViewList.do?mi=149613"  >학급홈페이지(고)</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161182&bbsId=141036"  >양성평등</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=149618&bbsId=129262"  >자유게시판</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=192216&bbsId=171800"  >학교폭력신고</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=211712&bbsId=191306"  >학부모가 참여하는 학교예산 편성</a>
								</ul>
							</li>
							<li class="mNavi"><a href="#?mi=161139"  >학습자료마당</a>
								<ul class="box">
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161140&bbsId=141002"  >교수학습도움센터(고)</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161174&bbsId=141029"  >교수학습도움센터(중)</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/seosang-h/na/ntt/selectNttList.do?mi=113047&bbsId=104511"  >교직원마당</a>
								<ul class="box">
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=113047&bbsId=104511"  >연수자료실</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123437&bbsId=104520"  >공지사항</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123429&bbsId=104513"  >업무자료실</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/seosang-h/na/ntt/selectNttList.do?mi=252406&bbsId=231427"  >자유학기</a>
								<ul class="box">
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=252406&bbsId=231427"  >연수 및 홍보</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=252407&bbsId=231424"  >교과 활동</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=252408&bbsId=231425"  >자유학기제 활동</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/seosang-h/na/ntt/selectNttList.do?mi=113045&bbsId=95493"  >정보공개-민원창구</a>
								<ul class="box">
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=113045&bbsId=95493"  >학교규칙</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123377&bbsId=104459"  >교육과정운영계획</a>
									<li><a href="/seosang-h/dv/dietView/selectDietCalendarView.do?mi=123378"  >학교급식</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123384&bbsId=104466"  >학교운영위원회</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123414&bbsId=104497"  >학교회계현황</a>
									<li><a href="/seosang-h/cm/cntnts/cntntsView.do?mi=123415&cntntsId=5360"  >행정정보공표</a>
									<li><a href="/seosang-h/cm/cntnts/cntntsView.do?mi=123416&cntntsId=5359"  >정보공개제도 안내</a>
									<li><a href="/seosang-h/api/openApi.do?mi=123417"  >정보목록</a>
									<li><a href="/seosang-h/common/infoApply.do?mi=123418"  >정보공개청구</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123419&bbsId=104502"  >업무추진비 공개</a>
									<li><a href="#?mi=123421"  >예산편성</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=123454&bbsId=104535"  >입찰/계약</a>
									<li><a href="/seosang-h/cm/cntnts/cntntsView.do?mi=160971&cntntsId=5358"  >전자민원창구</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=258835&bbsId=237716"  >기관장출장공개(고)</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=258857&bbsId=237738"  >기관장출장공개(중)</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=272762&bbsId=251246"  >상품권구매공개</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=275361&bbsId=253700"  >학교시설안전점검결과</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=280181&bbsId=258538"  >학부모 참여방</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/seosang-h/na/ntt/selectNttList.do?mi=161185&bbsId=141038"  >동문회소식란</a>
								<ul class="box">
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161185&bbsId=141038"  >고등학교동문회소식</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161186&bbsId=141039"  >중학교동문회소식</a>
									<li><a href="/seosang-h/na/ntt/selectNttList.do?mi=161187&bbsId=141040"  >영상송림제</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/seosang-h/na/ntt/selectNttList.do?mi=259717&bbsId=238534"  >소통의 자리</a>
							</li>
							<li class="mNavi"><a href="/seosang-h/na/ntt/selectNttList.do?mi=280183&bbsId=258540"  >학생·학부모가참여하는학교예산편성</a>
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
							<li><a class="dep" href="/seosang-h/gt/grt/selectGrtView.do?mi=113028">학교소개</a>
								<ul>
									<li><a class="dep2" href="/seosang-h/gt/grt/selectGrtView.do?mi=113028">학교장인사말</a>
									<li><a class="dep2" href="/seosang-h/hm/hist/selectHistList.do?mi=113029">학교연혁</a>
									<li><a class="dep2" href="/seosang-h/ss/schulSymbol/selectSongSymbolInfo.do?mi=123304">학교상징</a>
									<li><a class="dep2" href="/seosang-h/cm/cntnts/cntntsView.do?mi=123308&cntntsId=5366">학교현황</a>
									<li><a class="dep2" href="/seosang-h/jo/jobshare/selectJobShareView.do?mi=123311">교직원소개</a>
									<li><a class="dep2" href="/seosang-h/lm/location/view.do?mi=123313">오시는 길</a>
								</ul>
							</li>
							<li><a class="dep" href="/seosang-h/na/ntt/selectNttList.do?mi=113031&bbsId=95490">학교소식</a>
								<ul>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=113031&bbsId=95490">공지사항</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=113032&bbsId=104406">가정통신문</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=123326&bbsId=140826">새소식</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=149946&bbsId=139229">급식소식</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=220006&bbsId=199233">방과후활동</a>
									<li><a class="dep2" href="/seosang-h/sv/schdulView/schdulCalendarView.do?mi=160828">학사일정</a>
									<li><a class="dep2" href="?mi=150032&cntntsId=2140">연간학사일정(중.고)</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=161042&bbsId=142745">행사앨범</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=231951&bbsId=211239">행사파일모음</a>
								</ul>
							</li>
							<li><a class="dep" href="/seosang-h/na/ntt/selectNttList.do?mi=228929&bbsId=208361">입학안내</a>
								<ul>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=228929&bbsId=208361">홍보자료</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=228930&bbsId=208362">입학자료</a>
								</ul>
							</li>
							<li><a class="dep" href="/seosang-h/cm/cntnts/cntntsView.do?mi=123348&cntntsId=5364">서상인마당</a>
								<ul>
									<li><a class="dep2" href="/seosang-h/cm/cntnts/cntntsView.do?mi=123348&cntntsId=5364">학생회(중.고)</a>
									<li><a class="dep2" href="/seosang-h/cv/clashmpg/selectChViewList.do?mi=149597">학급홈페이지(중)</a>
									<li><a class="dep2" href="/seosang-h/cv/clashmpg/selectChViewList.do?mi=149613">학급홈페이지(고)</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=161182&bbsId=141036">양성평등</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=149618&bbsId=129262">자유게시판</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=192216&bbsId=171800">학교폭력신고</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=211712&bbsId=191306">학부모가 참여하는 학교예산 편성</a>
								</ul>
							</li>
							<li><a class="dep" href="#?mi=161139">학습자료마당</a>
								<ul>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=161140&bbsId=141002">교수학습도움센터(고)</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=161174&bbsId=141029">교수학습도움센터(중)</a>
								</ul>
							</li>
							<li><a class="dep" href="/seosang-h/na/ntt/selectNttList.do?mi=113047&bbsId=104511">교직원마당</a>
								<ul>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=113047&bbsId=104511">연수자료실</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=123437&bbsId=104520">공지사항</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=123429&bbsId=104513">업무자료실</a>
								</ul>
							</li>
							<li><a class="dep" href="/seosang-h/na/ntt/selectNttList.do?mi=252406&bbsId=231427">자유학기</a>
								<ul>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=252406&bbsId=231427">연수 및 홍보</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=252407&bbsId=231424">교과 활동</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=252408&bbsId=231425">자유학기제 활동</a>
								</ul>
							</li>
							<li><a class="dep" href="/seosang-h/na/ntt/selectNttList.do?mi=113045&bbsId=95493">정보공개-민원창구</a>
								<ul>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=113045&bbsId=95493">학교규칙</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=123377&bbsId=104459">교육과정운영계획</a>
									<li><a class="dep2" href="/seosang-h/dv/dietView/selectDietCalendarView.do?mi=123378">학교급식</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=123384&bbsId=104466">학교운영위원회</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=123414&bbsId=104497">학교회계현황</a>
									<li><a class="dep2" href="/seosang-h/cm/cntnts/cntntsView.do?mi=123415&cntntsId=5360">행정정보공표</a>
									<li><a class="dep2" href="/seosang-h/cm/cntnts/cntntsView.do?mi=123416&cntntsId=5359">정보공개제도 안내</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=123417&bbsId=104500">정보목록</a>
									<li><a class="dep2" href="?mi=123418&cntntsId=2140">정보공개청구</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=123419&bbsId=104502">업무추진비 공개</a>
									<li><a class="dep2" href="#?mi=123421">예산편성</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=123454&bbsId=104535">입찰/계약</a>
									<li><a class="dep2" href="/seosang-h/cm/cntnts/cntntsView.do?mi=160971&cntntsId=5358">전자민원창구</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=258835&bbsId=237716">기관장출장공개(고)</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=258857&bbsId=237738">기관장출장공개(중)</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=272762&bbsId=251246">상품권구매공개</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=275361&bbsId=253700">학교시설안전점검결과</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=280181&bbsId=258538">학부모 참여방</a>
								</ul>
							</li>
							<li><a class="dep" href="/seosang-h/na/ntt/selectNttList.do?mi=161185&bbsId=141038">동문회소식란</a>
								<ul>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=161185&bbsId=141038">고등학교동문회소식</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=161186&bbsId=141039">중학교동문회소식</a>
									<li><a class="dep2" href="/seosang-h/na/ntt/selectNttList.do?mi=161187&bbsId=141040">영상송림제</a>
								</ul>
							</li>
							<li><a class="dep" href="/seosang-h/na/ntt/selectNttList.do?mi=259717&bbsId=238534">소통의 자리</a>
							</li>
							<li><a class="dep" href="/seosang-h/na/ntt/selectNttList.do?mi=280183&bbsId=258540">학생·학부모가참여하는학교예산편성</a>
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




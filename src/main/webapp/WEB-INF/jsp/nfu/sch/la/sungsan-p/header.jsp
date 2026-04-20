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
							<li class="mNavi" data-id="39070"><a href="/sungsan-p/gt/grt/selectGrtView.do?mi=39071"  >학교소개</a>
								<ul class="box">
									<li data-id="39071"><a href="/sungsan-p/gt/grt/selectGrtView.do?mi=39071"  >학교장인사말</a>
									<li data-id="39067"><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=62829&cntntsId=5199"  >교육방향</a>
									<li data-id="62755"><a href="/sungsan-p/hm/hist/selectHistList.do?mi=62755"  >학교연혁</a>
									<li data-id="62756"><a href="/sungsan-p/ss/schulSymbol/selectSchulSymbolInfo.do?mi=500123"  >학교상징</a>
									<li data-id="275214"><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=275214&cntntsId=5203"  >학교현황</a>
									<li data-id="275215"><a href="/sungsan-p/jo/jobshare/selectJobShareView.do?mi=275215"  >교직원소개</a>
									<li data-id="62828"><a href="/sungsan-p/lm/location/view.do?mi=62828"  >오시는 길</a>
								</ul>
							</li>
							<li class="mNavi" data-id="62834"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62835&bbsId=53255"  >학교소식</a>
								<ul class="box">
									<li data-id="62835"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62835&bbsId=53255"  >공지사항</a>
									<li data-id="62836"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62836&bbsId=53256"  >가정통신문</a>
									<li data-id="62838"><a href="/sungsan-p/dv/dietView/selectDietCalendarView.do?mi=62848"  >급식실</a>
									<li data-id="62840"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62841&bbsId=53257"  >학교앨범</a>
									<li data-id="63095"><a href="/sungsan-p/sv/schdulView/schdulCalendarView.do?mi=63095"  >행사일정</a>
									<li data-id="205863"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=205864&bbsId=185209"  >방과후 학교</a>
								</ul>
							</li>
							<li class="mNavi" data-id="62851"><a href="/sungsan-p/cv/clashmpg/selectChViewList.do?mi=62852"  >학생마당</a>
								<ul class="box">
									<li data-id="62852"><a href="/sungsan-p/cv/clashmpg/selectChViewList.do?mi=62852"  >학급홈페이지</a>
									<li data-id="62853"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62853&bbsId=53268"  >이야기 나누기</a>
									<li data-id="62854"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62854&bbsId=53269"  >학생생활규정</a>
									<li data-id="62856"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62856&bbsId=53271"  >건의함</a>
									<li data-id="62858"><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=62859&cntntsId=5469"  >자율학습센터</a>
									<li data-id="192145"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=192145&bbsId=171712"  >학교폭력신고</a>
								</ul>
							</li>
							<li class="mNavi" data-id="62929"><a href="#check" onclick="menuAccessCheck('62929', 'sungsan-p')" >교사마당</a>
								<ul class="box">
									<li data-id="62930"><a href="#check" onclick="menuAccessCheck('62930', 'sungsan-p')" >자유게시판</a>
									<li data-id="62931"><a href="#check" onclick="menuAccessCheck('62931', 'sungsan-p')" >업무자료실</a>
									<li data-id="62934"><a href="#check" onclick="menuAccessCheck('62934', 'sungsan-p')" >교육연수자료실</a>
								</ul>
							</li>
							<li class="mNavi" data-id="62935"><a href="/sungsan-p/common/civCompInfo.do?mi=167844"  >열린마당</a>
								<ul class="box">
									<li data-id="167844"><a href="/sungsan-p/common/civCompInfo.do?mi=167844"  >전자민원 서비스 안내</a>
									<li data-id="62937"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62937&bbsId=53334"  >학부모 게시판</a>
									<li data-id="62936"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62936&bbsId=53333"  >묻고답하기(학생-학부모)</a>
									<li data-id="62938"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62938&bbsId=53335"  >동문회 게시판</a>
									<li data-id="62939"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=500128&bbsId=53336"  >학교운영위원회</a>
									<li data-id="167843"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=167843&bbsId=147857"  >부패신고(클린신고센터)</a>
									<li data-id="272562"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=272563&bbsId=251034"  >학부모참여예산방</a>
								</ul>
							</li>
							<li class="mNavi" data-id="62940"><a href="/sungsan-p/common/openInfoSys.do?mi=229047"  >정보공개방</a>
								<ul class="box">
									<li data-id="229047"><a href="/sungsan-p/common/openInfoSys.do?mi=229047"  >정보공개제도 안내</a>
									<li data-id="189476"><a href="/sungsan-p/api/openApi.do?mi=189476"  >정보공개목록</a>
									<li data-id="62941"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62941&bbsId=53337"  >교육과정 운영계획</a>
									<li data-id="62942"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62942&bbsId=53338"  >수행평가 계획</a>
									<li data-id="62943"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62943&bbsId=53339"  >학교규칙</a>
									<li data-id="62944"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62944&bbsId=53340"  >학교회계예결산</a>
									<li data-id="62945"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62945&bbsId=53341"  >업무추진비 공개방</a>
									<li data-id="174791"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=174791&bbsId=155003"  >신용카드 사용 공개방</a>
									<li data-id="62946"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62946&bbsId=53342"  >학교발전기금현황</a>
									<li data-id="170393"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=170393&bbsId=150495"  >수의계약 공개</a>
									<li data-id="195353"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=195353&bbsId=174964"  >개인정보처리방침</a>
									<li data-id="228903"><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=228903&cntntsId=14975"  >사전정보공표</a>
									<li data-id="229052"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=229052&bbsId=208494"  >상품권 구매내역 공개</a>
									<li data-id="229061"><a href="/sungsan-p/common/infoApply.do?mi=229061"  >정보공개청구</a>
									<li data-id="258301"><a href="/sungsan-p/na/ntt/selectNttList.do?mi=258301&bbsId=237185"  >기관장출장공개</a>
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
							<li><a class="dep" href="/sungsan-p/gt/grt/selectGrtView.do?mi=39071"  >학교소개</a>
									<ul>
										<li><a href="/sungsan-p/gt/grt/selectGrtView.do?mi=39071"    class="dep2">학교장인사말</a>
										<li><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=62829&cntntsId=5199"    class="dep2">교육방향</a>
											<ul>
												<li><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=62829&cntntsId=5199"  >교육목표</a></li>
												<li><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=62830&cntntsId=5200"  >학교장 경영관</a></li>
											</ul>
										</li>
										<li><a href="/sungsan-p/hm/hist/selectHistList.do?mi=62755"    class="dep2">학교연혁</a>
										<li><a href="/sungsan-p/ss/schulSymbol/selectSchulSymbolInfo.do?mi=500123"    class="dep2">학교상징</a>
											<ul>
												<li><a href="/sungsan-p/ss/schulSymbol/selectSchulSymbolInfo.do?mi=500123"  >학교상징</a></li>
												<li><a href="/sungsan-p/ss/schulSong/selectSchulSongView.do?mi=72104"  >교가</a></li>
												<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=170025&bbsId=150135"  >교가 악보</a></li>
											</ul>
										</li>
										<li><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=275214&cntntsId=5203"    class="dep2">학교현황</a>
										<li><a href="/sungsan-p/jo/jobshare/selectJobShareView.do?mi=275215"    class="dep2">교직원소개</a>
										<li><a href="/sungsan-p/lm/location/view.do?mi=62828"    class="dep2">오시는 길</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/sungsan-p/na/ntt/selectNttList.do?mi=62835&bbsId=53255"  >학교소식</a>
									<ul>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62835&bbsId=53255"    class="dep2">공지사항</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62836&bbsId=53256"    class="dep2">가정통신문</a>
										<li><a href="/sungsan-p/dv/dietView/selectDietCalendarView.do?mi=62848"    class="dep2">급식실</a>
											<ul>
												<li><a href="/sungsan-p/dv/dietView/selectDietCalendarView.do?mi=62848"  >이달의 식단</a></li>
												<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=260720&bbsId=239594"  >급식운영</a></li>
												<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=260722&bbsId=239599"  >급식사진방</a></li>
												<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=260717&bbsId=239596"  >급식의견함</a></li>
												<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=260719&bbsId=239597"  >영양상담실</a></li>
												<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62847&bbsId=53263"  >급식 게시판(~2016)</a></li>
											</ul>
										</li>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62841&bbsId=53257"    class="dep2">학교앨범</a>
											<ul>
												<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62841&bbsId=53257"  >앨범 자료</a></li>
												<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62844&bbsId=53260"  >동영상 자료</a></li>
											</ul>
										</li>
										<li><a href="/sungsan-p/sv/schdulView/schdulCalendarView.do?mi=63095"    class="dep2">행사일정</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=205864&bbsId=185209"    class="dep2">방과후 학교</a>
											<ul>
												<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=205864&bbsId=185209"  >게시판</a></li>
												<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=205865&bbsId=185210"  >앨범</a></li>
											</ul>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/sungsan-p/cv/clashmpg/selectChViewList.do?mi=62852"  >학생마당</a>
									<ul>
										<li><a href="/sungsan-p/cv/clashmpg/selectChViewList.do?mi=62852"    class="dep2">학급홈페이지</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62853&bbsId=53268"    class="dep2">이야기 나누기</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62854&bbsId=53269"    class="dep2">학생생활규정</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62856&bbsId=53271"    class="dep2">건의함</a>
										<li><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=62859&cntntsId=5469"    class="dep2">자율학습센터</a>
											<ul>
												<li><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=62859&cntntsId=5469"  >새미학습</a></li>
												<li><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=62860&cntntsId=5470"  >에듀넷</a></li>
											</ul>
										</li>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=192145&bbsId=171712"    class="dep2">학교폭력신고</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="#check" onclick="menuAccessCheck('62929', 'sungsan-p')" >교사마당</a>
									<ul>
										<li><a href="#check"  onclick="menuAccessCheck('62930', 'sungsan-p')"  class="dep2">자유게시판</a>
										<li><a href="#check"  onclick="menuAccessCheck('62931', 'sungsan-p')"  class="dep2">업무자료실</a>
											<ul>
												<li><a href="#check" onclick="menuAccessCheck('62932', 'sungsan-p')" >계별업무계획</a></li>
												<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62933&bbsId=53331"  >각종양식</a></li>
											</ul>
										</li>
										<li><a href="#check"  onclick="menuAccessCheck('62934', 'sungsan-p')"  class="dep2">교육연수자료실</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/sungsan-p/common/civCompInfo.do?mi=167844"  >열린마당</a>
									<ul>
										<li><a href="/sungsan-p/common/civCompInfo.do?mi=167844"    class="dep2">전자민원 서비스 안내</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62937&bbsId=53334"    class="dep2">학부모 게시판</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62936&bbsId=53333"    class="dep2">묻고답하기(학생-학부모)</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62938&bbsId=53335"    class="dep2">동문회 게시판</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=500128&bbsId=53336"    class="dep2">학교운영위원회</a>
											<ul>
												<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=500128&bbsId=53336"  >학교운영위원회</a></li>
												<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=208700&bbsId=188161"  >학교운영위원회 회의록</a></li>
											</ul>
										</li>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=167843&bbsId=147857"    class="dep2">부패신고(클린신고센터)</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=272563&bbsId=251034"    class="dep2">학부모참여예산방</a>
											<ul>
												<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=272563&bbsId=251034"  >학부모참여예산방</a></li>
											</ul>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/sungsan-p/common/openInfoSys.do?mi=229047"  >정보공개방</a>
									<ul>
										<li><a href="/sungsan-p/common/openInfoSys.do?mi=229047"    class="dep2">정보공개제도 안내</a>
										<li><a href="/sungsan-p/api/openApi.do?mi=189476"    class="dep2">정보공개목록</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62941&bbsId=53337"    class="dep2">교육과정 운영계획</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62942&bbsId=53338"    class="dep2">수행평가 계획</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62943&bbsId=53339"    class="dep2">학교규칙</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62944&bbsId=53340"    class="dep2">학교회계예결산</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62945&bbsId=53341"    class="dep2">업무추진비 공개방</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=174791&bbsId=155003"    class="dep2">신용카드 사용 공개방</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=62946&bbsId=53342"    class="dep2">학교발전기금현황</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=170393&bbsId=150495"    class="dep2">수의계약 공개</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=195353&bbsId=174964"    class="dep2">개인정보처리방침</a>
										<li><a href="/sungsan-p/cm/cntnts/cntntsView.do?mi=228903&cntntsId=14975"    class="dep2">사전정보공표</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=229052&bbsId=208494"    class="dep2">상품권 구매내역 공개</a>
										<li><a href="/sungsan-p/common/infoApply.do?mi=229061"    class="dep2">정보공개청구</a>
										<li><a href="/sungsan-p/na/ntt/selectNttList.do?mi=258301&bbsId=237185"    class="dep2">기관장출장공개</a>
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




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
							<li class="mNavi" data-id="63660"><a href="/juchon-p/gt/grt/selectGrtView.do?mi=63661"  >학교소개</a>
								<ul class="box">
									<li data-id="63661"><a href="/juchon-p/gt/grt/selectGrtView.do?mi=63661"  >학교장인사</a>
									<li data-id="78425"><a href="/juchon-p/hm/hist/selectHistList.do?mi=78425"  >학교연혁</a>
									<li data-id="78426"><a href="/juchon-p/ss/schulSymbol/selectSongSymbolInfo.do?mi=78426"  >학교상징</a>
									<li data-id="78427"><a href="/juchon-p/cm/cntnts/cntntsView.do?mi=78427&cntntsId=6423"  >교육의 기본방향</a>
									<li data-id="78428"><a href="/juchon-p/cm/cntnts/cntntsView.do?mi=501556&cntntsId=6426"  >학교현황</a>
									<li data-id="78429"><a href="#check" onclick="menuAccessCheck('78429', 'juchon-p')" >교직원소개</a>
									<li data-id="78430"><a href="/juchon-p/lm/location/view.do?mi=78430"  >찾아오시는길</a>
								</ul>
							</li>
							<li class="mNavi" data-id="151806"><a href="/juchon-p/na/ntt/selectNttList.do?mi=78531&bbsId=67274"  >학교소식</a>
								<ul class="box">
									<li data-id="78531"><a href="/juchon-p/na/ntt/selectNttList.do?mi=78531&bbsId=67274"  >공지사항</a>
									<li data-id="151826"><a href="/juchon-p/na/ntt/selectNttList.do?mi=151826&bbsId=131411"  >가정통신문</a>
									<li data-id="78457"><a href="/juchon-p/na/ntt/selectNttList.do?mi=78457&bbsId=67206"  >학교앨범</a>
									<li data-id="172999"><a href="/juchon-p/na/ntt/selectNttList.do?mi=172999&bbsId=153138"  >행사동영상</a>
									<li data-id="78533"><a href="/juchon-p/sv/schdulView/schdulCalendarView.do?mi=78533"  >행사일정</a>
									<li data-id="78465"><a href="/juchon-p/na/ntt/selectNttList.do?mi=78465&bbsId=5114766"  >급식소</a>
									<li data-id="237261"><a href="/juchon-p/na/ntt/selectNttList.do?mi=237261&bbsId=216283"  >보건실</a>
									<li data-id="552156"><a href="/juchon-p/ad/selectClClasInqireList.do?mi=552156"  >신입생 반 배정 발표</a>
								</ul>
							</li>
							<li class="mNavi" data-id="78431"><a href="#check" onclick="menuAccessCheck('78431', 'juchon-p')" >교직원마당</a>
								<ul class="box">
									<li data-id="556557"><a href="/juchon-p/na/ntt/selectNttList.do?mi=556557&bbsId=5163162"  >일과운영</a>
									<li data-id="151788"><a href="#check" onclick="menuAccessCheck('151788', 'juchon-p')" >업무별 자료실</a>
									<li data-id="556528"><a href="/juchon-p/na/ntt/selectNttList.do?mi=556528&bbsId=5163147"  >전문적학습공동체</a>
									<li data-id="237520"><a href="/juchon-p/na/ntt/selectNttList.do?mi=237520&bbsId=216528"  >정보기기 A/S</a>
									<li data-id="523860"><a href="/juchon-p/na/ntt/selectNttList.do?mi=523860&bbsId=5027392"  >성고충 상담</a>
								</ul>
							</li>
							<li class="mNavi" data-id="78454"><a href="/juchon-p/cv/clashmpg/selectChViewList.do?mi=78535"  >학생마당</a>
								<ul class="box">
									<li data-id="78535"><a href="/juchon-p/cv/clashmpg/selectChViewList.do?mi=78535"  >학급홈페이지</a>
									<li data-id="237267"><a href="/juchon-p/na/ntt/selectNttList.do?mi=237267&bbsId=216288"  >어린이 자치활동</a>
									<li data-id="531161"><a href="/juchon-p/na/ntt/selectNttList.do?mi=531161&bbsId=5041177"  >이 책을 추천합니다!</a>
									<li data-id="534039"><a href="/juchon-p/na/ntt/selectNttList.do?mi=534039&bbsId=5044148"  >분실물 찾아가세요!</a>
								</ul>
							</li>
							<li class="mNavi" data-id="78462"><a href="/juchon-p/common/openInfoSys.do?mi=78470"  >정보공개마당</a>
								<ul class="box">
									<li data-id="269362"><a href="/juchon-p/common/infoApply.do?mi=269362"  >정보공개청구</a>
									<li data-id="78464"><a href="/juchon-p/na/ntt/selectNttList.do?mi=78464&bbsId=67212"  >학교규칙</a>
									<li data-id="78466"><a href="/juchon-p/na/ntt/selectNttList.do?mi=500369&bbsId=67214"  >학교운영위원회</a>
									<li data-id="151808"><a href="/juchon-p/na/ntt/selectNttList.do?mi=78468&bbsId=67216"  >회계 및 업무추진비</a>
									<li data-id="242914"><a href="/juchon-p/na/ntt/selectNttList.do?mi=549378&bbsId=222080"  >학생·학부모가 참여하는 학교예산 편성</a>
									<li data-id="151816"><a href="#?mi=78474"  >각종민원안내</a>
									<li data-id="205683"><a href="/juchon-p/na/ntt/selectNttList.do?mi=205684&bbsId=185053"  >방과후학교</a>
									<li data-id="222820"><a href="/juchon-p/na/ntt/selectNttList.do?mi=222820&bbsId=201988"  >학교교육과정안내</a>
									<li data-id="229055"><a href="/juchon-p/na/ntt/selectNttList.do?mi=229055&bbsId=208496"  >청렴한 세상</a>
									<li data-id="237260"><a href="/juchon-p/na/ntt/selectNttList.do?mi=237260&bbsId=216282"  >정보공시자료방</a>
									<li data-id="242746"><a href="/juchon-p/na/ntt/selectNttList.do?mi=242746&bbsId=221897"  >학교평가</a>
								</ul>
							</li>
							<li class="mNavi" data-id="151814"><a href="/juchon-p/common/openInfoSys.do?mi=78470"  >정보공개</a>
								<ul class="box">
									<li data-id="78470"><a href="/juchon-p/common/openInfoSys.do?mi=78470"  >정보공개제도 안내</a>
									<li data-id="78471"><a href="/juchon-p/api/openApi.do?mi=78471"  >정보목록</a>
									<li data-id="78472"><a href="/juchon-p/na/ntt/selectNttList.do?mi=78472&bbsId=67221"  >공표목록</a>
									<li data-id="258502"><a href="/juchon-p/na/ntt/selectNttList.do?mi=258502&bbsId=237387"  >기관장출장공개</a>
									<li data-id="532694"><a href="/juchon-p/common/rcritPblanc.do?mi=532694"  >채용정보</a>
								</ul>
							</li>
							<li class="mNavi" data-id="189959"><a href="/juchon-p/na/ntt/selectNttList.do?mi=189960&bbsId=169581"  >이용안내</a>
								<ul class="box">
									<li data-id="189960"><a href="/juchon-p/na/ntt/selectNttList.do?mi=189960&bbsId=169581"  >개인정보처리방침</a>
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
							<li><a class="dep" href="/juchon-p/gt/grt/selectGrtView.do?mi=63661"  >학교소개</a>
									<ul>
										<li><a href="/juchon-p/gt/grt/selectGrtView.do?mi=63661"    class="dep2">학교장인사</a>
										<li><a href="/juchon-p/hm/hist/selectHistList.do?mi=78425"    class="dep2">학교연혁</a>
										<li><a href="/juchon-p/ss/schulSymbol/selectSongSymbolInfo.do?mi=78426"    class="dep2">학교상징</a>
										<li><a href="/juchon-p/cm/cntnts/cntntsView.do?mi=78427&cntntsId=6423"    class="dep2">교육의 기본방향</a>
										<li><a href="/juchon-p/cm/cntnts/cntntsView.do?mi=501556&cntntsId=6426"    class="dep2">학교현황</a>
											<ul>
												<li><a href="/juchon-p/cm/cntnts/cntntsView.do?mi=501556&cntntsId=6426"   class="dep3">학교현황</a>
												<li><a href="/juchon-p/cm/cntnts/cntntsView.do?mi=242290&cntntsId=13872"   class="dep3">학교알리미</a>
											</ul>
										</li>
										<li><a href="#check"  onclick="menuAccessCheck('78429', 'juchon-p')"  class="dep2">교직원소개</a>
										<li><a href="/juchon-p/lm/location/view.do?mi=78430"    class="dep2">찾아오시는길</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/juchon-p/na/ntt/selectNttList.do?mi=78531&bbsId=67274"  >학교소식</a>
									<ul>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=78531&bbsId=67274"    class="dep2">공지사항</a>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=151826&bbsId=131411"    class="dep2">가정통신문</a>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=78457&bbsId=67206"    class="dep2">학교앨범</a>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=172999&bbsId=153138"    class="dep2">행사동영상</a>
										<li><a href="/juchon-p/sv/schdulView/schdulCalendarView.do?mi=78533"    class="dep2">행사일정</a>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=78465&bbsId=5114766"    class="dep2">급식소</a>
											<ul>
												<li><a href="/juchon-p/dv/dietView/selectDietCalendarView.do?mi=78534"   class="dep3">오늘의 식단</a>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=501135&bbsId=67213"   class="dep3">학교급식안내</a>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=242042&bbsId=221167"   class="dep3">급식게시판</a>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=78488&bbsId=67235"   class="dep3">영양상담실</a>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=548967&bbsId=5114766"   class="dep3">오늘의 급식</a>
											</ul>
										</li>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=237261&bbsId=216283"    class="dep2">보건실</a>
										<li><a href="/juchon-p/ad/selectClClasInqireList.do?mi=552156"    class="dep2">신입생 반 배정 발표</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="#check"  >교직원마당</a>
									<ul>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=556557&bbsId=5163162"    class="dep2">일과운영</a>
										<li><a href="#check"    class="dep2">업무별 자료실</a>
											<ul>
												<li><a href="#check" onclick="menuAccessCheck('151792', 'juchon-p')"  class="dep3">교  감</a>
												<li><a href="#check" onclick="menuAccessCheck('78433', 'juchon-p')"  class="dep3">교무부</a>
												<li><a href="#check" onclick="menuAccessCheck('78434', 'juchon-p')"  class="dep3">연구부</a>
												<li><a href="#check" onclick="menuAccessCheck('78435', 'juchon-p')"  class="dep3">인성안전부</a>
												<li><a href="#check" onclick="menuAccessCheck('78444', 'juchon-p')"  class="dep3">체육부</a>
												<li><a href="#check" onclick="menuAccessCheck('78447', 'juchon-p')"  class="dep3">과학정보부</a>
												<li><a href="#check" onclick="menuAccessCheck('78450', 'juchon-p')"  class="dep3">행정실</a>
											</ul>
										</li>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=556528&bbsId=5163147"    class="dep2">전문적학습공동체</a>
											<ul>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=556541&bbsId=5163147"   class="dep3">1학년</a>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=556542&bbsId=5163147"   class="dep3">2학년</a>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=556543&bbsId=5163147"   class="dep3">3학년</a>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=556544&bbsId=5163147"   class="dep3">4학년</a>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=556545&bbsId=5163147"   class="dep3">5학년</a>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=556546&bbsId=5163147"   class="dep3">6학년</a>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=556547&bbsId=5163147"   class="dep3">교무행정팀</a>
											</ul>
										</li>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=237520&bbsId=216528"    class="dep2">정보기기 A/S</a>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=523860&bbsId=5027392"    class="dep2">성고충 상담</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/juchon-p/cv/clashmpg/selectChViewList.do?mi=78535"  >학생마당</a>
									<ul>
										<li><a href="/juchon-p/cv/clashmpg/selectChViewList.do?mi=78535"    class="dep2">학급홈페이지</a>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=237267&bbsId=216288"    class="dep2">어린이 자치활동</a>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=531161&bbsId=5041177"    class="dep2">이 책을 추천합니다!</a>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=534039&bbsId=5044148"    class="dep2">분실물 찾아가세요!</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/juchon-p/common/openInfoSys.do?mi=78470"  >정보공개마당</a>
									<ul>
										<li><a href="/juchon-p/common/infoApply.do?mi=269362"    class="dep2">정보공개청구</a>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=78464&bbsId=67212"    class="dep2">학교규칙</a>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=500369&bbsId=67214"    class="dep2">학교운영위원회</a>
											<ul>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=500369&bbsId=67214"   class="dep3">학교운영위원회</a>
												<li><a href="/juchon-p/common/dataing.do?mi=78467"   class="dep3">e-학교운영위원회</a>
											</ul>
										</li>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=78468&bbsId=67216"    class="dep2">회계 및 업무추진비</a>
											<ul>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=78468&bbsId=67216"   class="dep3">학교회계현황</a>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=78469&bbsId=67217"   class="dep3">업무추진비 공개방</a>
											</ul>
										</li>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=549378&bbsId=222080"    class="dep2">학생·학부모가 참여하는 학교예산 편성</a>
											<ul>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=549378&bbsId=222080"   class="dep3">학생·학부모참여 학교예산편성</a>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=549375&bbsId=5115584"   class="dep3">학생·학부모 의견 수렴 결과방</a>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=549379&bbsId=5115589"   class="dep3">본예산 및 추경예산</a>
											</ul>
										</li>
										<li><a href="#?mi=78474"    class="dep2">각종민원안내</a>
											<ul>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=500665&bbsId=67223"   class="dep3">민원안내코너</a>
											<ul>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=500665&bbsId=67223"  >민원안내코너</a></li>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=78476&bbsId=67225"  >묻고답하기</a></li>
											</ul>
										</li>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=78477&bbsId=67226"   class="dep3">부패신고</a>
											</ul>
										</li>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=205684&bbsId=185053"    class="dep2">방과후학교</a>
											<ul>
												<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=205684&bbsId=185053"   class="dep3">방과후학교 안내</a>
											</ul>
										</li>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=222820&bbsId=201988"    class="dep2">학교교육과정안내</a>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=229055&bbsId=208496"    class="dep2">청렴한 세상</a>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=237260&bbsId=216282"    class="dep2">정보공시자료방</a>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=242746&bbsId=221897"    class="dep2">학교평가</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/juchon-p/common/openInfoSys.do?mi=78470"  >정보공개</a>
									<ul>
										<li><a href="/juchon-p/common/openInfoSys.do?mi=78470"    class="dep2">정보공개제도 안내</a>
										<li><a href="/juchon-p/api/openApi.do?mi=78471"    class="dep2">정보목록</a>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=78472&bbsId=67221"    class="dep2">공표목록</a>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=258502&bbsId=237387"    class="dep2">기관장출장공개</a>
										<li><a href="/juchon-p/common/rcritPblanc.do?mi=532694"    class="dep2">채용정보</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/juchon-p/na/ntt/selectNttList.do?mi=189960&bbsId=169581"  >이용안내</a>
									<ul>
										<li><a href="/juchon-p/na/ntt/selectNttList.do?mi=189960&bbsId=169581"    class="dep2">개인정보처리방침</a>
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




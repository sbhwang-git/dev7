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
							<li class="mNavi" data-id="129564"><a href="/anui-h/gt/grt/selectGrtView.do?mi=129565"  >학교안내</a>
								<ul class="box">
									<li data-id="129565"><a href="/anui-h/gt/grt/selectGrtView.do?mi=129565"  >학교장인사말</a>
									<li data-id="129566"><a href="/anui-h/ss/schulSymbol/selectSongSymbolInfo.do?mi=129566"  >학교상징</a>
									<li data-id="129567"><a href="/anui-h/cm/cntnts/cntntsView.do?mi=129567&cntntsId=6337"  >교육목표</a>
									<li data-id="129568"><a href="/anui-h/hm/hist/selectHistList.do?mi=129568"  >학교연혁</a>
									<li data-id="180192"><a href="/anui-h/cm/cntnts/cntntsView.do?mi=180192&cntntsId=6336"  >학교현황</a>
									<li data-id="129570"><a href="/anui-h/jo/jobshare/selectJobShareView.do?mi=129570"  >교직원소개</a>
									<li data-id="129571"><a href="/anui-h/lm/location/view.do?mi=129571"  >오시는 길</a>
								</ul>
							</li>
							<li class="mNavi" data-id="129572"><a href="/anui-h/na/ntt/selectNttList.do?mi=129574&bbsId=110012"  >학교소식</a>
								<ul class="box">
									<li data-id="129574"><a href="/anui-h/na/ntt/selectNttList.do?mi=129574&bbsId=110012"  >공지사항</a>
									<li data-id="129575"><a href="/anui-h/na/ntt/selectNttList.do?mi=129575&bbsId=110013"  >가정통신문</a>
									<li data-id="241687"><a href="/anui-h/na/ntt/selectNttList.do?mi=241687&bbsId=220787"  >금호소식(학생기자)</a>
									<li data-id="129576"><a href="/anui-h/na/ntt/selectNttList.do?mi=129576&bbsId=110014"  >학교앨범</a>
									<li data-id="171027"><a href="/anui-h/na/ntt/selectNttList.do?mi=171027&bbsId=151160"  >언론보도</a>
									<li data-id="137452"><a href="/anui-h/na/ntt/selectNttList.do?mi=530367&bbsId=117208"  >학교급식</a>
									<li data-id="129580"><a href="/anui-h/na/ntt/selectNttList.do?mi=129580&bbsId=110018"  >자유게시판</a>
								</ul>
							</li>
							<li class="mNavi" data-id="183167"><a href="/anui-h/na/ntt/selectNttList.do?mi=183853&bbsId=163826"  >교육활동/기숙사마당</a>
								<ul class="box">
									<li data-id="188089"><a href="/anui-h/na/ntt/selectNttList.do?mi=188089&bbsId=167870"  >학사일정</a>
									<li data-id="183175"><a href="/anui-h/sv/schdulView/schdulCalendarView.do?mi=183175"  >월중행사</a>
									<li data-id="187581"><a href="/anui-h/na/ntt/selectNttList.do?mi=187581&bbsId=167349"  >학교규칙/규정</a>
									<li data-id="183855"><a href="/anui-h/na/ntt/selectNttList.do?mi=183855&bbsId=163827"  >교육과정운영계획</a>
									<li data-id="530369"><a href="/anui-h/na/ntt/selectNttList.do?mi=530369&bbsId=5039704"  >특수학급운영</a>
									<li data-id="183933"><a href="/anui-h/na/ntt/selectNttList.do?mi=183933&bbsId=163925"  >교내대회</a>
									<li data-id="183858"><a href="/anui-h/na/ntt/selectNttList.do?mi=183858&bbsId=163830"  >방과후학교</a>
									<li data-id="183857"><a href="/anui-h/na/ntt/selectNttList.do?mi=183857&bbsId=163829"  >교육력제고사업</a>
									<li data-id="188091"><a href="/anui-h/na/ntt/selectNttList.do?mi=188091&bbsId=167872"  >교원능력개발평가</a>
									<li data-id="230241"><a href="/anui-h/na/ntt/selectNttList.do?mi=230241&bbsId=209643"  >학교평가</a>
									<li data-id="278723"><a href="/anui-h/na/ntt/selectNttList.do?mi=278723&bbsId=257103"  >보건교육</a>
									<li data-id="236297"><a href="/anui-h/na/ntt/selectNttList.do?mi=236297&bbsId=215335"  >수학교육연구학교</a>
									<li data-id="183861"><a href="/anui-h/na/ntt/selectNttList.do?mi=183861&bbsId=163833"  >기숙사 운영</a>
								</ul>
							</li>
							<li class="mNavi" data-id="129583"><a href="/anui-h/cv/clashmpg/selectChViewList.do?mi=129584"  >학생활동마당</a>
								<ul class="box">
									<li data-id="129584"><a href="/anui-h/cv/clashmpg/selectChViewList.do?mi=129584"  >학급홈페이지</a>
									<li data-id="129585"><a href="/anui-h/na/ntt/selectNttList.do?mi=129585&bbsId=110022"  >학생회마당</a>
									<li data-id="181090"><a href="/anui-h/na/ntt/selectNttList.do?mi=503756&bbsId=163843"  >동아리마당</a>
									<li data-id="173203"><a href="#check" onclick="menuAccessCheck('173203', 'anui-h')" >학생회선거</a>
									<li data-id="529423"><a href="/anui-h/na/ntt/selectNttList.do?mi=529423&bbsId=5037576"  >PBL활동</a>
									<li data-id="529318"><a href="/anui-h/na/ntt/selectNttList.do?mi=529318&bbsId=5037525"  >멘토멘티활동</a>
									<li data-id="530370"><a href="/anui-h/na/ntt/selectNttList.do?mi=530370&bbsId=5039705"  >교외체험활동</a>
									<li data-id="530374"><a href="/anui-h/na/ntt/selectNttList.do?mi=530374&bbsId=5039709"  >국어마당</a>
									<li data-id="272090"><a href="/anui-h/na/ntt/selectNttList.do?mi=503916&bbsId=250544"  >영어마당</a>
									<li data-id="530375"><a href="/anui-h/na/ntt/selectNttList.do?mi=530375&bbsId=5039710"  >수학마당</a>
									<li data-id="530373"><a href="/anui-h/na/ntt/selectNttList.do?mi=530373&bbsId=5039708"  >사회마당</a>
									<li data-id="271706"><a href="/anui-h/na/ntt/selectNttList.do?mi=504980&bbsId=250172"  >과학마당</a>
									<li data-id="530372"><a href="/anui-h/na/ntt/selectNttList.do?mi=530372&bbsId=5039707"  >예체능마당</a>
									<li data-id="530371"><a href="/anui-h/na/ntt/selectNttList.do?mi=530371&bbsId=5039706"  >진로3-Step마당</a>
									<li data-id="129589"><a href="/anui-h/na/ntt/selectNttList.do?mi=129589&bbsId=110026"  >학생게시판</a>
								</ul>
							</li>
							<li class="mNavi" data-id="183527"><a href="/anui-h/na/ntt/selectNttList.do?mi=530377&bbsId=5039711"  >학습자료마당</a>
								<ul class="box">
									<li data-id="530376"><a href="/anui-h/na/ntt/selectNttList.do?mi=530377&bbsId=5039711"  >교수학습자료실</a>
									<li data-id="183544"><a href="/anui-h/na/ntt/selectNttList.do?mi=183544&bbsId=163855"  >진로진학자료실</a>
									<li data-id="183546"><a href="/anui-h/na/ntt/selectNttList.do?mi=183546&bbsId=163856"  >독서/논술/토론자료실</a>
									<li data-id="183875"><a href="/anui-h/na/ntt/selectNttList.do?mi=183875&bbsId=163860"  >봉사활동자료실</a>
									<li data-id="183547"><a href="/anui-h/na/ntt/selectNttList.do?mi=183547&bbsId=163857"  >정보통신윤리교육자료실</a>
									<li data-id="183874"><a href="/anui-h/na/ntt/selectNttList.do?mi=183874&bbsId=163858"  >학교폭력예방자료실</a>
									<li data-id="530383"><a href="/anui-h/na/ntt/selectNttList.do?mi=530383&bbsId=5039718"  >안전교육자료실</a>
									<li data-id="206423"><a href="/anui-h/na/ntt/selectNttList.do?mi=206423&bbsId=185830"  >계기교육/훈화자료실</a>
									<li data-id="270885"><a href="/anui-h/na/ntt/selectNttList.do?mi=270885&bbsId=249448"  >청탁금지법자료실</a>
								</ul>
							</li>
							<li class="mNavi" data-id="183528"><a href="/anui-h/na/ntt/selectNttList.do?mi=183869&bbsId=163845"  >사이버상담마당</a>
								<ul class="box">
									<li data-id="183869"><a href="/anui-h/na/ntt/selectNttList.do?mi=183869&bbsId=163845"  >일반상담실</a>
									<li data-id="183870"><a href="/anui-h/na/ntt/selectNttList.do?mi=183870&bbsId=163846"  >진로진학상담실</a>
									<li data-id="183871"><a href="#check" onclick="menuAccessCheck('183871', 'anui-h')" >학교폭력예방상담실</a>
									<li data-id="530388"><a href="#check" onclick="menuAccessCheck('530388', 'anui-h')" >학교폭력신고함</a>
								</ul>
							</li>
							<li class="mNavi" data-id="183526"><a href="/anui-h/na/ntt/selectNttList.do?mi=188929&bbsId=168691"  >입학안내</a>
								<ul class="box">
									<li data-id="188929"><a href="/anui-h/na/ntt/selectNttList.do?mi=188929&bbsId=168691"  >홍보자료실</a>
									<li data-id="183847"><a href="/anui-h/na/ntt/selectNttList.do?mi=183847&bbsId=163819"  >입학자료실</a>
								</ul>
							</li>
							<li class="mNavi" data-id="137449"><a href="/anui-h/na/ntt/selectNttList.do?mi=137453&bbsId=117209"  >정보공개방</a>
								<ul class="box">
									<li data-id="137453"><a href="/anui-h/na/ntt/selectNttList.do?mi=137453&bbsId=117209"  >학교운영위원회</a>
									<li data-id="137454"><a href="/anui-h/na/ntt/selectNttList.do?mi=137454&bbsId=117210"  >학교회계현황</a>
									<li data-id="137456"><a href="/anui-h/common/openInfoSys.do?mi=137456"  >정보공개제도 안내</a>
									<li data-id="523882"><a href="/anui-h/na/ntt/selectNttList.do?mi=523882&bbsId=5027415"  >정보공개업무담당자안내</a>
									<li data-id="137458"><a href="/anui-h/common/infoApply.do?mi=137458"  >정보공개창구</a>
									<li data-id="252759"><a href="/anui-h/na/ntt/selectNttList.do?mi=252759&bbsId=231790"  >사전정보공표목록</a>
									<li data-id="252760"><a href="/anui-h/na/ntt/selectNttList.do?mi=252760&bbsId=231791"  >비공개대상세부기준</a>
									<li data-id="137460"><a href="/anui-h/na/ntt/selectNttList.do?mi=137460&bbsId=117216"  >업무추진비</a>
									<li data-id="137457"><a href="/anui-h/api/openApi.do?mi=137457"  >정보목록</a>
									<li data-id="137462"><a href="/anui-h/na/ntt/selectNttList.do?mi=137462&bbsId=117218"  >학교예산 학부모참여방</a>
									<li data-id="258342"><a href="/anui-h/na/ntt/selectNttList.do?mi=258342&bbsId=237227"  >기관장출장공개</a>
									<li data-id="186512"><a href="/anui-h/na/ntt/selectNttList.do?mi=186512&bbsId=166328"  >개인정보처리방침</a>
								</ul>
							</li>
							<li class="mNavi" data-id="137464"><a href="/anui-h/common/civCompInfo.do?mi=137465"  >전자민원창구</a>
								<ul class="box">
									<li data-id="137465"><a href="/anui-h/common/civCompInfo.do?mi=137465"  >민원안내</a>
									<li data-id="137468"><a href="/anui-h/na/ntt/selectNttList.do?mi=137468&bbsId=117223"  >부패방지신고센터</a>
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
							<li><a class="dep" href="/anui-h/gt/grt/selectGrtView.do?mi=129565"  >학교안내</a>
									<ul>
										<li><a href="/anui-h/gt/grt/selectGrtView.do?mi=129565"    class="dep2">학교장인사말</a>
										<li><a href="/anui-h/ss/schulSymbol/selectSongSymbolInfo.do?mi=129566"    class="dep2">학교상징</a>
										<li><a href="/anui-h/cm/cntnts/cntntsView.do?mi=129567&cntntsId=6337"    class="dep2">교육목표</a>
										<li><a href="/anui-h/hm/hist/selectHistList.do?mi=129568"    class="dep2">학교연혁</a>
										<li><a href="/anui-h/cm/cntnts/cntntsView.do?mi=180192&cntntsId=6336"    class="dep2">학교현황</a>
										<li><a href="/anui-h/jo/jobshare/selectJobShareView.do?mi=129570"    class="dep2">교직원소개</a>
										<li><a href="/anui-h/lm/location/view.do?mi=129571"    class="dep2">오시는 길</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/anui-h/na/ntt/selectNttList.do?mi=129574&bbsId=110012"  >학교소식</a>
									<ul>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=129574&bbsId=110012"    class="dep2">공지사항</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=129575&bbsId=110013"    class="dep2">가정통신문</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=241687&bbsId=220787"    class="dep2">금호소식(학생기자)</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=129576&bbsId=110014"    class="dep2">학교앨범</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=171027&bbsId=151160"    class="dep2">언론보도</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530367&bbsId=117208"    class="dep2">학교급식</a>
											<ul>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530367&bbsId=117208"  >게시판</a></li>
												<li><a href="/anui-h/dv/dietView/selectDietCalendarView.do?mi=279595"  >오늘의식단</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=252355&bbsId=231362"  >오늘의급식</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=211256&bbsId=190832"  >급식의견함</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=219692&bbsId=198896"  >영양상담</a></li>
											</ul>
										</li>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=129580&bbsId=110018"    class="dep2">자유게시판</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href=""  >교육활동/기숙사마당</a>
									<ul>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=188089&bbsId=167870"    class="dep2">학사일정</a>
										<li><a href="/anui-h/sv/schdulView/schdulCalendarView.do?mi=183175"    class="dep2">월중행사</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=187581&bbsId=167349"    class="dep2">학교규칙/규정</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=183855&bbsId=163827"    class="dep2">교육과정운영계획</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530369&bbsId=5039704"    class="dep2">특수학급운영</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=183933&bbsId=163925"    class="dep2">교내대회</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=183858&bbsId=163830"    class="dep2">방과후학교</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=183857&bbsId=163829"    class="dep2">교육력제고사업</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=188091&bbsId=167872"    class="dep2">교원능력개발평가</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=230241&bbsId=209643"    class="dep2">학교평가</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=278723&bbsId=257103"    class="dep2">보건교육</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=236297&bbsId=215335"    class="dep2">수학교육연구학교</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=183861&bbsId=163833"    class="dep2">기숙사 운영</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/anui-h/cv/clashmpg/selectChViewList.do?mi=129584"  >학생활동마당</a>
									<ul>
										<li><a href="/anui-h/cv/clashmpg/selectChViewList.do?mi=129584"    class="dep2">학급홈페이지</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=129585&bbsId=110022"    class="dep2">학생회마당</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=503756&bbsId=163843"    class="dep2">동아리마당</a>
											<ul>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=503756&bbsId=163843"  >공지사항</a></li>
												<li><a href="/anui-h/cm/cntnts/cntntsView.do?mi=529553&cntntsId=18044"  >창제동아리</a></li>
												<li><a href="/anui-h/cm/cntnts/cntntsView.do?mi=529554&cntntsId=18044"  >자율동아리</a></li>
											</ul>
										</li>
										<li><a href="#check"  onclick="menuAccessCheck('173203', 'anui-h')"  class="dep2">학생회선거</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=529423&bbsId=5037576"    class="dep2">PBL활동</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=529318&bbsId=5037525"    class="dep2">멘토멘티활동</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530370&bbsId=5039705"    class="dep2">교외체험활동</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530374&bbsId=5039709"    class="dep2">국어마당</a>
											<ul>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530439&bbsId=5039709"  >알림판</a></li>
											</ul>
										</li>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=503916&bbsId=250544"    class="dep2">영어마당</a>
											<ul>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=503916&bbsId=250544"  >알림판</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=272092&bbsId=250546"  >진로</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=272093&bbsId=250547"  >역사</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=272578&bbsId=251053"  >음악</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=272579&bbsId=251054"  >미술</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=272722&bbsId=251204"  >영어문집</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=281126&bbsId=259482"  >기행문</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=282669&bbsId=260924"  >영어독해와작문</a></li>
											</ul>
										</li>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530375&bbsId=5039710"    class="dep2">수학마당</a>
											<ul>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530440&bbsId=5039710"  >알림판</a></li>
											</ul>
										</li>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530373&bbsId=5039708"    class="dep2">사회마당</a>
											<ul>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530441&bbsId=5039708"  >알림판</a></li>
											</ul>
										</li>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=504980&bbsId=250172"    class="dep2">과학마당</a>
											<ul>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=504980&bbsId=250172"  >알림판</a></li>
												<li><a href="#check" onclick="menuAccessCheck('271707', 'anui-h')" >1-1</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=271708&bbsId=250174"  >1-2</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=271709&bbsId=250175"  >2-1</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=271710&bbsId=250178"  >2-2</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=271711&bbsId=250176"  >3-1</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=271712&bbsId=250177"  >3-2</a></li>
											</ul>
										</li>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530372&bbsId=5039707"    class="dep2">예체능마당</a>
											<ul>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530443&bbsId=5039707"  >알림판</a></li>
											</ul>
										</li>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530371&bbsId=5039706"    class="dep2">진로3-Step마당</a>
											<ul>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530444&bbsId=5039706"  >알림판</a></li>
											</ul>
										</li>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=129589&bbsId=110026"    class="dep2">학생게시판</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/anui-h/na/ntt/selectNttList.do?mi=530377&bbsId=5039711"  >학습자료마당</a>
									<ul>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530377&bbsId=5039711"    class="dep2">교수학습자료실</a>
											<ul>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530377&bbsId=5039711"  >국어(한문)</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530378&bbsId=5039712"  >영어</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530379&bbsId=5039713"  >수학</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530380&bbsId=5039714"  >사회</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530381&bbsId=5039715"  >과학</a></li>
												<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530384&bbsId=5039719"  >예체능</a></li>
											</ul>
										</li>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=183544&bbsId=163855"    class="dep2">진로진학자료실</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=183546&bbsId=163856"    class="dep2">독서/논술/토론자료실</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=183875&bbsId=163860"    class="dep2">봉사활동자료실</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=183547&bbsId=163857"    class="dep2">정보통신윤리교육자료실</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=183874&bbsId=163858"    class="dep2">학교폭력예방자료실</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=530383&bbsId=5039718"    class="dep2">안전교육자료실</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=206423&bbsId=185830"    class="dep2">계기교육/훈화자료실</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=270885&bbsId=249448"    class="dep2">청탁금지법자료실</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/anui-h/na/ntt/selectNttList.do?mi=183869&bbsId=163845"  >사이버상담마당</a>
									<ul>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=183869&bbsId=163845"    class="dep2">일반상담실</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=183870&bbsId=163846"    class="dep2">진로진학상담실</a>
										<li><a href="#check"  onclick="menuAccessCheck('183871', 'anui-h')"  class="dep2">학교폭력예방상담실</a>
										<li><a href="#check"  onclick="menuAccessCheck('530388', 'anui-h')"  class="dep2">학교폭력신고함</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/anui-h/na/ntt/selectNttList.do?mi=188929&bbsId=168691"  >입학안내</a>
									<ul>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=188929&bbsId=168691"    class="dep2">홍보자료실</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=183847&bbsId=163819"    class="dep2">입학자료실</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/anui-h/na/ntt/selectNttList.do?mi=137453&bbsId=117209"  >정보공개방</a>
									<ul>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=137453&bbsId=117209"    class="dep2">학교운영위원회</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=137454&bbsId=117210"    class="dep2">학교회계현황</a>
										<li><a href="/anui-h/common/openInfoSys.do?mi=137456"    class="dep2">정보공개제도 안내</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=523882&bbsId=5027415"    class="dep2">정보공개업무담당자안내</a>
										<li><a href="/anui-h/common/infoApply.do?mi=137458"    class="dep2">정보공개창구</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=252759&bbsId=231790"    class="dep2">사전정보공표목록</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=252760&bbsId=231791"    class="dep2">비공개대상세부기준</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=137460&bbsId=117216"    class="dep2">업무추진비</a>
										<li><a href="/anui-h/api/openApi.do?mi=137457"    class="dep2">정보목록</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=137462&bbsId=117218"    class="dep2">학교예산 학부모참여방</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=258342&bbsId=237227"    class="dep2">기관장출장공개</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=186512&bbsId=166328"    class="dep2">개인정보처리방침</a>
										</li>
									</ul>
								</li>
							<li><a class="dep" href="/anui-h/common/civCompInfo.do?mi=137465"  >전자민원창구</a>
									<ul>
										<li><a href="/anui-h/common/civCompInfo.do?mi=137465"    class="dep2">민원안내</a>
										<li><a href="/anui-h/na/ntt/selectNttList.do?mi=137468&bbsId=117223"    class="dep2">부패방지신고센터</a>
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




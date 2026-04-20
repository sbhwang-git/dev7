<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

				<!-- 헤더 -->
					<div id="web"> 
						<div id="webNavi">
							<!-- 웹로고 -->
							${headerTopLineWebLogoInfo }
							<!-- 웹로고 -->
							
							<!-- 로그인체크 -->
							<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
							<c:set var="appleInfo" value="${ssId }_SSmberInfo_apple" />
							
							<div class="snb">
							<!-- //로그인체크 -->					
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
						<!--START-->
						<nav id="slidemenu">
							<ul id="leftmenu">
							<li><a href="/scpg-m/gt/grt/selectGrtView.do?mi=91069"   id='leftNavi1'>학교소개</a>
								<div class="hiddenBox">
						<div class='hiddenBg' style='margin-left: -110px;'>
						<ul id='leftSubm1' style='display: none;'>
									<li><a href="/scpg-m/gt/grt/selectGrtView.do?mi=91069"  >학교장인사말</a>
									<li><a href="/scpg-m/hm/hist/selectHistList.do?mi=91070"  >학교연혁</a>
									<li><a href="/scpg-m/ss/schulSymbol/selectSongSymbolInfo.do?mi=143155"  >학교상징</a>
									<li><a href="/scpg-m/cm/cntnts/cntntsView.do?mi=143156&cntntsId=5269"  >학교현황</a>
									<li><a href="/scpg-m/cm/cntnts/cntntsView.do?mi=249475&cntntsId=5270"  >교육목표</a>
									<li><a href="/scpg-m/jo/jobshare/selectJobShareView.do?mi=143157"  >교직원소개</a>
									<li><a href="/scpg-m/lm/location/view.do?mi=143158"  >오시는 길</a>
									<li><a href="https://www.schoolinfo.go.kr/?HG_CD=S100001595?mi=242607"  >학교알리미</a>
								</ul>
								</div>
								</div>
							</li>
							<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91072&bbsId=78050"   id='leftNavi2'>학교소식</a>
								<div class="hiddenBox">
						<div class='hiddenBg' style='margin-left: -110px;'>
						<ul id='leftSubm2' style='display: none;'>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91072&bbsId=78050"  >공지사항</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91073&bbsId=122761"  >행정실</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91074&bbsId=122762"  >행사앨범</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91076&bbsId=78051"  >급식실</a>
									<li><a href="/scpg-m/sv/schdulView/schdulCalendarView.do?mi=164523"  >이달의행사</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=270196&bbsId=248767"  >교육자료</a>
								</ul>
								</div>
								</div>
							</li>
							<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91080&bbsId=122772"   id='leftNavi3'>교사마당</a>
								<div class="hiddenBox">
						<div class='hiddenBg' style='margin-left: -110px;'>
						<ul id='leftSubm3' style='display: none;'>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91080&bbsId=122772"  >교사게시판</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143166&bbsId=122773"  >업무자료실</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143167&bbsId=122774"  >교사연수마당</a>
								</ul>
								</div>
								</div>
							</li>
							<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91082&bbsId=78054"   id='leftNavi4'>학생마당</a>
								<div class="hiddenBox">
						<div class='hiddenBg' style='margin-left: -110px;'>
						<ul id='leftSubm4' style='display: none;'>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91082&bbsId=78054"  >학급게시판</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143169&bbsId=122776"  >건의함</a>
									<li><a href="/scpg-m/cm/cntnts/cntntsView.do?mi=143176&cntntsId=5271"  >농구부</a>
									<li><a href="/scpg-m/cm/cntnts/cntntsView.do?mi=143178&cntntsId=5272"  >관현악부</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143179&bbsId=122784"  >동아리</a>
									<li><a href="/scpg-m/cv/clashmpg/selectChViewList.do?mi=143234"  >학급홈페이지</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=246285&bbsId=225309"  >봉사활동</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=280614&bbsId=258957"  >각종서식</a>
								</ul>
								</div>
								</div>
							</li>
							<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91084&bbsId=78058"   id='leftNavi5'>학부모마당</a>
								<div class="hiddenBox">
						<div class='hiddenBg' style='margin-left: -110px;'>
						<ul id='leftSubm5' style='display: none;'>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91084&bbsId=78058"  >학부모상담실</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143180&bbsId=122785"  >가정통신문</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143182&bbsId=122786"  >방과후학교</a>
								</ul>
								</div>
								</div>
							</li>
							<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143195&bbsId=122800"   id='leftNavi6'>사이버학습</a>
								<div class="hiddenBox">
						<div class='hiddenBg' style='margin-left: -110px;'>
						<ul id='leftSubm6' style='display: none;'>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143195&bbsId=122800"  >국어/한문</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143200&bbsId=122804"  >사회과</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143204&bbsId=122808"  >수학</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143205&bbsId=122809"  >과학</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143207&bbsId=122810"  >영어</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143209&bbsId=122811"  >기술가정</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143211&bbsId=122812"  >예체능</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143215&bbsId=122816"  >컴퓨터/정보화자료</a>
								</ul>
								</div>
								</div>
							</li>
							<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143219&bbsId=122819"   id='leftNavi7'>정보공개</a>
								<div class="hiddenBox">
						<div class='hiddenBg' style='margin-left: -110px;'>
						<ul id='leftSubm7' style='display: none;'>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143219&bbsId=122819"  >학교규칙</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143220&bbsId=122820"  >평가계획</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143221&bbsId=122822"  >교육과정운영계획</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143222&bbsId=122824"  >학교운영위원회</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143223&bbsId=122825"  >학교회계현황</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143224&bbsId=122826"  >업무추진비공개</a>
									<li><a href="/scpg-m/common/openInfoSys.do?mi=143225"  >정보공개제도안내</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=241310&bbsId=220383"  >사전공표목록</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=272726&bbsId=251209"  >학교평가</a>
									<li><a href="/scpg-m/api/openApi.do?mi=143227"  >정보공개목록</a>
									<li><a href="/scpg-m/common/infoApply.do?mi=143228"  >정보공개청구</a>
									<li><a href="/scpg-m/common/civCompInfo.do?mi=143230"  >전자민원안내</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=251807&bbsId=230770"  >개인정보보호</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=258230&bbsId=237117"  >기관장출장공개</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=281539&bbsId=259848"  >법인관계</a>
								</ul>
								</div>
								</div>
							</li>
							<li><a href="/scpg-m/cm/cntnts/cntntsView.do?mi=143236&cntntsId=5275"   id='leftNavi8'>학부모가 참여하는 학교예산편성</a>
								<div class="hiddenBox">
						<div class='hiddenBg' style='margin-left: -110px;'>
						<ul id='leftSubm8' style='display: none;'>
									<li><a href="/scpg-m/cm/cntnts/cntntsView.do?mi=143236&cntntsId=5275"  >우리학교특색</a>
									<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143239&bbsId=122838"  >학부모가 참여하는 학교예산편성</a>
								</ul>
								</div>
								</div>
							</li>
						<li id='magic-line' style='display: none;'></li>
								</ul>
						</nav>
						<!--END-->
						<!-- 웹 검색 -->
						${headerTopLineWebSearchInfo}
						<!-- //웹 검색 -->
						
						
						<div id="guidebox">
			                <ul>
			                    ${footerLinkUrlInfo }
			                </ul>
			            </div>
						
						<div id="fnb">
			                <address>
			              	 ${addressInfo }
			                </address>
			                <div class="copyright">
			                    <p class="copyright">${copyrightInfo }</p>
			                </div>
			            </div>
						
					</div>
						<div id='leftbg' style='left: 0px;'></div>
				</div>
				<!-- 헤더--> 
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
							<li><a class="dep" href="/scpg-m/gt/grt/selectGrtView.do?mi=91069">학교소개</a>
								<ul>
									<li><a class="dep2" href="/scpg-m/gt/grt/selectGrtView.do?mi=91069">학교장인사말</a>
									<li><a class="dep2" href="/scpg-m/hm/hist/selectHistList.do?mi=91070">학교연혁</a>
									<li><a class="dep2" href="/scpg-m/ss/schulSymbol/selectSongSymbolInfo.do?mi=143155">학교상징</a>
									<li><a class="dep2" href="/scpg-m/cm/cntnts/cntntsView.do?mi=143156&cntntsId=5269">학교현황</a>
									<li><a class="dep2" href="/scpg-m/cm/cntnts/cntntsView.do?mi=249475&cntntsId=5270">교육목표</a>
									<li><a class="dep2" href="/scpg-m/jo/jobshare/selectJobShareView.do?mi=143157">교직원소개</a>
									<li><a class="dep2" href="/scpg-m/lm/location/view.do?mi=143158">오시는 길</a>
									<li><a class="dep2" href="/scpg-m/cm/cntnts/cntntsView.do?mi=242607&cntntsId=2715">학교알리미</a>
								</ul>
							</li>
							<li><a class="dep" href="/scpg-m/na/ntt/selectNttList.do?mi=91072&bbsId=78050">학교소식</a>
								<ul>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=91072&bbsId=78050">공지사항</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=91073&bbsId=122761">행정실</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=91074&bbsId=122762">행사앨범</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=91076&bbsId=78051">급식실</a>
									<li><a class="dep2" href="/scpg-m/sv/schdulView/schdulCalendarView.do?mi=164523">이달의행사</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=270196&bbsId=248767">교육자료</a>
								</ul>
							</li>
							<li><a class="dep" href="/scpg-m/na/ntt/selectNttList.do?mi=91080&bbsId=122772">교사마당</a>
								<ul>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=91080&bbsId=122772">교사게시판</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143166&bbsId=122773">업무자료실</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143167&bbsId=122774">교사연수마당</a>
								</ul>
							</li>
							<li><a class="dep" href="/scpg-m/na/ntt/selectNttList.do?mi=91082&bbsId=78054">학생마당</a>
								<ul>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=91082&bbsId=78054">학급게시판</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143169&bbsId=122776">건의함</a>
									<li><a class="dep2" href="/scpg-m/cm/cntnts/cntntsView.do?mi=143176&cntntsId=5271">농구부</a>
									<li><a class="dep2" href="/scpg-m/cm/cntnts/cntntsView.do?mi=143178&cntntsId=5272">관현악부</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143179&bbsId=122784">동아리</a>
									<li><a class="dep2" href="/scpg-m/cv/clashmpg/selectChViewList.do?mi=143234">학급홈페이지</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=246285&bbsId=225309">봉사활동</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=280614&bbsId=258957">각종서식</a>
								</ul>
							</li>
							<li><a class="dep" href="/scpg-m/na/ntt/selectNttList.do?mi=91084&bbsId=78058">학부모마당</a>
								<ul>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=91084&bbsId=78058">학부모상담실</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143180&bbsId=122785">가정통신문</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143182&bbsId=122786">방과후학교</a>
								</ul>
							</li>
							<li><a class="dep" href="/scpg-m/na/ntt/selectNttList.do?mi=143195&bbsId=122800">사이버학습</a>
								<ul>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143195&bbsId=122800">국어/한문</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143200&bbsId=122804">사회과</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143204&bbsId=122808">수학</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143205&bbsId=122809">과학</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143207&bbsId=122810">영어</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143209&bbsId=122811">기술가정</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143211&bbsId=122812">예체능</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143215&bbsId=122816">컴퓨터/정보화자료</a>
								</ul>
							</li>
							<li><a class="dep" href="/scpg-m/na/ntt/selectNttList.do?mi=143219&bbsId=122819">정보공개</a>
								<ul>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143219&bbsId=122819">학교규칙</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143220&bbsId=122820">평가계획</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143221&bbsId=122822">교육과정운영계획</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143222&bbsId=122824">학교운영위원회</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143223&bbsId=122825">학교회계현황</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143224&bbsId=122826">업무추진비공개</a>
									<li><a class="dep2" href="?mi=143225&cntntsId=2715">정보공개제도안내</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=241310&bbsId=220383">사전공표목록</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=272726&bbsId=251209">학교평가</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143227&bbsId=122829">정보목록</a>
									<li><a class="dep2" href="?mi=143228&cntntsId=2715">정보공개청구</a>
									<li><a class="dep2" href="null?mi=143230&cntntsId=2715">전자민원안내</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=251807&bbsId=230770">개인정보보호</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=258230&bbsId=237117">기관장출장공개</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=281539&bbsId=259848">법인관계</a>
								</ul>
							</li>
							<li><a class="dep" href="/scpg-m/cm/cntnts/cntntsView.do?mi=143236&cntntsId=5275">학부모가 참여하는 학교예산편성</a>
								<ul>
									<li><a class="dep2" href="/scpg-m/cm/cntnts/cntntsView.do?mi=143236&cntntsId=5275">우리학교특색</a>
									<li><a class="dep2" href="/scpg-m/na/ntt/selectNttList.do?mi=143239&bbsId=122838">학부모가 참여하는 학교예산편성</a>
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




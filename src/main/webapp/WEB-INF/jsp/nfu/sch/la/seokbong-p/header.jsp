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
							<li class="mNavi"><a href="/seokbong-p/gt/grt/selectGrtView.do?mi=24995"  >학교소개</a>
								<ul class="box">
									<li><a href="/seokbong-p/gt/grt/selectGrtView.do?mi=24995"  >학교장인사말</a>
									<li><a href="/seokbong-p/hm/hist/selectHistList.do?mi=24991"  >학교연혁</a>
									<li><a href="/seokbong-p/ss/schulSymbol/selectSchulSymbolInfo.do?mi=52726"  >학교상징</a>
									<li><a href="/seokbong-p/cm/cntnts/cntntsView.do?mi=52727&cntntsId=5025"  >학교현황</a>
									<li><a href="/seokbong-p/cm/cntnts/cntntsView.do?mi=129990&cntntsId=5030"  >교육목표</a>
									<li><a href="/seokbong-p/ss/schulSong/selectSchulSongView.do?mi=129992"  >교가</a>
									<li><a href="/seokbong-p/jo/jobshare/selectJobShareView.do?mi=52728"  >교직원소개</a>
									<li><a href="/seokbong-p/lm/location/view.do?mi=52729"  >오시는 길</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=75365&bbsId=64334"  >공지사항</a>
									<li><a href="/seokbong-p/sv/schdulView/schdulCalendarView.do?mi=82119"  >학사운영안내</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=82130&bbsId=70499"  >석봉교육앨범</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/seokbong-p/cv/clashmpg/selectChViewList.do?mi=52731"  >우리들세상</a>
								<ul class="box">
									<li><a href="/seokbong-p/cv/clashmpg/selectChViewList.do?mi=52731"  >학급홈페이지</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=231319&bbsId=210644"  >어린이회 활동</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=275412&bbsId=253751"  >Wee클래스</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52735&bbsId=44448"  >청소년 단체</a>
									<li><a href="/seokbong-p/cm/cntnts/cntntsView.do?mi=184619&cntntsId=5040"  >방과후 학교</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52737&bbsId=44450"  >SBS 방송부</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=155364&bbsId=135110"  >자유게시판</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52740&bbsId=44452"  >교직원 마당</a>
								<ul class="box">
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52740&bbsId=44452"  >일과운영</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52741&bbsId=44453"  >일과반영자료</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=136512&bbsId=116246"  >자료제출</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52742&bbsId=44454"  >업무자료실</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52748&bbsId=44460"  >행정실</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=259162&bbsId=238026"  >학년 자료실</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=275761&bbsId=254129"  >연수지명번호</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=242061&bbsId=221189"  >출장 복명</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=155326&bbsId=135072"  >연수자료실</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=247952&bbsId=226898"  >포상추천 대상자 공개</a>
									<li><a href="/seokbong-p/common/coming.do?mi=52746"  >정보기기보수</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52751&bbsId=44462"  >학부모 마당</a>
								<ul class="box">
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52751&bbsId=44462"  >월교육과정운영안내</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52752&bbsId=44463"  >가정통신문</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=177981&bbsId=159267"  >학교홍보</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=234245&bbsId=213365"  >학부모광장</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52759&bbsId=138843"  >좋은수업도움센터</a>
								<ul class="box">
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52759&bbsId=138843"  >좋은 수업 지원센터</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/seokbong-p/cm/cntnts/cntntsView.do?mi=216708&cntntsId=5047"  >연구학교</a>
								<ul class="box">
									<li><a href="/seokbong-p/cm/cntnts/cntntsView.do?mi=216708&cntntsId=5047"  >2014.나라사랑교육</a>
									<li><a href="#?mi=208339"  >2013독도교육거점학교</a>
									<li><a href="/seokbong-p/cm/cntnts/cntntsView.do?mi=155346&cntntsId=5047"  >2011-2012정책연구학교</a>
									<li><a href="/seokbong-p/common/coming.do?mi=52799"  >2010-2011 녹색학교</a>
									<li><a href="/seokbong-p/common/coming.do?mi=52765"  >2010선도학교</a>
									<li><a href="/seokbong-p/common/coming.do?mi=52771"  >2009시범학교</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52786&bbsId=44497"  >정보공개방</a>
								<ul class="box">
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52786&bbsId=44497"  >학교규칙</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52788&bbsId=44499"  >학교급식안내</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=225659&bbsId=204938"  >학교보건안내</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52789&bbsId=44500"  >학교운영위원회</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52790&bbsId=117433"  >학교회계현황</a>
									<li><a href="/seokbong-p/common/coming.do?mi=52791"  >사전정보공표</a>
									<li><a href="/seokbong-p/common/coming.do?mi=52792"  >정보공개제도안내</a>
									<li><a href="/seokbong-p/api/openApi.do?mi=52793"  >정보목록</a>
									<li><a href="/seokbong-p/common/infoApply.do?mi=136513"  >정보공개창구</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=52795&bbsId=44505"  >업무추진비</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=258268&bbsId=237152"  >기관장출장공개</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=273864&bbsId=252275"  >CCTV</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/seokbong-p/cm/cntnts/cntntsView.do?mi=191039&cntntsId=5057"  >병설유치원</a>
								<ul class="box">
									<li><a href="/seokbong-p/cm/cntnts/cntntsView.do?mi=191039&cntntsId=5057"  >유치원소개</a>
									<li><a href="/seokbong-p/common/coming.do?mi=181641"  >나눔반</a>
									<li><a href="/seokbong-p/common/coming.do?mi=181644"  >고운반</a>
									<li><a href="/seokbong-p/common/coming.do?mi=181645"  >도움반</a>
									<li><a href="/seokbong-p/na/ntt/selectNttList.do?mi=209863&bbsId=213583"  >교원능력개발평가</a>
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
							<li><a class="dep" href="/seokbong-p/gt/grt/selectGrtView.do?mi=24995">학교소개</a>
								<ul>
									<li><a class="dep2" href="/seokbong-p/gt/grt/selectGrtView.do?mi=24995">학교장인사말</a>
									<li><a class="dep2" href="/seokbong-p/hm/hist/selectHistList.do?mi=24991">학교연혁</a>
									<li><a class="dep2" href="/seokbong-p/ss/schulSymbol/selectSchulSymbolInfo.do?mi=52726">학교상징</a>
									<li><a class="dep2" href="/seokbong-p/cm/cntnts/cntntsView.do?mi=52727&cntntsId=5025">학교현황</a>
									<li><a class="dep2" href="/seokbong-p/cm/cntnts/cntntsView.do?mi=129990&cntntsId=5030">교육목표</a>
									<li><a class="dep2" href="/seokbong-p/ss/schulSong/selectSchulSongView.do?mi=129992">교가</a>
									<li><a class="dep2" href="/seokbong-p/jo/jobshare/selectJobShareView.do?mi=52728">교직원소개</a>
									<li><a class="dep2" href="/seokbong-p/lm/location/view.do?mi=52729">오시는 길</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=75365&bbsId=64334">공지사항</a>
									<li><a class="dep2" href="/seokbong-p/sv/schdulView/schdulCalendarView.do?mi=82119">학사운영안내</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=82130&bbsId=70499">석봉교육앨범</a>
								</ul>
							</li>
							<li><a class="dep" href="/seokbong-p/cv/clashmpg/selectChViewList.do?mi=52731">우리들세상</a>
								<ul>
									<li><a class="dep2" href="/seokbong-p/cv/clashmpg/selectChViewList.do?mi=52731">학급홈페이지</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=231319&bbsId=210644">어린이회 활동</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=275412&bbsId=253751">Wee클래스</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=52735&bbsId=44448">청소년 단체</a>
									<li><a class="dep2" href="/seokbong-p/cm/cntnts/cntntsView.do?mi=184619&cntntsId=5040">방과후 학교</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=52737&bbsId=44450">SBS 방송부</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=155364&bbsId=135110">자유게시판</a>
								</ul>
							</li>
							<li><a class="dep" href="/seokbong-p/na/ntt/selectNttList.do?mi=52740&bbsId=44452">교직원 마당</a>
								<ul>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=52740&bbsId=44452">일과운영</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=52741&bbsId=44453">일과반영자료</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=136512&bbsId=116246">자료제출</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=52742&bbsId=44454">업무자료실</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=52748&bbsId=44460">행정실</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=259162&bbsId=238026">학년 자료실</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=275761&bbsId=254129">연수지명번호</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=242061&bbsId=221189">출장 복명</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=155326&bbsId=135072">연수자료실</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=247952&bbsId=226898">포상추천 대상자 공개</a>
									<li><a class="dep2" href="?mi=52746&cntntsId=2833">정보기기보수</a>
								</ul>
							</li>
							<li><a class="dep" href="/seokbong-p/na/ntt/selectNttList.do?mi=52751&bbsId=44462">학부모 마당</a>
								<ul>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=52751&bbsId=44462">월교육과정운영안내</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=52752&bbsId=44463">가정통신문</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=177981&bbsId=159267">학교홍보</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=234245&bbsId=213365">학부모광장</a>
								</ul>
							</li>
							<li><a class="dep" href="/seokbong-p/na/ntt/selectNttList.do?mi=52759&bbsId=138843">좋은수업도움센터</a>
								<ul>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=52759&bbsId=138843">좋은 수업 지원센터</a>
								</ul>
							</li>
							<li><a class="dep" href="/seokbong-p/cm/cntnts/cntntsView.do?mi=216708&cntntsId=5047">연구학교</a>
								<ul>
									<li><a class="dep2" href="/seokbong-p/cm/cntnts/cntntsView.do?mi=216708&cntntsId=5047">2014.나라사랑교육</a>
									<li><a class="dep2" href="#?mi=208339">2013독도교육거점학교</a>
									<li><a class="dep2" href="/seokbong-p/cm/cntnts/cntntsView.do?mi=155346&cntntsId=5047">2011-2012정책연구학교</a>
									<li><a class="dep2" href="null?mi=52799&cntntsId=2833">2010-2011 녹색학교</a>
									<li><a class="dep2" href="null?mi=52765&cntntsId=2833">2010선도학교</a>
									<li><a class="dep2" href="null?mi=52771&cntntsId=2833">2009시범학교</a>
								</ul>
							</li>
							<li><a class="dep" href="/seokbong-p/na/ntt/selectNttList.do?mi=52786&bbsId=44497">정보공개방</a>
								<ul>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=52786&bbsId=44497">학교규칙</a>
									<li><a class="dep2" href="">학교급식안내</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=225659&bbsId=204938">학교보건안내</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=52789&bbsId=44500">학교운영위원회</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=52790&bbsId=117433">학교회계현황</a>
									<li><a class="dep2" href="?mi=52791&cntntsId=2833">사전정보공표</a>
									<li><a class="dep2" href="?mi=52792&cntntsId=2833">정보공개제도안내</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=52793&bbsId=44503">정보목록</a>
									<li><a class="dep2" href="/seokbong-p/common/infoApply.do?mi=136513">정보공개창구</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=52795&bbsId=44505">업무추진비</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=258268&bbsId=237152">기관장출장공개</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=273864&bbsId=252275">CCTV</a>
								</ul>
							</li>
							<li><a class="dep" href="/seokbong-p/cm/cntnts/cntntsView.do?mi=191039&cntntsId=5057">병설유치원</a>
								<ul>
									<li><a class="dep2" href="/seokbong-p/cm/cntnts/cntntsView.do?mi=191039&cntntsId=5057">유치원소개</a>
									<li><a class="dep2" href="?mi=181641&cntntsId=2833">나눔반</a>
									<li><a class="dep2" href="?mi=181644&cntntsId=2833">고운반</a>
									<li><a class="dep2" href="?mi=181645&cntntsId=2833">도움반</a>
									<li><a class="dep2" href="/seokbong-p/na/ntt/selectNttList.do?mi=209863&bbsId=213583">교원능력개발평가</a>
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




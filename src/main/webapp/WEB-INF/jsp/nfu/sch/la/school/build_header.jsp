<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!-- FONTS -->
<link rel="stylesheet" href="/static/fonts/Xeicon/fonts.css">
<link rel="stylesheet" href="/static/fonts/Remixicon/remixicon.css">
<link rel="stylesheet" href="/static/fonts/Pretendard/fonts.css">

<!-- [★ 개발 필요] CSS : DB에서 가져온 색상 변수 -->
 <style>
	:root {
      --colorUtilBackground: #fbcb1f;
      --colorUtilText: #111;
      --colorMenuBackground: #fbcb1f;
      --colorMenuText: #111;
      --colorMenuTextActive: #1246ae;
    }
</style>

<!-- CSS : 공통 스타일 -->
<link rel="stylesheet" href="/static/css/basic.css">
<link rel="stylesheet" href="/static/css/layout.css">
<link rel="stylesheet" href="/static/css/slick.min.css">

<!-- [★ 개발 필요] CSS : 선택한 템플릿 스타일 -->
<link rel="stylesheet" href="/static/builder/Templates/T01_B1/style.css">

<!-- JS : 공통 스타일 -->
<script src="/static/js/jquery-1.11.0.min.js"></script>
<script src="/static/js/jquery-migrate-1.2.1.min.js"></script>
<script src="/static/js/slick.min.js"></script>
<script src="/static/js/layout.js"></script>

<!-- PC -->
<header class="forTemplate forPC">
	<div class="header-top">
		<div class="container">
			<!-- 웹로고 -->
			<c:out value="${headerTopLineWebLogoInfo }" escapeXml="false" />
			<!-- //웹로고 -->
			<!-- 웹 검색 -->
			<c:out value="${headerTopLineWebSearchInfo}" escapeXml="false" />
			<!-- //웹 검색 -->
			<!-- 로그인체크 -->
				<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
				<c:set var="appleInfo" value="${ssId }_SSmberInfo_apple" />
			<!-- //로그인체크 -->
			<div class="header-top-util">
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
				<button type="button" class="btn-fullMenu-open" aria-label="전체메뉴 열기"><i class="xi-bars" aria-hidden="true"></i> 전체메뉴</button>
			</div>
		</div>
	</div>
		<nav class="header-bottom">
			<div class="container">
				<!-- 메뉴 타입 : oneDown || fullDown || oneFullDown -->
				<!--START--> 
				<div class="header-bottom-menu oneFullDown">
					<ul class="depth-01">
						<li>
							<a href="/school/na/ntt/selectNttList.do?mi=583388&bbsId=5303971"  ><span>메뉴삭제테스트</span></a>
							<div class="depth-02-wrap">
								<ul class="depth-02">
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=583388&bbsId=5303971"  ><span>게시판 메뉴삭제 후 복구테스트2</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=583387&bbsId=5303973"  ><span>게시판 메뉴삭제 후 복구테스트3</span></a>
									</li>
								</ul>
							</div>
						</li>
						<li>
							<a href="/school/gt/grt/selectGrtView.do?mi=578066"  ><span>기능테스트</span></a>
							<div class="depth-02-wrap">
								<ul class="depth-02">
									<li>
										<a href="/school/gt/grt/selectGrtView.do?mi=578066"  ><span>인사말</span></a>
									</li>
									<li>
										<a href="/school/jo/jobshare/selectJobShareView.do?mi=578067"  ><span>업무분장</span></a>
									</li>
									<li>
										<a href="/school/hm/hist/selectHistList.do?mi=578068"  ><span>연혁</span></a>
									</li>
									<li>
										<a href="/school/ss/schulSymbol/selectSchulSymbolInfo.do?mi=578069"  ><span>학교상징</span></a>
									</li>
									<li>
										<a href="/school/ss/schulSong/selectSchulSongView.do?mi=578070"  ><span>교가</span></a>
									</li>
									<li>
										<a href="/school/ss/schulSymbol/selectSongSymbolInfo.do?mi=578071"  ><span>상징+교가</span></a>
									</li>
									<li>
										<a href="/school/cb/clubHmpg/selectCbHmpgList.do?mi=578072"  ><span>모임방목록</span></a>
									</li>
									<li>
										<a href="/school/cb/clubHmpg/selectCbHmpgInfo.do?mi=578073&clubHmpgId=10003197"  ><span>모임방</span></a>
									</li>
									<li>
										<a href="/school/common/openInfoSys.do?mi=578074"  ><span>정보공개안내</span></a>
									</li>
									<li>
										<a href="/school/cm/cntnts/cntntsView.do?mi=578075&cntntsId=21863"  ><span>콘텐츠</span></a>
									</li>
									<li>
										<a href="/school/sv/schdulView/schdulCalendarView.do?mi=578076"  ><span>일정</span></a>
									</li>
									<li>
										<a href="/school/dv/dietView/selectDietCalendarView.do?mi=578077"  ><span>식단</span></a>
									</li>
									<li>
										<a href="/school/lm/location/view.do?mi=578078"  ><span>오시는길</span></a>
									</li>
									<li>
										<a href="/school/rf/rentfclts/rentFcltsView.do	?mi=578079"  ><span>시설예약</span></a>
									</li>
									<li>
										<a href="/school/co/col/selectColctList.do?mi=578080"  ><span>모아보기</span></a>
									</li>
									<li>
										<a href="/school/el/exprn/selectExprnReqstList.do?mi=578081"  ><span>학교체험프로그램</span></a>
									</li>
									<li>
										<a href="/school/er/etrmt/selectErView.do?mi=578082"  ><span>교외체험학습</span></a>
									</li>
									<li>
										<a href="/school/api/openApi.do?mi=579003"  ><span>정보공개목록연계</span></a>
									</li>
								</ul>
							</div>
						</li>
						<li>
							<a href="/school/rm/reqst/main.do?mi=561431"  ><span>온라인신청/투표/설문</span></a>
							<div class="depth-02-wrap">
								<ul class="depth-02">
									<li>
										<a href="/school/rm/reqst/main.do?mi=561431"  ><span>온라인신청</span></a>
									</li>
									<li>
										<a href="/school/vv/vote/selectVoteViewList.do?mi=561432"  ><span>투표</span></a>
									</li>
									<li>
										<a href="/school/qr/qrspns/selectQrspnsList.do?mi=561433"  ><span>설문</span></a>
									</li>
									<li>
										<a href="/school/ad/selectClClasInqireList.do?mi=561435"  ><span>반배정</span></a>
									</li>
									<li>
										<a href="/school/ad/selectClPsexamInqireList.do?mi=561929"  ><span>합격자발표</span></a>
									</li>
								</ul>
							</div>
						</li>
						<li>
							<a href="/school/cv/clashmpg/selectChViewList.do?mi=571129"  ><span>학급</span></a>
						</li>
						<li>
							<a href="/school/na/ntt/selectNttList.do?mi=561423&bbsId=5042670"  ><span>학교소개</span></a>
							<div class="depth-02-wrap">
								<ul class="depth-02">
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=561423&bbsId=5042670"  ><span>일반게시판</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=561424&bbsId=3000065"  ><span>사진게시판</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=561425&bbsId=5168675"  ><span>동영상게시판</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=564020&bbsId=5206065"  ><span>faq</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=571079&bbsId=5248052"  ><span>신규게시판</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=564127&bbsId=5206586"  ><span>faq</span></a>
									</li>
									<li>
										<a href="/school/ad/selectClPsexamInqireList.do?mi=572917"  ><span>합격자발표</span></a>
									</li>
									<li>
										<a href="/school/common/schlState.do?mi=574427"  ><span>학교알리미</span></a>
									</li>
									<li>
										<a href="#check" onclick="menuAccessCheck('574500', 'school')"  target="_blank" ><span>링크테스트</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=575397&bbsId=5277414"  ><span>사진테스트트</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=576998&bbsId=3000590"  ><span>게시판판</span></a>
									</li>
									<li>
										<a href="/school/cv/clashmpg/selectChViewList.do?mi=577659"  ><span>학급홈페이지</span></a>
									</li>
								</ul>
							</div>
						</li>
						<li>
							<a href="/school/cm/cntnts/cntntsView.do?mi=561427&cntntsId=21762"  ><span>학생마당</span></a>
							<div class="depth-02-wrap">
								<ul class="depth-02">
									<li>
										<a href="/school/cm/cntnts/cntntsView.do?mi=561427&cntntsId=21762"  ><span>콘텐츠</span></a>
									</li>
									<li>
										<a href="/school/sv/schdulView/schdulCalendarView.do?mi=561428"  ><span>일정관리</span></a>
									</li>
									<li>
										<a href="/school/dv/dietView/selectDietCalendarView.do?mi=561429"  ><span>식단관리</span></a>
									</li>
									<li>
										<a href="https://www.ekape.or.kr/kapecp/ui/kapecp/trust.jsp?searchKeyword=6098306309"   target="_blank" ><span>축산물</span></a>
									</li>
									<li>
										<a href="/school/hm/hist/selectHistList.do?mi=564508"  ><span>연혁</span></a>
									</li>
								</ul>
							</div>
						</li>
						<li>
							<a href="/school/cv/clashmpg/selectChViewList.do?mi=561436"  ><span>선생님마당</span></a>
							<div class="depth-02-wrap">
								<ul class="depth-02">
									<li>
										<a href="/school/cv/clashmpg/selectChViewList.do?mi=561436"  ><span>학급홈페이지222</span></a>
									</li>
									<li>
										<a href="/school/lm/location/view.do?mi=561437"  ><span>오시는길333 </span></a>
									</li>
									<li>
										<a href="/school/api/openApi.do?mi=561438"  ><span>정보공개목록</span></a>
									</li>
									<li>
										<a href="/school/er/etrmt/selectErView.do?mi=561439"  ><span>교외체험학습</span></a>
										<ul class="depth-03">
											<li><a href="/school/el/exprn/selectExprnReqstList.do?mi=561440"  ><span>학교체험프로그램</span></a></li>
											<li><a href="/school/rf/rentfclts/rentFcltsView.do	?mi=561441"  ><span>시설물예약</span></a></li>
										</ul>
									</li>
									<li>
										<a href="/school/cm/cntnts/cntntsView.do?mi=562084&cntntsId=23536"  ><span>콘텐츠</span></a>
									</li>
									<li>
										<a href="/school/common/rcritPblanc.do?mi=578991"  ><span>채용공고</span></a>
									</li>
									<li>
										<a href="/school/common/infoApply.do?mi=578994"  ><span>정보공개청구</span></a>
									</li>
									<li>
										<a href="#?mi=579544"  ><span>타입없음</span></a>
									</li>
								</ul>
							</div>
						</li>
						<li>
							<a href="#?mi=578083"  ><span>게시판</span></a>
							<div class="depth-02-wrap">
								<ul class="depth-02">
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=578084&bbsId=5281566"  ><span>일반게시판</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=578085&bbsId=5281567"  ><span>1:1문의</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=578086&bbsId=5281568"  ><span>사진앨범</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=578087&bbsId=5281569"  ><span>사진목록</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=578088&bbsId=5281570"  ><span>동영상목록</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=578089&bbsId=5281571"  ><span>동영상앨범</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=578090&bbsId=5281572"  ><span>FAQ게시판</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=578091&bbsId=5281573"  ><span>주제일반</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=578092&bbsId=5281574"  ><span>주제사진</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=578093&bbsId=5281575"  ><span>주제동영상</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=578117&bbsId=5248052"  ><span>test</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=578118&bbsId=5212202"  ><span>세부업무추진과정</span></a>
									</li>
									<li>
										<a href="/school/cm/cntnts/cntntsView.do?mi=578122&cntntsId=24593"  ><span>22</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=583303&bbsId=5303883"  ><span>게시판확인용</span></a>
									</li>
									<li>
										<a href="/school/na/ntt/selectNttList.do?mi=583380&bbsId=5303971"  ><span>게시판 메뉴삭제 후 복구테스트</span></a>
									</li>
								</ul>
							</div>
						</li>
						<li>
							<a href="/test89.jsp"  ><span>set</span></a>
						</li>
						<li>
							<a href="/test88.jsp"  ><span>get</span></a>
						</li>
					</ul>
				</div>
				<!--END-->
			</div>
		</nav>
	</header>
	<!-- 헤더--> 
<!-- //PC --> 



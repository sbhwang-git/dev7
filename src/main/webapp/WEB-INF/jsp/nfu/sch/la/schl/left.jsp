<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 520870}">
										<h1>학교소개</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="520876"><a href="/schl/gt/grt/selectGrtView.do?mi=520876"  >인사말</a>													</li>
													<li data-id="520877"><a href="/schl/ss/schulSymbol/selectSchulSymbolInfo.do?mi=520877"  >학교상징</a>													</li>
													<li data-id="520878"><a href="/schl/jo/jobshare/selectJobShareView.do?mi=520878"  >업무분장</a>													</li>
													<li data-id="520879"><a href="/schl/hm/hist/selectHistList.do?mi=520879"  >연혁</a>													</li>
													<li data-id="520880"><a href="/schl/lm/location/view.do?mi=520880"  >오시는길</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 520871}">
										<h1>학교소식</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="520881"><a href="/schl/na/ntt/selectNttList.do?mi=520881&bbsId=3002032"  >공지사항</a>													</li>
													<li data-id="520882"><a href="/schl/na/ntt/selectNttList.do?mi=520882&bbsId=3002033"  >가정통신문</a>													</li>
													<li data-id="520883"><a href="/schl/na/ntt/selectNttList.do?mi=520883&bbsId=3002034"  >학교앨범</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 520872}">
										<h1>학급소개</h1>
</c:if>
<c:if test="${baseMenuId eq 520886}">
										<h1>기타메뉴</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="520887"><a href="/schl/sv/schdulView/schdulCalendarView.do?mi=520887"  >학교일정</a>													</li>
													<li data-id="520888"><a href="/schl/dv/dietView/selectDietCalendarView.do?mi=520888"  >학교식단</a>													</li>
													<li data-id="521413"><a href="/schl/api/openApi.do?mi=521413"  >정보공개목록</a>													</li>
													<li data-id="521394"><a href="/schl/sc/dataSchdul/calList.do?mi=521394"  >업무공유</a>													</li>
													<li data-id="520889"><a href="/schl/ad/selectClPsexamInqireList.do?mi=520889"  >합격자발표</a>													</li>
													<li data-id="520890"><a href="/schl/ad/selectClClasInqireList.do?mi=520890"  >반배정조회</a>													</li>
													<li data-id="520892"><a href="/schl/vv/vote/selectVoteViewList.do?mi=520892"  >투표</a>													</li>
													<li data-id="521575"><a href="/schl/na/ntt/selectNttList.do?mi=521575&bbsId=3002415"  >주제게시판</a>													</li>
													<li data-id="521578"><a href="/schl/na/ntt/selectNttList.do?mi=521578&bbsId=3002417"  >주제게시판2</a>													</li>
													<li data-id="521713"><a href="/schl/na/ntt/selectNttList.do?mi=521713&bbsId=3002623"  >주제게시판3</a>													</li>
												</ul>
											</nav>
</c:if>
	                	<!--END-->
	                </section>



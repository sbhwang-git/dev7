<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 200001983}">
										<h1>학교소개</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="200002063"><a href="/jschool10/gt/grt/selectGrtView.do?mi=200002063"  >인사말</a>													</li>
													<li data-id="200002143"><a href="/jschool10/ss/schulSymbol/selectSongSymbolInfo.do?mi=200002143"  >학교상징</a>													</li>
													<li data-id="200002223"><a href="/jschool10/jo/jobshare/selectJobShareView.do?mi=200002223"  >교직원소개</a>													</li>
													<li data-id="200002303"><a href="/jschool10/hm/hist/selectHistList.do?mi=200002303"  >학교연혁</a>													</li>
													<li data-id="200002383"><a href="/jschool10/lm/location/view.do?mi=200002383"  >오시는길</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 200002463}">
										<h1>열린마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="200002543"><a href="/jschool10/na/ntt/selectNttList.do?mi=200002543&bbsId="  >공지사항</a>													</li>
													<li data-id="200002623"><a href="/jschool10/na/ntt/selectNttList.do?mi=200002623&bbsId="  >학교앨범</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 200002703}">
										<h1>학급소개</h1>
</c:if>
<c:if test="${baseMenuId eq 200002783}">
										<h1>기타메뉴</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="200002863"><a href="/jschool10/sv/schdulView/schdulCalendarView.do?mi=200002863"  >학교일정</a>													</li>
													<li data-id="200002943"><a href="/jschool10/dv/dietView/selectDietCalendarView.do?mi=200002943"  >이달의 식단</a>													</li>
													<li data-id="200003023"><a href="/jschool10/ad/selectClPsexamInqireList.do?mi=200003023"  >합격자발표</a>													</li>
													<li data-id="200003103"><a href="/jschool10/ad/selectClClasInqireList.do?mi=200003103"  >반배정조회</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 200003501}">
										<h1>롤호</h1>
</c:if>
	                	<!--END-->
	                </section>



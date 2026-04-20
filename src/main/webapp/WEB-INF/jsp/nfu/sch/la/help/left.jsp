<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 1826}">
										<h1>소개마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="1831"><a href="/help/cm/cntnts/cntntsView.do?mi=1831&cntntsId=581"  >지원센터란?</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 1827}">
										<h1>지원마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="1838"><a href="/help/na/ntt/selectNttList.do?mi=1838&bbsId=905"  >자주하는질문</a>													</li>
													<li data-id="1851"><a href="/help/na/ntt/selectNttList.do?mi=1851&bbsId=915"  >묻고답하기</a>													</li>
													<li data-id="527944"><a href="/help/na/ntt/selectNttList.do?mi=1854&bbsId=3000410"  >수정요청</a>														<ul>
															<li data-id="1854"><a href="/help/na/ntt/selectNttList.do?mi=1854&bbsId=3000410"  >수정요청</a></li>	
															<li data-id="507084"><a href="/help/na/ntt/selectNttList.do?mi=507084&bbsId=5076590"  >관리자 IP 등록요청	</a></li>
															<li data-id="527943"><a href="/help/na/ntt/selectNttList.do?mi=527943&bbsId=5035641"  >메인디자인 변경신청	</a></li>														</ul>
													</li>
													<li data-id="507139"><a href="/help/na/ntt/selectNttList.do?mi=507139&bbsId=3000594"  >도메인 신청</a>													</li>
													<c:if test="${exclBbsListAuth eq 'Y'}">
														<li data-id="527946"><a href="/help/na/ntt/selectNttList.do?mi=527946&bbsId=5035642"  >기관계정신청</a>			
													</c:if>	
													<li data-id="547675"><a href="/help/na/ntt/selectNttList.do?mi=547675&bbsId=5112628"  >기능개선 의견</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 1828}">
										<h1>알림마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="1837"><a href="/help/na/ntt/selectNttList.do?mi=1837&bbsId=904"  >공지사항</a>													</li>
													<li data-id="1867"><a href="/help/na/ntt/selectNttList.do?mi=1867&bbsId=942"  >개선사항안내</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 1829}">
										<h1>정보마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="1843"><a href="/help/sm/schoolMap.do?mi=1843"  >홈페이지현황</a>													</li>
													<li data-id="1868"><a href="/help/na/ntt/selectNttList.do?mi=1868&bbsId=943"  >업무자료실</a>													</li>
													<li data-id="1845"><a href="/help/na/ntt/selectNttList.do?mi=1845&bbsId=909"  >동영상매뉴얼</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 1830}">
										<h1>디자인시안</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="506874"><a href="/help/na/ntt/selectNttList.do?mi=1872&bbsId=947"  >메인디자인</a>													</li>
												<!--	<li data-id="1834"><a href="/help/na/ntt/selectNttList.do?mi=1834&bbsId=901"  >디자인신청현황</a>													</li>
													<li data-id="1886"><a href="/help/na/ntt/selectNttList.do?mi=1886&bbsId=961"  >메뉴변경신청현황</a>													</li>
													<li data-id="505326"><a href="/help/na/ntt/selectNttList.do?mi=505326&bbsId=3000003"  >오류신고/개편의견</a>													</li>
													<li data-id="507096"><a href="#check" onclick="menuAccessCheck('507096', 'help')" >수정요청학교현황</a>													</li>
													<li data-id="507399"><a href="/help/na/ntt/selectNttList.do?mi=507399&bbsId=3000677"  >기능개선요청</a>													</li>-->
												</ul>
											</nav>
</c:if>
	<!--<c:if test="${baseMenuId eq 535585}">
										<h1>교육신청</h1>
</c:if>-->
                	<!--END-->
	                </section>


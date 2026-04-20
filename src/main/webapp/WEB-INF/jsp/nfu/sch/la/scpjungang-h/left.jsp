<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 91884}">
										<h1>학교안내</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/scpjungang-h/gt/grt/selectGrtView.do?mi=91885"  >학교장인사말</a>													</li>
													<li><a href="/scpjungang-h/hm/hist/selectHistList.do?mi=91886"  >학교연혁및현황</a>													</li>
													<li><a href="/scpjungang-h/ss/schulSymbol/selectSchulSymbolInfo.do?mi=122244"  >학교상징</a>													</li>
													<li><a href="/scpjungang-h/ss/schulSong/selectSchulSongView.do?mi=248506"  >교훈·교가</a>													</li>
													<li><a href="/scpjungang-h/jo/jobshare/selectJobShareView.do?mi=122246"  >교직원소개</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=173171&bbsId=153336"  >학교역사관</a>													</li>
													<li><a href="/scpjungang-h/lm/location/view.do?mi=122247"  >오시는길</a>													</li>
													<li><a href="/scpjungang-h/cm/cntnts/cntntsView.do?mi=122248&cntntsId=5093"  >입학안내</a>														<ul>
															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=149522&bbsId=129173"  >입학자료</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 91887}">
										<h1>학교소식</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=91888&bbsId=78698"  >공지사항</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=241633&bbsId=220719"  >학교빛냄소식</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=91889&bbsId=103439"  >가정통신문</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=91890&bbsId=103440"  >행사앨범</a>													</li>
													<li><a href="/scpjungang-h/sv/schdulView/schdulCalendarView.do?mi=122254"  >학사일정</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=91894&bbsId=78700"  >보건소식</a>													</li>
													<li><a href="/scpjungang-h/dv/dietView/selectDietCalendarView.do?mi=122253"  >급식소식</a>														<ul>
															<li><a href="/scpjungang-h/dv/dietView/selectDietCalendarView.do?mi=122253"  >이달의식단</a></li>															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=122249&bbsId=103441"  >급식게시판</a></li>															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=122252&bbsId=103443"  >영양상담실</a></li>															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=242011&bbsId=221135"  >의견수렴</a></li>															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=246105&bbsId=225157"  >오늘의 식단</a></li>														</ul>
													<li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=207490&bbsId=186923"  >갤러리</a>														<ul>
															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=207490&bbsId=186923"  >학생자율활동</a></li>															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=207491&bbsId=186924"  >학교교육활동</a></li>															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=208294&bbsId=187715"  >교수학습활동</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 91895}">
										<h1>학교생활</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/scpjungang-h/cv/clashmpg/selectChViewList.do?mi=91896"  >학급홈페이지</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=122258&bbsId=129037"  >학교제반규정</a>													</li>
													<li><a href="/scpjungang-h/cm/cntnts/cntntsView.do?mi=122256&cntntsId=5087"  >학생자치회</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=216045&bbsId=195409"  >동아리활동</a>														<ul>
															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=216045&bbsId=195409"  >공지사항</a></li>														</ul>
													<li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=149394&bbsId=129035"  >칭찬합니다</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=167772&bbsId=147787"  >우정뽐내기 사진콘테스트</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=195177&bbsId=174836"  >방과후학교</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=233954&bbsId=213078"  >대회</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=234666&bbsId=213838"  >서향각(도서실)</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 91897}">
										<h1>학습</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=91898&bbsId=136426"  >평가자료</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=124659&bbsId=105612"  >진로진학자료</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=124594&bbsId=105551"  >수능자료</a>														<ul>
															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=124594&bbsId=105551"  >언어자료실</a></li>															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=124596&bbsId=105553"  >수리자료실</a></li>															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=124598&bbsId=105555"  >외국어자료실</a></li>															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=124602&bbsId=105559"  >탐구자료실</a></li>														</ul>
													<li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=156708&bbsId=136421"  >기타자료</a>													</li>
													<li><a href="#check" onclick="menuAccessCheck('156928', 'scpjungang-h')" >에듀넷사이버가정학습</a>													</li>
													<li><a href="/scpjungang-h/common/coming.do?mi=156929"  >사이버 논술교실</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=229742&bbsId=209203"  >대입자료</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=238259&bbsId=217225"  >수행평가</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 124665}">
										<h1>교원능력개발평가</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=206875&bbsId=186286"  >교원능력개발평가</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 91901}">
										<h1>열린마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=124649&bbsId=105603"  >자유게시판</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=124647&bbsId=136431"  >학생상담실</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=91902&bbsId=136432"  >학부모상담실</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=124650&bbsId=105604"  >졸업생마당</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=124657&bbsId=136433"  >폭력신고</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=156711&bbsId=136434"  >부패방지신고</a>													</li>
													<li><a href="/scpjungang-h/common/coming.do?mi=168015"  >국민권익위원회</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=124668&bbsId=105620"  >학생ㆍ학부모 의견수렴</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=281209&bbsId=259564"  >학생ㆍ학부모 의견수렴 결과방</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=124669&bbsId=105621"  >학생ㆍ학부모가 참여하는 학교예산 편성</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 149391}">
										<h1>교직원정보방</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=149392&bbsId=129033"  >업무자료</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=229184&bbsId=208639"  >청렴교육홍보</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 91899}">
										<h1>정보공개</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/scpjungang-h/cm/cntnts/cntntsView.do?mi=91900&cntntsId=5079"  >정보공개제도</a>														<ul>
															<li><a href="/scpjungang-h/cm/cntnts/cntntsView.do?mi=124611&cntntsId=5079"  >정보공개제도안내</a></li>															<li><a href="/scpjungang-h/api/openApi.do?mi=124613"  >정보목록</a></li>															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=124615&bbsId=105570"  >사전공표목록</a></li>															<li><a href="/scpjungang-h/common/infoApply.do?mi=223462"  >정보공개청구</a></li>															<li><a href="/scpjungang-h/cm/cntnts/cntntsView.do?mi=228361&cntntsId=5078"  >비공개대상세부기준</a></li>															<li><a href="/scpjungang-h/cm/cntnts/cntntsView.do?mi=223459&cntntsId=5077"  >정보공개담당자안내</a></li>														</ul>
													<li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=124635&bbsId=105590"  >행정실정보공개</a>														<ul>
															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=124635&bbsId=105590"  >학교회계현황</a></li>															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=124636&bbsId=105591"  >업무추진비공개</a></li>															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=229256&bbsId=208725"  >발전기금공개</a></li>														</ul>
													<li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=124643&bbsId=105597"  >학교운영위원회</a>													</li>
													<li><a href="/scpjungang-h/common/coming.do?mi=124640"  >홈에듀민원서비스</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=258232&bbsId=237119"  >기관장출장공개</a>													</li>
													<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=280320&bbsId=258670"  >운동부(유도부)운영</a>														<ul>
															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=280320&bbsId=258670"  >유도부 공지사항</a></li>															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=280321&bbsId=258671"  >유도부 활동사진</a></li>															<li><a href="/scpjungang-h/na/ntt/selectNttList.do?mi=280322&bbsId=258672"  >유도부 운영비현황</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
	                	<!--END-->
	                </section>



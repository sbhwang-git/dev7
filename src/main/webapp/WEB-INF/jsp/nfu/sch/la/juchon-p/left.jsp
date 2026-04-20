<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 63660}">
										<h1>학교소개</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="63661"><a href="/juchon-p/gt/grt/selectGrtView.do?mi=63661"  >학교장인사</a>													</li>
													<li data-id="78425"><a href="/juchon-p/hm/hist/selectHistList.do?mi=78425"  >학교연혁</a>													</li>
													<li data-id="78426"><a href="/juchon-p/ss/schulSymbol/selectSongSymbolInfo.do?mi=78426"  >학교상징</a>													</li>
													<li data-id="78427"><a href="/juchon-p/cm/cntnts/cntntsView.do?mi=78427&cntntsId=6423"  >교육의 기본방향</a>													</li>
													<li data-id="78428"><a href="/juchon-p/cm/cntnts/cntntsView.do?mi=501556&cntntsId=6426"  >학교현황</a>														<ul>
															<li data-id="501556"><a href="/juchon-p/cm/cntnts/cntntsView.do?mi=501556&cntntsId=6426"  >학교현황</a></li>															<li data-id="242290"><a href="/juchon-p/cm/cntnts/cntntsView.do?mi=242290&cntntsId=13872"  >학교알리미</a></li>														</ul>
													</li>
													<li data-id="78429"><a href="#check" onclick="menuAccessCheck('78429', 'juchon-p')" >교직원소개</a>													</li>
													<li data-id="78430"><a href="/juchon-p/lm/location/view.do?mi=78430"  >찾아오시는길</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 151806}">
										<h1>학교소식</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="78531"><a href="/juchon-p/na/ntt/selectNttList.do?mi=78531&bbsId=67274"  >공지사항</a>													</li>
													<li data-id="151826"><a href="/juchon-p/na/ntt/selectNttList.do?mi=151826&bbsId=131411"  >가정통신문</a>													</li>
													<li data-id="78457"><a href="/juchon-p/na/ntt/selectNttList.do?mi=78457&bbsId=67206"  >학교앨범</a>													</li>
													<li data-id="172999"><a href="/juchon-p/na/ntt/selectNttList.do?mi=172999&bbsId=153138"  >행사동영상</a>													</li>
													<li data-id="78533"><a href="/juchon-p/sv/schdulView/schdulCalendarView.do?mi=78533"  >행사일정</a>													</li>
													<li data-id="78465"><a href="/juchon-p/na/ntt/selectNttList.do?mi=78465&bbsId=5114766"  >급식소</a>														<ul>
															<li data-id="78534"><a href="/juchon-p/dv/dietView/selectDietCalendarView.do?mi=78534"  >오늘의 식단</a></li>															<li data-id="501135"><a href="/juchon-p/na/ntt/selectNttList.do?mi=501135&bbsId=67213"  >학교급식안내</a></li>															<li data-id="242042"><a href="/juchon-p/na/ntt/selectNttList.do?mi=242042&bbsId=221167"  >급식게시판</a></li>															<li data-id="78488"><a href="/juchon-p/na/ntt/selectNttList.do?mi=78488&bbsId=67235"  >영양상담실</a></li>															<li data-id="548967"><a href="/juchon-p/na/ntt/selectNttList.do?mi=548967&bbsId=5114766"  >오늘의 급식</a></li>														</ul>
													</li>
													<li data-id="237261"><a href="/juchon-p/na/ntt/selectNttList.do?mi=237261&bbsId=216283"  >보건실</a>													</li>
													<li data-id="552156"><a href="/juchon-p/ad/selectClClasInqireList.do?mi=552156"  >신입생 반 배정 발표</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 78431}">
										<h1>교직원마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="556557"><a href="/juchon-p/na/ntt/selectNttList.do?mi=556557&bbsId=5163162"  >일과운영</a>													</li>
													<li data-id="151788"><a href="#check" onclick="menuAccessCheck('151788', 'juchon-p')" >업무별 자료실</a>														<ul>
															<li data-id="151792"><a href="#check" onclick="menuAccessCheck('151792', 'juchon-p')" >교  감</a></li>															<li data-id="78433"><a href="#check" onclick="menuAccessCheck('78433', 'juchon-p')" >교무부</a></li>															<li data-id="78434"><a href="#check" onclick="menuAccessCheck('78434', 'juchon-p')" >연구부</a></li>															<li data-id="78435"><a href="#check" onclick="menuAccessCheck('78435', 'juchon-p')" >인성안전부</a></li>															<li data-id="78444"><a href="#check" onclick="menuAccessCheck('78444', 'juchon-p')" >체육부</a></li>															<li data-id="78447"><a href="#check" onclick="menuAccessCheck('78447', 'juchon-p')" >과학정보부</a></li>															<li data-id="78450"><a href="#check" onclick="menuAccessCheck('78450', 'juchon-p')" >행정실</a></li>														</ul>
													</li>
													<li data-id="556528"><a href="/juchon-p/na/ntt/selectNttList.do?mi=556528&bbsId=5163147"  >전문적학습공동체</a>														<ul>
															<li data-id="556541"><a href="/juchon-p/na/ntt/selectNttList.do?mi=556541&bbsId=5163147"  >1학년</a></li>															<li data-id="556542"><a href="/juchon-p/na/ntt/selectNttList.do?mi=556542&bbsId=5163147"  >2학년</a></li>															<li data-id="556543"><a href="/juchon-p/na/ntt/selectNttList.do?mi=556543&bbsId=5163147"  >3학년</a></li>															<li data-id="556544"><a href="/juchon-p/na/ntt/selectNttList.do?mi=556544&bbsId=5163147"  >4학년</a></li>															<li data-id="556545"><a href="/juchon-p/na/ntt/selectNttList.do?mi=556545&bbsId=5163147"  >5학년</a></li>															<li data-id="556546"><a href="/juchon-p/na/ntt/selectNttList.do?mi=556546&bbsId=5163147"  >6학년</a></li>															<li data-id="556547"><a href="/juchon-p/na/ntt/selectNttList.do?mi=556547&bbsId=5163147"  >교무행정팀</a></li>														</ul>
													</li>
													<li data-id="237520"><a href="/juchon-p/na/ntt/selectNttList.do?mi=237520&bbsId=216528"  >정보기기 A/S</a>													</li>
													<li data-id="523860"><a href="/juchon-p/na/ntt/selectNttList.do?mi=523860&bbsId=5027392"  >성고충 상담</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 78454}">
										<h1>학생마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="78535"><a href="/juchon-p/cv/clashmpg/selectChViewList.do?mi=78535"  >학급홈페이지</a>													</li>
													<li data-id="237267"><a href="/juchon-p/na/ntt/selectNttList.do?mi=237267&bbsId=216288"  >어린이 자치활동</a>													</li>
													<li data-id="531161"><a href="/juchon-p/na/ntt/selectNttList.do?mi=531161&bbsId=5041177"  >이 책을 추천합니다!</a>													</li>
													<li data-id="534039"><a href="/juchon-p/na/ntt/selectNttList.do?mi=534039&bbsId=5044148"  >분실물 찾아가세요!</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 78462}">
										<h1>정보공개마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="269362"><a href="/juchon-p/common/infoApply.do?mi=269362"  >정보공개청구</a>													</li>
													<li data-id="78464"><a href="/juchon-p/na/ntt/selectNttList.do?mi=78464&bbsId=67212"  >학교규칙</a>													</li>
													<li data-id="78466"><a href="/juchon-p/na/ntt/selectNttList.do?mi=500369&bbsId=67214"  >학교운영위원회</a>														<ul>
															<li data-id="500369"><a href="/juchon-p/na/ntt/selectNttList.do?mi=500369&bbsId=67214"  >학교운영위원회</a></li>															<li data-id="78467"><a href="/juchon-p/common/dataing.do?mi=78467"  >e-학교운영위원회</a></li>														</ul>
													</li>
													<li data-id="151808"><a href="/juchon-p/na/ntt/selectNttList.do?mi=78468&bbsId=67216"  >회계 및 업무추진비</a>														<ul>
															<li data-id="78468"><a href="/juchon-p/na/ntt/selectNttList.do?mi=78468&bbsId=67216"  >학교회계현황</a></li>															<li data-id="78469"><a href="/juchon-p/na/ntt/selectNttList.do?mi=78469&bbsId=67217"  >업무추진비 공개방</a></li>														</ul>
													</li>
													<li data-id="242914"><a href="/juchon-p/na/ntt/selectNttList.do?mi=549378&bbsId=222080"  >학생·학부모가 참여하는 학교예산 편성</a>														<ul>
															<li data-id="549378"><a href="/juchon-p/na/ntt/selectNttList.do?mi=549378&bbsId=222080"  >학생·학부모참여 학교예산편성</a></li>															<li data-id="549375"><a href="/juchon-p/na/ntt/selectNttList.do?mi=549375&bbsId=5115584"  >학생·학부모 의견 수렴 결과방</a></li>															<li data-id="549379"><a href="/juchon-p/na/ntt/selectNttList.do?mi=549379&bbsId=5115589"  >본예산 및 추경예산</a></li>														</ul>
													</li>
													<li data-id="151816"><a href="#?mi=78474"  >각종민원안내</a>														<ul>
															<li data-id="78474"><a href="/juchon-p/na/ntt/selectNttList.do?mi=500665&bbsId=67223"  >민원안내코너</a></li>															<li data-id="78477"><a href="/juchon-p/na/ntt/selectNttList.do?mi=78477&bbsId=67226"  >부패신고</a></li>														</ul>
													</li>
													<li data-id="205683"><a href="/juchon-p/na/ntt/selectNttList.do?mi=205684&bbsId=185053"  >방과후학교</a>														<ul>
															<li data-id="205684"><a href="/juchon-p/na/ntt/selectNttList.do?mi=205684&bbsId=185053"  >방과후학교 안내</a></li>														</ul>
													</li>
													<li data-id="222820"><a href="/juchon-p/na/ntt/selectNttList.do?mi=222820&bbsId=201988"  >학교교육과정안내</a>													</li>
													<li data-id="229055"><a href="/juchon-p/na/ntt/selectNttList.do?mi=229055&bbsId=208496"  >청렴한 세상</a>													</li>
													<li data-id="237260"><a href="/juchon-p/na/ntt/selectNttList.do?mi=237260&bbsId=216282"  >정보공시자료방</a>													</li>
													<li data-id="242746"><a href="/juchon-p/na/ntt/selectNttList.do?mi=242746&bbsId=221897"  >학교평가</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 151814}">
										<h1>정보공개</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="78470"><a href="/juchon-p/common/openInfoSys.do?mi=78470"  >정보공개제도 안내</a>													</li>
													<li data-id="78471"><a href="/juchon-p/api/openApi.do?mi=78471"  >정보목록</a>													</li>
													<li data-id="78472"><a href="/juchon-p/na/ntt/selectNttList.do?mi=78472&bbsId=67221"  >공표목록</a>													</li>
													<li data-id="258502"><a href="/juchon-p/na/ntt/selectNttList.do?mi=258502&bbsId=237387"  >기관장출장공개</a>													</li>
													<li data-id="532694"><a href="/juchon-p/common/rcritPblanc.do?mi=532694"  >채용정보</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 189959}">
										<h1>이용안내</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="189960"><a href="/juchon-p/na/ntt/selectNttList.do?mi=189960&bbsId=169581"  >개인정보처리방침</a>													</li>
												</ul>
											</nav>
</c:if>
	                	<!--END-->
	                </section>


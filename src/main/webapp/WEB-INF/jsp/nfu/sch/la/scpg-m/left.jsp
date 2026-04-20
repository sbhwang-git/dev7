<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 91068}">
										<h1>학교소개</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/scpg-m/gt/grt/selectGrtView.do?mi=91069"  >학교장인사말</a>													</li>
													<li><a href="/scpg-m/hm/hist/selectHistList.do?mi=91070"  >학교연혁</a>													</li>
													<li><a href="/scpg-m/ss/schulSymbol/selectSongSymbolInfo.do?mi=143155"  >학교상징</a>													</li>
													<li><a href="/scpg-m/cm/cntnts/cntntsView.do?mi=143156&cntntsId=5269"  >학교현황</a>													</li>
													<li><a href="/scpg-m/cm/cntnts/cntntsView.do?mi=249475&cntntsId=5270"  >교육목표</a>													</li>
													<li><a href="/scpg-m/jo/jobshare/selectJobShareView.do?mi=143157"  >교직원소개</a>													</li>
													<li><a href="/scpg-m/lm/location/view.do?mi=143158"  >오시는 길</a>													</li>
													<li><a href="https://www.schoolinfo.go.kr/?HG_CD=S100001595?mi=242607"  >학교알리미</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 91071}">
										<h1>학교소식</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91072&bbsId=78050"  >공지사항</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91073&bbsId=122761"  >행정실</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91074&bbsId=122762"  >행사앨범</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91076&bbsId=78051"  >급식실</a>														<ul>
															<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91076&bbsId=78051"  >급식게시판</a></li>															<li><a href="/scpg-m/dv/dietView/selectDietCalendarView.do?mi=91077"  >이달의식단</a></li>															<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=171217&bbsId=151344"  >영양상담</a></li>															<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=246085&bbsId=225136"  >급식소 도란도란</a></li>														</ul>
													</li>
													<li><a href="/scpg-m/sv/schdulView/schdulCalendarView.do?mi=164523"  >이달의행사</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=270196&bbsId=248767"  >교육자료</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 91079}">
										<h1>교사마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91080&bbsId=122772"  >교사게시판</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143166&bbsId=122773"  >업무자료실</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143167&bbsId=122774"  >교사연수마당</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 91081}">
										<h1>학생마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91082&bbsId=78054"  >학급게시판</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143169&bbsId=122776"  >건의함</a>													</li>
													<li><a href="/scpg-m/cm/cntnts/cntntsView.do?mi=143176&cntntsId=5271"  >농구부</a>														<ul>
															<li><a href="/scpg-m/cm/cntnts/cntntsView.do?mi=143176&cntntsId=5271"  >농구부 소개</a></li>															<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143177&bbsId=122782"  >활동앨범</a></li>														</ul>
													</li>
													<li><a href="/scpg-m/cm/cntnts/cntntsView.do?mi=143178&cntntsId=5272"  >관현악부</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143179&bbsId=122784"  >동아리</a>													</li>
													<li><a href="/scpg-m/cv/clashmpg/selectChViewList.do?mi=143234"  >학급홈페이지</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=246285&bbsId=225309"  >봉사활동</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=280614&bbsId=258957"  >각종서식</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 91083}">
										<h1>학부모마당</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=91084&bbsId=78058"  >학부모상담실</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143180&bbsId=122785"  >가정통신문</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143182&bbsId=122786"  >방과후학교</a>														<ul>
															<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143182&bbsId=122786"  >방과후학교계획</a></li>															<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143183&bbsId=122787"  >가정통신문</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 91087}">
										<h1>사이버학습</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143195&bbsId=122800"  >국어/한문</a>														<ul>
															<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143195&bbsId=122800"  >국어</a></li>															<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143196&bbsId=122801"  >한문</a></li>														</ul>
													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143200&bbsId=122804"  >사회과</a>														<ul>
															<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143200&bbsId=122804"  >도덕</a></li>															<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143201&bbsId=122805"  >사회</a></li>															<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143202&bbsId=122806"  >국사</a></li>														</ul>
													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143204&bbsId=122808"  >수학</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143205&bbsId=122809"  >과학</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143207&bbsId=122810"  >영어</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143209&bbsId=122811"  >기술가정</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143211&bbsId=122812"  >예체능</a>														<ul>
															<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143211&bbsId=122812"  >음악</a></li>															<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143212&bbsId=122813"  >미술</a></li>															<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143213&bbsId=122814"  >체육</a></li>														</ul>
													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143215&bbsId=122816"  >컴퓨터/정보화자료</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 143217}">
										<h1>정보공개</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143219&bbsId=122819"  >학교규칙</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143220&bbsId=122820"  >평가계획</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143221&bbsId=122822"  >교육과정운영계획</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143222&bbsId=122824"  >학교운영위원회</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143223&bbsId=122825"  >학교회계현황</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143224&bbsId=122826"  >업무추진비공개</a>													</li>
													<li><a href="/scpg-m/common/openInfoSys.do?mi=143225"  >정보공개제도안내</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=241310&bbsId=220383"  >사전공표목록</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=272726&bbsId=251209"  >학교평가</a>													</li>
													<li><a href="/scpg-m/api/openApi.do?mi=143227"  >정보공개목록</a>													</li>
													<li><a href="/scpg-m/common/infoApply.do?mi=143228"  >정보공개청구</a>													</li>
													<li><a href="/scpg-m/common/civCompInfo.do?mi=143230"  >전자민원안내</a>														<ul>
															<li><a href="/scpg-m/common/civCompInfo.do?mi=143230"  >민원안내</a></li>															<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143232&bbsId=122833"  >민원신청</a></li>														</ul>
													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=251807&bbsId=230770"  >개인정보보호</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=258230&bbsId=237117"  >기관장출장공개</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=281539&bbsId=259848"  >법인관계</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 143235}">
										<h1>학부모가 참여하는 학교예산편성</h1>
											<nav class="sideNavi">
												<ul>
													<li><a href="/scpg-m/cm/cntnts/cntntsView.do?mi=143236&cntntsId=5275"  >우리학교특색</a>													</li>
													<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143239&bbsId=122838"  >학부모가 참여하는 학교예산편성</a>														<ul>
															<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143239&bbsId=122838"  >학교예산 학부모참여방</a></li>															<li><a href="/scpg-m/na/ntt/selectNttList.do?mi=143240&bbsId=122839"  >학부모의견 수렴결과방</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
	                	<!--END-->
	                </section>



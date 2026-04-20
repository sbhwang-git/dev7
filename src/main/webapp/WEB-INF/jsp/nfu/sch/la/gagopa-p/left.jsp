<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 138012}">
										<h1>학교소개</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="138013"><a href="/gagopa-p/gt/grt/selectGrtView.do?mi=138013"  >학교장 인사말</a>													</li>
													<li data-id="138014"><a href="/gagopa-p/hm/hist/selectHistList.do?mi=138014"  >학교연혁</a>													</li>
													<li data-id="139658"><a href="/gagopa-p/ss/schulSymbol/selectSongSymbolInfo.do?mi=139658"  >학교상징</a>													</li>
													<li data-id="139659"><a href="/gagopa-p/cm/cntnts/cntntsView.do?mi=139659&cntntsId=23166"  >학교현황</a>													</li>
													<li data-id="169382"><a href="/gagopa-p/cm/cntnts/cntntsView.do?mi=169382&cntntsId=10186"  >교육목표</a>													</li>
													<li data-id="169383"><a href="/gagopa-p/cm/cntnts/cntntsView.do?mi=169383&cntntsId=10187"  >특색교육</a>													</li>
													<li data-id="139660"><a href="/gagopa-p/jo/jobshare/selectJobShareView.do?mi=139660"  >교직원소개</a>													</li>
													<li data-id="139661"><a href="/gagopa-p/lm/location/view.do?mi=139661"  >찾아오시는 길</a>													</li>
													<li data-id="242124"><a href="/gagopa-p/common/schlState.do?mi=242124"  >학교알리미</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 139662}">
										<h1>학교소식</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="139663"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=139663&bbsId=119319"  >공지사항</a>													</li>
													<li data-id="139664"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=139664&bbsId=119320"  >가정통신문</a>													</li>
													<li data-id="140318"><a href="/gagopa-p/sv/schdulView/schdulCalendarView.do?mi=140318"  >이달의행사</a>													</li>
													<li data-id="139665"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=139665&bbsId=119321"  >행사앨범</a>													</li>
													<li data-id="569284"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=569284&bbsId=5241983"  >도서관 소식</a>													</li>
													<li data-id="139667"><a href="/gagopa-p/dv/dietView/selectDietCalendarView.do?mi=504037"  >학교급식안내</a>														<ul>
															<li data-id="215575"><a href="/gagopa-p/dv/dietView/selectDietCalendarView.do?mi=504037"  >식단안내</a></li>															<li data-id="139668"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=139668&bbsId=131469"  >학교급식안내</a></li>															<li data-id="140917"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=140917&bbsId=120531"  >사이버영양상담실</a></li>															<li data-id="140918"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=140918&bbsId=120532"  >묻고답하기</a></li>															<li data-id="544843"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=544843&bbsId=5105739"  >축산물 이력번호 조회</a></li>														</ul>
													</li>
													<li data-id="139666"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=139666&bbsId=119322"  >보건소식</a>													</li>
													<li data-id="140545"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=140545&bbsId=142865"  >가고파UCC</a>													</li>
													<li data-id="140567"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=140567&bbsId=120184"  >청소년단체</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 139675}">
										<h1>교사마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="139676"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=502228&bbsId=119329"  >부서별자료실</a>														<ul>
															<li data-id="502228"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=502228&bbsId=119329"  >부서별자료실</a></li>															<li data-id="140831"><a href="#check" onclick="menuAccessCheck('140831', 'gagopa-p')" >교무기획부</a></li>															<li data-id="140832"><a href="#check" onclick="menuAccessCheck('140832', 'gagopa-p')" >연구장학부</a></li>															<li data-id="183982"><a href="#check" onclick="menuAccessCheck('183982', 'gagopa-p')" >문화예술부</a></li>															<li data-id="140833"><a href="#check" onclick="menuAccessCheck('140833', 'gagopa-p')" >생활안전부</a></li>															<li data-id="140835"><a href="#check" onclick="menuAccessCheck('140835', 'gagopa-p')" >체육건강부</a></li>															<li data-id="183976"><a href="#check" onclick="menuAccessCheck('183976', 'gagopa-p')" >정보과학부</a></li>														</ul>
													</li>
													<li data-id="139677"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=502774&bbsId=119330"  >학년 자료실</a>														<ul>
															<li data-id="502774"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=502774&bbsId=119330"  >학년 자료실</a></li>															<li data-id="140836"><a href="#check" onclick="menuAccessCheck('140836', 'gagopa-p')" >1학년</a></li>															<li data-id="140837"><a href="#check" onclick="menuAccessCheck('140837', 'gagopa-p')" >2학년</a></li>															<li data-id="140838"><a href="#check" onclick="menuAccessCheck('140838', 'gagopa-p')" >3학년</a></li>															<li data-id="140839"><a href="#check" onclick="menuAccessCheck('140839', 'gagopa-p')" >4학년</a></li>															<li data-id="140840"><a href="#check" onclick="menuAccessCheck('140840', 'gagopa-p')" >5학년</a></li>															<li data-id="140841"><a href="#check" onclick="menuAccessCheck('140841', 'gagopa-p')" >6학년</a></li>															<li data-id="140843"><a href="#check" onclick="menuAccessCheck('140843', 'gagopa-p')" >영어전담</a></li>															<li data-id="140845"><a href="#check" onclick="menuAccessCheck('140845', 'gagopa-p')" >과학전담</a></li>															<li data-id="140846"><a href="#check" onclick="menuAccessCheck('140846', 'gagopa-p')" >체육전담</a></li>														</ul>
													</li>
													<li data-id="139678"><a href="#check" onclick="menuAccessCheck('139678', 'gagopa-p')" >연수자료실</a>													</li>
													<li data-id="575088"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=575088&bbsId=5275958"  >2024학년도 교사 전문적학습공동체</a>													</li>
													<li data-id="571369"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=571369&bbsId=5248725"  >2023학년도 교사 전문적학습공동체</a>													</li>
													<li data-id="561952"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=563688&bbsId=5205690"  >2022학년도 교사 전문적 학습공동체</a>														<ul>
															<li data-id="563688"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=563688&bbsId=5205690"  >1학년: 3·f 를 활용한 생태환경교육 프로젝트로 지속가능한 미래 만들기</a></li>															<li data-id="563689"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=563689&bbsId=5205691"  >2학년: Picture book, Poem, Paper folding을 활용한 생태 인문 프로젝트</a></li>															<li data-id="563733"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=563733&bbsId=5205693"  >3학년: 놀자! 뛰자! 배우자! 즐거운 교실 만들기</a></li>															<li data-id="563690"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=563690&bbsId=5205664"  >4학년: 초록빛이 숨쉬는 그린교실 프로젝트</a></li>															<li data-id="563734"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=563734&bbsId=5205694"  >5학년: 1℃ UP(환경생태감수성) &amp; Down(지구온도) 프로젝트로 에너지구인 기르기</a></li>															<li data-id="563736"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=563736&bbsId=5205665"  >6학년: 에코-메이커교육 적용하기</a></li>															<li data-id="569819"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=569819&bbsId=5244832"  >2022 교원 자율동아리</a></li>														</ul>
													</li>
													<li data-id="554514"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=554365&bbsId=5158223"  >2021학년도 교사 전문적 학습공동체</a>														<ul>
															<li data-id="554365"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=554365&bbsId=5158223"  >1학년: 우리함께 실천하는 에코드림</a></li>															<li data-id="554368"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=554368&bbsId=5158225"  >2학년: 자담이와 함께하는 생태환경 프로그램으로 키움역량 기르기</a></li>															<li data-id="554369"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=554369&bbsId=5158226"  >3학년: 놀이로 행복한 교실 만들기</a></li>															<li data-id="554370"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=554370&bbsId=5158227"  >4학년: 미덕 프로젝트를 통한 감성 키우기</a></li>															<li data-id="554371"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=554371&bbsId=5158228"  >5학년: ME FIRST! 함께하는 녹색성장교육</a></li>															<li data-id="554372"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=554372&bbsId=5158229"  >6학년: 팅커링을 활용한 메이커 교육</a></li>														</ul>
													</li>
													<li data-id="544836"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=544837&bbsId=5105733"  >2020학년도 교사 전문적 학습공동체</a>														<ul>
															<li data-id="544837"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=544837&bbsId=5105733"  >&lt;1학년&gt; 그림책 읽기로 키우는 행복한 꿈</a></li>															<li data-id="544838"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=544838&bbsId=5105734"  >&lt;2학년&gt; 그림책과 함께하는 생각 더하기</a></li>															<li data-id="544839"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=544839&bbsId=5105735"  >&lt;3학년&gt; 교실 속 비주얼 씽킹</a></li>															<li data-id="544840"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=544840&bbsId=5105736"  >&lt;4학년&gt; 공감으로 하나되는 우리, 감정 프로젝트!</a></li>															<li data-id="544841"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=544841&bbsId=5105737"  >&lt;5학년&gt; 실감나는 교육, 디지털 교과서 활용 연구</a></li>															<li data-id="544842"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=544842&bbsId=5105738"  >&lt;6학년&gt; 나를 표현하고 친구를 이해하는 ‘교육 연극’</a></li>															<li data-id="546881"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=546881&bbsId=5110925"  >사이버폭력예방교육 전문적 학습공동체 </a></li>														</ul>
													</li>
													<li data-id="278341"><a href="#check" onclick="menuAccessCheck('278341', 'gagopa-p')" >2019학년도 교사 전문적 학습공동체</a>														<ul>
															<li data-id="526013"><a href="#check" onclick="menuAccessCheck('526013', 'gagopa-p')" >창의*인성놀이로 행복한 수업 만들기</a></li>															<li data-id="526026"><a href="#check" onclick="menuAccessCheck('526026', 'gagopa-p')" >그림책과 함께하는 생각 더하기</a></li>															<li data-id="526027"><a href="#check" onclick="menuAccessCheck('526027', 'gagopa-p')" >천천히 읽고, 생각이 커지는 슬로리딩 교실 수업</a></li>															<li data-id="526028"><a href="#check" onclick="menuAccessCheck('526028', 'gagopa-p')" >읽는 즐거움, 행복한 배움</a></li>															<li data-id="526029"><a href="#check" onclick="menuAccessCheck('526029', 'gagopa-p')" >실감나는 교육, 디지털교과서 활용 연구</a></li>															<li data-id="526030"><a href="#check" onclick="menuAccessCheck('526030', 'gagopa-p')" >교육 연극을 통한 인문학적 소양 기르기</a></li>															<li data-id="526031"><a href="#check" onclick="menuAccessCheck('526031', 'gagopa-p')" >공동수업 설계를 통한 배움이 즐거운 수업 만들기</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 139670}">
										<h1>학생마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="223687"><a href="#check" onclick="menuAccessCheck('223687', 'gagopa-p')" >과학동아리</a>													</li>
													<li data-id="558138"><a href="/gagopa-p/cb/clubHmpg/selectCbHmpgInfo.do?mi=558138&clubHmpgId=10004201"  >특색동아리</a>													</li>
													<li data-id="279139"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=521782&bbsId=3002954"  >사이버 상담</a>														<ul>
															<li data-id="521782"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=521782&bbsId=3002954"  >상담실</a></li>															<li data-id="521781"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=521781&bbsId=3002953"  >고민 상담</a></li>														</ul>
													</li>
													<li data-id="143613"><a href="#check" onclick="menuAccessCheck('143613', 'gagopa-p')" >전자투표</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 580963}">
										<h1>늘봄학교</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="580972"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=580972&bbsId=5296713"  >맞춤형프로그램</a>													</li>
													<li data-id="140566"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=573381&bbsId=120182"  >선택형교육프로그램</a>														<ul>
															<li data-id="573381"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=573381&bbsId=120182"  >월별 강좌 안내</a></li>															<li data-id="573383"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=573383&bbsId=5251552"  >자료실</a></li>															<li data-id="573382"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=573382&bbsId=5251551"  >갤러리</a></li>															<li data-id="573875"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=573875&bbsId=5252047"  >강사 자료실</a></li>														</ul>
													</li>
													<li data-id="561950"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=561950&bbsId=5169191"  >선택형돌봄프로그램</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 140011}">
										<h1>학부모마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="569302"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=569302&bbsId=5242168"  >학부모회 게시판</a>													</li>
													<li data-id="145516"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=145516&bbsId=125051"  >학부모 자료실</a>													</li>
													<li data-id="145535"><a href="/gagopa-p/cm/cntnts/cntntsView.do?mi=145535&cntntsId=13570"  >학부모지원센터</a>													</li>
													<li data-id="570990"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=570990&bbsId=5247945"  >학부모 진로소식지</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 140012}">
										<h1>열린마당</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="140016"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=140016&bbsId=119640"  >게시판</a>													</li>
													<li data-id="140017"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=140017&bbsId=119641"  >건의함</a>													</li>
													<li data-id="140542"><a href="/gagopa-p/common/civCompInfo.do?mi=154244"  >전자민원창구</a>														<ul>
															<li data-id="154244"><a href="/gagopa-p/common/civCompInfo.do?mi=154244"  >민원안내</a></li>															<li data-id="207449"><a href="/gagopa-p/common/civCompInfo.do?mi=207449"  >민원사전예약제도</a></li>															<li data-id="154168"><a href="/gagopa-p/common/infoedu.do?mi=154168"  >홈에듀민원서비스</a></li>															<li data-id="154169"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=154169&bbsId=133877"  >민원묻고답하기</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 140013}">
										<h1>정보공개방</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="140018"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=140018&bbsId=119642"  >학교규칙</a>													</li>
													<li data-id="140019"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=140019&bbsId=119643"  >교육과정운영계획</a>													</li>
													<li data-id="541556"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=541556&bbsId=5097749"  >학생생활안전</a>													</li>
													<li data-id="140021"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=140021&bbsId=119645"  >학교운영위원회</a>													</li>
													<li data-id="140022"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=140022&bbsId=119646"  >업무추진비공개</a>													</li>
													<li data-id="140023"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=502570&bbsId=119647"  >학교회계현황</a>														<ul>
															<li data-id="502570"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=502570&bbsId=119647"  >학교회계현황</a></li>															<li data-id="252241"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=252241&bbsId=231250"  >수의계약내역공개</a></li>														</ul>
													</li>
													<li data-id="171949"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=171949&bbsId=152084"  >현장학습공개방</a>													</li>
													<li data-id="172643"><a href="/gagopa-p/api/openApi.do?mi=172643"  >정보목록</a>													</li>
													<li data-id="172644"><a href="/gagopa-p/common/infoApply.do?mi=172644"  >정보공개창구</a>													</li>
													<li data-id="172779"><a href="/gagopa-p/common/openInfoSys.do?mi=172779"  >정보공개제도안내</a>													</li>
													<li data-id="172780"><a href="/gagopa-p/cm/cntnts/cntntsView.do?mi=172780&cntntsId=22284"  >사전정보공표</a>													</li>
													<li data-id="524633"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=524633&bbsId=5028606"  >비공개대상정보</a>													</li>
													<li data-id="180761"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=180761&bbsId=160843"  >정보관련규정</a>													</li>
													<li data-id="252082"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=252082&bbsId=231072"  >상품권구매공개방</a>													</li>
													<li data-id="256766"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=256766&bbsId=235743"  >학교평가방</a>													</li>
													<li data-id="257803"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=257803&bbsId=236692"  >기관장출장공개</a>													</li>
													<li data-id="533292"><a href="/gagopa-p/common/rcritPblanc.do?mi=533292"  >채용정보</a>													</li>
													<li data-id="541119"><a href="/gagopa-p/cm/cntnts/cntntsView.do?mi=541119&cntntsId=19323"  >안전공제회</a>													</li>
													<li data-id="577173"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=577173&bbsId=5280436"  >학교시설 개방실적</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 211333}">
										<h1>학생·학부모 참여 학교예산편성</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="211334"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=211334&bbsId=190917"  >학생· 학부모 참여예산편성</a>													</li>
													<li data-id="211335"><a href="/gagopa-p/na/ntt/selectNttList.do?mi=211335&bbsId=190918"  >학생· 학부모 의견수렴결과</a>													</li>
												</ul>
											</nav>
</c:if>
	                	<!--END-->
	                </section>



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
							<li class="mNavi"><a href="/sogaya-m/gt/grt/selectGrtView.do?mi=243585"  >학교소개</a>
								<ul class="box">
									<li><a href="/sogaya-m/gt/grt/selectGrtView.do?mi=243585"  >학교장인사말</a>
									<li><a href="/sogaya-m/hm/hist/selectHistList.do?mi=243586"  >학교연혁</a>
									<li><a href="/sogaya-m/cm/cntnts/cntntsView.do?mi=244770&cntntsId=5117"  >학교현황</a>
									<li><a href="/sogaya-m/ss/schulSymbol/selectSongSymbolInfo.do?mi=247822"  >학교상징</a>
									<li><a href="/sogaya-m/common/coming.do?mi=244878"  >교육목표 및 특색사업</a>
									<li><a href="/sogaya-m/jo/jobshare/selectJobShareView.do?mi=244771"  >교직원현황</a>
									<li><a href="/sogaya-m/cm/cntnts/cntntsView.do?mi=244877&cntntsId=5130"  >오시는 길 및 학습동배치도</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243588&bbsId=222707"  >학교소식</a>
								<ul class="box">
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243588&bbsId=222707"  >공지사항</a>
									<li><a href="/sogaya-m/sv/schdulView/schdulCalendarView.do?mi=243590"  >월중행사</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243605&bbsId=222715"  >가정통신문</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243597&bbsId=230820"  >소가야소식</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243592&bbsId=222713"  >급식소식</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243595&bbsId=222714"  >보건소식</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243589&bbsId=222664"  >행사사진</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243596&bbsId=222718"  >행사동영상</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=270900&bbsId=249463"  >청렴홍보</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/sogaya-m/na/ntt/selectNttList.do?mi=255175&bbsId=234150"  >학생마당</a>
								<ul class="box">
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=255175&bbsId=234150"  >학교폭력 예방 및 신고</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244884&bbsId=223889"  >학생 상담실</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244887&bbsId=223892"  >진로진학정보</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244881&bbsId=230794"  >전교 학생회</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243603&bbsId=222712"  >동아리방</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=272288&bbsId=250761"  >자유주제발표방</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=275695&bbsId=254059"  >학습자료</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244885&bbsId=223890"  >선생님마당</a>
								<ul class="box">
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244885&bbsId=223890"  >업무 및 연수 자료실</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/sogaya-m/na/ntt/selectNttList.do?mi=272058&bbsId=250503"  >소프트웨어교육</a>
								<ul class="box">
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=272058&bbsId=250503"  >자료실</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=272059&bbsId=250504"  >사진방</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251821&bbsId=230787"  >자유학기제</a>
								<ul class="box">
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251821&bbsId=230787"  >자료실</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251822&bbsId=230788"  >사진방</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243607&bbsId=230012"  >방과후학교</a>
								<ul class="box">
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=243607&bbsId=230012"  >게시판</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251826&bbsId=230795"  >사진방</a>
								</ul>
							</li>
							<li class="mNavi"><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244889&bbsId=223894"  >정보공개방</a>
								<ul class="box">
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244889&bbsId=223894"  >학교규칙</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244890&bbsId=228604"  >교육과정운영계획</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244891&bbsId=223895"  >학교운영위원회</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244892&bbsId=223896"  >학교회계현황</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=249755&bbsId=235256"  >개인정보처리방침</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=273839&bbsId=252250"  >영상정보처리지침</a>
									<li><a href="/sogaya-m/common/coming.do?mi=253729"  >정보공개</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=244896&bbsId=223897"  >업무추진비 공개</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251831&bbsId=230800"  >발전기금 공개</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=251833&bbsId=230801"  >전자민원 창구</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=258284&bbsId=237168"  >기관장출장공개</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=276232&bbsId=254602"  >기타공개자료</a>
									<li><a href="/sogaya-m/na/ntt/selectNttList.do?mi=278068&bbsId=256427"  >학생/학부모가 참여하는 학교예산편성</a>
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
							<li><a class="dep" href="/sogaya-m/gt/grt/selectGrtView.do?mi=243585">학교소개</a>
								<ul>
									<li><a class="dep2" href="/sogaya-m/gt/grt/selectGrtView.do?mi=243585">학교장인사말</a>
									<li><a class="dep2" href="/sogaya-m/hm/hist/selectHistList.do?mi=243586">학교연혁</a>
									<li><a class="dep2" href="/sogaya-m/cm/cntnts/cntntsView.do?mi=244770&cntntsId=5117">학교현황</a>
									<li><a class="dep2" href="/sogaya-m/ss/schulSymbol/selectSongSymbolInfo.do?mi=247822">학교상징</a>
									<li><a class="dep2" href="?mi=244878&cntntsId=2950">교육목표 및 특색사업</a>
									<li><a class="dep2" href="/sogaya-m/jo/jobshare/selectJobShareView.do?mi=244771">교직원현황</a>
									<li><a class="dep2" href="/sogaya-m/cm/cntnts/cntntsView.do?mi=244877&cntntsId=5130">오시는 길 및 학습동배치도</a>
								</ul>
							</li>
							<li><a class="dep" href="/sogaya-m/na/ntt/selectNttList.do?mi=243588&bbsId=222707">학교소식</a>
								<ul>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=243588&bbsId=222707">공지사항</a>
									<li><a class="dep2" href="/sogaya-m/sv/schdulView/schdulCalendarView.do?mi=243590">월중행사</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=243605&bbsId=222715">가정통신문</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=243597&bbsId=230820">소가야소식</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=243592&bbsId=222713">급식소식</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=243595&bbsId=222714">보건소식</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=243589&bbsId=222664">행사사진</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=243596&bbsId=222718">행사동영상</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=270900&bbsId=249463">청렴홍보</a>
								</ul>
							</li>
							<li><a class="dep" href="/sogaya-m/na/ntt/selectNttList.do?mi=255175&bbsId=234150">학생마당</a>
								<ul>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=255175&bbsId=234150">학교폭력 예방 및 신고</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=244884&bbsId=223889">학생 상담실</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=244887&bbsId=223892">진로진학정보</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=244881&bbsId=230794">전교 학생회</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=243603&bbsId=222712">동아리방</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=272288&bbsId=250761">자유주제발표방</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=275695&bbsId=254059">학습자료</a>
								</ul>
							</li>
							<li><a class="dep" href="/sogaya-m/na/ntt/selectNttList.do?mi=244885&bbsId=223890">선생님마당</a>
								<ul>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=244885&bbsId=223890">업무 및 연수 자료실</a>
								</ul>
							</li>
							<li><a class="dep" href="/sogaya-m/na/ntt/selectNttList.do?mi=272058&bbsId=250503">소프트웨어교육</a>
								<ul>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=272058&bbsId=250503">자료실</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=272059&bbsId=250504">사진방</a>
								</ul>
							</li>
							<li><a class="dep" href="/sogaya-m/na/ntt/selectNttList.do?mi=251821&bbsId=230787">자유학기제</a>
								<ul>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=251821&bbsId=230787">자료실</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=251822&bbsId=230788">사진방</a>
								</ul>
							</li>
							<li><a class="dep" href="/sogaya-m/na/ntt/selectNttList.do?mi=243607&bbsId=230012">방과후학교</a>
								<ul>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=243607&bbsId=230012">게시판</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=251826&bbsId=230795">사진방</a>
								</ul>
							</li>
							<li><a class="dep" href="/sogaya-m/na/ntt/selectNttList.do?mi=244889&bbsId=223894">정보공개방</a>
								<ul>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=244889&bbsId=223894">학교규칙</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=244890&bbsId=228604">교육과정운영계획</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=244891&bbsId=223895">학교운영위원회</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=244892&bbsId=223896">학교회계현황</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=249755&bbsId=235256">개인정보처리방침</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=273839&bbsId=252250">영상정보처리지침</a>
									<li><a class="dep2" href="/sogaya-m/cm/cntnts/cntntsView.do?mi=253729&cntntsId=2950">정보공개</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=244896&bbsId=223897">업무추진비 공개</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=251831&bbsId=230800">발전기금 공개</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=251833&bbsId=230801">전자민원 창구</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=258284&bbsId=237168">기관장출장공개</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=276232&bbsId=254602">기타공개자료</a>
									<li><a class="dep2" href="/sogaya-m/na/ntt/selectNttList.do?mi=278068&bbsId=256427">학생/학부모가 참여하는 학교예산편성</a>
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




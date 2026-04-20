<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<% request.setCharacterEncoding("UTF-8"); %>

<c:set var="isProd" value="${fn:contains(pageContext.request.serverName,'cne.go.kr')}" />

					<!-- sub_container -->
					<div id="container">

						<!-- container -->
						<div class="container">

							<!-- MC_wrap1 -->
							<div class="MC_wrap1">

								<div class="wrap_inner">

									<!-- SEARCH -->
									<div class="MC_serach">
										<h2 class="heading">SEARCH</h2>

										<div class="search_wrap">
											<form name="siteSearchForm" method="get">
												<div class="srch_box">
													<select name="fruits" class="select">
														<option value="전체">전체</option>
														<option value="검색어1">검색어1</option>
													</select>
													<label class="hid" for="topSearch_1">검색어를 입력해주세요</label>
													<input type="text" placeholder="검색어를 입력해주세요" id="topSearch_1" name="keyword">
												</div>
												<button><span class="hid">통합검색 버튼</span><i class="ri-search-line"
														aria-hidden="true"></i></button>
											</form>
										</div>

										<dl class="recommend">
											<dt><strong>추천</strong>검색어</dt>
											<dd>
												<a href="">#교육</a>
												<a href="">#학교찾기</a>
												<a href="">#스승찾기</a>
												<a href="">#학교급식정보센터</a>
												<a href="">#다자녀카드</a>
												<a href="">#늘봄</a>
												<a href="">#다자녀</a>
												<a href="">#교육공무직</a>
											</dd>
										</dl>
									</div>
									<!-- //SEARCH -->

									<!-- POPUP ZONE -->
									<div class="MC_popup">
										<div class="tit_wrap">
											<h2 class="heading">POPUP ZONE</h2>
											<div class="control">
												<p class="page"><strong></strong><span></span></p>
												<a href="" class="prev"><em class="hid">POPUP ZONE 이전</em><i class="ri-arrow-left-s-line"
														aria-hidden="true"></i></a>
												<a href="" class="stop"><em class="hid">POPUP ZONE 정지</em><i class="ri-pause-mini-line"
														aria-hidden="true"></i></a>
												<a href="" class="play"><em class="hid">POPUP ZONE 재생</em><i class="ri-play-mini-line"
														aria-hidden="true"></i></a>
												<a href="" class="next"><em class="hid">POPUP ZONE 다음</em><i class="ri-arrow-right-s-line"
														aria-hidden="true"></i></a>
												<a href="#allPop" class="all hash"><em class="hid">POPUP ZONE 전체보기</em><i
														class="ri-function-fill" aria-hidden="true"></i></a>
											</div>
										</div>

										<!-- popup_list -->
										<div class="popup_list" id="popSlide">
											<c:forEach items="${popOrdrList}" var="row" varStatus="st">
											<div class="item">
												<a href="${row.url}"><img src="${row.fileStreCours}" alt="${row.popupTitle}"></a>
											</div>
											</c:forEach>
										</div>
										<!-- //popup_list -->

									</div>
									<!-- //POPUP ZONE -->

									<!-- 레이어 팝업 : POPUP리스트 -->
									<div class="lyrPopup" id="allPop">
										<div class="lyrWrap ">
											<div class="inner">
												<h3>POPUP ZONE</h3>

												<div class="cont">
													<!-- allpop_list -->
													<ul class="allpop_list">
														<c:forEach items="${popOrdrList}" var="row" varStatus="st">
														<li>
															<a href="${row.url}"><img src="${row.fileStreCours}" alt="${row.popupTitle}"></a>
														</li>
														</c:forEach>
													</ul>
													<!-- //allpop_list -->
												</div>

												<a href="#allPop" class="hashClose"><i class="xi-close-thin" aria-hidden="true"></i><span
														class="hid">POPUP ZONE 닫기</span></a>
											</div>
										</div>
									</div>
									<!-- //레이어 팝업 : POPUP리스트 -->

									<!-- 공지사항_로그인 후_더보기랑 상세보기 해당 게시판 페이지로 이동 -->
									<div class="MC_notice">
										<div class="tit_wrap">
											<h2 class="heading">공지사항</h2>
											<div class="titTab">
												<ul> 
													<c:forEach items="${noticeList}" var="row" varStatus="st">
													<li><a href="#notice${st.index}" class="${st.index eq 0 ? 'current"' : ''} title="${st.index eq 0 ? '선택됨' : ''}"><span><c:out value="${row.sysInfo.sysNm}"/></span></a></li>
													</c:forEach>
												</ul>
											</div>
										</div>
										
										<div class="tabWrap">
											<c:forEach items="${noticeList}" var="row" varStatus="st">
											<div class="list_box ${st.index eq 0 ? 'on"' : ''}" id="notice${st.index}">
												<c:choose>
				  								<c:when test="${not empty row.nttInfo}">
													<ul>
						      							<c:forEach var="ntt" items="${row.nttInfo}">
														<li>
															<a href="" class="${'Y' eq 'Y' ? 'new' : ''}"><!-- 새글 a 'new' class 추가 -->
																<strong><c:out value="${ntt.nttSj}" /></strong>
																<p><c:out value="${ntt.nttCn}" /></p>
																<fmt:parseDate value="${ntt.regDate}" pattern="yyyyMMddHHmmss" var="d"/>
																<span><i class="ri-calendar-schedule-line" aria-hidden="true"></i><fmt:formatDate value="${d}" pattern="yyyy.MM.dd"/></span>
															</a>
														</li>
														</c:forEach>
													</ul>
						  						</c:when>
				  								<c:otherwise>
													<ul>
													<!-- //데이타가 없는경우 아래의 내용만 출력해주세요! -->
													<li class="no_data">데이터가 없습니다.</li>
													</ul>
				  								</c:otherwise>
				  								</c:choose>
												<c:set var="href" value="https://${row.sysInfo.sysDomm}/${row.sysInfo.sysId}/main.do" />
												<c:if test="${empty href}">
													<c:set var="href" value="https://${row.sysInfo.sysId}.cne.go.kr/${row.sysInfo.sysId}/main.do" />
												</c:if>
												<a href="${href}" target="_blank" class="btn_more"><em class="hid">전체 더보기</em><i class="xi-plus" aria-hidden="true"></i></a>
											</div>
											</c:forEach>
										</div>
									</div>
									<!-- //공지사항_로그인 후 -->

								</div>

							</div>
							<!-- //MC_wrap1 -->

							<!-- MC_wrap2 -->
							<div class="MC_wrap2">					
				  				<!-- 포털소식_로그인시에만 표출 -->
				  				<c:if test="${not empty sessionSysInfo}">
								<div class="MC_gallery">
									<div class="tit_wrap">
										<h2 class="heading">포털소식</h2>
										<div class="titTab">
											<ul>
												<li><a href="#gallery1" class="current" title="선택됨"><span>포토갤러리</span></a></li>
												<li><a href="#gallery2" class=""><span>홍보영상</span></a></li>
											</ul>
										</div>
									</div>

									<div class="tabWrap">
										<c:set var="href" value="https://${sessionSysInfo.sysDomm}/${sessionSysInfo.sysId}/main.do" />
										<c:if test="${empty href}">
											<c:set var="href" value="https://${sessionSysInfo.sysId}.cne.go.kr/${sessionSysInfo.sysId}/main.do" />
										</c:if>
										<!-- 포토갤러리 -->
										<div class="list_box on" id="gallery1">
											<ul>
												<c:choose>
				  								<c:when test="${not empty photoLists}">
												<c:forEach items="${photoLists}" var="row" varStatus="st">
												<li>
													<a href="${href}" target="_blank">
														<p class="img"><img src="${row.flpth}" alt="${row.nttSj}"></p>
														<span>${row.nttSj}</span>
														<p class="date">
															<fmt:parseDate value="${row.regDate}" pattern="yyyyMMddHHmmss" var="d"/>
															<em><i class="ri-calendar-schedule-line" aria-hidden="true"></i><fmt:formatDate value="${d}" pattern="yyyy.MM.dd"/></em>
															<em><i class="ri-eye-2-line" aria-hidden="true"></i>${row.nttRdcnt}</em>
														</p>
													</a>
												</li>
												</c:forEach>
												</c:when>
				  								<c:otherwise>
												<!-- 데이터가 없는경우 아래의 내용만 출력해주세요! -->
												<li class="no_data">
													<p>데이터가 없습니다</p>
												</li>
												</c:otherwise>
												</c:choose>
											</ul>
											<a href="${href}" target="_blank" class="btn_more"><em class="hid">포토갤러리 더보기</em><i class="xi-plus"aria-hidden="true"></i></a>
										</div>
										<!-- //포토갤러리 -->

										<!-- 홍보영상 -->
										<div class="list_box" id="gallery2">
											<ul>
												<c:choose>
				  								<c:when test="${not empty publicityLists}">
												<c:forEach items="${publicityLists}" var="row" varStatus="st">
												<li>
													<a href="${href}" target="_blank">
														<p class="img"><img src="${row.flpth}" alt="${row.nttSj}"></p>
														<span>${row.nttSj}</span>
														<p class="date">
															<fmt:parseDate value="${row.regDate}" pattern="yyyyMMddHHmmss" var="d"/>
															<em><i class="ri-calendar-schedule-line" aria-hidden="true"></i><fmt:formatDate value="${d}" pattern="yyyy.MM.dd"/></em>
															<em><i class="ri-eye-2-line" aria-hidden="true"></i>${row.nttRdcnt}</em>
														</p>
													</a>
												</li>
												</c:forEach>
												</c:when>
				  								<c:otherwise>
												<li class="no_data">
													<p>데이터가 없습니다</p>
												</li>
												</c:otherwise>
												</c:choose>
											</ul>
											<a href="${href}" target="_blank" class="btn_more"><em class="hid">홍보영상 더보기</em><i class="xi-plus" aria-hidden="true"></i></a>
										</div>
										<!-- //홍보영상 -->
									</div>

								</div>
								<!-- //포털소식 -->
								</c:if>
							</div>
							<!-- //MC_wrap2 -->

							<!-- MC_wrap3 -->
							<div class="MC_wrap3">

								<!-- wrap_inner -->
								<div class="wrap_inner">

									<!-- 누리집 현황 -->
									<div class="MC_homepage">
										<div class="map_area">
											<img src="/images/sch/template/portal/main/map_01.png" usemap="#image-map" class="imageMap"
												alt="거창군 구역 이미지 맵">

											<map name="image-map">
												<area class="area_01" target="" alt="거창군" title="거창군" href="#none"
													coords="104,157,114,114,101,116,70,86,58,91,44,74,65,48,100,27,112,23,127,40,141,39,158,52,173,51,163,67,178,105,148,143,134,169,132,179,116,170"
													shape="poly">
												<area class="area_02" target="" alt="함양군" title="함양군" href="#none"
													coords="35,77,33,109,21,127,25,137,12,163,30,192,32,208,38,214,21,249,33,267,52,258,75,202,95,165,102,134"
													shape="poly">
												<area class="area_03" target="" alt="산청군" title="산청군" href="#none"
													coords="106,172,94,182,91,201,81,212,72,233,61,259,46,277,48,291,64,297,72,310,92,312,104,293,118,300,143,290,171,267,179,254,167,241,135,198"
													shape="poly">
												<area class="area_04" target="" alt="합천군" title="합천군" href="#none"
													coords="194,55,216,84,221,107,206,126,227,134,267,131,278,145,276,182,232,191,221,219,196,240,181,231,149,206,147,177,184,110,179,69,187,63"
													shape="poly">
												<area class="area_05" target="" alt="창녕군" title="창녕군" href="#none"
													coords="284,147,284,177,309,199,297,216,321,239,354,237,378,239,377,226,355,193,357,156,343,132"
													shape="poly">
												<area class="area_06" target="" alt="밀양시" title="밀양시" href="#none"
													coords="369,161,369,191,370,207,389,217,393,241,415,249,432,257,458,235,477,214,506,182,516,148,475,140,443,166,394,156"
													shape="poly">
												<area class="area_07" target="" alt="의령군" title="의령군" href="#none"
													coords="194,259,208,248,226,240,233,220,235,200,265,188,301,197,289,214,296,229,308,240,290,260,256,274,248,294,226,293"
													shape="poly">
												<area class="area_08" target="" alt="함안군" title="함안군" href="#none"
													coords="257,298,270,272,300,258,321,246,341,244,354,254,361,287,331,291,321,311,325,323,306,334,276,317"
													shape="poly">
												<area class="area_09" target="" alt="양산시" title="양산시" href="#none"
													coords="473,244,500,196,526,183,549,197,572,222,585,241,575,254,562,258,554,269,539,283,519,292"
													shape="poly">
												<area class="area_10" target="" alt="하동군" title="하동군" href="#none"
													coords="19,263,39,277,50,301,76,320,109,306,114,325,123,341,109,350,122,382,122,413,105,434,73,440,76,395,14,321,3,278"
													shape="poly">
												<area class="area_11" target="" alt="진주시" title="진주시" href="#none"
													coords="121,313,184,266,205,274,220,300,258,303,283,332,273,354,219,371,133,347" shape="poly">
												<area class="area_12" target="" alt="창원시" title="창원시" href="#none"
													coords="287,324,304,337,329,321,333,291,368,289,360,242,381,243,402,246,429,256,401,275,414,325,434,343,452,359,431,374,366,334,371,361,377,384,353,369,331,367,314,379,281,361"
													shape="poly">
												<area class="area_13" target="" alt="김해시" title="김해시" href="#none"
													coords="408,278,443,255,463,245,487,264,516,297,505,312,471,323,464,342,443,344,418,321"
													shape="poly">
												<area class="area_14" target="" alt="사천시" title="사천시" href="#none"
													coords="115,355,137,352,162,359,191,367,213,375,217,390,192,443,172,440,145,424,133,408"
													shape="poly">
												<area class="area_15" target="" alt="고성군" title="고성군" href="#none"
													coords="197,455,209,420,223,387,226,373,274,361,302,378,323,388,332,410,310,424,275,437,253,453"
													shape="poly">
												<area class="area_16" target="" alt="통영시" title="통영시" href="#none"
													coords="273,442,316,426,307,464,322,462,313,481,315,493,305,517,287,498,278,489,263,459"
													shape="poly">
												<area class="area_17" target="" alt="남해군" title="남해군" href="#none"
													coords="117,438,99,458,85,486,94,526,113,533,166,539,181,480,161,449,129,473" shape="poly">
												<area class="area_18" target="" alt="거제시" title="거제시" href="#none"
													coords="324,478,342,447,377,456,367,427,401,399,411,406,411,455,419,480,416,499,396,496,383,537,365,537,363,491,337,495"
													shape="poly">
											</map>
										</div>

										<div class="list_area">
											<div class="tit_wrap">
												<h2 class="heading">경상남도 교육기관 및 학교 누리집 현황</h2>
												<p>
													<span>총 누리집 <strong><sapn id="totCnt">51</sapn></strong> 개</span>
													<a href="" class="all_down">다운로드<i class="ri-download-line" aria-hidden="true"></i></a>
												</p>
											</div>

											<div class="list_inner">

												<div class="map_srch">
													<form name="mapSearchForm" method="get">
														<div class="sel_box">
															<select name="maparea" id="maparea" class="select" title="지역 선택">
																<option value="1">거창군</option>
																<option value="2">함양군</option>
																<option value="3">산청군</option>
																<option value="4">합천군</option>
																<option value="5">창녕군</option>
																<option value="6">밀양시</option>
																<option value="7">의령군</option>
																<option value="8">함안군</option>
																<option value="9">양산시</option>
																<option value="10">하동군</option>
																<option value="11">진주시</option>
																<option value="12">창원시</option>
																<option value="13">김해시</option>
																<option value="14">사천시</option>
																<option value="15">고성군</option>
																<option value="16">통영시</option>
																<option value="17">남해군</option>
																<option value="18">거제시</option>
															</select>
															<select id="schgrad" name="class" class="select" title="학교급별 선택">
																<option value="kndrgr">유치원</option>
																<option value="elesch">초등학교</option>
																<option value="mskul">중학교</option>
																<option value="hgschl">고등학교</option>
																<option value="spclschl">특수학교</option>
															</select>
														</div>
														<div class="input_box">
															<input type="text" placeholder="검색어를 입력해 보세요" title="검색어 입력" id="schSearch_1" name="keyword" onkeydown="if(event.key==='Enter'){event.preventDefault(); $('#schgrad').trigger('change');}">
															<button type="button" onclick="$('#schgrad').trigger('change'); return false;"><span class="hid">검색</span><i class="ri-arrow-right-long-line" aria-hidden="true"></i></button>
														</div>
													</form>
												</div>

												<div class="hp_list_wrap">
													<div class="hp_list">
														<p class="tit"><i class="ri-information-2-line" aria-hidden="true"></i> <span id="areaText">거창군</span> 소속현황</p>
														<div class="titTab tab1">
															<ul>
																<li><a href="#sch" class="current" title="선택됨"><span><strong>학교현황</strong>(<span id="schCnt">16개</span>)</span></a>
																</li>
																<li><a href="#org" class=""><span><strong>행정기관</strong>(<span id="orgCnt">16개</span>)</span></a></li>
															</ul>
														</div>
														<div class="tabWrap">
															<!-- 학교현황 -->
															<div class="list_box on" id="sch">
																<div class="titTab tab2">
																	<ul>
																		<li><a href="kndrgr" class="current"title="선택됨"><span><strong>유치원</strong>(<span id="kndrgrCnt">16개</span>)</span></a></li>
																		<li><a href="elesch" class=""><span><strong>초등학교</strong>(<span id="eleschCnt">16개</span>)</span></a></li>
																		<li><a href="mskul" class=""><span><strong>중학교</strong>(<span id="mskulCnt">16개</span>)</span></a></li>
																		<li><a href="hgschl" class=""><span><strong>고등학교</strong>(<span id="hgschlCnt">16개</span>)</span></a></li>
																		<li><a href="spclschl" class=""><span><strong>특수학교</strong>(<span id="spclschlCnt">16개</span>)</span></a></li>
																	</ul>
																</div>

																<div class="tabWrap">
																	<div class="list_box on" id="schList">
																		<ul>
																			<c:forEach items="${schInsttList}" var="row" varStatus="st">
																			<c:if test="${'O' eq row.sysSttus}">
																			<li data-grad="${row.insttGrad}" data-region="${row.upperInsttNm}" data-insttNm="${row.insttNm}">
																				<c:set var="href" value="https://${row.sysDomm}/${row.sysId}/main.do" />
																				<c:if test="${empty href}">
																					<c:set var="href" value="https://${row.sysId}.cne.go.kr/${row.sysId}/main.do" />
																				</c:if>
																				<a href="${href}" target="_blank" title="${row.insttNm}_새창열기">
																					<p class="sch_name">
																						<span class="name">${row.insttNm}</span>
																						<span class="view"><i class="ri-zoom-in-line" aria-hidden="true"></i></span>
																					</p>
																					<p class="sch_add">
																						<i class="ri-map-pin-2-fill" aria-hidden="true"></i> ${row.locationAddInfo1}
																					</p>
																				</a>
																			</li>
																			</c:if>
																			</c:forEach>
																		</ul>
																	</div>
																</div>
															</div>
															<!-- //학교현황 -->

															<!-- 행정기관 -->
															<div class="list_box" id="org">
																<div class="tabWrap">
																	<!-- 리스트 -->
																	<div class="list_box on" id="orgList">
																		<ul>
																			<c:forEach items="${orgInsttList}" var="row" varStatus="st">
																			<c:if test="${'O' eq row.sysSttus}">
																			<li data-grad="${row.insttGrad}" data-region="${row.upperInsttNm}" data-insttNm="${row.sysNm}">
																				<c:set var="href" value="https://${row.sysDomm}/${row.sysId}/main.do" />
																				<c:if test="${empty href}">
																					<c:set var="href" value="https://${row.sysId}.cne.go.kr/${row.sysId}/main.do" />
																				</c:if>
																				<a href="${href}" target="_blank title="${row.sysNm}_새창열기">
																					<p class="sch_name">
																						<span class="name">${row.sysNm}</span>
																						<span class="view"><i class="ri-zoom-in-line" aria-hidden="true"></i></span>
																					</p>
																					<!-- 25.09.25 현재 주소관리 안되고있음 -->
<!-- 																					<p class="sch_add"> -->
<%-- 																						<i class="ri-map-pin-2-fill" aria-hidden="true"></i> ${row.locationAddInfo1} --%>
<!-- 																					</p> -->
																				</a>
																			</li>
																			</c:if>
																			</c:forEach>
																		</ul>
																	</div>
																	<!-- //리스트 -->
																</div>
															</div>
															<!-- //행정기관 -->
														</div>
													</div>
												</div>
											</div>

										</div>
									</div>
									<!-- //누리집 현황 -->

								</div>
								<!-- //wrap_inner -->

							</div> 
							<!-- //MC_wrap3 -->

							<!-- MC_wrap4 -->
							<div class="MC_wrap4">

								<!-- 바로가기 -->
								<div class="MC_links">
									<ul>
										<li>
											<a href="">
												<p class="img"><img src="/images/sch/template/portal/main/link_icon_01.png" alt=""></p>
												<span class="txt">지원센터</span>
											</a>
										</li>
										<li>
											<a href="">
												<p class="img"><img src="/images/sch/template/portal/main/link_icon_02.png" alt=""></p>
												<span class="txt">통합예약포털</span>
											</a>
										</li>
										<li>
											<a href="">
												<p class="img"><img src="/images/sch/template/portal/main/link_icon_03.png" alt=""></p>
												<span class="txt">정보보호</span>
											</a>
										</li>
										<li>
											<a href="">
												<p class="img"><img src="/images/sch/template/portal/main/link_icon_04.png" alt=""></p>
												<span class="txt">통합공공도서관</span>
											</a>
										</li>
										<li>
											<a href="">
												<p class="img"><img src="/images/sch/template/portal/main/link_icon_05.png" alt=""></p>
												<span class="txt">온학교e지원</span>
											</a>
										</li>
										<li>
											<a href="">
												<p class="img"><img src="/images/sch/template/portal/main/link_icon_06.png" alt=""></p>
												<span class="txt">스승 찾기</span>
											</a>
										</li>
										<li>
											<a href="">
												<p class="img"><img src="/images/sch/template/portal/main/link_icon_07.png" alt=""></p>
												<span class="txt">전·입학안내</span>
											</a>
										</li>
										<li>
											<a href="">
												<p class="img"><img src="/images/sch/template/portal/main/link_icon_08.png" alt=""></p>
												<span class="txt">구인·구직포털</span>
											</a>
										</li>
									</ul>
								</div>
								<!-- //바로가기 -->

							</div>
							<!-- //MC_wrap4 -->

						</div>
						<!-- //container -->

					</div>
					<!-- //sub_container -->

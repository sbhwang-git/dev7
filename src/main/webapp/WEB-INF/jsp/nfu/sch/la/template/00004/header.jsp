<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
			
			<div class="area_header"> 
				<!-- 헤더 -->
				<header>
					<h1><a href="/${ctx }/main.do"><img src="/images/sch/template/00004/common/logo.png" alt="경남초등학교"></a></h1>
					<%--
					<div class="box_search_0">
                    	<form name="siteSearchForm" method="get">
                        	<label for="topSearch_1" class="hid">검색</label>
                            <input type="text" placeholder="검색어를 입력해주세요" id="topSearch_1" name="keyword" title="검색">
                            <button><span>검색</span></button>
                        </form>
					</div>
					 --%> 
					<!-- 로그인체크 -->
					<c:set var="loginInfo" value="${ssId }_SSmberInfo_${ctx }" />
                    <c:set var="appleInfo" value="${ssId }_SSmberInfo_apple" />
                    <!-- /로그인체크 --> 
					<div class="top_menu">
						<ul>
							<li><a href="/${ctx }/main.do">홈</a></li>
                            <c:if test="${empty sessionScope[loginInfo]}">
							<li><a href="/${ctx}/lo/login/loginPage.do" title="로그인">로그인</a></li>
                           	<li><a href="/${ctx }/sb/sbscrb/insertSbscrbInfo01.do" title="회원가입">회원가입</a></li>
                            </c:if>
                            <c:if test="${!empty sessionScope[loginInfo]}">
                            
                            	<li><a href="/${ctx}/lo/login/logout.do" title="로그아웃">로그아웃</a></li>
                           		<li><a href="/${ctx }/sb/sbscrb/selectSbscrbInfo.do" title="마이페이지">마이페이지</a></li>
                           	
                           		<%-- <c:if test="${sessionScope[loginInfo].loginResult eq 'NM'}">	
                           			<li><a href="#" title="가입신청">가입신청</a></li>
                           		</c:if> --%>
                           	
                            	<c:if test="${!empty sessionScope[appleInfo]}">
                            		<li><a href="/apple/main.do" target="_blank" title="관리자시스템">관리자시스템</a></li>	
                            	</c:if>
                            	
                            </c:if>
							<li><a href="#">사이트맵</a></li>
						</ul>
					</div>
					<div id="web"> 
						<!-- 웹 gnb -->
						<!--START-->
						<!--END-->
						<!-- 웹 gnb --> 
					</div>
				</header>
				<!-- 헤더--> 
			</div>
			<!-- //web --> 
			<!-- tablet, moblie -->
			<div id="tablet">
				<div id="mNavi">
					<div id="mtitle"><a href="javascript:">메뉴닫기</a></div>
					<nav id="mgnb">
						<div class="snb">
							<ul>
								<li><a href="/${ctx }/main.do">홈</a></li>
	                            <c:if test="${empty sessionScope[loginInfo]}">
								<li><a href="/${ctx}/lo/login/loginPage.do" title="로그인">로그인</a></li>
                            	<li><a href="/${ctx }/sb/sbscrb/insertSbscrbInfo01.do" title="회원가입">회원가입</a></li>
	                            </c:if>
	                            <c:if test="${!empty sessionScope[loginInfo]}">
	                            <li><a href="/${ctx}/lo/login/logout.do" title="로그아웃">로그아웃</a></li>
                            	<li><a href="/${ctx }/sb/sbscrb/selectSbscrbInfo.do" title="마이페이지">마이페이지</a></li>
	                            <c:if test="${!empty sessionScope[appleInfo]}">
	                            <li><a href="/apple/main.do" target="_blank" title="관리자시스템">관리자시스템</a></li>	
	                            </c:if>
	                            </c:if>
								<li><a href="#">사이트맵</a></li>
							</ul>
						</div>
						<!--M_START-->
						<!--M_END-->
					</nav>
				</div>
				<div id="tabletHeader">
					<div id="tabletLogo"><a href="/${ctx }/main.do"><img src="/images/sch/template/00004/common/logo.gif" alt="경북중학교"></a></div>
				</div>
                <div id="tabletGnb">
                    <div id="menuOpen"><a href="javascript:"><img src="/images/sch/template/00004/common/btn_menu_t.png" alt="메뉴열기"></a></div>
                </div>
				<%-- 태블릿 검색 -->
				<div id="tabletSearch">
					<div id="searchOpen"><a href="#"><img src="/images/sch/template/00004/common/btn_search_t.png" alt="검색열기"></a></div>
				</div>
				<div id="mSearch">
					<form name="searchFrm" id="searchFrm" method="POST">
                    	<div class="con">
                        	<p>
                            	<input type="text" id="searchText" name="searchText" class="inputText" title="통합 검색어">
                                <button type="button" class="btnSearch" id="searchTextBtn"><span>검색</span></button>
                            </p>
                            <button type="button" class="btnSearchClose"><span>통합검색 닫기</span></button>
                        </div>
                    </form>	
				</div>
                <!-- 태블릿 검색 --%>
			</div>

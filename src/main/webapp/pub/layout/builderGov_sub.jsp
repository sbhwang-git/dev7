<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="sysID" value="ysedu" />
<c:set var="serviceTarget" value="goverment" />
<c:set var="templateType" value="G01" />
<c:set var="layoutType" value="sub" />

<!doctype html>
<html lang="ko">
<c:import url="/pub/layout/metaTag.jsp">
	<c:param name="sysID" value="${sysID}" />
	<c:param name="serviceTarget" value="${serviceTarget}" />
	<c:param name="templateType" value="${templateType}" />
	<c:param name="layoutType" value="${layoutType}" />
</c:import>

<body>

	<div id="header-top">
		<div class="container">
			<!-- 배너 -->
			<p class="gov-info"><img src="/static/image/common/eg_logo.png" alt="eg(전자정부)" />이 누리집은 대한민국 공식 전자정부 누리집입니다.</p>

			<!-- 구글 번역 -->
			<div id="google_translate_elementA">
				<div id="google_translate_element">
					<div class="skiptranslate goog-te-gadget" dir="ltr">
						<div id=":0.targetLanguage" class="goog-te-gadget-simple" style="white-space: nowrap">
							<img src="https://www.google.com/images/cleardot.gif" class="goog-te-gadget-icon" alt="" style="background-image: url('https://translate.googleapis.com/translate_static/img/te_ctrl3.gif'); background-position: -65px 0px;"/>
							<span style="vertical-align: middle">
								<a aria-haspopup="true" class="VIpgJd-ZVi9od-xl07Ob-lTBxed" href="#">
									<span>언어 선택</span>
									<img src="https://www.google.com/images/cleardot.gif" alt="" width="1" height="1"/>
									<span style="border-left: 1px solid rgb(187, 187, 187)"></span>
									<img src="https://www.google.com/images/cleardot.gif" alt="" width="1" height="1"/>
									<span aria-hidden="true" style="color: rgb(118, 118, 118)">▼</span>
								</a>
							</span>
						</div>
					</div>
				</div>
				<div id="langs">
					<span class="lang_atte" style="display: none">다국어 번역 서비스는 구글 웹사이트 번역 기능을 이용하므로 오역이 있을 수 있습니다.</span>
					<span class="lang">
						<img src="/images/00_common/con_com/ico_lang.png" alt="번역서비스"/>
						<select name="transSel" class="transSel notranslate" title="번역 언어를 선택해주세요">
							<option value="한국어" data="0">한국어</option>
							<option value="영어" data="4">영어(English)</option>
							<option value="베트남어" data="3">베트남어(Tiếng Việt)</option>
							<option value="중국어" data="6">중국어(中文)</option>
							<option value="필리핀어" data="8">필리핀어(Filipino)</option>
							<option value="일본어" data="5">일본어(日本語)</option>
							<option value="러시아어" data="1">러시아어(Русский)</option>
							<option value="태국어" data="7">태국어(แบบไทย)</option>
							<option value="몽골어" data="2">몽골어(Монгол)</option>
						</select>
					</span>
				</div>
			</div>
		</div>
	</div>

	<!-- PC -->
	<header class="forGoverment forPC">
		<div class="header-top">
			<div class="container">
				<!-- [★ 개발 필요] {기관 이름} 입력  -->
				<h1 class="header-top-logo"><img src="/static/image/common/logo.png" alt="{기관 이름} 로고" /></h1>
				<form class="header-top-search">
					<input type="text" name="query" aria-label="검색어 입력" placeholder="검색어를 입력하세요" />
					<button type="submit" aria-label="검색"><i class="xi-search" aria-hidden="true"></i></button>
				</form>
				<div class="header-top-util">
					<ul>
						<li><a href="">홈</a></li>
						<li><a href="">로그인</a></li>
						<li><a href="">회원가입</a></li>
					</ul>
				</div>
			</div>
		</div>
		<nav class="header-bottom">
			<div class="container">
        <!-- 메뉴 타입 : oneDown || fullDown || oneFullDown -->
				<div class="header-bottom-menu oneFullDown">
          <!-- [★ 개발 필요] 메뉴 구조 -->
					<ul class="depth-01">
						<li>
							<a href=""><span>학교소개</span></a>
							<div class="depth-02-wrap">
								<ul class="depth-02">
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li><a href=""><span>2차 메뉴</span></a></li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li><a href=""><span>2차 메뉴</span></a></li>
									<li><a href="" target="_blank"><span>2차 메뉴</span></a></li>
								</ul>
							</div>
						</li>
						<li>
							<a href=""><span>교육마당</span></a>
							<div class="depth-02-wrap">
								<ul class="depth-02">
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li><a href=""><span>2차 메뉴</span></a></li>
									<li><a href=""><span>2차 메뉴</span></a></li>
									<li><a href="" target="_blank"><span>2차 메뉴</span></a></li>
								</ul>
							</div>
						</li>
						<li>
							<a href=""><span>알림마당</span></a>
							<div class="depth-02-wrap">
								<ul class="depth-02">
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li><a href=""><span>2차 메뉴</span></a></li>
									<li><a href=""><span>2차 메뉴</span></a></li>
									<li><a href="" target="_blank"><span>2차 메뉴</span></a></li>
								</ul>
							</div>
						</li>
						<li>
							<a href=""><span>교사마당</span></a>
							<div class="depth-02-wrap">
								<ul class="depth-02">
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li><a href=""><span>2차 메뉴</span></a></li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li><a href=""><span>2차 메뉴</span></a></li>
									<li><a href=""><span>2차 메뉴</span></a></li>
									<li><a href="" target="_blank"><span>2차 메뉴</span></a></li>
									<li><a href=""><span>2차 메뉴</span></a></li>
								</ul>
							</div>
						</li>
						<li>
							<a href=""><span>학부모마당</span></a>
							<div class="depth-02-wrap">
								<ul class="depth-02">
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li><a href=""><span>2차 메뉴</span></a></li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li><a href=""><span>2차 메뉴</span></a></li>
									<li><a href="" target="_blank"><span>2차 메뉴</span></a></li>
									<li><a href=""><span>2차 메뉴</span></a></li>
								</ul>
							</div>
						</li>
						<li>
							<a href=""><span>정보공개자료실</span></a>
							<div class="depth-02-wrap">
								<ul class="depth-02">
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li><a href=""><span>2차 메뉴</span></a></li>
									<li><a href="" target="_blank"><span>2차 메뉴</span></a></li>
								</ul>
							</div>
						</li>
						<li>
							<a href=""><span>포토갤러리</span></a>
							<div class="depth-02-wrap">
								<ul class="depth-02">
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li><a href=""><span>2차 메뉴</span></a></li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li><a href=""><span>2차 메뉴</span></a></li>
									<li><a href="" target="_blank"><span>2차 메뉴</span></a></li>
									<li><a href=""><span>2차 메뉴</span></a></li>
								</ul>
							</div>
						</li>
						<li>
							<a href=""><span>자유게시판</span></a>
							<div class="depth-02-wrap">
								<ul class="depth-02">
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li>
										<a href=""><span>2차 메뉴</span></a>
										<ul class="depth-03">
											<li><a href=""><span>3차 메뉴</span></a></li>
											<li><a href="" target="_blank"><span>3차 메뉴</span></a></li>
										</ul>
									</li>
									<li><a href=""><span>2차 메뉴</span></a></li>
									<li><a href=""><span>2차 메뉴</span></a></li>
									<li><a href="" target="_blank"><span>2차 메뉴</span></a></li>
								</ul>
							</div>
						</li>
					</ul>
          <!-- // [★ 개발 필요] 메뉴 구조 -->
				</div>
				<button type="button" class="btn-fullMenu-open"><i class="ri-menu-2-line" aria-hidden="true"></i><span>전체메뉴</span></button>
			</div>
		</nav>
	</header>

	<!-- Responsive -->
	<header class="forGoverment forResp">
		<div class="container">
			<h1 class="header-logo">
				<!-- [★ 개발 필요] {기관 이름} 입력  -->
				<a href=""><img src="/static/image/common/logo.png" alt="{기관 이름} 로고" /></a>
			</h1>
			<div class="header-util">
				<button type="button" class="btn-search" aria-label="검색창 열기"><i class="ri-search-line" aria-hidden="true"></i></button>
				<button type="button" class="btn-menu" aria-label="메뉴 열기"><i class="ri-menu-2-fill" aria-hidden="true"></i></button>
			</div>
		</div>
	</header>

  <!-- FullMenu -->
  <div id="fullMenu">
    <div class="container">
      <div class="fullMenu-title">
        <h2>전체 메뉴</h2>
        <button type="button" class="btn-fullMenu-close"><i class="xi-close" aria-hidden="true"></i><span>전체 메뉴 닫기</span></button>
      </div>
      <div class="fullMenu-content"></div>
    </div>
  </div>

  <!-- MobileMenu -->
  <div id="mobileMenu">
		<div class="mobileMenu-title">
			<h1 class="header-logo">
				<!-- [★ 개발 필요] {기관 이름} 입력  -->
				<a href=""><img src="/static/image/common/logo.png" alt="{기관 이름} 로고" /></a>
			</h1>
			<button type="button" class="btn-menu-close" aria-label="메뉴 닫기"><i class="xi-close" aria-hidden="true"></i></button>
		</div>
    <div class="mobileMenu-util"></div>
    <div class="mobileMenu-content"></div>
  </div>

	<!-- MobileSearch -->
	 <div id="mobileSearch">
		<div class="container">
			<div class="input-wrap">
				<input type="text" name="" aria-label="검색어 입력" placeholder="검색어를 입력하세요." />
				<button type="submit" aria-label="검색"><i class="ri-search-line" aria-hidden="true"></i></button>
			</div>
			<button type="button" class="btn-close" aria-label="검색창 닫기"><i class="xi-close" aria-hidden="true"></i></button>
		</div>
	 </div>

	<!-- 메뉴 및 검색 영역 상호작용 시 활성화되는 영역 -->
	<div id="overlayed-black" aria-hidden="true"></div>

  <script>
		const port = window.location.port;
		const backendUrl = window.location.protocol + "//" 
	    + window.location.hostname 
	    + ((port === "" || port === "80" || port === "443") ? "" : ":" + port);
	
		window.sysId = '${returnSysId}';
		window.backendUrl = backendUrl;
	
		var type = "${type}";

    if (type) {
      window.location.hash = "/" + type;
    }
  </script>

	<div id="sub_container_wrap">
		<!-- 비주얼 -->
		<div class="sub_visual">
			<img src="/static/image/sub/visual_sample.png" alt="비주얼 이미지">
		</div>
		<!-- // 비주얼 -->

		<div class="sub_content_wrap">
			<aside id="menu">
				<h1>타이틀</h1>
				<nav>
					<ul class="lnb">
						<li><a href=""><span>1차 메뉴</span></a></li>
						<li><a href=""><span>1차 메뉴</span></a></li>
						<!-- 현재 메뉴의 li에 on 클래스 추가 -->
						<!-- subLnb -->
						<li class="row on">
							<a href=""><span>1차 메뉴</span></a>
							<ul class="subLnb">
								<!-- 현재 메뉴의 li에 on 클래스 추가 -->
								<li class="on"><a href=""><span>2차 메뉴</span></a></li>
								<li><a href=""><span>2차 메뉴</span></a></li>
								<li><a href=""><span>2차 메뉴</span></a></li>
								<li><a href=""><span>2차 메뉴</span></a></li>
							</ul>
						</li>
						<!-- subLnb가 있는 li에 row 클래스 추가 -->
						<li class="row">
							<a href=""><span>1차 메뉴</span></a>
							<ul class="subLnb">
								<li><a href=""><span>2차 메뉴</span></a></li>
								<li><a href=""><span>2차 메뉴</span></a></li>
								<li><a href=""><span>2차 메뉴</span></a></li>
								<li><a href=""><span>2차 메뉴</span></a></li>
							</ul>
						</li>
						<li><a href=""><span>1차 메뉴</span></a></li>
						<li><a href=""><span>1차 메뉴</span></a></li>
						<li><a href=""><span>1차 메뉴</span></a></li>
					</ul>
				</nav>
			</aside>
			<div id="sub_container">
				<a href="#none" name="sub_container" title="본문으로 바로가기" class="hid" tabindex="-1"></a>
				<section id="sub_content">
					<div class="title_area">
						<div class="location"> 
							<a href="" class="home">
								<img src="/images/web/common/sub/ico_home.png" alt="홈">
							</a>
							<span>1차 메뉴</span>
							<span>2차 메뉴</span>
							<strong>3차 메뉴</strong>
						</div>
						<h1 class="pageTitle">타이틀</h1>
						<div class="snsBox">
							<button type="button" class="btnPrint" title="인쇄 새창 열림"><span>인쇄</span></button>
							<button type="button" class="btnShare" title="공유하기"><span>공유</span></button>
							<div class="sns_more">
								<button type="button" class="btnFbook" title="페이스북 공유 새창 열림"><span>페이스북</span></button>
								<button type="button" class="btnTwt" title="트위터 공유 새창 열림"><span>트위터</span></button>
								<button type="button" class="btnKkot" title="카카오스토리 공유 새창 열림"><span>카카오스토리</span></button>
								<button type="button" class="btnBand" title="네이버밴드 공유 새창 열림"><span>네이버밴드</span></button>
								<button type="button" class="snsClose" title="공유닫기"><span>공유닫기</span></button>
							</div>
						</div>
					</div>
					<div class="subCntBody clearfix">
						<%@ include file="./builderGov_subContent.jsp" %>
					</div>
					<div id="charge-satisfy">
						<div class="charge-wr">
							<div class="manager-wr">
								<dl class="manager-list">
									<dt>담당부서</dt>
									<dd>담당부서</dd>
								</dl>
								<dl class="manager-list">
									<dt>담당업무</dt>
									<dd>담당업무</dd>
								</dl>
								<dl class="manager-list">
									<dt>연락처</dt>
									<dd>000-000-0000</dd>
								</dl>
							</div>
						</div>
					</div>
				</section>
			</div>
		</div>
	</div>

	<footer class="forGoverment">
		<div class="footer-banner">
			<div class="container">
				<div class="footer-banner-title">
					<p class="title">배너모음</p>
					<div class="control">
						<button type="button" class="prev" aria-label="이전 슬라이드 보기"><i class="xi-angle-left-min" aria-hidden="true"></i></button>
						<button type="button" class="pause" aria-label="일시정지"><i class="xi-pause" aria-hidden="true"></i></button>
						<button type="button" class="next" aria-label="다음 슬라이드 보기"><i class="xi-angle-right-min" aria-hidden="true"></i></button>
						<button type="button" class="allView" aria-label="전체 슬라이드 보기"><i class="xi-plus-min" aria-hidden="true"></i></button>
					</div>
				</div>
				<div class="footer-banner-content">
					<div><a href=""><img src="/static/image/common/footer_banner_01.png" alt="교육부 로고" /></a></div>
					<div><a href=""><img src="/static/image/common/footer_banner_02.png" alt="지방교육재정알리미 로고" /></a></div>
					<div><a href=""><img src="/static/image/common/footer_banner_03.png" alt="국민권익위원회가 운영하는 청렴포털 부패공익신고 로고" /></a></div>
					<div><a href=""><img src="/static/image/common/footer_banner_04.png" alt="찾기쉬운 생활법령정보 로고" /></a></div>
					<div><a href=""><img src="/static/image/common/footer_banner_05.png" alt="국가인권위원회 로고" /></a></div>
					<div><a href=""><img src="/static/image/common/footer_banner_06.png" alt="안전신문고 로고" /></a></div>
					<div><a href=""><img src="/static/image/common/footer_banner_01.png" alt="교육부 로고" /></a></div>
					<div><a href=""><img src="/static/image/common/footer_banner_02.png" alt="지방교육재정알리미 로고" /></a></div>
					<div><a href=""><img src="/static/image/common/footer_banner_03.png" alt="국민권익위원회가 운영하는 청렴포털 부패공익신고 로고" /></a></div>
					<div><a href=""><img src="/static/image/common/footer_banner_04.png" alt="찾기쉬운 생활법령정보 로고" /></a></div>
					<div><a href=""><img src="/static/image/common/footer_banner_05.png" alt="국가인권위원회 로고" /></a></div>
					<div><a href=""><img src="/static/image/common/footer_banner_06.png" alt="안전신문고 로고" /></a></div>
				</div>
			</div>
		</div>
		<div class="footer-bottom">
			<div class="container">
				<div class="footer-family-group">
					<dl>
						<dt>
							<button type="button">
								<span>시도교육청</span>
								<i class="ri-arrow-up-s-line" aria-hidden="true"></i>
							</button>
						</dt>
						<dd>
							<ul class="depth-01">
								<li>
									<a href="">하위 메뉴 없는 기관</a>
								</li>
								<li>
									<a href="">하위 메뉴 있는 기관</a>
									<ul class="depth-02">
										<li><a href="">하위 기관</a></li>
										<li><a href="">하위 기관</a></li>
										<li><a href="">하위 기관</a></li>
										<li><a href="">하위 기관</a></li>
									</ul>
								</li>
								<li>
									<a href="">하위 메뉴 없는 기관</a>
								</li>
								<li>
									<a href="">하위 메뉴 없는 기관</a>
								</li>
							</ul>
						</dd>
					</dl>
					<dl>
						<dt>
							<button type="button">
								<span>교육지원청</span>
								<i class="ri-arrow-up-s-line" aria-hidden="true"></i>
							</button>
						</dt>
						<dd>
							<ul class="depth-01">
								<li>
									<a href="">하위 메뉴 없는 기관</a>
								</li>
							</ul>
						</dd>
					</dl>
					<dl>
						<dt>
							<button type="button">
								<span>직속/소속기관</span>
								<i class="ri-arrow-up-s-line" aria-hidden="true"></i>
							</button>
						</dt>
						<dd>
							<ul class="depth-01">
								<li>
									<a href="">하위 메뉴 없는 기관</a>
								</li>
							</ul>
						</dd>
					</dl>
					<dl>
						<dt>
							<button type="button">
								<span>관련누리집</span>
								<i class="ri-arrow-up-s-line" aria-hidden="true"></i>
							</button>
						</dt>
						<dd>
							<ul class="depth-01">
								<li>
									<a href="">하위 메뉴 없는 기관</a>
								</li>
							</ul>
						</dd>
					</dl>
					<dl>
						<dt>
							<button type="button">
								<span>부서별 자료실</span>
								<i class="ri-arrow-up-s-line" aria-hidden="true"></i>
							</button>
						</dt>
						<dd>
							<ul class="depth-01">
								<li>
									<a href="">하위 메뉴 없는 기관</a>
								</li>
							</ul>
						</dd>
					</dl>
				</div>
				<div class="footer-link">
					<ul>
						<li><a href=""><strong>개인정보처리방침</strong></a></li>
						<li><a href="">저작권보호정책</a></li>
						<li><a href="">이용약관</a></li>
						<li><a href="">이메일주소무단수집거부</a></li>
						<li><a href="">영상정보처리기기운영방침</a></li>
					</ul>
				</div>
				<div class="footer-info">
					<div class="footer-info-left-group">
						<p class="footer-info-address">해당 영역은 주소가 들어가는 영역입니다. 주소를 넣어주세요.</p>
						<div class="footer-info-group">
							<ul>
								<li>TEL : 123-456-7890</li>
								<li>FAX : 123-456-7890</li>
								<li>E-Mail : klic@school.kr</li>
							</ul>
						</div>
						<p class="footer-info-copyright">Copyright 사이트명. All Right Reversed.</p>
						<button type="button" id="pc-btn" class="switch-btn">
							<span class="icon-wrap"><i class="ri-computer-line"></i></span>
							<span class="text-wrap">PC 버전 보기 <i class="ri-arrow-right-s-line" aria-hidden="true"></i></span>
						</button>
						<button type="button" id="mobile-btn" class="switch-btn">
							<span class="icon-wrap"><i class="ri-smartphone-line" aria-hidden="true"></i></span>
							<span class="text-wrap">모바일 버전 보기 <i class="ri-arrow-right-s-line" aria-hidden="true"></i></span>
						</button>
						<c:if test="${sysID eq 'ebook'}">
							<!-- 경남교육디지털자료관일 경우 -->
							<a href="" class="footer-qr" target="_blank">
								<img src="/static/image/common/ebook_footer_qr.png" alt="경남교육디지털자료관 QR 코드">
								<div class="text-wrap">
									<p class="title">PC/모바일웹</p>
									<p class="link"><span>바로가기</span><img src="/static/image/common/ebook_footer_arrow.png" alt="" aria-hidden="true"></p>
								</div>
							</a>
						</c:if>
					</div>
					<button type="button" class="footer-info-top" aria-label="최상단 이동하기"><i class="xi-arrow-top" aria-hidden="true"></i></button>
				</div>
			</div>
		</div>
	</footer>

	<!-- footerBannerModal -->
	<div id="footerBannerModal">
		<div class="footerBannerModal-container">
			<div class="footerBannerModal-title">
				<p class="title">배너 전체 보기</p>
				<button type="button" class="btn-close" aria-label="배너 전체 보기 닫기"><i class="ri-close-line" aria-hidden="true"></i></button>
			</div>
			<div class="footerBannerModal-content">
				<a href=""><img src="/static/image/common/footer_banner_01.png" alt="교육부 로고" /></a>
				<a href=""><img src="/static/image/common/footer_banner_02.png" alt="지방교육재정알리미 로고" /></a>
				<a href=""><img src="/static/image/common/footer_banner_03.png" alt="국민권익위원회가 운영하는 청렴포털 부패공익신고 로고" /></a>
				<a href=""><img src="/static/image/common/footer_banner_04.png" alt="찾기쉬운 생활법령정보 로고" /></a>
				<a href=""><img src="/static/image/common/footer_banner_05.png" alt="국가인권위원회 로고" /></a>
				<a href=""><img src="/static/image/common/footer_banner_06.png" alt="안전신문고 로고" /></a>
				<a href=""><img src="/static/image/common/footer_banner_01.png" alt="교육부 로고" /></a>
				<a href=""><img src="/static/image/common/footer_banner_02.png" alt="지방교육재정알리미 로고" /></a>
				<a href=""><img src="/static/image/common/footer_banner_03.png" alt="국민권익위원회가 운영하는 청렴포털 부패공익신고 로고" /></a>
				<a href=""><img src="/static/image/common/footer_banner_04.png" alt="찾기쉬운 생활법령정보 로고" /></a>
				<a href=""><img src="/static/image/common/footer_banner_05.png" alt="국가인권위원회 로고" /></a>
				<a href=""><img src="/static/image/common/footer_banner_06.png" alt="안전신문고 로고" /></a>
			</div>
		</div>
	</div>

</body>

</html>

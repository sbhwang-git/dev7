<%@page import="ch.qos.logback.core.recovery.ResilientSyslogOutputStream"%>
<%@page import="egovframework.nfu.utlsch.CommonGlobals"%>
<%@page import="egovframework.nfu.utlsch.SystemSchSessionInfo"%>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.Objects"%>
<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%
	Map SSsysInfo = null;
	String tmplatId = "";
	
	//시스템정보획득
	String urlStatus = AddonUtil.nvlEmpty((String)request.getAttribute("javax.servlet.forward.request_uri"));
	String[] reqUrlStatus = AddonUtil.GetStringEleFromString(urlStatus, "/");
	String reqSysId = (String)AddonUtil.nvlEmpty(reqUrlStatus[1],"");
	if(!reqSysId.equals("")){
		SSsysInfo = (Map)SystemSchSessionInfo.getSystemInfo(reqSysId);
		if(SSsysInfo == null){
			String ssId = AddonUtil.nvlEmpty((String)session.getAttribute("ssId"));
			if(!ssId.equals("")){
				SSsysInfo = (Map)session.getAttribute(ssId+"_SSsysInfo_"+reqSysId);
			}
		}else{
			tmplatId = AddonUtil.nvlEmpty(""+SSsysInfo.get("tmplatId"));
		}
	}
	
	if(SSsysInfo != null){
		request.setAttribute("webUseAt", Objects.toString(SSsysInfo.get("webUseAt"), "N"));
		request.setAttribute("translateAt", Objects.toString(SSsysInfo.get("translateAt"), "N"));
		request.setAttribute("translateSe", Objects.toString(SSsysInfo.get("translateSe"), ""));
	}
%>

<%-- 메뉴 숨김예외처리 --%>
<c:if test="${ctx eq 'help' && superAuth eq 'N'}">
<style>
[data-id="507096"],[data-id="507399"]  {
    display:none;
}
</style>
</c:if>
<script src="/js/sch/web/common/common.js"></script>
<script src="/js/sch/web/common/common_search.js"></script>
<%-- 통합로그인 도메인세션유지기능 미사용으로 주석 
<%if(!reqSysId.equals("apple")){%>
<script>
if(bnSessionStorageUse()){
	var r_loginTy = getSessionStorageItm("loginTy");
	var r_domnInfo = getSessionStorageItm("domnInfo");
	var r_sysIdInfo = getSessionStorageItm("sysIdInfo");
	if(r_loginTy == "sessionStorageUse_logout"){
		if(r_domnInfo != "" && r_sysIdInfo != ""){
			setSessionStorageItm("domnInfo","");
			setSessionStorageItm("sysIdInfo","");
			setSessionStorageItm("loginTy","");
			setInterval(function(){ location.href = r_domnInfo+"/"+r_sysIdInfo+"/main.do"; }, 1000);
		}
	}else if(r_loginTy == "sessionStorageUse_login"){
		if(r_domnInfo != "" && r_sysIdInfo != ""){
			setSessionStorageItm("domnInfo","");
			setSessionStorageItm("sysIdInfo","");
			setSessionStorageItm("loginTy","");
		}
	}
}else{
	${sso_logout_info}
	${sso_login_info}
}
</script>
<%}%>
--%>
<script type="text/javascript" src="/js/sch/common.js"></script>


<link href="/css/sch/web/common/common_header.css" rel="stylesheet">
<link href="/css/sch/web/common/common_footer.css" rel="stylesheet">
<link href="/css/sch/web/common/common_style.css" rel="stylesheet">
<link href="/css/sch/com/jquery/jquery-ui.min.css" rel="stylesheet" />
<link href="/css/sch/web/common/schl_con_common.css" rel="stylesheet">

<c:if test="${ tmplatId eq 00123 }">
<style>
.drawSchedule039 .date_view .next{background: url(/images/sch/web/${ctx}/main/039_btn_next.png) no-repeat;}
.drawSchedule039 .date_view .pre{background: url(/images/sch/web/${ctx}/main/039_btn_prev.png) no-repeat;}
}
</style>
</c:if>


<c:if test="${tmplatId eq 00124}">
<style>
.pop040 .pop_img li{margin:13px auto !important; width:235px;}
</style>
</c:if>

<c:if test="${ tmplatId eq 00154 }">
<style>
.pop006 {overflow:hidden;}
.pop006 .pop_img li {padding-bottom:25px;height:150px; margin:0 auto; display:block;}
</style>
</c:if>

<c:if test="${ tmplatId eq 00164 }">
<style>
.pop029 .pop_img {margin:0;}
.pop029 .pop_img li img {position:relative;}
.pop029 {overflow:hidden;}
</style>
</c:if>

<c:if test="${ tmplatId eq 00114 }">
<style>
.pop020 {overflow:hidden;}
.pop020 .pop_img li {width: 235px; height: 160px; margin:0 12px; display: block;}
</style>
</c:if>

<c:if test="${ tmplatId eq 00164 }">
<style>
.pop029 {overflow:hidden;}
.pop029 .pop_img li img {position:relative;}
.pop029 .pop_img {margin:0;}
</style>
</c:if>

<c:if test="${ tmplatId eq 00119 }">
<style>
.pop030 {overflow:hidden;}
.pop030 .pop_img li img {position:relative;}

</style>
</c:if>

<c:if test="${ tmplatId eq 00131 }">
<style>
.pop053  {overflow:hidden;}
.pop053 .pop_img li{display:block;}
</style>
</c:if>

<c:if test="${ tmplatId eq 00113 }">
<style>
.pop016  {overflow:hidden;}
.pop016 .pop_img li img{position: relative;}
</style>
</c:if>

<c:if test="${tmplatId eq 00340 || tmplatId eq 00341 || tmplatId eq 00342 || tmplatId eq 00343 || tmplatId eq 00344 || tmplatId eq 00345 || tmplatId eq 00346 || tmplatId eq 00347 ||  tmplatId eq 00348 ||  tmplatId eq 00349}">
<style> 
.footer_link li.point a{color:#fff !important;} 
</style> 
</c:if>




<%--
	header에 iframe 및 input 태그 존재로 웹접근성 error. commonIncBody1.jsp로 이동
	
	<iframe name="filterCheckIframe" id="filterCheckIframe" title="필터체크용아이프레임" style="display:none;width:0px;height:0px;"></iframe>
	<!-- 03.제한체크 결과저장값추가   -->
	<input id="filterCheck1"  type="hidden" value="ready"/>
	<input id="filterCheck2" type="hidden" value="ready"/>
	<input id="filterCheck3" type="hidden" value="ready"/>
	<input id="filterCheck4" type="hidden" value="ready"/>
	<input id="filterCheck5" type="hidden" value="ready"/>
--%>

<!-- 영상정보처리 지침-->
<!-- 흰색 -->
<c:if test="${ctx eq 'dongwon-hs'}">
<style>
.footer_link li.point a{color:white !important;}
</style>
</c:if>


<c:if test="${ctx eq 'chungmugong-p'}">
<style>
.footer_link li.point1 a{font-size:15px;} 
</style>
</c:if>
<!-- 빨강색 -->
<c:if test="${ctx eq 'yssingi-p' || ctx eq  'gamcheon-p' || ctx eq  'bongmyong-p' || ctx eq  'gssamsan-p' || ctx eq  'naeseo-p' || ctx eq  'guksan-p' || ctx eq  'gimhaeyeo-m' || ctx eq  'masanja-m' || ctx eq  'gjgohyeon-m' || ctx eq  'samseong-m' || ctx eq  'gwangryeo-p'|| ctx eq 'dosan-m'}">
<style>
.footer_link li.point1 a{color: red !important; font-size: 14px;} 
</style>
</c:if>
<c:if test="${ctx eq 'dongwon-hs'}">
<style>
.footer_link li.point1 a{color: red !important;} 
</style>
</c:if>

<!-- 노란색 -->
<c:if test="${ctx eq 'changnyeong-m' || ctx eq 'khanil-h' || ctx eq 'sancheong-m'}">
<style>
.footer_link li.point1 a{color: yellow !important; font-size: 14px;} 
</style>
</c:if>

<!-- 주황색 -->
<c:if test="${ctx eq 'gahoe-p' || ctx eq 'jangbok-p'  || ctx eq 'gjsangdong-p' ||ctx eq 'cdws-m'||ctx eq 'hapcheon-m' }">
<style>
.footer_link li.point1 a{color: orange !important;} 
</style>
</c:if>

<!--초록색 -->
<c:if test="${ctx eq 'daeji-p' }">
<style>
.footer_link li.point1 a{color: green !important; font-size: 14px;} 
</style>
</c:if>

<!--파랑 -->
<c:if test="${ctx eq 'saengbiryang-p' }">
<style>
.footer_link li.point1 a{color: blue !important;} 
</style>
</c:if>
<c:if test="${ctx eq 'chungryol-h' }">
<style>
.footer_link li.point1 a{color: #001fcc !important; font-weight:900 !important;} 
</style>
</c:if>


<!--흰색 -->
<c:if test="${ctx eq 'milgo-h' || ctx eq 'miribeol-m'}">
<style>
.footer_link li.point1 a{color: white !important;} 
</style>
</c:if>
<!-- 전체 흰색 -->
<c:if test="${ctx eq 'khanil-h' }">
<style>
.footer_link li.point a{color: white !important; font-weight:900 !important;}  
</style>
</c:if>

<!--갈색 -->
<c:if test="${ctx eq 'goseongdong-m' }">
<style>
.footer_link li.point1 a{color:brown !important; font-size: 14px;} 
</style>
</c:if>

<!-- 이메일주소무단수집거부 -->

<!--파란색 -->
<c:if test="${ctx eq 'inpyong-p' }">
<style>
.footer_link li.point2 a{color:#405dfd !important; font-size: 14px;} 
</style>
</c:if>

<c:if test="${ctx eq 'jinjubs-p' }">
<style>
#sitemapBox17{height:800px !important; }
</style>
</c:if>


<!-- <script type="text/javascript" src="/js/sch/jquery.tm.horizon.js"></script> -->
<c:set var="loginInfo" value="${ssId }_SSmberInfo_Common" />
<c:set var="appleInfo" value="${ssId }_SSmberInfo_apple_sch" />
<%-- 템플릿관련 공통  css --%>
<%	
	// 251204 page_view.css와 templateId_common2.css가 없는 소스들이 존재하여 실제 파일이 있을 경우에는 추가될 수 있도록 수정
	final String schFileRoot = CommonGlobals.getProperty("Globals.schFileRoot") + "/webapp";
	final String tTmplatId = String.valueOf(request.getAttribute("tmplatId"));
	final String tCtx = String.valueOf(request.getAttribute("ctx"));
	
	final String schlPageViewCssPath = "/css/sch/schl/" + tCtx + "/page_view.css";
	final String webPageViewCssPath = "/css/sch/web/" + tCtx + "/page_view.css";
	final String templateCommon2CssPath = "/css/sch/web/common/template/" + tTmplatId + "/" + tTmplatId + "_common2.css";
	
	String schlPageViewCssLinkEl = "<link href=\"" + schlPageViewCssPath + "\" rel=\"stylesheet\"/>";
	if(!new java.io.File(schFileRoot + schlPageViewCssPath).exists()) schlPageViewCssLinkEl = "<!-- " + schlPageViewCssLinkEl + " -->";
	
	String webPageViewCssEl = "<link href=\"" + webPageViewCssPath + "\" rel=\"stylesheet\"/>";
	if(!new java.io.File(schFileRoot + webPageViewCssPath).exists())webPageViewCssEl = "<!-- " + webPageViewCssEl + " -->";
	
	String templateCommon2CssEl = "<link href=\"" + templateCommon2CssPath + "\" rel=\"stylesheet\"/>";
	if(!new java.io.File(schFileRoot + templateCommon2CssPath).exists()) templateCommon2CssEl = "<!-- " + templateCommon2CssEl + " -->";
	
	request.setAttribute("schlPageViewCssLinkEl", schlPageViewCssLinkEl);
	request.setAttribute("webPageViewCssEl", webPageViewCssEl);
	request.setAttribute("templateCommon2CssEl", templateCommon2CssEl);
	
	// 260205 추가
	final String memInfo_apple = String.valueOf(request.getAttribute("memInfo_apple"));
	String loginCssLinkEl = "";
	String logoutCssLinkEl = "";
	String commonCssLinkEl = "";
	if(tTmplatId != null && tTmplatId.matches("\\d+")){
		int val = Integer.parseInt(tTmplatId.trim());
		if (val > 100 && val < 401) {
			if(memInfo_apple != null){
				final String loginCssPath = "/css/sch/web/common/template/" + tTmplatId + "/" + tTmplatId + "_login_admin.css";
				
				loginCssLinkEl = "<link href=\"" + loginCssPath + "\" rel=\"stylesheet\"/>";
				if(!new java.io.File(schFileRoot + loginCssPath).exists()) loginCssLinkEl = "<!-- " + loginCssLinkEl + " -->";
			} else {
				final String loginCssPath = "/css/sch/web/common/template/" + tTmplatId + "/" + tTmplatId + "_login.css";
				
				loginCssLinkEl = "<link href=\"" + loginCssPath + "\" rel=\"stylesheet\"/>";
				if(!new java.io.File(schFileRoot + loginCssPath).exists()) loginCssLinkEl = "<!-- " + loginCssLinkEl + " -->";
			}
			
			final String logoutCssPath = "/css/sch/web/common/template/" + tTmplatId + "/" + tTmplatId + "_logout.css";
			final String commonCssPath = "/css/sch/web/common/template/" + tTmplatId + "/" + tTmplatId + "_common.css";
			
			logoutCssLinkEl = "<link href=\"" + logoutCssPath + "\" rel=\"stylesheet\"/>";
			if(!new java.io.File(schFileRoot + logoutCssPath).exists()) logoutCssLinkEl = "<!-- " + logoutCssLinkEl + " -->";
			
			commonCssLinkEl = "<link href=\"" + commonCssPath + "\" rel=\"stylesheet\"/>";
			if(!new java.io.File(schFileRoot + commonCssPath).exists()) commonCssLinkEl = "<!-- " + commonCssLinkEl + " -->";
			
			request.setAttribute("loginCssLinkEl", loginCssLinkEl);
			request.setAttribute("logoutCssLinkEl", logoutCssLinkEl);
			request.setAttribute("commonCssLinkEl", commonCssLinkEl);
		}
	}
%>
<c:if test="${not empty tmplatId && tmplatId > 100 && tmplatId < 401  }">
	<%=loginCssLinkEl %>
	<%=logoutCssLinkEl %>
	<%=commonCssLinkEl %>
	
	<%=schlPageViewCssLinkEl %>
	<%=webPageViewCssEl %>
</c:if>
<link rel="stylesheet" href="/css/sch/co/lo/common.css" media="all"/>
<%=templateCommon2CssEl %>

<c:choose>
<%-- 로그인 --%>
<c:when test="${!empty sessionScope[loginInfo]}">
	<%-- 
	<script>
	$(function(){
		$("a[href*='http://www.cne.go.kr']").attr("target","_self");
		$("a[href*='http://www.cne.go.kr']").attr("href","javascript:openSSO('http://sso.cne.go.kr/sso/user/home_sso.jsp?sso_menu=30')");
		
		$("a[href*='http://cyberweb.cne.go.kr']").attr("target","_self");
		$("a[href*='http://cyberweb.cne.go.kr']").attr("href","javascript:openSSO('http://sso.cne.go.kr/sso/user/home_sso.jsp?sso_menu=36')");
		
	})
	</script>
	--%>
</c:when>
<c:otherwise>
<%-- 비로그인 --%>
</c:otherwise>
</c:choose>
<%-- <c:import url="/sub/sch/common/commonLoginDupLimit.jsp" /> --%>



<%-- 쿠키값 설정으로 도메인연결이 이상이 발생한 경우 보정 --%>
<%-- 테스트코드
<script>
var sck = getCommonCookie('JSESSIONID1');
var gnSck = getCommonCookie('GNE_JSESSIONID_CHECK');
alert("##1.sck->"+sck+"&gnSck->"+gnSck);
if(sck != "" && gnSck != "Y"){
	alert("##delete!!!!!");
	delCommonCookie('JSESSIONID1');
	alert("???1");
	setCommonCookie("GNE_JSESSIONID_CHECK","Y");
	alert("???2");
	location.reload();
	alert("???3");
}
setCommonCookie("GNE_JSESSIONID_CHECK","N");
alert("##2.sck->"+sck+"&gnSck->"+gnSck);
setCommonCookie("JSESSIONID1","ttttttsdasdiksajdkl");
</script> 
--%>

<%--
<script>
var sck = getCommonCookie('JSESSIONID');
var gnSck = getCommonCookie('GNE_JSESSIONID_CHECK');
if(sck != "" && gnSck != "Y"){
	delCommonCookie('JSESSIONID');
	setCommonCookie("GNE_JSESSIONID_CHECK","Y");
	location.reload();
}
</script>
--%>
<%--
<script>
var gnSck = getCommonCookie('GNE_JSESSIONID_CHECK');
if(gnSck != "Y"){
	delCommonCookieAll();
	setCommonCookie("GNE_JSESSIONID_CHECK","Y");
	location.reload();
}
</script>
--%>
<c:if test="${ctx ne 'apple' }">
<script type="text/javascript" src="/js/sch/web/common/oncontextmenu.js"></script>
</c:if>
<script type="text/javascript" src="/js/sch/web/common/noOpenerReferrer.js"></script>
<script type="text/javascript" src="/js/sch/web/netfunnel/netfunnel.js"></script>
<script type="text/javascript" src="/js/sch/web/netfunnel/test_skin.js"></script>

	<script>
	<!-- 페이시 실행시 넷퍼넬 액션 적용 -->
	$(document).ready(function(){
		goAction('schhome'); //  관리자에서 추가한 액션명 입력 (넷퍼넬관리자에서 등록한 액션명 으로 변경처리 필요)
	});
	
	function goAction(aid){
		var dp = document.getElementById("debug_print");
		var frm = document.ftest;
		
		NetFunnel_Action({action_id:aid,use_mobile_ui:"true", skin_id:"default"},{
			success:function(ev,ret){
			//실제 제어하고자 했던 Business Logic을 호출하시면 됩니다.
				var msg = "success:"
					+",code="+ret.code
					+",key="+ret.data.key
					+",ip="+ret.data.ip
					+",port="+ret.data.port
					+",nnext="+ret.data.nnext
					+",nwait="+ret.data.nwait
					+",tps="+ret.data.tps
					+",ttl="+ret.data.ttl;
				/* dp.innerHTML += "<br>"+msg; */
			}
		});
		
	}	
	
	</script>
<!-- //넷퍼널 js --> 
		

<!-- 구글번역  -->
<c:if test="${ctx ne 'apple' && transUseAt eq 'Y'}">
	<link href="/css/sch/com/googleTranslate.css" rel="stylesheet">
	
	<script type="text/javascript">
	function googleTranslateElementInit() {
	new google.translate.TranslateElement({pageLanguage: 'ko', includedLanguages: 'ko,en,vi,zh-CN,tl,ja,ru,th,mn', layout: google.translate.TranslateElement.InlineLayout.SIMPLE, autoDisplay: false, multilanguagePage: true}, 'google_translate_element');
	}
	</script>
	<!-- 한국어,베트남어,중국,필리핀,일본,러시아,태국,몽골 -->
	<c:if test="${translateAt eq 'Y'}">
	<script type="text/javascript" src="//translate.google.com/translate_a/element.js?cb=googleTranslateElementInit"></script>
	</c:if>
	<script type="text/javascript">
	function getTranslateCookie() {
	    return document.cookie
	        .split(';')
	        .map(v => v.trim())
	        .filter(v => v.startsWith("googtrans="))
	        .map(v => v.split('=')[1])
	        .pop() || "";
	}
	
	function deleteAllGoogleCookies() {
	    var paths = ['', '/', '/<c:out value="${ctx}"/>', '/<c:out value="${ctx}"/>/na', '/<c:out value="${ctx}"/>/na/ntt'];
	    paths.forEach(p => {
	        document.cookie = "googtrans=; path=" + p + "; expires=Thu, 01 Jan 1970 00:00:00 GMT";
	    });
	}
	
	//웹빌더가 아닌 기존 누리집의 PC/모바일 버전 보기 html을 footer에 동적으로 생성한다.
	function appendToggleViewBtn() {
		if('<c:out value="${webUseAt }" />' === "Y"){
			return;
		}
		
		const boxFooter = document.querySelector(".box_footer");
		
		if(!boxFooter){
			
		}else{
			const btn = document.createElement("button");
	        btn.id = "toggleViewBtn";
	        btn.textContent = "PC버전 보기";
	        
	        boxFooter.appendChild(btn);
	        
            const script = document.createElement("script");
            script.type = "text/javascript";
            script.src = "/js/sch/web/common/view.js";
            script.onload = ()=> {
                if (typeof ViewModeManager === "function") {
                	ViewModeManager();
                }else{
                }
            };
            
            boxFooter.appendChild(script);
			
		}
		
	}

	var translateSe = "${translateSe}";
	var translateArray = translateSe.split(",");
	var translateAt = '<c:out value="${translateAt }" />';
	var menuTranslateAt = '<c:out value="${menuTranslateAt }" />'
		$(function () {
			var language = getTranslateCookie();
			if (language === "/ko/ko") {
		        deleteAllGoogleCookies();
		    }
			
			let html = "";
			html += '<div id="header-top">';
			html += '  <div class="container">';
			html += '    <!-- 배너 -->';
			html += '    <p class="gov-info notranslate" translate="no"><img src="/static/image/common/eg_logo.png" alt="eg(전자정부)" />이 누리집은 대한민국 공식 전자정부 누리집입니다.</p>';
			html += '    <span class="lang_atte" style="display: none">다국어 번역 서비스는 구글 웹사이트 번역 기능을 이용하므로 오역이 있을 수 있습니다.</span>';
			
			if(translateAt === "Y" && (!menuTranslateAt || menuTranslateAt.trim() === "") || (translateAt === "Y" && menuTranslateAt === "Y")){
				html += '    <!-- 구글 번역 -->';
				html += '    <div id="google_translate_elementA">';
				html += '      <div id="google_translate_element"></div>';
				html += '      <div id="langs">';
				html += '        <span class="lang">';
				html += '          <img src="/images/sch/00_common/con_com/ico_lang.png" alt="번역서비스" />';
				html += '          <select name="transSel" id="transSel" class="transSel notranslate" aria-label="번역서비스 - 번역 언어를 선택해주세요">';
				html += '            <option value="한국어" data="0">한국어</option>';

				if (translateArray.includes("en")) {
				  html += '            <option value="영어" data="4">영어(English)</option>';
				}
				if (translateArray.includes("vi")) {
				  html += '            <option value="베트남어" data="3">베트남어(Tiếng Việt)</option>';
				}
				if (translateArray.includes("zh-CN")) {
				  html += '            <option value="중국어" data="6">중국어(中文)</option>';
				}
				if (translateArray.includes("tl")) {
				  html += '            <option value="필리핀어" data="8">필리핀어(Filipino)</option>';
				}
				if (translateArray.includes("ja")) {
				  html += '            <option value="일본어" data="5">일본어(日本語)</option>';
				}
				if (translateArray.includes("ru")) {
				  html += '            <option value="러시아어" data="1">러시아어(Русский)</option>';
				}
				if (translateArray.includes("th")) {
				  html += '            <option value="태국어" data="7">태국어(แบบไทย)</option>';
				}
				if (translateArray.includes("mn")) {
				  html += '            <option value="몽골어" data="2">몽골어(Монгол)</option>';
				}

				html += '          </select>';
				html += '        </span>';
				html += '      </div>';
				html += '    </div>';
			}
			
			html += '  </div>';
			html += '</div>';
			
			if('<c:out value="${webUseAt }" />' === "Y"){
				$("header.forTemplate.forPC").before(html);
			}else{
				var sysId = '<c:out value="${ctx}" />';
				if(sysId == "dreameon" || sysId == "help") {
					$("#header").before(html);
				} else {
					$(".area_header").before(html);
				}
			}
			
			// 현재 구글 번역 언어로 select 자동 선택
			var currentLang = getCookie("googtrans");
			var langCode = "ko";

			if (currentLang) {
			    var parts = currentLang.split("/");
			    langCode = parts[parts.length - 1];
			}

			var codeToName = {
			    "ko": "한국어",
			    "en": "영어",
			    "vi": "베트남어",
			    "zh-CN": "중국어",
			    "tl": "필리핀어",
			    "ja": "일본어",
			    "ru": "러시아어",
			    "th": "태국어",
			    "mn": "몽골어"
			};

			$("[name=transSel]").val(codeToName[langCode]);
			
			//추가
			function waitForTranslateIframe(callback) {
			    const check = setInterval(function() {
			        const frame = $('.VIpgJd-ZVi9od-xl07Ob-OEVmcd:first');
			        if (frame.length > 0 && frame.contents().find('a span.text').length > 0) {
			            clearInterval(check);
			            callback(frame);
			        }
			    }, 300);
			}
			//추가
	
			$("[name=transSel]").change(function(e) {
				var transVal = this.value;
				
				if(transVal != ""){
					e.preventDefault();
					var placement = $("[name=transSel] option:selected").attr("data");
					if(placement != 0 ){
						$(".lang_atte").show();
					}else{
						$(".lang_atte").hide();
					}
					
					// iframe 준비될 때까지 기다렸다가 클릭
			        waitForTranslateIframe(function() {
						var lang_num = $("[name=transSel] option").length;
						var $frame = $('.VIpgJd-ZVi9od-xl07Ob-OEVmcd:first');
						var langs = $('.VIpgJd-ZVi9od-xl07Ob-OEVmcd:first').contents().find('a span.text');
					 	if(langs.length != lang_num) placement = Number(placement)+1;
						langs.eq(placement).click();
						
						// 번역 통계
						$.ajax({
							type : "POST",
							dataType : "json",
							url : "/${ctx}/st/translate/insertTranslateInfo.do",
							data : { sysId : "${ctx}",
								     transTy : transVal
								   },
							success : function(data) {
							},
							error : function(data) {
							}
						});
			        });
					
					return false;
				}
			});
			
			if('<c:out value="${webUseAt }" />' !== "Y"){
				appendToggleViewBtn();	
			}
		})
	</script>
</c:if>


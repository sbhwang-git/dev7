<%@page import="egovframework.nfu.utlsch.SystemSchSessionInfo"%>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page import="java.util.Map"%>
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
			<%--setInterval(function(){ location.href = r_domnInfo+"/"+r_sysIdInfo+"/main.do"; }, 1000);--%>
		}
	}
	<%--
	else{
		if(r_loginTy != ""){
			setSessionStorageItm("loginTy","");
		}
		if(r_domnInfo != ""){
			setSessionStorageItm("domnInfo","");
		}
		if(r_sysIdInfo != ""){
			setSessionStorageItm("sysIdInfo","");
		}
	}
	--%>
}else{
	${sso_logout_info}
	${sso_login_info}
}
</script>
<%}%>
<script type="text/javascript" src="/js/sch/common.js"></script>
<link href="/css/sch/web/common/common_header.css" rel="stylesheet">
<link href="/css/sch/web/common/common_footer.css" rel="stylesheet">
<link href="/css/sch/web/common/common_style.css" rel="stylesheet">
<link href="/css/sch/com/jquery/jquery-ui.min.css" rel="stylesheet" />
<link href="/css/sch/web/common/schl_con_common.css" rel="stylesheet">

<!-- 빨강색 -->
<c:if test="${ctx eq 'yssingi-p' || ctx eq  'gamcheon-p' || ctx eq  'bongmyong-p' || ctx eq  'gssamsan-p' || ctx eq  'naeseo-p' || ctx eq  'guksan-p' || ctx eq  'gimhaeyeo-m' || ctx eq  'masanja-m' || ctx eq  'gjgohyeon-m' || ctx eq  'samseong-m' || ctx eq  'gwangryeo-p'|| ctx eq 'dosan-m' }">
<style>
.footer_link li.point1 a{color: red !important; font-size: 14px;} 
</style>
</c:if>

<!-- 노란색 -->
<c:if test="${ctx eq 'changnyeong-m'}">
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

<!--흰색 -->
<c:if test="${ctx eq 'milgo-h' }">
<style>
.footer_link li.point1 a{color: white !important;} 
</style>
</c:if>
<!-- 전체 흰색 -->
<c:if test="${ctx eq 'khanil-h' }">
<style>
.footer_link li.point1 a{color: white !important; }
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
<c:if test="${ctx eq 'inpyong-p'  }">
<style>
.footer_link li.point2 a{color:#405dfd !important; font-size: 14px;} 
</style>
</c:if>


<!-- 영상정보처리지침 -->

<!--파란색 -->
<c:if test="${ctx eq 'bukjeong-p'  }">
<style>
.footer_link li.point a{color:#405dfd !important; font-size: 14px;} 
</style>
</c:if>


<!-- <script type="text/javascript" src="/js/sch/jquery.tm.horizon.js"></script> -->
<c:set var="loginInfo" value="${ssId }_SSmberInfo_Common" />
<c:set var="appleInfo" value="${ssId }_SSmberInfo_apple_sch" />

<%-- 템플릿관련 공통  css --%>
<c:if test="${not empty tmplatId && tmplatId > 100 && tmplatId != 189}">
	<c:choose>
		<c:when test="${!empty memInfo_apple}">
			<link href="/css/sch/web/common/template/${tmplatId }/${tmplatId}_login_admin.css" rel="stylesheet"/>
		</c:when>
		<c:otherwise>
			<link href="/css/sch/web/common/template/${tmplatId}/${tmplatId }_login.css" rel="stylesheet"/>
		</c:otherwise>
	</c:choose>
	<link href="/css/sch/web/common/template/${tmplatId}/${tmplatId}_logout.css" rel="stylesheet"/>
	<link href="/css/sch/web/common/template/${tmplatId}/${tmplatId}_common.css" rel="stylesheet"/>
<link href="/css/sch/schl/${ctx }/page_view.css" rel="stylesheet"/>
<link href="/css/sch/web/${ctx }/page_view.css" rel="stylesheet"/>
</c:if>
<link rel="stylesheet" href="/css/sch/co/lo/common.css" media="all"/>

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
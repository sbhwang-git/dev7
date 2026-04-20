<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page import ="java.util.*,java.text.SimpleDateFormat"%>
<%@page import="egovframework.nfu.utlsch.CommonUtil"%>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page	import="egovframework.nfu.utlsch.SystemSchSessionInfo"%>
<%@page	import="java.util.Map"%>
<% 
	// 이전페이지정보
	String returnUrl = AddonUtil.nvlEmpty((String)session.getAttribute(session.getAttribute("ctx")+"retrnURL"));
	// 도메인정보
	String domainName = AddonUtil.nvlEmpty((String)request.getAttribute("domainName"));
	//String actionURL = AddonUtil.nvlEmpty((String)request.getAttribute("actionURL"));
	//String urlParam = AddonUtil.nvlEmpty((String)request.getAttribute("urlParam"));

	// 현재페이지정보
	//String nowUrl = domainName+actionURL;
	//if(!urlParam.equals("")){
	//	nowUrl += "?"+urlParam;
	//}
	// 현재페이지 정보는 암호화
	domainName = CommonUtil.encryptAes(domainName);
	// 현재페이지 시스템정보
	String nowSysId = CommonUtil.encryptAes(AddonUtil.nvlEmpty(""+session.getAttribute("ctx")));
	// 인증성공 후 해당 도메인으로 돌아왔을 경우 이전페이지 정보를 획득한 후 이동. 또는 없을 경우 메인화면 리턴.
	session.setAttribute("certi_returnUrl",returnUrl);
%>
<%
	// 시스템정보획득
	String urlStatus = AddonUtil.nvlEmpty(""+request.getAttribute("javax.servlet.forward.request_uri"));
	String[] reqUrlStatus = AddonUtil.GetStringEleFromString(urlStatus, "/");
	String reqSysId = AddonUtil.nvlEmpty(""+reqUrlStatus[1],"");
	
	Map SSsysInfo = (Map)SystemSchSessionInfo.getSystemInfo(reqSysId);
	String ssId = AddonUtil.nvlEmpty((String)session.getAttribute("ssId"));
	
	if(SSsysInfo == null){
		if(!ssId.equals("")){
			SSsysInfo = (Map)session.getAttribute(ssId+"_SSsysInfo_"+reqSysId);
		}
	}
	
	String webUseAt = "N";
	
	if(SSsysInfo != null){
		webUseAt = Objects.toString(SSsysInfo.get("webUseAt"), "N");
	}
%>

 <script>
	$(document).ready(function(){
		if('<%= webUseAt %>' === 'Y'){
			$('#page_title_wb').text("본인인증로그인");
			$('#side_content_wb h1').text("본인인증로그인");
		}else{
			$('#pageTitle').text("본인인증로그인");
			$('#sideContent h1').text("본인인증로그인");
		}
	});
</script>

<script type="text/javascript">
var CBA_window;

function openCBAWindow(){
	alert("서비스 준비중입니다");
	return;
	
	var thisForm = document.reqCBAForm;
	CBA_window = window.open('', 'IPINWindow', 'width=430, height=560, resizable=1, scrollbars=no, status=0, titlebar=0, toolbar=0, left=300, top=200' );

    if(CBA_window == null){ 
		 alert(" ※ 윈도우 XP SP2 또는 인터넷 익스플로러 7 사용자일 경우에는 \n    화면 상단에 있는 팝업 차단 알림줄을 클릭하여 팝업을 허용해 주시기 바랍니다. \n\n※ MSN,야후,구글 팝업 차단 툴바가 설치된 경우 팝업허용을 해주시기 바랍니다.");
    }
    
	var temp = thisForm.target;
	thisForm.action = 'https://ipin.siren24.com/i-PIN/jsp/ipin_j10.jsp';
	thisForm.target = 'IPINWindow';
	thisForm.submit();
	thisForm.target = temp;
}


window.name ="Login_window";

function openPCCWindow(){ 
	alert("서비스 준비중입니다");
	return;
	
    var PCC_window = window.open('', 'PCCV3Window', 'width=430, height=560, resizable=1, scrollbars=no, status=0, titlebar=0, toolbar=0, left=300, top=200' );

    if(PCC_window == null){ 
		 alert(" ※ 윈도우 XP SP2 또는 인터넷 익스플로러 7 사용자일 경우에는 \n    화면 상단에 있는 팝업 차단 알림줄을 클릭하여 팝업을 허용해 주시기 바랍니다. \n\n※ MSN,야후,구글 팝업 차단 툴바가 설치된 경우 팝업허용을 해주시기 바랍니다.");
    }

    document.reqPCCForm.action = 'https://pcc.siren24.com/pcc_V3/jsp/pcc_V3_j10.jsp';
    document.reqPCCForm.target = 'PCCV3Window';
    document.reqPCCForm.submit();

}


function openGIPNWindow(){ 
	alert("서비스 준비중입니다");
}


</script>

<!DOCTYPE html>
<html lang="ko">
	<head>
		<meta charset="UTF-8">
		<title>본인인증로그인</title>
	</head>
	<!-- realServerAt -->
	<body>
		<c:set var="domain" value="https://helpsc.cne.go.kr"/>
		<c:if test="${realServerAt eq 'N' }">
			<c:set var="domain" value=""/>
		</c:if>
		<iframe title="본인인증로그인" src="${domain}/sub/sch/common/cert/certification.jsp?xc=<%=domainName%>&cx=<%=nowSysId%>" width="100%" height="500px;" id="certificationLayer"></iframe>
		

	</body>
</html>
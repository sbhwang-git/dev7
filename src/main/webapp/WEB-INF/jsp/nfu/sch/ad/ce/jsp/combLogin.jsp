<%@page import="java.util.Objects"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<link href="/ad/sch/ce/css/page_view.css" rel="stylesheet">
<%@page	import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page	import="egovframework.nfu.utlsch.SystemSchSessionInfo"%>
<%@page	import="java.util.Map"%>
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
			$('#page_title_wb').text("통합로그인");
			$('#side_content_wb h1').text("통합로그인");
		}else{
			$('#pageTitle').text("통합로그인");
			$('#sideContent h1').text("통합로그인");
		}
		
		$('head title').text("통합로그인");			
		
	});
	
	
</script>

<div>
	
	<div class="box_st1 wordBKeep">
		<p class="pc_blue fs_24">통합로그인서비스</p>
		<p class="mgt10">[통합로그인서비스]는 하나의 아이디로 연계된 다른홈페이지의 서비스를 별도의 로그인 없이 사용할 수 있는 서비스 <br>*통합연계홈페이지 대상 : 경상남도교육청, 교육행정기관통합홈페이지, 학교통합홈페이지, 경남교육사이버도서관,<br>&nbsp;&nbsp;대입정보센터, 취업지원센터.</p>
	</div>
	<p class="img mgt10"><img src="/ad/sch/ce/images/sub/img_sublogin.png" alt="통합로그인"></p>
	<div class="btn_st">
		<p class="ac mgt20"> <a href="${loginLinkUrl}" target="_self" title="통합로그인">통합로그인</a></p>
	</div>
</div>

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page	import="egovframework.nfu.utlsch.SystemSchSessionInfo"%>
<%@page import="java.util.Objects"%>
<%@page	import="java.util.Map"%>
<%
	// 시스템정보획득
	String urlStatus = AddonUtil.nvlEmpty(""+request.getAttribute("javax.servlet.forward.request_uri"));
	String[] reqUrlStatus = AddonUtil.GetStringEleFromString(urlStatus, "/");
	String reqSysId = AddonUtil.nvlEmpty(""+reqUrlStatus[1],"");
	
	String rRturnUrl = AddonUtil.nvlEmpty(""+session.getAttribute(reqSysId+"retrnURL"));
	request.setAttribute("rRturnUrl",rRturnUrl);
%>
<%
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
<link href="/ad/sch/ce/css/page_view.css" rel="stylesheet">
<script>
	$(document).ready(function(){
		if('<%= webUseAt %>' === 'Y'){
			$('#page_title_wb').text("메뉴접근 안내");
			$('#side_content_wb h1').text("메뉴접근 안내");
		}else{
			var pageTitleText = $('#pageTitle').text();
			if(pageTitleText == ""){
				$('#pageTitle').text("메뉴접근 안내");
				$('#sideContent h1').text("메뉴접근 안내");
			}
		}
	});
</script>
<div>
     <!-- 페이지뷰 -->
     <div class="img ac"><img src="/ad/sch/ce/images/sub/menuAccessFail.jpg"  alt="현재 메뉴에 접근할수 없습니다."></div>
     <div class=" btn_st ac mgt20">
     	<c:choose>
     		<c:when test="${not empty rRturnUrl && rRturnUrl ne ''}">
     			<a href="${rRturnUrl}" class="blue"><span>되돌아가기</span></a>
     		</c:when>
     		<c:otherwise>
     			<a href="javascript:history.back(-1);" class="blue"><span>되돌아가기</span></a>  
     		</c:otherwise>
     	</c:choose>
		<a href="/${ctx}/main.do"><span>홈으로</span></a></div>
     <!-- //페이지뷰 --> 
</div>

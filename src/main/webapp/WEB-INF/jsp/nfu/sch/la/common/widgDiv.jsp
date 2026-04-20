<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page	import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page	import="java.util.Map"%>
<%@page	import="java.util.List"%>
<%@page	import="java.util.ArrayList"%>

<%@page	import="java.util.Objects"%>
<%String sysWidgId = AddonUtil.nvlEmpty(""+request.getParameter("parWidgId")); 

String[] sysList = {"sample1","gn-p"};

String sysId = (String)request.getAttribute("ctx");
boolean chkSysId = false;
for(String tmp : sysList){
	if(tmp.equals(sysId)){
		chkSysId = true;
		break;
	}
}
if(chkSysId){
	Map<String,String> items = (Map<String,String>) request.getAttribute("RSwidgInfo"+sysWidgId);
	String sysWidgTy = items.get("sysWidgTy");
	String widgTy = items.get("widgTy");
	boolean chk = false;
	if("BBS".equals(sysWidgTy) && "PIC".equals(widgTy)){
		chk = true;
	}
	if(chk){
		Map<String,String> infoData = (Map<String,String>) request.getAttribute("RSwidgDetailInfo"+sysWidgId);
		List<Map> picNttList = (List<Map>) request.getAttribute("RSnttList"+Objects.toString(infoData.get("sysWidgDetailSn"),""));
		for(int i = 0 ; i < picNttList.size() ; i++){
			picNttList.get(i).put("flpth","/images/sch/co/na/no_image.png");
		}
	}
}
%>
<c:set var="parWidgId" value="${param.parWidgId }" />
<c:set var="parWidgClass" value="${param.parWidgClass }" />
<c:set var="RSwidgInfoNm" value="RSwidgInfo${parWidgId }" />
<c:set var="widgDivUrlNm" value="widgDiv${parWidgId }Url" />
<%--#${requestScope[widgDivUrlNm] }#${requestScope[RSwidgInfoNm].sysWidgSn }#${parWidgId }#--%>
					<div id="widgDiv${parWidgId }" class="widgDiv ${parWidgClass }" data-id="${parWidgId }" data-seq="${requestScope[RSwidgInfoNm].sysWidgSn }" data-widgSn="${requestScope[RSwidgInfoNm].widgSn }">
						<c:if test="${!empty requestScope[widgDivUrlNm] }">
							<c:import url="${requestScope[widgDivUrlNm] }">
								<c:param name="sysWidgId" value="${parWidgId }" />
							</c:import>
						</c:if>
					</div>
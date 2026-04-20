<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page	import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page	import="egovframework.nfu.utlsch.SystemSchSessionInfo"%>
<%@page	import="java.util.Map"%>
<%@page import="java.util.Objects"%>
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
<%-- 기본값설정 --%>
<%-- 미사용 --%>
<c:set var="detailInfo01" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo01 && schulCmmnSkllDetailInfo.detailInfo01 != ''}">
	<c:set var="detailInfo01" value="${schulCmmnSkllDetailInfo.detailInfo01}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo02" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo02 && schulCmmnSkllDetailInfo.detailInfo02 != ''}">
	<c:set var="detailInfo02" value="${schulCmmnSkllDetailInfo.detailInfo02}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo03" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo03 && schulCmmnSkllDetailInfo.detailInfo03 != ''}">
	<c:set var="detailInfo03" value="${schulCmmnSkllDetailInfo.detailInfo03}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo04" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo04 && schulCmmnSkllDetailInfo.detailInfo04 != ''}">
	<c:set var="detailInfo04" value="${schulCmmnSkllDetailInfo.detailInfo04}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo05" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo05 && schulCmmnSkllDetailInfo.detailInfo05 != ''}">
	<c:set var="detailInfo05" value="${schulCmmnSkllDetailInfo.detailInfo05}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo06" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo06 && schulCmmnSkllDetailInfo.detailInfo06 != ''}">
	<c:set var="detailInfo06" value="${schulCmmnSkllDetailInfo.detailInfo06}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo07" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo07 && schulCmmnSkllDetailInfo.detailInfo07 != ''}">
	<c:set var="detailInfo07" value="${schulCmmnSkllDetailInfo.detailInfo07}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo08" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo08 && schulCmmnSkllDetailInfo.detailInfo08 != ''}">
	<c:set var="detailInfo08" value="${schulCmmnSkllDetailInfo.detailInfo08}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo09" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo09 && schulCmmnSkllDetailInfo.detailInfo09 != ''}">
	<c:set var="detailInfo09" value="${schulCmmnSkllDetailInfo.detailInfo09}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo10" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo10 && schulCmmnSkllDetailInfo.detailInfo10 != ''}">
	<c:set var="detailInfo10" value="${schulCmmnSkllDetailInfo.detailInfo10}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo11" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo11 && schulCmmnSkllDetailInfo.detailInfo11 != ''}">
	<c:set var="detailInfo11" value="${schulCmmnSkllDetailInfo.detailInfo11}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo12" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo12 && schulCmmnSkllDetailInfo.detailInfo12 != ''}">
	<c:set var="detailInfo12" value="${schulCmmnSkllDetailInfo.detailInfo12}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo13" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo13 && schulCmmnSkllDetailInfo.detailInfo13 != ''}">
	<c:set var="detailInfo13" value="${schulCmmnSkllDetailInfo.detailInfo13}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo14" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo14 && schulCmmnSkllDetailInfo.detailInfo14 != ''}">
	<c:set var="detailInfo14" value="${schulCmmnSkllDetailInfo.detailInfo14}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo15" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo15 && schulCmmnSkllDetailInfo.detailInfo15 != ''}">
	<c:set var="detailInfo15" value="${schulCmmnSkllDetailInfo.detailInfo15}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo16" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo16 && schulCmmnSkllDetailInfo.detailInfo16 != ''}">
	<c:set var="detailInfo16" value="${schulCmmnSkllDetailInfo.detailInfo16}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo17" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo17 && schulCmmnSkllDetailInfo.detailInfo17 != ''}">
	<c:set var="detailInfo17" value="${schulCmmnSkllDetailInfo.detailInfo17}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo18" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo18 && schulCmmnSkllDetailInfo.detailInfo18 != ''}">
	<c:set var="detailInfo18" value="${schulCmmnSkllDetailInfo.detailInfo18}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo19" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo19 && schulCmmnSkllDetailInfo.detailInfo19 != ''}">
	<c:set var="detailInfo19" value="${schulCmmnSkllDetailInfo.detailInfo19}"/>
</c:if>
<%-- 미사용 --%>
<c:set var="detailInfo20" value=""/>
<c:if test="${not empty schulCmmnSkllDetailInfo.detailInfo20 && schulCmmnSkllDetailInfo.detailInfo20 != ''}">
	<c:set var="detailInfo20" value="${schulCmmnSkllDetailInfo.detailInfo20}"/>
</c:if>


<link href="/ad/sch/ce/css/page_view.css" rel="stylesheet">
<script>
$(document).ready(function() {	
	if('<%= webUseAt %>' === 'Y'){
		$('#page_title_wb').text("이메일주소무단수집거부");
		$('#side_content_wb h1').text("이메일주소무단수집거부");
	}else{
		fnTargetMove("area01","hideClass");
		$('#pageTitle').text("이메일주소무단수집거부");
		$('#sideContent h1').text("이메일주소무단수집거부");
	}
});
</script>
<style>
li{margin: 5px;}
</style>
<div>
<%-- 이메일무단수집거부 --%> 
	<div>
                            <div class="hr"></div>
                            <div>
 
                                <h3 class="tit1">이메일주소 수집거부</h3>
                                <div class=" box_st1">
                                    <p class="txt_basic">본 웹사이트에 게시된 이메일주소가 전자우편 수집 프로그램이나 그 밖의 기술적 장치를 이용하여 무단으로 수집되는 것을 거부하며, 이를 위반시 관계법령에 의해 형사처벌됨을 유념하시기 바랍니다.</p>
                                </div>
                                <h4 class="tit2 mgt20">정보통신망 이용촉진 및 정보보호 등에 관한 법률</h4>
                                <ul style="font-family: 'NotoR'; color: #333;">
                                    <li>제50조(영리목적의 광고성 정보 전송 제한) 
                                        <ol>
                                            <li>⑤ 전자적 전송매체를 이용하여 영리목적의 광고성 정보를 전송하는 자는 다음 각 호의 어느 하나에 해당하는 조치를 하여서는 아니 된다.
                                                <ol style="padding-left: 15px;">
                                                    <li>  1. 광고성 정보 수신자의 수신거부 또는 수신동의의 철회를 회피&middot;방해하는 조치</li>
                                                    <li>  2. 숫자&middot;부호 또는 문자를 조합하여 전화번호&middot;전자우편주소 등 수신자의 연락처를 자동으로 만들어 내는 조치</li>
                                                    <li>  3. 영리목적의 광고성 정보를 전송할 목적으로 전화번호 또는 전자우편주소를 자동으로 등록하는 조치</li>
                                                    <li>  4. 광고성 정보 전송자의 신원이나 광고 전송 출처를 감추기 위한 각종 조치</li>
                                                    <li>  5. 영리목적의 광고성 정보를 전송할 목적으로 수신자를 기망하여 회신을 유도하는 각종 조치</li>
                                                    <li style="color:blue;"> [전문개정 2014. 5. 28.]</li>
                                                </ol>
                                            </li>
                                        </ol>
                                    </li>
                                    </ul>
                                    <ul style="font-family: 'NotoR'; color: #333;">
                                        <li>제74조(벌칙)
                                            <ol>
                                                <li>① 다음 각 호의 어느 하나에 해당하는 자는 1년 이하의 징역 또는 1천만원 이하의 벌금에 처한다. <br><span style="color:blue;">&lt;개정 2012. 2. 17., 2014. 5. 28.&gt;</span>
                                                    <ol style="padding-left: 15px;">
                                                        <li>  1. 제8조제4항을 위반하여 비슷한 표시를 한 제품을 표시&middot;판매 또는 판매할 목적으로 진열한 자</li>
                                                        <li>  2. 제44조의7제1항제1호를 위반하여 음란한 부호&middot;문언&middot;음향&middot;화상 또는 영상을 배포&middot;판매&middot;임대하거나 공공연하게 전시한 자</li>
                                                        <li>  3. 제44조의7제1항제3호를 위반하여 공포심이나 불안감을 유발하는 부호&middot;문언&middot;음향&middot;화상 또는 영상을 반복적으로 상대방에게 도달하게 한 자</li>
                                                        <li>  4. 제50조제5항을 위반하여 조치를 한 자</li>
                                                        <li>  5. 삭제 <span style="color:blue;">&lt;2014. 5. 28.&gt;</span></li>
                                                        <li>  6. 제50조의8을 위반하여 광고성 정보를 전송한 자</li>
                                                        <li>  7. 제53조제4항을 위반하여 등록사항의 변경등록 또는 사업의 양도&middot;양수 또는 합병&middot;상속의 신고를 하지 아니한 자</li>
                                                    </ol>
                                                </li>
                                                <li>② 제1항제3호의 죄는 피해자가 구체적으로 밝힌 의사에 반하여 공소를 제기할 수 없다.<br>
                                                    <span style="color:blue;">[전문개정 2008. 6. 13.]</span></li>
                                            </ol>
                                        </li>
                                        </ul>
                             
                            </div>
                        </div>
	<div class="box_st2 mgt10">
		<p class="bu_atte">만일, 위와 같은 기술적 장치를 사용한 이메일 주소 무단수집 피해를 당하신 경우, 불법스팸대응센터 전용전화(1336)나 홈페이지(<a href="https://spam.kisa.or.kr/" target="_blank" title="새창열림">www.spamcop.or.kr</a>)의 신고창을 이용하여 신고하여 주시기 바랍니다.</p>
	</div>
<%-- //이메일무단수집거부 --%> 
</div>

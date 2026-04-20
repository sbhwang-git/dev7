<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page import="egovframework.nfu.utlsch.AddonUtil"%>
<%@ page import="egovframework.nfu.utlsch.CommonGlobals"%>
<%@ page import="java.io.File" %>
<%@ page import="egovframework.nfu.utlsch.WebFilterUtil" %>
<%
String cntntsId = (String)AddonUtil.nvlEmpty((String)request.getParameter("cntntsId"),"");
String urlStatus = AddonUtil.nvlEmpty((String)request.getAttribute("javax.servlet.forward.request_uri"));
String[] reqUrlStatus = AddonUtil.GetStringEleFromString(urlStatus, "/");
String reqSysId = (String)AddonUtil.nvlEmpty(reqUrlStatus[1],"");
String targetPageInfo = "/sub/sch/web/"+reqSysId+"/"+cntntsId+".jsp";
String path = WebFilterUtil.getFilePathFilter(CommonGlobals.getProperty("Globals.WebRoot")+targetPageInfo);
File topFile = new File(path);
String cntntsViewPageCheckAt = "N";
boolean isExists = (application.getResource(targetPageInfo) != null); 
if(isExists) { 
	cntntsViewPageCheckAt = "Y";
}
request.setAttribute("cntntsId",cntntsId); // 시스템아이디
request.setAttribute("reqSysId",reqSysId); // 콘텐츠아이디
request.setAttribute("targetPageInfo",targetPageInfo); // 페이지정보
request.setAttribute("cntntsViewPageCheckAt",cntntsViewPageCheckAt); // 페이지사용유무
request.setAttribute("urlStatus",urlStatus); // 현재 URL
%>
<script type="text/javascript" src="/js/sch/jquery.rwdImageMaps.js"></script>
<script> $(document).ready(function(e) { $('img[usemap]').rwdImageMaps(); }); </script>
<style type="text/css">
	/* #cntntsView ul > li { list-style-type: disc !important; } */
	#cntntsView ol > li { list-style-type: decimal !important; }
	.cntntsView_ImgDiv {margin-bottom: 20px;}
	.cntntsView_ImgDiv > img{ width: 100%;}
	
</style>
<c:set var="reqUri" value="${requestScope['javax.servlet.forward.request_uri']}"/>
<c:if test="${fn:indexOf(reqUri,'/apple/cm/cntnts/preview.do') > -1 }">
<link href="/css/sch/web/SCNU/sub.css" rel="stylesheet">
</c:if>
<div id="cntntsView">
	<c:choose>
		<c:when test="${empty cntntsInfo.cntntsView && cntntsInfo.cntntsImgYn ne 'Y' && cntntsViewPageCheckAt ne 'Y'}">
			<article id="coming">
				<p class="ac"><img src="/images/sch/ap/cm/img_coming.png" alt="Coming soon / 콘텐츠 준비중 입니다. 콘텐츠 내용이 준비가 되지 않았습니다. 가능한 빠른 시일내에 업데이트 하도록 하겠습니다."></p>
			</article>
		</c:when>
		<c:otherwise>
			<c:if test="${cntntsInfo.cntntsImgYn eq 'Y' }">
				<div class="cntntsView_ImgDiv">
					<!-- 웹접근성 조치 -->
					<c:if test="${cntntsInfo.cntntsId eq '7863'}">
						<img alt="
						학교 비전:음악으로 끼를 찾고 꿈을 키우며 재능을 꽃피우는 경남고성음악고등학교
						교육 목표:예술적 잠재력을 발견하고 전문적 음악 역량과 통합적 예술 소양을 함양한다
						학교 슬로건: 음악으로 꿈꾸고 예술로 성장한다
						중점 교육: 1. 음악 사람 교육
								음악을 삶과 연결하며, 삶과 지속적으로 관계 맺는 태도를 기른다.
								삶의 경험, 감정, 가치를 음악으로 해석하는 수업 운영
								성찰 중심 연주활동 운영(연습일지, 연주 성찰카드)
								1인 한 가지 음악 동아리 중심 일상적 음악활동 참여
								2. 끼 찾음 교육
								음악적 잠재력, 개성과 가능성을 발견하고 음악적 방향을 찾아간다.
								음악적 성향과 소질을 탐색하는 입대입 전공 지도
								자기만의 강점과 개성을 발견하는 무대 체험
								자기만의 음악적 표현 역량을 기르는 개인연습 활동
								3. 꿈 채움 교육
								음악적 꿈과 진로 방향을 구체화하고 실현하기 위한 경험을 쌓는다.
								진로연계형 전공수업 운영
								꿈 연계 자기주도 전공심화 프로젝트 운영
								전문 멘토링을 통한 진로탐색 구체화
								4. 재능인 교육
								전문성과 예술성을 갖춘 실연 중심 음악인으로 성장한다.
								연주, 창작, 앙상블 등 실연 중심 음악교육 활동
								예술적 기술, 표현력, 해석 등 전문 역량 심화
								콩쿠르, 공연, 프로젝트 활동을 통한 실천적 성취 경험 제공
								5. 예술 소양 교육
								통합적 예술감성과 창의성을 갖춘 문화예술 인재로 성장한다.
								인문학 기반의 창의적 사고를 키우는 통합 예술교육
								예술가적 태도와 협업 및 문화적 역량 함양교육
								지역사회와 함께하는 문화예술 활동 참여
								사회와 삶 속에서 음악의 가치와 역할을 인식하고 실천하는 교육
						" title="${cntntsInfo.cntntsImgTitle}" src="${cntntsInfo.cntntsImgPath}">
					</c:if>
					<c:if test="${cntntsInfo.cntntsId ne '7863'}">
						<img alt="${cntntsInfo.cntntsImgTitle}" title="${cntntsInfo.cntntsImgTitle}" src="${cntntsInfo.cntntsImgPath}">
					</c:if>
				</div>
			</c:if>
			<c:if test="${cntntsViewPageCheckAt eq 'Y'}">
				<c:import url="${targetPageInfo}"/>
			</c:if> 
			<c:out value="${cntntsInfo.cntntsView}" escapeXml="false"/>
			
			<c:if test="${hasAuth eq 'Y'}">
				<form id="updateUserCntntsForm" name="updateUserCntntsForm" method="post">
					<input type="hidden" name="mi" value="${mi}"/>
					<input type="hidden" name="cntntsId" value="${cntntsInfo.cntntsId}"/>
					<div class="ar mgt20">
						<a href="javascript:" title="수정" class="btn btn_yellow updateCntntsPageBtn">수정</a>
					</div>
				</form>
				
					<script>
					$(document).on(	"click", ".updateCntntsPageBtn", function() {
						$("#updateUserCntntsForm").attr('action', '/<c:out value="${ctx }"/>/cm/cntnts/updateUserCntntsPage.do').submit();
					});
				</script>
			</c:if>
		</c:otherwise>
	</c:choose>	
</div>


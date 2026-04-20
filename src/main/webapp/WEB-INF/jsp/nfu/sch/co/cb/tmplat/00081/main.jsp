<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!-- 로그인 -->
<div class="MC_box2">

	<div class="m_login_box081">
		<p class="tit">${mainViewLogin1}</p>
		<h2>${mainViewLogin2}</h2>
		<div class="m_login">
		
		<form id="clubLoginForm" method="POST">
		<c:import url="/sub/sch/common/club/commonClubLoginInfo.jsp"/>
		</form>
		</div>
	</div>
	
</div>
<!-- //로그인 -->

<!-- 메인이미지 -->
<div class="MC_box3">

	<div class="main_visual">
		<p>
			<img src="<c:out value="${clubImgInfoFilePath}"/>"
			alt="<c:out value="${clubImgInfoOrignlFileNm}"/>" width="${clubImgInfoFileWidth}"
			height="${clubImgInfoFileHeight}"/>
		</p>
	</div>

</div>
<!-- //메인이미지 -->

<div class="MC_box4">
	<!-- 메뉴 -->
	<div class="category081">
		<h2>동아리메뉴</h2>
		<ul>
			<li><a href="javascript:" onClick="javascript:goChMenu('chIr',this)" title="동아리소개">동아리소개</a></li>
			<c:forEach var="bbs" items="${chBbsList}">
				<li>
					<a href="javascript:" onClick="javascript:goChMenu('bbs',this)" data-id="<c:out value="${bbs.bbsId}"/>" title="<c:out value="${bbs.bbsSj}"/>">
					<c:out value="${bbs.bbsSj}" /></a>
				</li>
			</c:forEach>
			<li><a href="http://cls.edunet.net/" target="_blank" title="경남e학습터(새창)">경남e학습터</a></li>
		</ul>

	</div>
	<!-- //메뉴 -->
</div>

<!-- 게시판 영역 -->

<div class="MC_box5">
	<!-- 미니리스트 1 -->
	<div class="notice081_1">
		<h2>
			<c:out value="${firstMiniNm}" />
		</h2>
		<!--명칭변경 -->
		<ul class="list_box">
			<c:forEach var="first" items="${firstMiniList}" varStatus="status">
				<c:if test="${status.index < 4}"> 
				<li><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${first.nttSn}"/>&clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>"><c:out value="${first.nttSj}"/></a>
					<span class="date"><fmt:formatDate value="${first.regDt}" pattern="MM.dd" /></span></li>
				</c:if>
			</c:forEach>
		</ul>
		<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>" class="btn_more" title="더보기">더보기</a>
	</div>
	<!-- //미니리스트 1 -->
</div>

<div class="MC_box6">
	<!-- 미니리스트 2 -->
	<div class="notice081_2">
		<!--클래스 추가 -->
		<h2>
			<c:out value="${secondMiniNm}" />
		</h2>
		<!--명칭변경 -->
		<ul class="list_box">
			<c:forEach var="second" items="${secondMiniList}" varStatus="status">
				<c:if test="${status.index < 4}">
				<li>
					<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${second.nttSn}"/>&clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>"><c:out value="${second.nttSj}"/></a>
					<span class="date"><fmt:formatDate value="${second.regDt}" pattern="MM.dd" /></span>
				</li>
				</c:if>
			</c:forEach>
		</ul>
		<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>" class="btn_more" title="더보기">더보기</a>
	</div>
	<!-- //미니리스트 2 -->
</div>
<!-- //게시판 영역 -->

<!-- 포토갤러리 (미니리스트3)-->
<div class="MC_box9">
	<div class="gallery081">
		<h2>
			<c:out value="${thirdMiniNm}" />
		</h2>
		<div class="cnt">
			<ul>
				<c:forEach var="third" items="${thirdMiniList}" varStatus="status">
				<c:if test="${status.index < 2}">
				<li>
<%-- 					<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>"> --%>
					<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>&clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>">
					<span class="img"><img src="<c:out value="${third.flpth}"/>" alt="<c:out value="${thirdMiniNm}" />"></span>
					<span class="txt"><c:out value="${third.nttSj}"/></span>
					</a>
				</li>
				</c:if>
				</c:forEach>
			</ul>
			<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${thirdBbsId}"/>" class="btn_more" title="더보기">더보기</a>
		</div>
	</div>
</div>
<!-- //포토갤러리-->

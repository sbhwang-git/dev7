<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="sysWidgId" value="${param.sysWidgId }" />
<c:set var="RSwidgInfoNm" value="RSwidgInfo${sysWidgId }" />
<c:set var="RSwidgInfoData" value="${requestScope[RSwidgInfoNm] }" />
<!-- 다건 -->
<c:set var="listNm" value="RSwidgDetailList${sysWidgId }" />
<c:set var="listData" value="${requestScope[listNm] }" />
<!-- 단건 -->
<c:set var="infoNm" value="RSwidgDetailInfo${sysWidgId }" />
<c:set var="infoData" value="${requestScope[infoNm] }" />
<!-- 팝업 -->
<c:set var="popListNm" value="RSpopList${infoData.sysWidgDetailSn }" />
<c:set var="popZList" value="${requestScope[popListNm] }" />
<!-- 단건 게시판 게시물 -->
<c:set var="nttListNm" value="RSnttList${infoData.sysWidgDetailSn}" />
<c:set var="nttListData" value="${requestScope[nttListNm] }" />



<c:set var="imgCheck" value="N"/>
		<!-- 바로가기 -->
		<div class="M_link068">
			<ul>
				<c:forEach var="itm" items="${listData}" varStatus="status">
					<c:if test="${not empty itm.sysWidgDetailFlpth && itm.sysWidgDetailFlpth ne ''}">
						<c:set var="imgCheck" value="Y" />
					</c:if>
				</c:forEach>
				<c:choose>
					<c:when test="${imgCheck eq 'Y'}">
						<c:forEach var="itm" items="${listData}" varStatus="status">
								<li class="link_0${status.count }"><a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }">
								<p class="img"><img src="${itm.sysWidgDetailFlpth}" alt="${itm.sysWidgDetailAlt}" ></p>
								<p class="txt">${itm.sysWidgDetailNm}</p>
								<span>${itm.textData1}</span></a></li>
						</c:forEach>
					</c:when>
					<c:otherwise>
						<li class="link_01"><a href="#"> <p class="img"><img src="/images/sch/template/00187/main/068_link1_1.png" alt="학교알리미"></p><p class="txt">고입자료실</p><span>고입관련 진학 자료실입니다.</span></a></li>
						<li class="link_02"><a href="#"> <p class="img"><img src="/images/sch/template/00187/main/068_link1_2.png" alt="방과후학교"></p><p class="txt">교과 학습 자료</p><span>경남특수학교의 학습 자료실 입니다.</span></a></li>
						<li class="link_03"><a href="#"> <p class="img"><img src="/images/sch/template/00187/main/068_link1_3.png" alt="교원능력개발평가"></p><p class="txt">전&middot;입학관련 Q&amp;A </p><span>입학관련 질문과 답변 코너입니다.</span></a></li>
						<li class="link_04"><a href="#"> <p class="img"><img src="/images/sch/template/00187/main/068_link1_4.png" alt="디지털도서관"></p><p class="txt">전형요강</p><span>경남특수학교 신입생 전형요강입니다.</span></a></li>
					</c:otherwise>
				</c:choose>
			</ul>
		</div>
		<!-- //바로가기 --> 
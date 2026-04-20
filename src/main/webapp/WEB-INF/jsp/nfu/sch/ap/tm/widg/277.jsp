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
		<div class="M_link032">
				<c:forEach var="itm" items="${listData}" varStatus="status">
					<c:if test="${not empty itm.sysWidgDetailNm && !empty itm.sysWidgDetailNm}">
						<c:set var="imgCheck" value="Y" />
					</c:if>
				</c:forEach>
			<ul>
			<c:choose>
				<c:when test="${imgCheck eq 'Y' }">
					<c:forEach var="itm" items="${listData}" varStatus="status">
							<li class="link_0${status.count }">
								<p class="img">
								<img src="/images/sch/template/00120/main/032_link1_${status.count }.png" alt="${itm.sysWidgDetailAlt}" ></p>
								<p class="txt">${itm.sysWidgDetailNm}</p><span>${itm.textData1}</span>
								<a href="${itm.sysWidgDetailUrl}" target="${itm.sysWidgDetailTrgt }">바로가기</a>
							</li>
					</c:forEach>
				</c:when>
				<c:otherwise>
                    <li class="link_01">
                    	<p class="img"><img src="/images/sch/template/00120/main/032_link1_1.png"></p>
                        <p class="txt">고입자료실</p><span>고입관련 진학 자료실입니다.</span>
                    	<a href="#" class="btn_more" title="바로가기">바로가기</a> 
					</li>
                    <li class="link_02">
                    	<p class="img"><img src="/images/sch/template/00120/main/032_link1_2.png"></p>
	                    <p class="txt">교과 학습 자료</p><span>경남중학교의 학습 자료실 입니다.</span>
	                    <a href="#" class="btn_more" title="바로가기">바로가기</a> 
                    </li>
                    <li class="link_03">
                		<p class="img"><img src="/images/sch/template/00120/main/032_link1_3.png"></p>
                        <p class="txt">전&middot;입학관련 Q&amp;A </p><span>입학관련 질문과 답변 코너입니다.</span>
                        <a href="#" class="btn_more" title="바로가기">바로가기</a> 
                    </li>
                    <li class="link_04">
                    	<p class="img"><img src="/images/sch/template/00120/main/032_link1_4.png"></p>
                        <p class="txt">전형요강</p><span>경남중학교 신입생 전형요강입니다.</span>
                        <a href="#" class="btn_more" title="바로가기">바로가기</a> 
					</li>
				</c:otherwise>
			</c:choose>
			</ul>
		</div>
		<!-- //바로가기 --> 



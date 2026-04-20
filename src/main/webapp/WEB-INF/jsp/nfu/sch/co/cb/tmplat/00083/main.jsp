<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<div class="MC_wrap1">

	<div class="MC_box1">
		<div class="main_visual">
			<p>
				<img src="<c:out value="${clubImgInfoFilePath}"/>"
					alt="<c:out value="${clubImgInfoOrignlFileNm}"/>"
					width="${clubImgInfoFileWidth}" height="${clubImgInfoFileHeight}" />
			</p>
		</div>
	</div>


</div>


<div class="MC_wrap2">
	<div class="MC_box3">
		<!-- 샘플게시판1 -->
		<div class="notice083_1">
			<h2>
				<img src="/images/sch/co/cb/template/00083/main/083_icon_specker.png">
				<c:out value="${firstMiniNm}" />
			</h2>
			<ul class="list_box">
				<c:forEach var="first" items="${firstMiniList}" varStatus="status">
					<c:if test="${status.index < 5}">
						<li><span class="text"><a
								href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${first.nttSn}"/>&clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>"><c:out
										value="${first.nttSj}" /></a></span> <span class="date"><fmt:formatDate
									value="${first.regDt}" pattern="MM.dd" /></span></li>
					</c:if>
				</c:forEach>
			</ul>
			<a
				href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>"
				class="btn_more" title="더보기">더보기</a>
			<!-- //샘플게시판1 -->
		</div>
	</div>

	<div class="MC_box4">
		<!-- 샘플게시판2 -->
		<div class="notice083_2">
			<h2>
				<img src="/images/sch/co/cb/template/00083/main/083_icon_specker.png">
				<c:out value="${secondMiniNm}" />
			</h2>
			<ul class="list_box">
				<c:forEach var="second" items="${secondMiniList}" varStatus="status">
					<c:if test="${status.index < 5}">
						<li><span class="text"><a
								href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${second.nttSn}"/>&clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>"><c:out
										value="${second.nttSj}" /></a></span> <span class="date"><fmt:formatDate
									value="${second.regDt}" pattern="MM.dd" /></span></li>
					</c:if>
				</c:forEach>
			</ul>
			<a
				href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>"
				class="btn_more" title="더보기">더보기</a>
			<!-- //샘플게시판2 -->
		</div>
	</div>

	<div class="MC_box5">
		<!-- 행사앨범 -->
		<div class="gallery083">
			<h2>
				<img src="/images/sch/co/cb/template/00083/main/083_icon_painter.png">
				<c:out value="${thirdMiniNm}" />
			</h2>
			<ul>
				<c:forEach var="third" items="${thirdMiniList}" varStatus="status">
					<c:if test="${status.index < 2}">
						<li>
							<%-- 									<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>"> --%>
							<a
							href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>&clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>">
								<span class="img"><img
									src="<c:out value="${third.flpth}"/>"
									alt="<c:out value="${thirdMiniNm}" />"></span> <span class="txt"><c:out
										value="${third.nttSj}" /></span>
						</a>
						</li>
					</c:if>
				</c:forEach>
			</ul>
			<a
				href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clubHmpgId=<c:out value="${clubHmpgId}"/>&clubTmplatId=<c:out value="${clubTmplatId}"/>&bbsId=<c:out value="${thirdBbsId}"/>"
				class="btn_more" title="더보기">더보기</a>
			<!-- //행사앨범 -->
		</div>
	</div>


</div>

<!--MC_wrap3 시작-->
<div class="MC_wrap3">
	<!-- 로그인 -->
	<div class="MC_box7">
		<div class="m_login_box083">
			<h2>
				<img src="/images/sch/co/cb/template/00083/main/083_icon_login.png">${mainViewLogin1}<span>${mainViewLogin2}</span>
			</h2>
			<div class="m_login">

				<form id="clubLoginForm" method="POST">
					<c:import url="/sub/sch/common/club/commonClubLoginInfo.jsp" />
				</form>
			</div>
		</div>

	</div>
	<!-- //로그인 -->

	<div class="MC_box8">
		<!-- 카테고리 -->
		<div class="category083">
			<h2>동아리메뉴</h2>
			<p class="img">
				<img src="/images/sch/co/cb/template/00083/main/083_icon_category.png"
					alt="">
			</p>
			<ul>
				<li><a href="javascript:"
					onClick="javascript:goChMenu('chIr',this)" title="동아리소개">동아리소개</a></li>

				<c:forEach var="bbs" items="${chBbsList}">
					<li><a href="javascript:"
						onClick="javascript:goChMenu('bbs',this)"
						data-id="<c:out value="${bbs.bbsId}"/>"
						title="<c:out value="${bbs.bbsSj}"/>"> <c:out
								value="${bbs.bbsSj}" /></a></li>
				</c:forEach>
				<li><a href="http://cls.edunet.net/" target="_blank"
					title="경남e학습터(새창)">경남e학습터</a></li>
			</ul>
		</div>
		<!-- //카테고리 -->
	</div>

</div>
<!--//MC_wrap3 끝-->
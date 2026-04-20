<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:if test="${survay eq 'N'}">
<style>
.category081 ul {height: 550px;}   
.MC_box4 {height: 605px;}
 
.MC_box8{margin:20px 20px 2px 20px;}


@media (max-width: 800px){
.MC_box8 {margin:0;}
}
</style>
</c:if>
<c:if test="${clasReprsnt ne ''}">
<!-- 우리반 급훈-->
<div class="MC_box1">
	<div class="class_slogun081">
		<h2>우리반 급훈</h2>
		<hr>
		<p>${clasReprsntmain}</p>
	</div>
</div>
<!-- //우리반 급훈 -->
</c:if>

<!-- 로그인 -->
<div class="MC_box2">

	<div class="m_login_box081">
		<p class="tit">${mainViewLogin1}</p>
		<h2>${mainViewLogin2} </h2>
		<div class="m_login">
		
		<form id="clasLoginForm" method="POST">
		
		<c:import url="/sub/sch/common/clas/commonClasLoginInfo.jsp"/>
		</form>
		</div>
	</div>
	
</div>
<!-- //로그인 -->

<!-- 메인이미지 -->
<div class="MC_box3">

	<div class="main_visual">
		<p>
			<img src="<c:out value="${clasImgInfoFilePath}"/>"
			alt="<c:out value="${clasImgInfoOrignlFileNm}"/>" width="${clasImgInfoFileWidth}"
			height="${clasImgInfoFileHeight}"/>
		</p>
	</div>

</div>
<!-- //메인이미지 -->

<div class="MC_box4">
	<!-- 메뉴 -->
	<div class="category081" id ="category081">
		<h2>학급메뉴</h2>
		<ul>
			<li><a href="javascript:" onClick="javascript:goChMenu('chIr',this)" title="급훈/학급소개">학급소개</a></li>
			<c:if test="${schdul ne 'N'}">
			<li><a href="javascript:" onClick="javascript:goChMenu('schdul',this)" title="시간표">시간표</a></li>
			</c:if>
			<c:forEach var="bbs" items="${chBbsList}">
				<li>
					<a href="javascript:" onClick="javascript:goChMenu('bbs',this)" data-id="<c:out value="${bbs.bbsId}"/>" title="<c:out value="${bbs.bbsSj}"/>">
					<c:out value="${bbs.bbsSj}" /></a>
				</li>
			</c:forEach>
			
			<c:if test="${eduNet ne 'N'}">
			<li><a href="http://cls.edunet.net/" target="_blank" title="경남e학습터(새창)">경남e학습터</a></li>
			</c:if>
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
				<li><a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${first.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>"><c:out value="${first.nttSj}"/></a>
					<span class="date"><fmt:formatDate value="${first.regDt}" pattern="MM.dd" /></span></li>
				</c:if>
			</c:forEach>
		</ul>
		<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${firstBbsId}"/>" class="btn_more" title="더보기">더보기</a>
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
					<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${second.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>"><c:out value="${second.nttSj}"/></a>
					<span class="date"><fmt:formatDate value="${second.regDt}" pattern="MM.dd" /></span>
				</li>
				</c:if>
			</c:forEach>
		</ul>
		<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${secondBbsId}"/>" class="btn_more" title="더보기">더보기</a>
	</div>
	<!-- //미니리스트 2 -->
</div>
<!-- //게시판 영역 -->

<c:if test="${survay ne 'N'}">
<div class="MC_box7">
		<!--우리반 투표-->
		<div class="survay">
			<h2>
				우리반 <span>투표</span>
			</h2>
			<div class="cnt">
			<form name="voteForm" id="voteForm" method="post">   
			<c:if test="${!empty chVoteInfo}">
				<input type="hidden" id="voteNm" name="voteNm" value="<c:out value="${chVoteInfo.voteSn}"/>"/>  
				<input type="hidden" id="kind" name="kind" value="<c:out value="${chVoteInfo.kind}"/>"/>
				<input type="hidden" id="clasHmpgId" name="clasHmpgId" value="<c:out value="${clasHmpgId}"/>"/>
				
				<p class="survay_text"><c:out value="${chVoteInfo.voteSj}"/> </p>
				<ul>
					<c:forEach var="vT" items="${voteIteminfo}" > 
		       			<li>
		       				<input name="iemSn" type="radio" id="<c:out value="${vT.iemSn}"/>" value="<c:out value="${vT.iemSn}"/>"> 
							<label for="<c:out value="${vT.iemSn}"/>"><c:out value="${vT.voteQesitm}"/></label>
		           		</li>
		       		</c:forEach>
				</ul>
				<p class="btn_box">
					<span class="vote"><a href="#" onClick ="viewVote()">투표하기</a></span>
					<span class="result"><a	href="#" onClick ="viewResult()">결과보기</a></span>
				</p>
			</c:if>
			</form>
			</div>
		</div>
		<!--//우리반 투표-->
</div>
</c:if>
<c:if test="${schdul ne 'N'}">
<!--우리간시간표 -->
<div class="MC_box8">
	<div class="schedule081">
		<h2>우리반 시간표</h2>
		<div class="inner">
			<table>
				<caption>시간표</caption>
				<colgroup>
					<col style="width: 16%">
					<col style="width: 12%">
					<col style="width: 12%">
					<col style="width: 12%">
					<col style="width: 12%">
					<col style="width: 12%">
				</colgroup>
				<thead>
					<tr>
						<th scope="col">&nbsp;</th>
						<th scope="col">월</th>
						<th scope="col">화</th>
						<th scope="col">수</th>
						<th scope="col">목</th>
						<th scope="col">금</th>
					</tr>
				</thead>
				<tbody>
					<c:forEach var="cSchdul" items="${clasSchdulList}">
						<tr>
							<td><b><c:out value='${cSchdul.clasSchdulPd }' /></b>교시</td>
							<td><c:out value='${cSchdul.clasMonSchdul }' /></td>
							<td><c:out value='${cSchdul.clasTuesSchdul }' /></td>
							<td><c:out value='${cSchdul.clasWedSchdul }' /></td>
							<td><c:out value='${cSchdul.clasThurSchdul }' /></td>
							<td><c:out value='${cSchdul.clasFriSchdul }' /></td>
						</tr>
					</c:forEach>
				</tbody>
			</table>
		</div>
	</div>
</div>
<!--//우리반시간표-->
</c:if>

<!-- 포토갤러리 (미니리스트3)-->
<c:choose>
<c:when test="${schdul eq 'N'}">
<style>
.MC_box9 {width:739px}
@media (max-width: 800px){
.MC_box9 {width:100%}
}
</style>
<div class="MC_box9">
	<div class="gallery081">
		<h2>
			<c:out value="${thirdMiniNm}" />
		</h2>
		<div class="cnt">
			<ul>
				<c:forEach var="third" items="${thirdMiniList}" varStatus="status">
				<c:if test="${status.index < 5}">
				<li>
<%-- 					<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>"> --%>
					<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>">
					<span class="img"><img src="<c:out value="${third.flpth}"/>" alt="<c:out value="${thirdMiniNm}" />"></span>
					<span class="txt"><c:out value="${third.nttSj}"/></span>
					</a>
				</li>
				</c:if>
				</c:forEach>
			</ul>
			<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${thirdBbsId}"/>" class="btn_more" title="더보기">더보기</a>
		</div>
	</div>
</div>
</c:when>
<c:otherwise>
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
					<a href="/${ctx}/na/ntt/selectNttInfo.do?nttSn=<c:out value="${third.nttSn}"/>&clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>">
					<span class="img"><img src="<c:out value="${third.flpth}"/>" alt="<c:out value="${thirdMiniNm}" />"></span>
					<span class="txt"><c:out value="${third.nttSj}"/></span>
					</a>
				</li>
				</c:if>
				</c:forEach>
			</ul>
			<a href="/<c:out value="${ctx}"/>/na/ntt/selectNttList.do?clasHmpgId=<c:out value="${clasHmpgId}"/>&clasTmplatId=<c:out value="${clasTmplatId}"/>&bbsId=<c:out value="${thirdBbsId}"/>" class="btn_more" title="더보기">더보기</a>
		</div>
	</div>
</div>

</c:otherwise>
</c:choose>
<!-- //포토갤러리-->

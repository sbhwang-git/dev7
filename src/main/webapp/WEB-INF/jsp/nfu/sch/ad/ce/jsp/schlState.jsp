<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<c:set var="schlCode" value="${insttCode}"/>
<c:choose>
	<%-- 예외조건추가시 적용 --%>
	<c:when test="${ctx eq ''}">
		<c:set var="schlCode" value=""/>
	</c:when>
	<c:otherwise>
		<%-- 기본설정 --%>
		<c:set var="schlCode" value="${insttCode}"/>
	</c:otherwise>
</c:choose>

<!-- 페이지뷰 -->
<style>
.box_st1 {position:relative; padding:10px 20px; font-family:"NotoR"; line-height:1.4; border-top:1px solid #c8d1db; border-left:1px solid #c8d1db; border-bottom:1px solid #9298af; border-right:1px solid #9298af; border-radius:10px; overflow:hidden; background:#f7f9fa;}
</style>
<!-- 페이지뷰 -->

<c:if test="${ctx ne 'seosang-h' && ctx ne 'sindeung-mh' && ctx ne 'jinseo-m' }">
	
	<div id="all-scroll">
		<div class="page">
			<div class="box_st1 ac">
				<br> <br>아래 사이트 바로가기를 클릭해주세요<br> <br> <a style="color: red;" href="https://www.schoolinfo.go.kr/index.jsp?HG_CD=<c:out value='${insttCode}'/>" target="_blank" title="새창열기" rel="noopener noreferrer">☞
					사이트 바로가기</a><br> <br>
			</div>
		</div>
	</div>
</c:if>


<c:if test="${ctx eq 'seosang-h'}" >
	<div id="all-scroll">
		<div class="page">
			<div class="box_st1 ac">
				<br> <br>아래 사이트 바로가기를 클릭해주세요<br> <br> <a style="color: red;" href="https://www.schoolinfo.go.kr/index.jsp?HG_CD=S100002836" target="_blank" title="새창열기" rel="noopener noreferrer">☞
					사이트 바로가기 (서상중학교)</a><br> <br>
			</div>
		</div>
	</div>
	
	<div id="all-scroll" class="mgt30">
		<div class="page">
			<div class="box_st1 ac">
				<br> <br>아래 사이트 바로가기를 클릭해주세요<br> <br> <a style="color: red;" href="https://www.schoolinfo.go.kr/index.jsp?HG_CD=S100000600" target="_blank" title="새창열기" rel="noopener noreferrer">☞
					사이트 바로가기 (서상고등학교)</a><br> <br>
			</div>
		</div>
	</div>
</c:if>


<c:if test="${ctx eq 'sindeung-mh'}" >
<div id="all-scroll">
		<div class="page">
			<div class="box_st1 ac">
				<br> <br>아래 사이트 바로가기를 클릭해주세요<br> <br> <a style="color: red;" href="https://www.schoolinfo.go.kr/index.jsp?HG_CD=S100001692" target="_blank" title="새창열기" rel="noopener noreferrer">☞
					사이트 바로가기 (신등중학교)</a><br> <br>
			</div>
		</div>
	</div>
	
	<div id="all-scroll" class="mgt30">
		<div class="page">
			<div class="box_st1 ac">
				<br> <br>아래 사이트 바로가기를 클릭해주세요<br> <br> <a style="color: red;" href="https://www.schoolinfo.go.kr/index.jsp?HG_CD=S100000611" target="_blank" title="새창열기" rel="noopener noreferrer">☞
					사이트 바로가기 (신등고등학교)</a><br> <br>
			</div>
		</div>
	</div>
</c:if>

<c:if test="${ctx eq 'jinseo-m'}" >
<div id="all-scroll">
		<div class="page">
			<div class="box_st1 ac">
				<br> <br>아래 사이트 바로가기를 클릭해주세요<br> <br> <a style="color: red;" href="https://www.schoolinfo.go.kr/index.jsp?HG_CD=S100001952" target="_blank" title="새창열기" rel="noopener noreferrer">☞
					사이트 바로가기 (진서중학교)</a><br> <br>
			</div>
		</div>
	</div>
	
	<div id="all-scroll" class="mgt30">
		<div class="page">
			<div class="box_st1 ac">
				<br> <br>아래 사이트 바로가기를 클릭해주세요<br> <br> <a style="color: red;" href="https://www.schoolinfo.go.kr/index.jsp?HG_CD=S100000653" target="_blank" title="새창열기" rel="noopener noreferrer">☞
					사이트 바로가기 (진서고등학교)</a><br> <br>
			</div>
		</div>
	</div>
</c:if>

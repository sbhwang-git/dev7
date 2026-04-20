<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:set var="schlCode" value="${insttCode}"/>
<c:choose>
	<%-- 예외조건추가시 적용 --%>
	<c:when test="${ctx eq ''}">
		<c:set var="schlCode" value=""/>
	</c:when>
	<c:otherwise>
		<%-- 기본설정 --%>
		<c:set var="schlCode" value="${insttCode }"/>
	</c:otherwise>
</c:choose>

<!-- 페이지뷰 -->
<div>
	<div style="text-align: center;"><iframe id="linkFrame" src="https://www.schoolinfo.go.kr/ei/ss/Pneiss_b01_s0.do?HG_CD=<c:out value='${insttCode}'/>" width="100%" height="600" scrolling="auto" frameborder="0" title="학교현황 내용 프레임"></iframe></div>
</div>
<!-- //페이지뷰 -->
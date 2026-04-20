<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%
	request.setAttribute("domainName",(String)request.getServerName());
	request.setAttribute("serverPort",(int)request.getServerPort());
	request.setAttribute("actionURL",(String)request.getAttribute("javax.servlet.forward.request_uri"));
	request.setAttribute("urlInfo",(String)request.getQueryString());
%>
<%-- 실제사용도메인정보 --%>
<c:set var="realDomain" value="www.cne.go.kr"/>
<%-- 실제사용시스템정보 --%>
<c:set var="realSysIdList" value="##"/>

<%-- 포트정보 --%>
<c:set var="returnServerPort" value="${serverPort}"/>
<c:if test="${returnServerPort eq 80 || returnServerPort eq 443}">
	<c:set var="returnServerPort" value=""/>
</c:if>

<%-- 도메인정보에서 획득할 시스템아이디 --%>
<c:set var="returnSysId" value=""/>

<%-- 최종반환 URL정보 --%>
<c:set var="returnUrl" value=""/>

<%-- 
현재접속한 도메인이 지정된 실제 사용도메인정보(realDomain)와 일치하지 않고 localhost도 아닐 경우 
현재접속한 도메인정보에서 시스템아이디를 획득  
--%>
<c:if test="${domainName ne realDomain && domainName ne 'localhost' && domainName ne '1.222.57.68' && domainName ne '1.222.57.69' && !fn:startsWith(domainName,'192.')}">
	<%-- 시스템아이디가 실제시스템아이디목록(realSysIdList)에 존재하지 않을 경우 대표홈페이지로 이동한다. --%>
	<c:set var="domainNameList" value="${fn:split(domainName,'.')}"/>
	<c:forEach var="domainNameInfo" items="${domainNameList}" varStatus="domainNameCount">
		<%-- 기초비교정보로 사용할 시스템아이디를 첫번째도메인정보(서브도메인)에서 획득 --%>
		<c:if test="${domainNameCount.index == 0}" >
		<c:set var="domainNameInfo_target_check" value="#${domainNameInfo}#"/>
			<c:choose>
				<c:when test="${fn:indexOf(realSysIdList,domainNameInfo_target_check) > -1}">
					<c:set var="returnSysId" value="${domainNameInfo}"/>
				</c:when>
				<c:otherwise>
					<c:set var="returnSysId" value="cne"/>
				</c:otherwise>
			</c:choose>
		</c:if>
	</c:forEach>
</c:if>

<%--
현재접속한 도메인이 지정된 실제 사용도메인정보(realDomain)와 일치하지 않고 localhost도 아니고, 획득한 시스템아이디 정보가 존재할 경우
해당 URL로 변환하여 리턴하도록 스크립트 생성
--%>
<c:if test="${domainName ne realDomain && domainName ne 'localhost' && returnSysId ne '' && domainName ne '1.222.57.68' && domainName ne '1.222.57.69' && !fn:startsWith(domainName,'192.')}">
	<%-- 접속한 URL액션정보 --%>
	<c:set var="joinUrlInfo" value=""/>
	<c:if test="${not empty actionURL && actionURL ne ''}">
		<c:choose>
			<c:when test="${not empty urlInfo && urlInfo ne ''}">
				<c:set var="joinUrlInfo" value="${actionURL}?${urlInfo}"/>
			</c:when>
			<c:otherwise>
				<c:set var="joinUrlInfo" value="${actionURL}"/>
			</c:otherwise>
		</c:choose>
	</c:if>
	<c:choose>
		<c:when test="${returnServerPort ne ''}">
			<c:choose>
				<c:when test="${joinUrlInfo ne ''}">
					<c:set var="returnUrl" value="http://${realDomain}:${returnServerPort}${joinUrlInfo}"/>
				</c:when>
				<c:otherwise>
					<c:set var="returnUrl" value="http://${realDomain}:${returnServerPort}/${returnSysId}/main.do"/>
				</c:otherwise>
			</c:choose>
		</c:when>
		<c:otherwise>
			<c:choose>
				<c:when test="${joinUrlInfo ne ''}">
					<c:set var="returnUrl" value="http://${realDomain}${joinUrlInfo}"/>
				</c:when>
				<c:otherwise>
					<c:set var="returnUrl" value="http://${realDomain}/${returnSysId}/main.do"/>
				</c:otherwise>
			</c:choose>
		</c:otherwise>
	</c:choose>
	<script>
		location.href="${returnUrl}";
	</script>
</c:if>

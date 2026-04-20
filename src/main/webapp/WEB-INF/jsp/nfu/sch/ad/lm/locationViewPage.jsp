<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
	
	<c:set var="checkLocationCntntsType" value="${fn:replace(sysLocationInfo.locationCntntsTy,' ','')}"/>
	<c:choose>
		<c:when test="${checkLocationCntntsType eq 'N' || checkLocationCntntsType eq 'D'}">
			<c:import url="/WEB-INF/jsp/nfu/sch/ad/lm/locationViewPage1.jsp" />
		</c:when>
		<c:otherwise>
			<c:import url="/WEB-INF/jsp/nfu/sch/ad/lm/locationViewPage1.jsp" />
		</c:otherwise>
	</c:choose>

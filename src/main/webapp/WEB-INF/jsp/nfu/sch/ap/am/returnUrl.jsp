<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:set var="realReturnUrl" value="${returnUrl}"/>
<c:if test="${not empty mi && mi != ''}">
	<c:set var="realReturnUrl" value="${returnUrl}?mi=${mi}"/>
</c:if>
<script>
	location.href="<c:out value="${realReturnUrl}"/>";	
</script>
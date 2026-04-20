<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@page	import="egovframework.nfu.utlsch.SystemSchSessionInfo"%>
<%@page	import="egovframework.nfu.utlsch.AddonUtil"%>
<%@page	import="java.util.Map"%>
<c:set var="returnSysId" value="help"/>
<c:if test="${not empty ctx && ctx ne 'apple'}">
	<c:set var="returnSysId" value="${ctx}"/>
</c:if>

<script>


alert('민원관리 접근권한이 없습니다.');
location.href="/help/main.do";
</script>

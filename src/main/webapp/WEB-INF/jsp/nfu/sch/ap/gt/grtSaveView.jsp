<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="sysInfoKey" value="${ssId }_SSsysInfo_${ctx }" />	
<c:set var="sysInfo" value="${sessionScope[sysInfoKey]}" />

<script>
	$(document).ready(function(){
		if('<c:out value="${sysInfo.webUseAt }" />' === 'Y'){
			$('#page_title_wb').text("인사말 (미리보기)");
			$('#side_content_wb h1').text("인사말");
		}else{
			$('#pageTitle').text("인사말 (미리보기)");
			$('#sideContent h1').text("인사말");			
		}
	});
</script>
<c:import url="/WEB-INF/jsp/nfu/sch/ap/gt/grtView.jsp" />
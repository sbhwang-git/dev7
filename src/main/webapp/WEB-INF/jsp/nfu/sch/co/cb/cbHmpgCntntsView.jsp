<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>
<style>
.clubIntrcnDiv{margin-top:50px}
</style>
<script>
$(document).ready(function(){
	$('#pageTitle').text("동아리소개");
	$('#subContent h1').text("동아리소개");
});

</script>
                	<form method="post" name="cvChIrForm" id ="cvChIrForm" method="post">         
                	<c:set var="club" value="${ssId }_SSclubHmpgInfo_${clubHmpgId}" />             
                	<input type="hidden" id = "clubHmpgId"  name="clubHmpgId"  value="<c:out value="${sessionScope[club].clubHmpgId }"/>" />   
                   	<input type="hidden" name="sysId" id ="sysId"  value="<c:out value="${ctx }"/>" />
                    
<%--                        <div id ="clubReprsntDiv">
                        <h6 class="tit2 mgt20">급훈</h6>
							<c:out value="${clubReprsnt }" escapeXml="false"/>
					   </div> --%>
					  
					   <div class ="clubIntrcnDiv">
						<h6 class="tit2 mgt20">동아리소개</h6>
	                 	 	<c:out value="${clubIntrcn }" escapeXml="false"/>
				       </div>
					</form>
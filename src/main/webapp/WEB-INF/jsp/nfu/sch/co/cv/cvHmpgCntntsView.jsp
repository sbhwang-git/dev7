<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>
<style>
.clasIntrcnDiv{margin-top:50px}
</style>
<script>
$(document).ready(function(){
	$('#pageTitle').text("급훈/학급소개");
});

</script>
                	<form method="post" name="cvChIrForm" id ="cvChIrForm" method="post">         
                	<c:set var="clas" value="${ssId }_SSclasHmpgInfo_${clasHmpgId}" />             
					<input type="hidden" id = "srchClasYear" name="srchClasYear" value="<c:out value="${sessionScope[clas].clasYear }"/>" />
                	<input type="hidden" id = "clasHmpgId"  name="clasHmpgId"  value="<c:out value="${sessionScope[clas].clasHmpgId }"/>" />   
                   	<input type="hidden" name="sysId" id ="sysId"  value="<c:out value="${ctx }"/>" />
                    
                       <div id ="clasReprsntDiv">
                        <h6 class="tit2 mgt20" style="padding-bottom:35px;">급훈</h6>
							<c:out value="${clasReprsnt }" escapeXml="false"/>
					   </div>
					  
					   <div class ="clasIntrcnDiv">
						<h6 class="tit2 mgt20" style="padding-bottom:35px;">학급소개</h6>
	                 	 	<c:out value="${clasIntrcn }" escapeXml="false"/>
				       </div>
					</form>
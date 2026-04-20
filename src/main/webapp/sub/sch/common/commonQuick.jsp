<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
	<c:set var="sysInfo1" value="${ssId }_SSsysInfo_${ctx }" />	
	<c:set var="sysInfo" value="${sessionScope[sysInfo1] }" />
<c:if test="${sysInfo.highSpeedMenu eq 'Y'}">
	<%-- <link href="/css/sch/web/common/quickMenuSub.css" rel="stylesheet"/> --%>
	<script type="text/javascript">
	$(function(){
		selectAutoChViewList();
		function selectAutoChViewList(){
			var quickListHtml= "";
			var optionPtrn = "<li><a href='%URL'%TARGET%TITLE>%DATA</a></li>";
			$.ajax({
				type : "POST",
				url : "/<c:out value="${ctx}"/>/gl/link/selectLinkList.do",
				contentType:"application/json",
				success : function(result){
					for(var i=0;i<result.length;i++){
						<%-- 바로가기 문구 정보 --%> 
						var glanWordsInfo = result[i].glanWordsInfo;
						<%-- 바로가기 링크 정보 --%>
						var glanLinkInfo = result[i].glanLinkInfo;
						<%-- 바로가기 링크 사용 유무 --%>
						var glanLinkUseAt = result[i].glanLinkUseAt;
						<%-- 새창여부 --%>
						var newWinAt = result[i].newWinAt;
						if(glanLinkUseAt == "Y"){
							<%-- 새창태그생성 --%>
							var targetInfo = "";
							var titleAddMsg = "";
							if(newWinAt == "Y"){
								targetInfo = " target='_blank' ";
								titleAddMsg ="(새창)";
							}
							<%-- 바로가기 링크보완 --%>
							if(glanLinkInfo.indexOf("http://") < 0 && glanLinkInfo.indexOf("https://") < 0){
								glanLinkInfo = "http://"+glanLinkInfo;
							} 
							<%-- 바로가기링크정보 사용 --%>
							quickListHtml += optionPtrn.replace('%URL', glanLinkInfo).replace('%TARGET',targetInfo).replace('%TITLE', ' title="'+glanWordsInfo+" 바로가기"+titleAddMsg+'"').replace('%DATA',glanWordsInfo);
						}
 					}
					$('#quickList').html(quickListHtml);
				},
				error : function(result){   
					alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
				}	
			});
		}
				
	})		
 	</script>
 	<c:if test="${sysInfo.highSpeedMenu eq 'Y' && sysInfo.gradeGroup eq 'N'}">
		<script type="text/javascript">
			$(function () {
				var currentPosition = parseInt($(".w_quick_ng").css("top"));
				$(window).scroll(function () { 
					var curpos = $(window).scrollTop();
					$(".w_quick_ng").stop().animate({"top":curpos + currentPosition+"px"});
					// ,"bottom": currentPosition + "px"
				});
			});
		</script>
		<!-- 퀵메뉴 -->
		<c:choose>
			<c:when test="${param.areaYn eq 'Y'}">
				<div class="w_quick2">	
			</c:when>
			<c:otherwise>
				<div class="w_quick">
			</c:otherwise>
		</c:choose>
				<h2>퀵메뉴</h2>
				<ul id="quickList">
				</ul>
			</div>
	<!-- //퀵메뉴 -->  	
 	</c:if>
 	<c:if test="${sysInfo.highSpeedMenu eq 'Y' && sysInfo.gradeGroup eq 'Y'}">
		<script type="text/javascript">
			$(window).scroll(function () {
				var height = $(document).scrollTop();
				log(height);
			});
			function log(str){
				$('#log').text(str);
			}
 		</script>

		<!-- 퀵메뉴 -->
		<c:if test="${sysInfo.highSpeedMenu eq 'Y' && sysInfo.gradeGroup eq 'Y'}"><%--quickArea 사용하는 템플릿의 경우 클래스 이름 변경--%>
			<c:choose>
				<c:when test="${param.areaYn eq 'Y'}">
					<div class="w_quick2">	
				</c:when>
				<c:otherwise>
					<div class="w_quick">
				</c:otherwise>
			</c:choose>
						<h2>퀵메뉴</h2>
						<ul id="quickList">
						</ul>
					</div>
		</c:if>
		<c:if test="${sysInfo.highSpeedMenu eq 'Y' && sysInfo.gradeGroup eq 'N'}">
			<div class="w_quick_ng">
				<h2>퀵메뉴</h2>
				<ul id="quickList_ng">
				</ul>
			</div>	
		</c:if>
		<!-- //퀵메뉴 --> 
	</c:if>
	
</c:if>
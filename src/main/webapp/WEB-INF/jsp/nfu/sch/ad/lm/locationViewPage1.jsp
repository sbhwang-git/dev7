<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
			 				
<style>
.tit1 { padding-left:32px; font-size:20px; line-height:1.6; font-family:"NanumSquareB"; color:#111; background:url("/ad/sch/lm/images/sub/tit_1.png") no-repeat left 7px; }
.list_st1 li { padding: 5px 0 5px 10px;font-size:14px;line-height:1.5;font-family:"NotoR";color:#111;background: url("/ad/sch/lm/images/sub/bu1.png") no-repeat left 14px; }
.fs_map .root_daum_roughmap { width:100% !important; }
.root_daum_roughmap .wrap_btn_zoom button:focus {border: black solid 1px !important;}
</style>

<script>
(function(){var c=(location.protocol=="https:")?"https:":"http:";var a="6af7869e";if(window.daum&&window.daum.roughmap&&window.daum.roughmap.cdn){return}window.daum=window.daum||{};window.daum.roughmap={cdn:a,URL_KEY_DATA_LOAD_PRE:c+"//t1.daumcdn.net/roughmap/",url_protocal:c};var b=c+"//t1.daumcdn.net/kakaomapweb/place/jscss/roughmap/"+a+"/roughmapLander.js";document.write('<script charset="UTF-8" src="'+b+'"><\/script>')})();

</script>
		<%-- 오시는길 키값(1,2) 설정 --%>
		<c:set var="settingLocationKey1" value="${sysLocationInfo.locationKey1}"/>
		<c:set var="settingLocationKey2" value="${sysLocationInfo.locationKey2}"/>
		<c:if test="${empty settingLocationKey1 || settingLocationKey1 eq ''}">
			<c:set var="settingLocationKey1" value=""/>
		</c:if>
		<c:if test="${empty settingLocationKey2 || settingLocationKey2 eq ''}">
			<c:set var="settingLocationKey2" value=""/>
		</c:if>
		
		<%-- 오시는길 주소, 연락처, 길찾기URL 설정 --%>
		<c:set var="settingLocationAddInfo1" value="${sysLocationInfo.locationAddInfo1}"/>		
		<c:if test="${empty settingLocationAddInfo1}">
			<c:set var="settingLocationAddInfo1" value="" />
		</c:if> 	
		<c:set var="settingLocationAddInfo2" value="${sysLocationInfo.locationAddInfo2}"/>		
		<c:if test="${empty settingLocationAddInfo2}">
			<c:set var="settingLocationAddInfo2" value="" />
		</c:if> 	
		<c:set var="settingLocationAddInfo3" value="${sysLocationInfo.locationAddInfo3}"/>		
		<c:if test="${empty settingLocationAddInfo3}">
			<c:set var="settingLocationAddInfo3" value="" />
		</c:if> 	
		
		<c:if test="${settingLocationKey1 ne '' && settingLocationKey2 ne ''}">
		<div class="fs_map">
		   <div class="root_daum_roughmap root_daum_roughmap_landing common_pt_px_20" id="daumRoughmapContainer<c:out value='${sysLocationInfo.locationKey1}'/>"></div>
			<script charset="UTF-8" class="daum_roughmap_loader_script" src="//dmaps.daum.net/map_js_init/roughmapLoader.js"></script> 
			<script charset="UTF-8">
			new daum.roughmap.Lander({
				"timestamp" : "${sysLocationInfo.locationKey1}",
				"key" : "${sysLocationInfo.locationKey2}",
				"mapWidth" : "600",
				"mapHeight" : "480"
			}).render();
			</script>
		</div>
		</c:if>
		
		<c:choose>
			<c:when test="${ctx eq 'english' }">
			<div class="map_info">
			<ul>
				<li class="mi_add">
					<dl>
						<dt>Address</dt>
						<dd>13, Jeongbu 2cheongsa-ro, Sejong-si, Republic of Korea </dd>
					</dl>
				</li>
				<li class="mi_add">
					<dl>
						<dt>Contact</dt>
						<dd>+82-44-205-2789</dd>
					</dl>
				</li>
				
			</ul>
			<c:if test="${settingLocationAddInfo3 ne ''}">
			<p class="btn_map"><a href="<c:out value='${settingLocationAddInfo3}'/>" target="_blank" title="새창으로 열립니다."><span>길찾기</span></a></p>
			</c:if>
		</div>
		</c:when>
		<c:otherwise>
		<div class="map_info">
			<ul>
				<li class="mi_add">
					<dl>
						<dt>주소</dt>
						<dd><c:out value="${settingLocationAddInfo1}"/></dd>
					</dl>
				</li>
				<li class="mi_con">
					<dl>
						<dt>전화번호</dt>
						<dd><c:out value="${settingLocationAddInfo2}"/></dd>
					</dl>
				</li>
			</ul>
			<c:if test="${settingLocationAddInfo3 ne ''}">
			<p class="btn_map"><a href="<c:out value='${settingLocationAddInfo3}'/>" target="_blank" title="새창으로 열립니다."><span>길찾기</span></a></p>
			</c:if>
		</div>
		</c:otherwise>
		</c:choose>

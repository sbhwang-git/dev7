<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
			 				
<style>

.fs_map .root_daum_roughmap { width:100% !important; }
</style>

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
			<script charset="UTF-8" class="daum_roughmap_loader_script" src="http://dmaps.daum.net/map_js_init/roughmapLoader.js"></script> 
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
		<%--
          <div class="map_info">
              <div class="left_box">
              	<h3 class="tit1">임차청사 민원안내실</h3>
                  <ul class="list_st1 mgl10">
                  	<li>설치장소 : 세종2청사 17동 남문 경비실 옆</li>
                  	<li>근무시간 : 평일 주간 08:30 ~ 18:00</li>
                  	<li>운영시기 : 2016.7.11(월) ~</li>
                  </ul>
                  
                  <h3 class="tit1">교통편</h3>
                  <dl class="map_list1">
                  	<dt>대전역 출발 → 정부 세종2청사 도착(예상 소요시간 : 약 60분) </dt>
                      <dd>대전역 BRT 버스정류장 승차(1001번) → 한솔동 첫마을 BRT 버스정류장 하차 → 조치원 방향(약 422M) 이동</dd>
                  </dl>
                  <dl class="map_list1">
                  	<dt>오송역 출발 → 정부 세종2청사 도착(예상 소요시간 : 약 40분)</dt>
                      <dd>오송역 BRT 버스정류장 승차(1001번, 990번) → 한솔동 첫마을 BRT 버스정류장 하차 → 조치원 방향(약 400M) 이동</dd>
                  </dl>
                  <dl class="map_list1 last">
                  	<dt>조치원역 출발 → 정부 세종2청사 도착(예상 소요시간 : 약 54분)</dt>
                      <dd>오송역 버스정류장 승차(601번) → 첫마을 1단지 버스정류장 하차 → 대전 방향(약 170M) 이동</dd>
                  </dl>
              </div>
              <div class="right_box">
              	<h3>해양경찰청</h3>
                  <dl class="map_list2">
                  	<dt>정부 세종2청사</dt>
                      <dd>30128 세종특별자치시 정부2청사로 13(나성동)</dd>
                  </dl>
                  <dl class="map_list2">
                  	<dt>정부 임차청사</dt>
                      <dd>30129 에스엠타워 세종특별자치시 정부2청사로 10(나성동)</dd>
                  </dl>
                  <a href="http://map.daum.net/?from=roughmap&eName=%ED%95%B4%EC%96%91%EA%B2%BD%EC%B0%B0%EC%B2%AD&eX=558425.0&eY=829316.0" target="_blank" class="map_btn"><img src="/images/sch/web/cne/sub/icon_map.png" alt="아이콘">길찾기</a>
              </div>
          </div>
           --%>                            
          <!-- //찾아오시는길 --> 

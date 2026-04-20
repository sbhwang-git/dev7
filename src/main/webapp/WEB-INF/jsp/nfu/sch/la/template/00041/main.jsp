<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%-- 공통 레이아웃 1  --%>
<c:import url="/WEB-INF/jsp/nfu/sch/la/common/main1.jsp" /> 

				<div class="main_content">
					<div id="widgDiv1" class="widgDiv MC_box1" data-id="1" data-seq="${RQwidgInfo1.sysWidgSn }" data-widgSn="${RQwidgInfo1.widgSn }">
						<c:if test="${!empty widgDiv1Url }">
							<c:import url="${widgDiv1Url }">
								<c:param name="sysWidgId" value="1" />
							</c:import>
						</c:if>
					</div>
					<div id="widgDiv2" class="widgDiv MC_box2" data-id="2" data-seq="${RQwidgInfo2.sysWidgSn }" data-widgSn="${RQwidgInfo2.widgSn }">
						<c:if test="${!empty widgDiv2Url }">
							<c:import url="${widgDiv2Url }">
								<c:param name="sysWidgId" value="2" />
							</c:import>
						</c:if>
					</div>		
					<div id="widgDiv3" class="widgDiv MC_box3" data-id="3" data-seq="${RQwidgInfo3.sysWidgSn }" data-widgSn="${RQwidgInfo3.widgSn }">
						<c:if test="${!empty widgDiv3Url }">
							<c:import url="${widgDiv3Url }">
								<c:param name="sysWidgId" value="3" />
							</c:import>
						</c:if>
					</div>		
					<div id="widgDiv4" class="widgDiv MC_box4" data-id="4" data-seq="${RQwidgInfo4.sysWidgSn }" data-widgSn="${RQwidgInfo4.widgSn }">
						<c:if test="${!empty widgDiv4Url }">
							<c:import url="${widgDiv4Url }">
								<c:param name="sysWidgId" value="4" />
							</c:import>
						</c:if>
					</div>		
					<div id="widgDiv5" class="widgDiv MC_box5" data-id="5" data-seq="${RQwidgInfo5.sysWidgSn }" data-widgSn="${RQwidgInfo5.widgSn }">
						<c:if test="${!empty widgDiv5Url }">
							<c:import url="${widgDiv5Url }">
								<c:param name="sysWidgId" value="5" />
							</c:import>
						</c:if>
					</div>		
					<div id="widgDiv6" class="widgDiv MC_box6" data-id="6" data-seq="${RQwidgInfo6.sysWidgSn }" data-widgSn="${RQwidgInfo6.widgSn }">
						<c:if test="${!empty widgDiv6Url }">
							<c:import url="${widgDiv6Url }">
								<c:param name="sysWidgId" value="6" />
							</c:import>
						</c:if>
					</div>		
					<div id="widgDiv7" class="widgDiv MC_box7" data-id="7" data-seq="${RQwidgInfo7.sysWidgSn }" data-widgSn="${RQwidgInfo7.widgSn }">
						<c:if test="${!empty widgDiv7Url }">
							<c:import url="${widgDiv7Url }">
								<c:param name="sysWidgId" value="7" />
							</c:import>
						</c:if>
					</div>	
				</div>
				<div class="MC_box8">
					<!-- 배너존 -->
					<div class="banner_zone" id="mbanner">
						<div class="banner_box">
							<h2>배너모음</h2>
							<div class="control">
								<a rel="prev" class="pre" href="#mbanner" title="이전배너보기">이전배너보기</a>
								<a rel="stop" class="stop" href="#mbanner" title="정지">정지</a>
								<a rel="play" class="play" href="#mbanner" title="재생">재생</a>
								<a rel="next" class="next" href="#mbanner" title="다음배너보기">다음배너보기</a>
								<a rel="list" class="list" href="#" title="배너리스트">배너리스트</a>
							</div>
							<ul class="obj">
								<li><a href="#"><img src="/images/sch/template/00041/main/ban_01.gif" alt=""></a></li>
								<li><a href="#"><img src="/images/sch/template/00041/main/ban_02.gif" alt=""></a></li>
								<li><a href="#"><img src="/images/sch/template/00041/main/ban_03.gif" alt=""></a></li>
								<li><a href="#"><img src="/images/sch/template/00041/main/ban_04.gif" alt=""></a></li>
								<li><a href="#"><img src="/images/sch/template/00041/main/ban_05.gif" alt=""></a></li>
							</ul>
						</div>
					</div>
					<!-- 배너존 --> 
				</div>	
		<!-- 퀵메뉴/학급반 바로가기(메인) -->
		<c:import url="/sub/sch/common/commonRightMenu.jsp"/>	
		<!-- 퀵메뉴/학급반 바로가기 -->            
<%-- 공통 레이아웃 2  --%>
<c:import url="/WEB-INF/jsp/nfu/sch/la/common/main2.jsp" /> 
				            



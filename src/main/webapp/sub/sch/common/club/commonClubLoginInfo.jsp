<%@page import="java.text.DecimalFormat"%>
<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

		<c:choose>
		<%-- 상태(비로그인) --%>
		<c:when test="${empty memInfo && empty SSmberInfo_apple}">
			<input type="hidden" name="agreAt" id="agreAt" value="">
			<fieldset>
				<legend>Login</legend>
				<div class="input_box">
					<p class=txt>
						현재 회원님은<br/><span>비로그인</span>상태입니다.
					</p>
				</div>
			</fieldset>
		</c:when>
		<%-- 상태(로그인) --%>
		<c:otherwise>
			<fieldset>
				<legend>Login</legend>
				<div class="input_box">
				<p class=txt>
						<c:choose>
						<%-- 관리자 --%>
						<c:when test="${not empty SSmberInfo_apple}">
						<span><c:out value="${SSmberInfo_apple.mberNm}"/></span> 회원님<br/>방문을 환영합니다.
						<c:set var="clubCnt" value="0"/>
						<c:if test="${not empty clubCntInfo}">
							<c:set var="clubCnt" value="${clubCntInfo.clubCnt}"/>
						</c:if> 
						<c:if test="${clubCnt > 0}">		
						<br/><span>[가입승인대기:<c:out value="${clubCnt}"/>건]</span>
						</c:if>
						</c:when>
						<%-- 일반회원 --%>
						<c:when test="${clubMberMberNm ne ''}">
						<span><c:out value="${clubMberMberNm}"/></span> 회원님<br/>방문을 환영합니다.
						<%-- 일반회원[미승인상태] --%>
						<c:if test="${clubMberClubConfmAt eq 'N'}">		
						<br/><span>[가입승인대기중]</span>
						</c:if>
						</c:when>
						<%-- 일반회원(미가입) --%>
						<c:otherwise>
						동아리<br/><span>회원가입</span>이<br/>되어있지 않습니다. 
						</c:otherwise>
						</c:choose>
					</p>
				</div>
			</fieldset>
		</c:otherwise>
		</c:choose>
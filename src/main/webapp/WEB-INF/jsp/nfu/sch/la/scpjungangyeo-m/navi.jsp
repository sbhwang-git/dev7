<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

							<h1 class="hid"><a href="#" name="subContent"><c:out value="${menuTitle }" /></a></h1>
							<p id="location"> 
								<a href="/${ctx}/main.do"><img src="/images/sch/web/scpjungangyeo-m/sub/icoHome.gif" alt="메인페이지"></a> 
								<c:set var="naviReqKey" value="${ctx }_${currMenuId }_menuLoc" />
								<c:out value="${requestScope[naviReqKey] }" escapeXml="false" />
							</p>



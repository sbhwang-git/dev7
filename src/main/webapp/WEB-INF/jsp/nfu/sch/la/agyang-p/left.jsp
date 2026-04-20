<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 200004231}">
										<h1>학교소개</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="200004232"><a href="#?mi=200004231"  >인사말</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 200004233}">
										<h1>학교소식</h1>
</c:if>
<c:if test="${baseMenuId eq 200004234}">
										<h1>교육연구</h1>
</c:if>
<c:if test="${baseMenuId eq 200004235}">
										<h1>공동체마당</h1>
</c:if>
<c:if test="${baseMenuId eq 200004236}">
										<h1>늘봄학교</h1>
</c:if>
<c:if test="${baseMenuId eq 200004237}">
										<h1>정보공개</h1>
</c:if>
<c:if test="${baseMenuId eq 200004238}">
										<h1>병설유치원</h1>
</c:if>
	                	<!--END-->
	                </section>



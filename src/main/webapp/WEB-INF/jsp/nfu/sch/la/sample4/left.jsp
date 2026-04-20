<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 500078}">
										<h1>test1</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="500079"><a href="/sample4/na/ntt/selectNttList.do?mi=500079&bbsId=1000063"  >test1-1</a>														<ul>
															<li data-id="500080"><a href="/sample4/na/ntt/selectNttList.do?mi=500080&bbsId=1000063"  >test1-1-1</a></li>														</ul>
													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 507102}">
										<h1>연혁</h1>
</c:if>
	                	<!--END-->
	                </section>



<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

	                <section id="sideContent">
	                	<!--START-->
<c:if test="${baseMenuId eq 200003844}">
										<h1>일정</h1>
</c:if>
<c:if test="${baseMenuId eq 200003848}">
										<h1>식단</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="200003846"><a href="/school/na/ntt/selectNttList.do?mi=200003846&bbsId=135053"  >사진</a>														<ul>
															<li data-id="200003845"><a href="/school/na/ntt/selectNttList.do?mi=200003845&bbsId=135094"  >게시판</a></li>														</ul>
													</li>
													<li data-id="200003849"><a href="/school/na/ntt/selectNttList.do?mi=200003849&bbsId=135088"  >1111</a>													</li>
												</ul>
											</nav>
</c:if>
<c:if test="${baseMenuId eq 200003850}">
										<h1>123213</h1>
											<nav class="sideNavi">
												<ul>
													<li data-id="200003871"><a href="/school/ad/selectClPsexamInqireList.do?mi=200003871"  >1111</a>													</li>
												</ul>
											</nav>
</c:if>
	                	<!--END-->
	                </section>



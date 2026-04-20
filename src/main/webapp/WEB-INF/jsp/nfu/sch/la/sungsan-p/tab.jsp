<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<div>
   <!--START-->
<!-- 62932 UPPER TAB START-->
<c:if test="${tabBaseId eq 62932}">
										<ul class="tab_st">
												<li data-id="62932" <c:if test="${currMenuId eq 145677 || tabUpperId eq 145677}">class='on'</c:if> >
													<a href="#check" onclick="menuAccessCheck('145677', 'sungsan-p')" >업무 공통</a></li>
												<li data-id="62932" <c:if test="${currMenuId eq 145686 || tabUpperId eq 145686}">class='on'</c:if> >
													<a href="#check" onclick="menuAccessCheck('145686', 'sungsan-p')" >교무부</a></li>
												<li data-id="62932" <c:if test="${currMenuId eq 145688 || tabUpperId eq 145688}">class='on'</c:if> >
													<a href="#check" onclick="menuAccessCheck('145688', 'sungsan-p')" >연구부</a></li>
												<li data-id="62932" <c:if test="${currMenuId eq 145694 || tabUpperId eq 145694}">class='on'</c:if> >
													<a href="#check" onclick="menuAccessCheck('145694', 'sungsan-p')" >정보/체육부</a></li>
												<li data-id="62932" <c:if test="${currMenuId eq 145697 || tabUpperId eq 145697}">class='on'</c:if> >
													<a href="#check" onclick="menuAccessCheck('145697', 'sungsan-p')" >보건/환경부</a></li>
												<li data-id="62932" <c:if test="${currMenuId eq 145698 || tabUpperId eq 145698}">class='on'</c:if> >
													<a href="#check" onclick="menuAccessCheck('145698', 'sungsan-p')" >도서/홍보/영어부</a></li>
										</ul>
</c:if>
<!-- 62932 UPPER TAB END-->
										
    <!--END-->
</div>
	



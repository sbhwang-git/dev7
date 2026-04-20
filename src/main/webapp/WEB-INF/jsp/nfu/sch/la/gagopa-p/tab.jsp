<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<div>
   <!--START-->
<!-- 215575 UPPER TAB START-->
<c:if test="${tabBaseId eq 215575}">
										<ul class="tab_st">
												<li data-id="215575" <c:if test="${currMenuId eq 504037 || tabUpperId eq 504037}">class='on'</c:if> >
													<a href="/gagopa-p/dv/dietView/selectDietCalendarView.do?mi=504037"  >식단안내</a></li>
												<li data-id="215575" <c:if test="${currMenuId eq 253001 || tabUpperId eq 253001}">class='on'</c:if> >
													<a href="/gagopa-p/na/ntt/selectNttList.do?mi=253001&bbsId=232043"  >식단사진</a></li>
										</ul>
</c:if>
<!-- 215575 UPPER TAB END-->
										
    <!--END-->
</div>
	




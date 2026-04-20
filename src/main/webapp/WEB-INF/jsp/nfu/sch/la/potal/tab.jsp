<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<div>
   <!--START-->
<!-- 200003845 UPPER TAB START-->
<c:if test="${tabBaseId eq 200003845}">
										<ul class="tab_st">
												<li data-id="200003845" <c:if test="${currMenuId eq 200003891 || tabUpperId eq 200003891}">class='on'</c:if> >
													<a href="/school/na/ntt/selectNttList.do?mi=200003891&bbsId=135194"  >게시판</a></li>
										</ul>
</c:if>
<!-- 200003845 UPPER TAB END-->
										
<!-- 200003849 UPPER TAB START-->
<c:if test="${tabBaseId eq 200003849}">
										<ul class="tab_st">
												<li data-id="200003849" <c:if test="${currMenuId eq 200003851 || tabUpperId eq 200003851}">class='on'</c:if> >
													<a href="/school/cm/cntnts/cntntsView.do?mi=200003851&cntntsId=1761"  >21323</a></li>
										</ul>
</c:if>
<!-- 200003849 UPPER TAB END-->
										
<!-- 200003871 UPPER TAB START-->
<c:if test="${tabBaseId eq 200003871}">
										<ul class="tab_st">
												<li data-id="200003871" <c:if test="${currMenuId eq 200003872 || tabUpperId eq 200003872}">class='on'</c:if> >
													<a href="/school/qr/qrspns/selectQrspnsList.do?mi=200003872"  >55</a></li>
										</ul>
</c:if>
<!-- 200003871 UPPER TAB END-->
										
    <!--END-->
</div>
	



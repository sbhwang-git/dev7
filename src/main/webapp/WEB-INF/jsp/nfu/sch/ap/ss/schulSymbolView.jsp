<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<link rel="stylesheet" href="/css/sch/ap/ss/page_view.css" media="all">
<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
    pageContext.setAttribute("sp", " ");
</jsp:scriptlet>
                            	<!-- 페이지뷰 -->
                                <div>
                                	
										<div class="page">
										
<c:choose>
	<c:when test="${schulSymbolInfo.tmplatId eq 'A' }">
		<!-- 템플릿 A --> 
		<div class="ff_NG">
			<c:if test="${!empty fn:trim(schulSymbolInfo.schulLesson) }">
		    <h3 class="tit1">교육 철학</h3>
		    <p class="gry_box mgt10 intro_txt2"><c:out value="${schulSymbolInfo.schulLesson}"/> </p>
		    </c:if>
		    <c:if test="${symbolInfo ne null }">
		    <c:forEach var="sList" items="${symbolInfo}" varStatus="ctx">
			    <div class="symbol_box">
			        <h3 class="tit1"><c:out value="${sList.symbolTitle}"/></h3>
			        <p class="img mgt10"><img src="<c:out value="${sList.fileStreCours}"/>" alt="<c:out value="${sList.symbolTitle}"/>"></p>
			        <div class="txt">
			            <ul class="bu_list_01">
			                <li><c:out value="${sList.symbolCn}"  escapeXml="false"/>
<%-- 			                <li><c:out value="${sList.symbolCn}"  escapeXml="false"/> --%>
<%-- 			                    <p class="bu_03"><c:out value="${sList.symbolCn}"/></p> --%>
			                </li>
			            </ul>
			        </div>
			    </div>
		    </c:forEach>
		    </c:if>
		    
		</div>
	</c:when>
	
	<c:otherwise>
		<!-- 템플릿 B -->
		<div class="ff_NG">
		 	<c:if test="${!empty fn:trim(schulSymbolInfo.schulLesson) }">
		    <h3 class="tit1">교육 철학</h3>
		    <div class="intro_txt">
		    	<p><c:out value="${schulSymbolInfo.schulLesson}"/></p>
		    </div>
		    </c:if>
		    <c:if test="${symbolInfo ne null }">
<!-- 		    <h3 class="tit_02 mgt30">표어</h3>     -->
<!-- 		    <p class="intro_txt2">실력과 인성을 겸비한 글로벌 리더 육성</p> -->
			    <h3 class="tit1 mgt30">상징</h3>
			    <ul class="symbol_box2">
			    <c:forEach var="sList" items="${symbolInfo}" varStatus="ctx">
					<li class="m1">
				    	<p style="background:url(<c:out value="${sList.fileStreCours}"/>)no-repeat 50% 50%; background-size:105%;"></p>
						<dl>
							<dt><c:out value="${sList.symbolTitle}"/></dt>
 							<dd><c:out value="${sList.symbolCn}"  escapeXml="false"/></dd>
<%-- 							<dd><c:out value="${sList.symbolCn}" /></dd>  --%>
<%-- 							<dd>${fn:trim(sList.symbolCn)}</dd> --%>
						</dl>
					</li>
			    </c:forEach>
			</ul>
			</c:if>
		</div>
				
	</c:otherwise>
</c:choose>


 									</div>
                                </div>
                                <!-- //페이지뷰 -->	
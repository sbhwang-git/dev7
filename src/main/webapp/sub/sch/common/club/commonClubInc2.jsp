<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<link href="/css/sch/web/common/common_style.css" rel="stylesheet"/>
<script type="text/javascript" src="/js/sch/web/common/oncontextmenu.js"></script>

<c:choose>
<%-- 로그인 --%>
<c:when test="${!empty sessionScope[loginInfo]}">
</c:when>
<c:otherwise>
<%-- 비로그인 --%>
</c:otherwise>
</c:choose>
<script type="text/javascript" src="/js/sch/web/common/noOpenerReferrer.js"></script>
<script type="text/javascript" src="/js/sch/web/common/common.js"></script>
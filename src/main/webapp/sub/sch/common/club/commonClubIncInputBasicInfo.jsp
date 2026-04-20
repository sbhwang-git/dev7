<%@page import="java.text.DecimalFormat"%>
<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>



<input type="hidden" name="club_sysId" id="club_sysId" value="<c:out value="${ctx}"/>"/>
<input type="hidden" name="club_clubAccesAt" id="club_clubAccesAt" value="<c:out value="${clubAccesAt}"/>"/>
<input type="hidden" name="club_clubHmpgId" id="club_clubHmpgId" value="<c:out value="${clubHmpgId}"/>"/>
<input type="hidden" name="club_clubTmplatId" id="club_clubTmplatId" value="<c:out value="${clubTmplatId}"/>"/>
<input type="hidden" name="club_adminAt" id="club_adminAt" value="<c:out value="${adminAt}"/>"/>
<input type="hidden" name="club_chMberInfo" id="club_chMberInfo" value="<c:out value="${SSchMberInfo}"/>"/>

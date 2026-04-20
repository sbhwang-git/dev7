<%@page import="java.text.DecimalFormat"%>
<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<%--
<input type="hidden" name="sysId" id="sysId" value="<c:out value="${ctx}"/>"/>
<input type="hidden" name="clasAccesAt" id="clasAccesAt" value="<c:out value="${clasAccesAt}"/>"/>
<input type="hidden" name="srchClasYear" id="srchClasYear" value="<c:out value="${clasYear}"/>"/>
<input type="hidden" name="clasHmpgId" id="clasHmpgId" value="<c:out value="${clasHmpgId}"/>"/>
<input type="hidden" name="clasTmplatId" id="clasTmplatId" value="<c:out value="${clasTmplatId}"/>"/>
<input type="hidden" name="adminAt" id="adminAt" value="<c:out value="${adminAt}"/>"/>
<input type="hidden" name="chMberInfo" id="chMberInfo" value="<c:out value="${SSmberInfo}"/>"/>
--%>


<input type="hidden" name="clas_sysId" id="clas_sysId" value="<c:out value="${ctx}"/>"/>
<input type="hidden" name="clas_clasAccesAt" id="clas_clasAccesAt" value="<c:out value="${clasAccesAt}"/>"/>
<input type="hidden" name="clas_srchClasYear" id="clas_srchClasYear" value="<c:out value="${clasYear}"/>"/>
<input type="hidden" name="clas_clasHmpgId" id="clas_clasHmpgId" value="<c:out value="${clasHmpgId}"/>"/>
<input type="hidden" name="clas_clasTmplatId" id="clas_clasTmplatId" value="<c:out value="${clasTmplatId}"/>"/>
<input type="hidden" name="clas_adminAt" id="clas_adminAt" value="<c:out value="${adminAt}"/>"/>
<input type="hidden" name="clas_chMberInfo" id="clas_chMberInfo" value="<c:out value="${SSchMberInfo}"/>"/>

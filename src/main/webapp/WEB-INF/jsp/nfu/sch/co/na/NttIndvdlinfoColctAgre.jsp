<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
</jsp:scriptlet>

<%--개인정보수집 동의 --%>
<c:if test="${RQbbsInfo.indvdlinfoColctAgreUseAt eq 'Y'}">
	<script>
		function fnIndvdlinfoColctAgre(){
			var fnIndvdlinfoColctAgreCheck = false;
			if($('input[name=indvdlinfoColctAgreUseAt]:checked').val()=="Y") {
				fnIndvdlinfoColctAgreCheck = true;
			}
			return fnIndvdlinfoColctAgreCheck;
		}
	</script>
	<c:set var="indvdlinfoColctAgreCnSplit" value="${fn:split(RQbbsInfo.indvdlinfoColctAgreCn,'|split|') }"/>
	<c:set var="indvdlinfoColctAgreCnVal1" value=""/>
	<c:set var="indvdlinfoColctAgreCnVal2" value=""/>
	<c:set var="indvdlinfoColctAgreCnVal3" value=""/>
	<c:set var="indvdlinfoColctAgreCnVal4" value=""/>
	<c:forEach var="indvdlinfoColctAgreCnVal" items="${indvdlinfoColctAgreCnSplit}" varStatus="status">
	<c:if test="${indvdlinfoColctAgreCnVal eq ' '}">
		<c:set var="indvdlinfoColctAgreCnVal" value=""/>
	</c:if>
	<c:choose>
		<c:when test="${status.count == 1}">
			<c:set var="indvdlinfoColctAgreCnVal1" value="${indvdlinfoColctAgreCnVal}"/>
		</c:when>
		<c:when test="${status.count == 2}">
			<c:set var="indvdlinfoColctAgreCnVal2" value="${indvdlinfoColctAgreCnVal}"/>
		</c:when>
		<c:when test="${status.count == 3}">
			<c:set var="indvdlinfoColctAgreCnVal3" value="${indvdlinfoColctAgreCnVal}"/>
		</c:when>
		<c:when test="${status.count == 4}">
			<c:set var="indvdlinfoColctAgreCnVal4" value="${indvdlinfoColctAgreCnVal}"/>
		</c:when>
	</c:choose>
	</c:forEach>
	<c:set var="indvdlinfoColctAgreCnValCheck" value="N"/>
	<c:if test="${indvdlinfoColctAgreCnVal1 ne '' || indvdlinfoColctAgreCnVal2 ne ''
				|| indvdlinfoColctAgreCnVal3 ne '' || indvdlinfoColctAgreCnVal4 ne ''}">
		<c:set var="indvdlinfoColctAgreCnValCheck" value="Y"/>			
	</c:if>
	<c:if test="${indvdlinfoColctAgreCnValCheck eq 'Y'}">
	<li class="bgNone">&nbsp;</li>
	<li><span class="common_font_weight_bold">개인정보수집</span></li>
	</c:if>
	<c:if test="${indvdlinfoColctAgreCnVal1 ne ''}">
	<li class="bgNone">[개인정보의 수집&middot이용 목적] &nbsp;
		<c:out value="${fn:replace(indvdlinfoColctAgreCnVal1 , crlf, '</br>')}" escapeXml="false"/>
	</li>
	</c:if>
	<c:if test="${indvdlinfoColctAgreCnVal2 ne ''}">
	<li class="bgNone">[수집&middot이용하는 개인정보 항목] &nbsp;
		<c:out value="${fn:replace(indvdlinfoColctAgreCnVal2 , crlf, '</br>')}" escapeXml="false"/>
	</li>
	</c:if>
	<c:if test="${indvdlinfoColctAgreCnVal3 ne ''}">
	<li class="bgNone">[보유 및 이용기간] &nbsp;
		<c:out value="${fn:replace(indvdlinfoColctAgreCnVal3 , crlf, '</br>')}" escapeXml="false"/>
	</li>
	</c:if>
	<c:if test="${indvdlinfoColctAgreCnVal4 ne ''}">
	<li class="bgNone">[동의거부권 및 불이익] &nbsp;
		<c:out value="${fn:replace(indvdlinfoColctAgreCnVal4 , crlf, '</br>')}" escapeXml="false"/>
	</li>
	</c:if>
	<li class="bgNone common_float_right">
		미동의 <input id="indvdlinfoColctAgreUseAt1" name="indvdlinfoColctAgreUseAt" type="radio" value="N"/>&nbsp;
		동의 <input id="indvdlinfoColctAgreUseAt2" name="indvdlinfoColctAgreUseAt" type="radio" value="Y" <c:if test='${not empty RQnttInfo}'>checked='checked'</c:if>/>
	</li>
	<c:if test="${indvdlinfoColctAgreCnValCheck eq 'Y'}">
	<li class="bgNone">&nbsp;</li>
	</c:if>
</c:if>
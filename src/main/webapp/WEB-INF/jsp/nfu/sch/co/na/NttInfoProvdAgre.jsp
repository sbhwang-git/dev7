<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<jsp:scriptlet>
    pageContext.setAttribute("cr", "\r");
    pageContext.setAttribute("lf", "\n");
    pageContext.setAttribute("crlf", "\r\n");
</jsp:scriptlet>

<%-- 제3자 정보제공 동의 --%>
<c:if test="${RQbbsInfo.infoProvdAgreUseAt eq 'Y'}">
	<script>
		function fnInfoProvdAgreUseAt(){
			var fnInfoProvdAgreUseAt = false;
			if($('input[name=infoProvdAgreUseAt]:checked').val()=="Y") {
				fnInfoProvdAgreUseAt = true;
			}
			return fnInfoProvdAgreUseAt;
		}
	</script>
	<c:set var="infoProvdAgreCnSplit" value="${fn:split(RQbbsInfo.infoProvdAgreCn,'|split|') }" />
	<c:set var="infoProvdAgreCnVal1" value=""/>
	<c:set var="infoProvdAgreCnVal2" value=""/>
	<c:set var="infoProvdAgreCnVal3" value=""/>
	<c:set var="infoProvdAgreCnVal4" value=""/>
	<c:set var="infoProvdAgreCnVal5" value=""/>
	<c:forEach var="infoProvdAgreCnVal" items="${infoProvdAgreCnSplit}" varStatus="status">
	<c:if test="${infoProvdAgreCnVal eq ' '}">
		<c:set var="infoProvdAgreCnVal" value=""/>
	</c:if>
	<c:choose>
		<c:when test="${status.count == 1}">
			<c:set var="infoProvdAgreCnVal1" value="${infoProvdAgreCnVal}"/>
		</c:when>
		<c:when test="${status.count == 2}">
			<c:set var="infoProvdAgreCnVal2" value="${infoProvdAgreCnVal}"/>
		</c:when>
		<c:when test="${status.count == 3}">
			<c:set var="infoProvdAgreCnVal3" value="${infoProvdAgreCnVal}"/>
		</c:when>
		<c:when test="${status.count == 4}">
			<c:set var="infoProvdAgreCnVal4" value="${infoProvdAgreCnVal}"/>
		</c:when>
		<c:when test="${status.count == 5}">
			<c:set var="infoProvdAgreCnVal5" value="${infoProvdAgreCnVal}"/>
		</c:when>
	</c:choose>
	</c:forEach>
	<c:set var="infoProvdAgreCnValCheck" value="N"/>
	<c:if test="${infoProvdAgreCnVal1 ne '' || infoProvdAgreCnVal2 ne ''
				|| infoProvdAgreCnVal3 ne '' || infoProvdAgreCnVal4 ne ''
				|| infoProvdAgreCnVal5 ne ''}">
		<c:set var="infoProvdAgreCnValCheck" value="Y"/>			
	</c:if>
	<c:if test="${infoProvdAgreCnValCheck eq 'Y'}">
	<li class="bgNone">&nbsp;</li>
	<li><span class="common_font_weight_bold">제3자 정보제공</span></li>
	</c:if>
	<c:if test="${infoProvdAgreCnVal1 ne ''}">
	<li class="bgNone">[개인정보를 제공받는 자] &nbsp;
		<c:out value="${fn:replace(infoProvdAgreCnVal1 , crlf, '</br>')}" escapeXml="false"/>
	</li>
	</c:if>
	<c:if test="${infoProvdAgreCnVal2 ne ''}">
	<li class="bgNone">[개인정보 이용목적] &nbsp;
		<c:out value="${fn:replace(infoProvdAgreCnVal2 , crlf, '</br>')}" escapeXml="false"/>
	</li>
	</c:if>
	<c:if test="${infoProvdAgreCnVal3 ne ''}">
	<li class="bgNone">[개인정보 제공항목] &nbsp;
		<c:out value="${fn:replace(infoProvdAgreCnVal3 , crlf, '</br>')}" escapeXml="false"/>
	</li>
	</c:if>
	<c:if test="${infoProvdAgreCnVal4 ne ''}">
	<li class="bgNone">[보유 및 이용기간] &nbsp;
		<c:out value="${fn:replace(infoProvdAgreCnVal4 , crlf, '</br>')}" escapeXml="false"/>
	</li>
	</c:if>
	<c:if test="${infoProvdAgreCnVal5 ne ''}">
	<li class="bgNone">[동의거부권 및 불이익] &nbsp;
		<c:out value="${fn:replace(infoProvdAgreCnVal5 , crlf, '</br>')}" escapeXml="false"/>
	</li>
	</c:if>
	<li class="bgNone common_float_right">
		미동의 <input id="infoProvdAgreUseAt1" name="infoProvdAgreUseAt" type="radio" value="N"/>&nbsp;
		동의 <input id="infoProvdAgreUseAt2" name="infoProvdAgreUseAt" type="radio" value="Y" <c:if test='${not empty RQnttInfo}'>checked='checked'</c:if>/>
	</li>
	<c:if test="${infoProvdAgreCnValCheck eq 'Y'}">
	<li class="bgNone">&nbsp;</li>
	</c:if>
</c:if>
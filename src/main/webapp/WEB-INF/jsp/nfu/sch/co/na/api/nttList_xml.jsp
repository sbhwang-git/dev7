<?xml version="1.0" encoding="utf-8"?>
<%@ page contentType="text/xml;charset=UTF-8" pageEncoding="UTF-8" trimDirectiveWhitespaces="true"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<nttList>
	<c:forEach var="nttInfo" items="${nttInfoList}">
		<item>
			<c:forEach var="entry" items="${nttInfo}">
			<%
			java.util.Map.Entry e = (java.util.Map.Entry) pageContext.findAttribute("entry");
			String safeKey = e.getKey().toString().replaceAll("[^A-Za-z0-9_.-]", "_");
			out.print("<" + safeKey + ">");
			out.print(e.getValue());
			out.print("</" + safeKey + ">");
			%>
			</c:forEach>
		</item>
	</c:forEach>
</nttList>
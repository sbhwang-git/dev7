<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:if test="${not empty ctx && ctx ne ''}">
<%-- 서창중학교(seochang-m) --%>
<c:choose>
<c:when test="${ctx eq 'seochang-m'}">
	<meta name="google-site-verification" content="HSPYMgiNz8-g31nU3uzud3fteGeSTKItaIVvHRuST7k"/>
</c:when>
<c:when test="${ctx eq 'ys-sungsan-p'}">
	<meta name="google-site-verification" content="V6jr6xlxgE0pSZAzJRlbBlksLy0bgVzJoEf7K5SDy5Q"/>
</c:when>
<c:when test="${ctx eq 'jinyoung-h'}">
	<meta name="google-site-verification" content="JmroDXELpts9X8cqUOxxlM3Tfb51FMc6Z-NbV3slZQE" />
</c:when>
<c:when test="${ctx eq 'hachon-p'}">
	<meta name="google-site-verification" content="yPD6VjNsoWxCJf99OQXHhXGxA2FdNKpysgi9hk7xh5E" />
</c:when>
<c:when test="${ctx eq 'naeseo-p'}">
     <meta name="google-site-verification" content="8f3z8c2TgqSY5SnUSaFifrJK3NXDUusAZ1QnlfxgOZ8" />
</c:when>
<c:when test="${ctx eq 'wonpyeong-p'}">
    <meta name="google-site-verification" content="d7-O0K_dwf9YdY-UyDB1H59S-neg4WbkHhcfvFTxrpg" />
</c:when>
<c:when test="${ctx eq 'gjdongbu-p'}">
    <meta name="google-site-verification" content="FUyphu4qTwVY0pigl_4zKbaQM3mHuhWVJoaYEzgZGFY" />
</c:when>
</c:choose>
</c:if>
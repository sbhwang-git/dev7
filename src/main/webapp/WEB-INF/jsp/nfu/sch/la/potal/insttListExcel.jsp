<%@ page language="java" contentType="text/html; charset=UTF-8"	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ page import="java.util.*"%>
<%@ page import="java.io.*"%>
<%@ page import="egovframework.nfu.utlsch.CommonUtil"%>
<%
  int resultCommentCnt = 1;
  String strClient = request.getHeader("User-Agent");
	
  response.reset() ;
  response.setContentType("application/vnd.ms-excel; charset=UTF-8");
  
  if( strClient.indexOf("MSIE 5.5") != -1 ) 
  { 
    // explorer 5.5 
    response.setHeader("Content-Disposition", "inline; filename=excel.xls"); 
    response.setHeader("Content-Description", "JSP Generated Data");
  }
  else 
  {
    // explorer 5.5
    response.setHeader("Content-Disposition", "attachment; filename=insttlist_"+CommonUtil.getDate()+".xls"); 
    response.setHeader("Content-Description", "JSP Generated Data");
  }

  response.setHeader("Content-Transfer-Encoding", "binary;");
  response.setHeader("Pragma", "no-cache;");
  response.setHeader("Expires", "-999999999;");
  response.addHeader("Cache-Control","must-revalidate, post-check=0,pre-check=0");
%>
<html>
	<head><meta http-equiv="Content-Type" content="text/html; charset=UTF-8" /></head>
	<table border="1" summary="경상남도 교육기관 및 학교 누리집 현황">
		<caption></caption>
		<colgroup>
			<col style="width:25%;">
			<col style="width:35%;">
			<col style="width:20%;">
			<col style="width:20%;">
		</colgroup>
	    <thead>
			  <tr>
			    <th><a tabindex="0">기관 명</a></th>
			    <th><a tabindex="0">시스템 명</a></th>
			    <th><a tabindex="0">등급</a></th>
			    <th><a tabindex="0">주소</a></th>
			  </tr>
	    </thead>
	    <tbody>
	    <jsp:useBean id="schGradMap" class="java.util.LinkedHashMap" scope="page" />
		<c:set target="${schGradMap}" property="dtnt"     value="직속기관"/>
		<c:set target="${schGradMap}" property="kndrgr"   value="유치원"/>
		<c:set target="${schGradMap}" property="elesch"   value="초등학교"/>
		<c:set target="${schGradMap}" property="mskul"    value="중학교"/>
		<c:set target="${schGradMap}" property="hgschl"   value="고등학교"/>
		<c:set target="${schGradMap}" property="spclschl" value="특수학교"/>
	    <c:forEach var="sch" items="${schInsttList}">
		<c:if test="${'O' eq sch.sysSttus}">
		<tr>				
			<td class='ac'>${sch.insttNm}</td>
			<td class='ac'>${sch.sysNm}</td>
			<td class='ac'><c:out value="${empty schGradMap[sch.insttGrad] ? sch.insttGrad : schGradMap[sch.insttGrad]}"/></td>
			<td class='ac'>${sch.locationAddInfo1}</td>
		</tr>	 
		</c:if>
		</c:forEach>
		
	    <jsp:useBean id="orgGradMap" class="java.util.LinkedHashMap" scope="page" />
		<c:set target="${orgGradMap}" property="dtnt"     value="직속(소속)기관"/>
		<c:set target="${orgGradMap}" property="ofcdc"   value="교육청"/>
		<c:set target="${orgGradMap}" property="rnffd"   value="교육지원청"/>
		<c:set target="${orgGradMap}" property="spcl"    value="특수기관"/>
	    <c:forEach var="org" items="${orgInsttList}">
		<c:if test="${'O' eq org.sysSttus}">
		<tr>				
			<td class='ac'>${org.insttNm}</td>
			<td class='ac'>${org.sysNm}</td>
			<td class='ac'><c:out value="${empty orgGradMap[org.insttGrad] ? org.insttGrad : orgGradMap[org.insttGrad]}"/></td>
			<td class='ac'>${org.locationAddInfo1}</td>
		</tr>	 
		</c:if>
		</c:forEach> 
	    </tbody>
	</table>
</html>
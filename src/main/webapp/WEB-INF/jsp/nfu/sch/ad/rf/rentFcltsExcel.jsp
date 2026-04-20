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
    response.setHeader("Content-Disposition", "attachment; filename=rentfclts_"+CommonUtil.getDate()+".xls"); 
    response.setHeader("Content-Description", "JSP Generated Data");
  }

  response.setHeader("Content-Transfer-Encoding", "binary;");
  response.setHeader("Pragma", "no-cache;");
  response.setHeader("Expires", "-999999999;");
  response.addHeader("Cache-Control","must-revalidate, post-check=0,pre-check=0");
%>
<html>
	<head><meta http-equiv="Content-Type" content="text/html; charset=UTF-8" /></head>
	<c:forEach var="fcltsList" items="${Map.fcltsList}">
		<c:if test ="${fcltsList.fcltsSeq == Map.fclts_seq}"><c:set var="fcltsNm" value="${fcltsList.fcltsNm}"/></c:if>
	</c:forEach>  
	<h3 style="text-align: center;">${Map.beginDt} ~ ${Map.endDt} ${fcltsNm } 일정표</h3>
	<table border="1" summary="시설물 사용 신청 내역">
		<caption></caption>
		<colgroup>
			<col style="width:25%;">
			<col style="width:35%;">
			<col style="width:20%;">
			<col style="width:20%;">
		</colgroup>
	    <thead>
			  <tr>
			    <th><a tabindex="0">일정</a></th>
			    <th><a tabindex="0">내용</a></th>
			    <th><a tabindex="0">성명</a></th>
			    <th><a tabindex="0">연락처</a></th>
			  </tr>
	    </thead>
	    <tbody>
	    <c:forEach var="rentManageList" items="${Map.rentManageList}">
		<tr>				
			<td class='ac'>${rentManageList.bgndy} ~ ${rentManageList.enddy}</td>
			<td class='rentFcltsBtn'>${rentManageList.rentCn}</td>
			<td class='ac'>${rentManageList.rentNm}</td>
			<td class='ac'>${rentManageList.moblphon}</td>
		</tr>	 
		</c:forEach>   
	    </tbody>
	</table>
</html>
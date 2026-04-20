<%@page contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="ui" uri="http://egovframework.gov/ctl/ui"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>

<%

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
    response.setHeader("Content-Disposition", "attachment; filename=excel.xls"); 
    response.setHeader("Content-Description", "JSP Generated Data");
  }

  response.setHeader("Content-Transfer-Encoding", "binary;");
  response.setHeader("Pragma", "no-cache;");
  response.setHeader("Expires", "-999999999;");
  response.addHeader("Cache-Control","must-revalidate, post-check=0,pre-check=0");
%>
<head><meta http-equiv="Content-Type" content="text/html; charset=UTF-8" /></head>
<table border="1">
	<colgroup>
		<col style="width: %">
	</colgroup>
	<thead>
		<tr>
				<th>구분</th>
				<th>지역</th>
				<th>학교명</th>
				<th>학교홈페이지 URL</th>
				<!-- <th>개설일</th> -->
			</tr>
	</thead>
	<tbody>
		<c:forEach var="list" items="${schoolMapExcel }">
			<tr>
				<td>
				 <c:if test="${list.insttGrad eq 'kndrgr' }">유</c:if>
				 <c:if test="${list.insttGrad eq 'elesch' }">초</c:if>
				 <c:if test="${list.insttGrad eq 'mskul'  }">중</c:if>
				 <c:if test="${list.insttGrad eq 'hgschl' }">고</c:if>
				 <c:if test="${list.insttGrad eq 'spclschl' }">특</c:if>
				</td>
				<td><c:out value="${list.bsisInsttNm}"/></td>
				<td><c:out value="${list.insttNm}"/></td>
				<c:set var="realLinkUrl" value="${list.linkUrl}"/>
				<c:if test="${empty realLinkUrl || realLinkUrl eq ''}">
					<c:set var="realLinkUrl" value="${list.sysId}.cne.go.kr"/>
					<c:if test="${list.sysId eq 'samcheonpo-p-s'}">
					<c:set var="realLinkUrl" value="http://samcheonpo-p.cne.go.kr/samcheonpo-p-s/main.do"/>
					</c:if>
				</c:if>
				<td>http://<c:out value="${realLinkUrl}"/></td>
				<%-- <td>${list.estblde }</td> --%>
			</tr>
		</c:forEach>
	</tbody>
</table>
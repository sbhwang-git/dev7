<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="ntcnSeNm" value="" />
<c:choose>
	<c:when test="${cvplInfo.ntcnSeCode eq '1'}">
		<c:set var="ntcnSeNm" value="[휴대전화] ${cvplInfo.mbtlnum}" />
	</c:when>
	<c:when test="${cvplInfo.ntcnSeCode eq '2'}">
		<c:set var="ntcnSeNm" value="[이메일] ${cvplInfo.email}" />
	</c:when>
	<c:otherwise>
	</c:otherwise>
</c:choose>

<c:set var="rowspan" value="5" />
<c:if test="${cvplInfo.cvplSeCode eq '4' or cvplInfo.cvplSeCode eq '5'}">
	<c:set var="rowspan" value="5" />
</c:if>
<table>
	<caption>신청자정보</caption>
	<colgroup>
		<col style="width: 20%;">
		<col style="width: 20%;">
		<col style="width: *">
	</colgroup>
	<tbody>
		<c:if test="${cvplInfo.cvplSeCode ne '6'}">
		<tr>
			<th scope="row" rowspan="<c:out value="${rowspan}" />">신청자 정보</th>
			<c:choose>
				<c:when test="${cvplInfo.cvplSeCode ne '5'}">
			<th scope="row">아이디</th>
				</c:when>
				<c:otherwise>
			<th scope="row">기관 아이디</th>
				</c:otherwise>
			</c:choose>
			<td><c:out value="${cvplInfo.regId}" /></td>
		</tr>
		</c:if>
		
		<tr>
			<c:if test="${cvplInfo.cvplSeCode eq '6'}">
			<th scope="row" rowspan="<c:out value="${rowspan}" />">신청자 정보</th>
			</c:if>
			<c:choose>
				<c:when test="${cvplInfo.cvplSeCode ne '5'}">
			<th scope="row">성명</th>
				</c:when>
				<c:otherwise>
			<th scope="row">기관명</th>
				</c:otherwise>
			</c:choose>
			<td><c:out value="${cvplInfo.legacyUserNm}" /></td>
		</tr>
		
		<c:if test="${cvplInfo.cvplSeCode eq '4' or cvplInfo.cvplSeCode eq '5'}">
		<tr>	
			<th scope="row">인증서정보</th>
			<td>
			<c:if test="${cvplInfo.pkiInfo == '개인정보삭제'}">
				<span style="color: red; font-weight: bold;">개인정보삭제</span>
			</c:if>
			<c:if test="${cvplInfo.pkiInfo != '개인정보삭제'}">
				<c:out value="${cvplInfo.pkiInfo}" escapeXml="false"/>
			</c:if>

			
			</td>
		</tr>
		</c:if>
		
		<tr>
			<th scope="row">알림신청</th>
			<td>
			<c:choose>
				<c:when test="${cvplInfo.mbtlnum == '개인정보삭제' or (cvplInfo.email == '개인정보삭제' && cvplInfo.mbtlnum == '')}">
					[휴대전화]<span style="color: red; font-weight: bold;">개인정보삭제</span>
				</c:when>
				<c:when test="${cvplInfo.email == '개인정보삭제'}">
					[이메일]<span style="color: red; font-weight: bold;">개인정보삭제</span>
				</c:when>
				<c:otherwise>
					<c:out value="${ntcnSeNm}" />
				</c:otherwise>
			</c:choose>
			</td>
		</tr>
		
		<c:if test="${cvplInfo.cvplSeCode < '4'}">
		<tr>
			<th scope="row">첨부파일</th>
			<td>
			<c:if test="${cvplInfo.flpth ==''}">
				
			</c:if>
			<c:if test="${cvplInfo.flpth =='개인정보삭제'}">
				<span style="color: red; font-weight: bold;">개인정보삭제</span>
			</c:if>
			<c:if test="${cvplInfo.flpth !='개인정보삭제'}">
			
				<a href="/${ctx}/cv/cvpl/fileDownload.do?fileKey=${cvplInfo.fileKey}" style="color:#5e6876">
				 ${cvplInfo.realFileNm}
				(${cvplInfo.fileSize}KB)
				</a>
				&nbsp;<a href="/${ctx}/cv/cvpl/fileDownload.do?fileKey=${cvplInfo.fileKey}" style="color:#0054FF; hover:text-decoration:underline; active:text-decoration:underline; focus:text-decoration:underline;">
					[다운로드]
					<!-- <img src="/images/sch/co/na/down_icon.gif" alt="파일아이콘"/> -->
				</a>&nbsp;
				<a href="javascript:cvCvplFileView('<c:out value="${cvplInfo.fileKey}"/>', '<c:out value="${ctx}"/>')" target="_self" title="${cvplInfo.realFileNm}" style="color:#0054FF; hover:text-decoration:underline; active:text-decoration:underline; focus:text-decoration:underline;">
					<strong>[바로보기]</strong>
				</a>			
			</c:if>
			</td>
		</tr>
		</c:if>
		
		<c:if test="${cvplInfo.cvplSeCode eq '6'}">
		<tr>
			<th scope="row">내용</td>
			<td>
				<c:out value="${cvplCn }" escapeXml = "false"/>
			</td>
		</tr>
		</c:if>
		
		<tr>
			<th scope="row">아이피</th>
			<td><c:out value="${cvplInfo.regIp}" /></td>
		</tr>
	</tbody>
</table>

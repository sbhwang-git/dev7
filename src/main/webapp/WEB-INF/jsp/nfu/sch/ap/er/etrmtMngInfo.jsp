<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<link href="/css/sch/com/jquery/select2.css" rel="stylesheet" />
<script type="text/javascript" src="/editor/sch/cheditor/cheditor.js"></script>
<script type="text/javascript" src="/js/sch/calendar.js"></script>
<script src="/js/sch/select2.js"></script>
<style>
.btnSearch {
    position: absolute;
    right: 0;
    top: 0;
    width: 30px;
    height: 28px;
    font-size: 0;
    background: url(/images/sch/ap/btnSrch.gif) no-repeat;
}
</style>
<script type="text/javascript">

$(function () {
	$("#selectetrmtMain").click(function () {
		$("#etrmtForm").attr("action","/apple/er/etrmt/selectEtrmtList.do").submit();
	});
})
</script>
 
<form name="etrmtForm" id="etrmtForm"  method="post">
	<h4 class="tit1 mgt30">체험학습 신청 정보</h4>
	<input type="hidden" name="sysId" value="<c:out value="${getMap.sysId}"/>">
	<input type="hidden" name="nmprSn" id="nmprSn"  value="<c:out value="${etrmtInfo.nmprSn}"/>">
	<table class="detail_tb">
		<colgroup>
			<col style="width: 20%">
			<col style="width: 80%">
		</colgroup>
		<tbody>
			<tr>
				<th scope="row">학생성명</th>
				<td class="font_b"><c:out value="${etrmtInfo.stdntNm }"/></td>
			</tr>
			<tr>
				<th scope="row">현장체험학습기간	</th>
				<td><c:out value="${etrmtInfo.etrmtBgnde }"/> ~ <c:out value="${etrmtInfo.etrmtEndde }"/></td>
			</tr>
			<tr>
				<th scope="row">학년/반</th>
				<td>
					<c:choose>
						<c:when test="${fn:contains(etrmtInfo.clsf, 'c')}">
							<c:choose>
								<c:when test="${fn:contains(etrmtInfo.clsf, '08')}">
									<c:set var="clsf"
										value="분교 ${fn:replace(fn:replace(fn:replace(etrmtInfo.clsf,'c08',''),'c',','),'0','') }학년" />
								</c:when>
								<c:when test="${fn:contains(etrmtInfo.clsf, '00')}">
									<c:set var="clsf"
										value="${fn:replace(etrmtInfo.clsf,'00','유치원') }" />
								</c:when>
								<c:when test="${fn:contains(etrmtInfo.clsf, '08')}">
									<c:set var="clsf"
										value="${fn:replace(etrmtInfo.clsf,'07','특수학급') }" />
								</c:when>
								<c:when test="${fn:contains(etrmtInfo.clsf, '201')}">
									<c:set var="clsf"
										value="${fn:replace(etrmtInfo.clsf,'201c','유치원') }" />
								</c:when>
								<c:when test="${fn:contains(etrmtInfo.clsf, '202')}">
									<c:set var="clsf"
										value="${fn:replace(fn:replace(fn:replace(etrmtInfo.clsf,'202c','초등학교'),'c',','),'0','') }학년" />
								</c:when>
								<c:when test="${fn:contains(etrmtInfo.clsf, '203')}">
									<c:set var="clsf"
										value="${fn:replace(fn:replace(fn:replace(etrmtInfo.clsf,'203c','중학교'),'c',','),'0','') }학년" />
								</c:when>
								<c:when test="${fn:contains(etrmtInfo.clsf, '204')}">
									<c:set var="clsf"
										value="${fn:replace(fn:replace(fn:replace(etrmtInfo.clsf,'204c','고등학교'),'c',','),'0','') }학년" />
								</c:when>
								<c:when test="${fn:contains(etrmtInfo.clsf, '205')}">
									<c:set var="clsf"
										value="${fn:replace(fn:replace(fn:replace(etrmtInfo.clsf,'205c','전공과'),'c',','),'0','') }학년" />
								</c:when>
								<c:otherwise>
									<c:set var="clsf"
										value="${fn:replace(fn:replace(etrmtInfo.clsf,'c',','),'0','') }학년" />
								</c:otherwise>
							</c:choose>
						</c:when>
						<c:otherwise>
							<c:choose>
								<c:when test="${fn:contains(etrmtInfo.clsf, '00')}">
									<c:set var="clsf"
										value="${fn:replace(etrmtInfo.clsf,'00','유치원') }" />
								</c:when>
								<c:when test="${fn:contains(etrmtInfo.clsf, '08')}">
									<c:set var="clsf"
										value="${fn:replace(etrmtInfo.clsf,'08','특수학급') }" />
								</c:when>
								<c:when test="${fn:contains(etrmtInfo.clsf, '201')}">
									<c:set var="clsf"
										value="${fn:replace(etrmtInfo.clsf,'201','유치원') }" />
								</c:when>
								<c:when test="${fn:contains(etrmtInfo.clsf, '202')}">
									<c:set var="clsf"
										value="${fn:replace(etrmtInfo.clsf,'202','초등학교') }학년" />
								</c:when>
								<c:when test="${fn:contains(etrmtInfo.clsf, '203')}">
									<c:set var="clsf"
										value="${fn:replace(etrmtInfo.clsf,'203','중등부') }학년" />
								</c:when>
								<c:when test="${fn:contains(etrmtInfo.clsf, '204')}">
									<c:set var="clsf"
										value="${fn:replace(etrmtInfo.clsf,'204','고등학교') }학년" />
								</c:when>
								<c:when test="${fn:contains(etrmtInfo.clsf, '205')}">
									<c:set var="clsf"
										value="${fn:replace(etrmtInfo.clsf,'205','전공과') }학년" />
								</c:when>
								<c:otherwise>
									<c:set var="clsf"
										value="${fn:replace(fn:replace(etrmtInfo.clsf,'c',','),'0','') }학년" />
								</c:otherwise>
							</c:choose>
						</c:otherwise>
					</c:choose>
					<c:if test="${etrmtInfo.clsf ne null && list.clsf ne ''}">
						<c:out value="${clsf }"/>
					</c:if>
					<c:if test="${etrmtInfo.dept ne null && list.dept ne ''}">
						<c:choose>
							<c:when test="${fn:indexOf(etrmtInfo.dept ,'반') == -1}">
								<c:out value="${etrmtInfo.dept  }" />반
						 	</c:when>
							<c:otherwise>
								<c:out value="${etrmtInfo.dept  }" />
							</c:otherwise>
						</c:choose>
					</c:if>
				</td>
			</tr>		
			<tr>
				<th scope="row">생년월일</th>
				<td class="font_b"><c:out value="${etrmtInfo.brthdy }" /></td>
			</tr>
			<tr>
				<th scope="row">보호자 성명</th>
				<td class="font_b">
					<c:out value="${etrmtInfo.prtctorNm }" />
				</td>
			</tr>
			<tr>
				<th scope="row">관계</th>
				<td class="font_b"><c:out value="${etrmtInfo.relate }" /></td>
			</tr>
			<tr >
				<th scope="row">전화번호</th>
				<td class="font_b">
				<c:out value="${etrmtInfo.phone }" />
				</td>
			</tr>
			<tr >
				<th scope="row">체험 목적 및 날짜별 학생 지도 계획</th>
				<td class="font_b">
					<c:out value="${etrmtInfo.etrmtCn}"/>
				</td>
			</tr>
			<tr >
				<th scope="row">체험장소</th>
				<td class="font_b">
					<c:out value="${etrmtInfo.etrmtPlace }"/>
				</td>
			</tr>
			<tr>
				<th>보고서</th>
				<td>
					<c:if test="${etrmtInfo.reportFileId ne null }"><a  href="/apple/er/etrmt/downloadReportFile.do?fileKey=<c:out value="${etrmtInfo.reportFileId }"/>"><c:out value="${etrmtInfo.fileNm }"/></a></c:if>
				</td>
			</tr>
		</tbody>
	</table>
</form>
<div class="ar mgt10">
	<button class="btn btn_dark " id="selectetrmtMain" type="button" title="목록">목록</button>
</div>
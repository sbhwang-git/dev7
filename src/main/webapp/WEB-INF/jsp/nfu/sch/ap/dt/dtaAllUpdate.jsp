<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!-- 자료관리자 일괄 변경 화면 (팝업) -->
<form id="dtaAllUpdateForm" name="dtaAllUpdateForm" method="post">
<input type="hidden" id="sysId" name="sysId" value="<c:out value="${sysId }"/>"/>
<input type="hidden" id="sysNm" name="sysNm" value="<c:out value="${sysNm }"/>"/>

	<p class="font_b" style="color: #F00;">※ 변경 전 소속, 담당자명, 전화번호 정보가 모두 일치해야 변경됩니다.</p><br>
	<table class="detail_tb">
	<caption>자료관리자 일괄 변경 입력 테이블-변경 전</caption>
		<colgroup>
			<col style="width: 20%">
			<col style="width: 25%">
			<col style="width: auto">
		</colgroup>
		<tbody>
			<tr>
				<th scope="row" rowspan="4" class="col_red2">변경 전</th>
			</tr>
			<tr>
				<th scope="row">소속</th>
				<td class="font_b"><input type="text" id="beforeDtaPsitn" name="beforeDtaPsitn" class="input_w70" title="소속" /></td>
			</tr>
			<tr>
				<th scope="row">담당자명</th>
				<td><input type="text" id="beforeDtaNm" name="beforeDtaNm" class="input_w70" title="담당자명" /></td>
			</tr>
			<tr>
				<th scope="row">전화번호</th>
				<td><input type="text" id="beforeDtaTelno" name="beforeDtaTelno" class="input_w70" title="전화번호" /></td>
			</tr>

		</tbody>
	</table>
	<br>
	<table class="detail_tb">
	<caption>자료관리자 일괄 변경 입력 테이블-변경 후</caption>
		<colgroup>
			<col style="width: 20%">
			<col style="width: 25%">
			<col style="width: auto">
		</colgroup>
		<tbody>
			<tr>
				<th scope="row" rowspan="4">변경 후</th>
			</tr>
			<tr>
				<th scope="row">소속</th>
				<td scope="col"><input type="text" id="afterDtaPsitn" name="afterDtaPsitn" class="input_w70" title="소속" /></td>
			</tr>
			<tr>
				<th scope="row">담당자명</th>
				<td scope="col"><input type="text" id="afterDtaNm" name="afterDtaNm" class="input_w70" title="담당자명" /></td>
			</tr>
			<tr>
				<th scope="row">전화번호</th>
				<td scope="col"><input type="text" id="afterDtaTelno" name="afterDtaTelno" class="input_w70" title="전화번호" /></td>
			</tr>

		</tbody>
	</table>
</form>
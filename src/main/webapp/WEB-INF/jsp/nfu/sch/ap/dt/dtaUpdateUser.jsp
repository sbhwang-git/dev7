<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<link rel="stylesheet" href="/css/sch/com/calendar/jquery-ui.css" type="text/css">

<!-- 자료관리자 엑셀 파일 등록 화면 (팝업) -->
<form method="post" name="dtaUpdateForm" id="dtaUpdateForm">
<input type="hidden" id="dtaSn" name="dtaSn" value="<c:out value="${dtaMap.dtaSn}"/>" >
<input type="hidden" id="menuId" name="menuId" value="<c:out value="${dtaMap.menuId}"/>" >
	<div class="tbl_st_row al">
		<table class="detail_tb">
			<colgroup>
				<col style="width: 30%">
				<col style="width: 70%">
			</colgroup>
			<tbody>
				<tr>
					<th><span class="pc_red">*</span>소속</th>
					<td class="al">
						<input type="text" name="dtaPsitn" id="dtaPsitn" class="col-sm-12" value="<c:out value="${dtaMap.dtaPsitn}"/>" maxlength="10"/>
					</td>
				</tr>
				<tr>
					<th><span class="pc_red">*</span>담당자명</th>
					<td class="al">
						<input type="text" name="dtaNm" id="dtaNm" class="col-sm-12" value="<c:out value="${dtaMap.dtaNm}"/>" maxlength="80"/>
					</td>
				</tr>
				<tr>
					<th><span class="pc_red">*</span>전화번호</th>
					<td class="al">
						<input type="text" name="dtaTelno" id="dtaTelno" class="col-sm-12" value="<c:out value="${dtaMap.dtaTelno}"/>" maxlength="80"/>
					</td>
				</tr>			
			</tbody>
		</table>
	</div>
</form>
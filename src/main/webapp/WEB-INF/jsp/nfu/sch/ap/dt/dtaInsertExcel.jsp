<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!-- 자료관리자 일괄 변경 화면 (팝업) -->
<form id="insertExcelForm" name="insertExcelForm" method="post" enctype="multipart/form-data">
<input type="hidden" id="sysId" name="sysId" value="<c:out value="${sysId }"/>"/>

	<table class="detail_tb">
		<colgroup>
			<col style="width: 20%">
			<col style="width: 80%">
		</colgroup>
		<tbody>
			<tr>
				<th scope="row">샘플 다운로드</th>
				<td class="font_b">
					<button type="button" title="샘플다운로드" class="btn btn_green btnAddExcel">샘플다운로드</button>
				</td>
			</tr>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>등록 방식</th>
				<td>
					<input type="radio" name="delChk" id="delChk1" value="D"><label for="delChk1">기존 데이터 모두 삭제</label>&nbsp;&nbsp;
					<input type="radio" name="delChk" id="delChk2" value="A" checked><label for="delChk2">기존 데이터에 신규 추가</label>
					<br><p>※ 기존 데이터에 신규 추가 시 샘플다운로드하여 추가할 데이터만 입력 후 업로드</p>
				</td>
			</tr>
			<tr>
				<th scope="row"><span class="ess_itm">*</span>엑셀 파일 등록</th>
				<td>
					<input type="file" name="file" id="file" accept=".xlsx" style="display:inline-block;"/>
				</td>
			</tr>
			<tr>
				<td colspan="2">
					<strong style="color: #F00;">※ 주의사항</strong><br><strong>샘플다운로드 진행 후 해당 파일을 수정하여 자료관리자 업로드를 진행하시길 바랍니다. 등록 정보가 많을 시 작업 시간이 많이 소요될 수 있습니다.
				</td>
			</tr>
		</tbody>
	</table>
</form>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
.select2-container .select2-choice .select2-arrow{right:-5px !important}
</style>

<script>
	$(document).ready(function(){
		// 메뉴 select2
		$('#menuId').select2({
			width : '400px'
		});
	});

	// 자료관리자 등록
	$(document).on('click','.insertDta',function(){
		
		if($("#menuId").valueEmpty()) {
            alert("메뉴를 선택하세요.");
            $("#menuId").focus();
            return;
        }
		if($("#dtaPsitn").valueEmpty()) {
            alert("소속을 입력하세요.");
            $("#dtaPsitn").focus();
            return;
        }
		if($("#dtaNm").valueEmpty()) {
            alert("담당자명을 입력하세요.");
            $("#dtaNm").focus();
            return;
        }
		if($("#dtaTelno").valueEmpty()) {
            alert("전화번호를 입력하세요.");
            $("#dtaTelno").focus();
            return;
        }
		
		if(!confirm("등록하시겠습니까?")){
			return;
		}
		
		var data = $("#dtaInsForm").serialize();
		
		$.ajax({
			type: "POST",
			datatype:"json",
			data: data,
			url: "/apple/dt/dta/insertDtaInfo.do",
			success:function(result){
				if(JSON.parse(result) > 0){
					alert("등록이 완료되었습니다.");
					$("#srchForm").attr("action", '/apple/dt/dta/selectDtaList.do').submit();
				}
			},
			error:function(data) {   
				alert("오류가 발생하였습니다.\n관리자에게 문의하세요.");
			}
		});
	});
	
	// 목록
	$(document).on('click','#cancelBtn',function(){
		
		if(!confirm("취소하시겠습니까?")){
			return;
		}
		$("#srchForm").attr("action", '/apple/dt/dta/selectDtaList.do').submit();
	});
	
</script>
<!-- 오른쪽 -->
<h4 class="tit1">자료관리자 등록</h4>
<form name="dtaInsForm" id="dtaInsForm" method="post">
	<input type="hidden" name="sysId" value="<c:out value="${retMap.sysId }"/>" />
	<input type="hidden" name="sysNm" value="<c:out value="${retMap.sysNm }"/>" />
	
	<table class="basic_tb">
		<colgroup>
			<col style="width: 20%;">
			<col style="width: 80%;">
		</colgroup>
		<tbody>
			<tr>
				<th scope="col">시스템</th>
				<td scope="col"><c:out value="${retMap.sysNm}" /></td>
			</tr>
			<tr>
				<th scope="col">메뉴</th>
				<td scope="col">
					<select name="menuId" id="menuId" class="input_w90" title="메뉴" style="width: 200px;">
						<option value="" title="메뉴 선택">메뉴 선택</option>
						<c:forEach var="menu" items="${menuList }" varStatus="status">
							<option value="<c:out value="${menu.menuId }"/>" title="<c:out value="${menu.menuNm }"/>">
								<c:out value="${menu.menuPath }" /> [<c:out value="${menu.menuLevel }"/>레벨]
							</option>
						</c:forEach>
					</select>
				</td>
			</tr>
			<tr>
				<th scope="col">소속</th>
				<td scope="col"><input type="text" id="dtaPsitn" name="dtaPsitn" class="input_w90" title="소속" /></td>
			</tr>
			<tr>
				<th scope="col">담당자명</th>
				<td scope="col"><input type="text" id="dtaNm" name="dtaNm" class="input_w90" title="담당자명" /></td>
			</tr>
			<tr>
				<th scope="col">전화번호</th>
				<td scope="col"><input type="text" id="dtaTelno" name="dtaTelno" class="input_w90" title="전화번호" /></td>
			</tr>
		</tbody>
	</table>
</form>

<div class="ar mgt10">
	<button class="btn btn_yellow insertDta" type="button">등록</button>
	<a href="javascript:" class="btn btn_dark" id="cancelBtn" title="취소">취소</a>
</div>

<form id="srchForm" name="srchForm" method="post">
<input type="hidden" name="sysId" value="<c:out value="${retMap.sysId }"/>"/>
<input type="hidden" name="sysNm" value="<c:out value="${retMap.sysNm }"/>"/>
<input type="hidden" name="pageIndex" value="<c:out value="${retMap.pageIndex }"/>"/>
<input type="hidden" name="menuId" value="<c:out value="${retMap.menuId }"/>"/>
<input type="hidden" name="srchMenuNm" value="<c:out value="${retMap.srchMenuNm }"/>"/>
</form>